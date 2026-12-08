---
layout: page
permalink: /videos/
title: Media
description: Videos, shorts and podcasts
subtitle: Video, photography, music and ideas from behind the camera.
banner_image: /assets/img/media-banner.jpg
nav: true
nav_order: 3
giscus_comments: true
---

{% include page-banner.liquid %}

<div class="media-intro">
  <p>Watch, listen and explore the things I'm creating.</p>
</div>

<section class="media-channel">
<div class="media-page-header">
  <img src="/assets/img/JamieTLens.png"
       alt="Jamie T Lens">

  <div class="media-page-intro">
  <h2>Jamie T Lens</h2>
  <p>Photography, live music and other visual projects.</p>
  <p>This was my first channel and ended up with a lot of gig footage on it. I now occasionally record local bands in full, and make sure I get a least one short per band per gig. I know people say it's annoying when people film gigs, but this is a timeline of memories for me.</p>
  </div>
</div>
  <h3>Latest videos</h3>
  <div class="media-video-grid" id="jamie-videos">
    <p>Loading videos...</p>
  </div>

  <h3>Latest shorts</h3>
  <div class="media-shorts-grid" id="jamie-shorts">
    <p>Loading Shorts...</p>
  </div>

  <p><a href="https://www.youtube.com/@JamieTLens" target="_blank" rel="noopener">Visit Jamie T Lens on YouTube →</a></p>
</section>

<section class="media-channel">
<div class="media-page-header">
  <img src="/assets/img/logo v2 trans.png"
       alt="Five Minute View From The Kop">

  <div class="media-page-intro">
    <h2>Five Minute View From The Kop</h2>
    <p>Sheffield Wednesday, football chat, match reactions and podcast episodes.</p>
    <p>I built this channel from my Spotify podcast which I started at the beginning of the 2024-5 season. I was keen to speak to someone after a 4-0 win and rang up a national station. Afterwards I decided that there was a gap in the market, and wanted to leave some legacy.</p>
  </div>
</div>
  <h3>Latest videos</h3>
  <div class="media-video-grid" id="kop-videos">
    <p>Loading videos...</p>
  </div>

  <h3>Latest shorts</h3>
  <div class="media-shorts-grid" id="kop-shorts">
    <p>Loading Shorts...</p>
  </div>

  <p><a href="https://www.youtube.com/@FiveMinuteViewFromTheKop" target="_blank" rel="noopener">Visit Five Minute View From The Kop on YouTube →</a></p>
</section>

<section class="media-channel">
<div class="media-page-header">
  <img src="/assets/img/Echoes_of_Perception.png"
       alt="Echoes of Perception">

  <div class="media-page-intro">
  <h2>Echoes of Perception</h2>
  <p>Drone footage, landscapes, travel and visual explorations.</p>
  <p>This channel started after I got my DJI Mini 4 Pro drone, and wanted somewhere to put the footage. I've coupled it with some ground views since.</p>
  </div>
</div>
  <h3>Latest videos</h3>
  <div class="media-video-grid" id="echoes-videos">
    <p>Loading videos...</p>
  </div>

  <h3>Latest shorts</h3>
  <div class="media-shorts-grid" id="echoes-shorts">
    <p>Loading Shorts...</p>
  </div>

  <p><a href="https://www.youtube.com/@EchoesOfPerception" target="_blank" rel="noopener">Visit Echoes of Perception on YouTube →</a></p>
</section>

<script>
document.addEventListener("DOMContentLoaded", function () {

  const channels = [
    {
      id: "UCak2naBqApgIpFZ0GbINwEA",
      videos: "jamie-videos",
      shorts: "jamie-shorts"
    },
    {
      id: "UCCRi8hsULp3BY7UBHXaxipw",
      videos: "kop-videos",
      shorts: "kop-shorts"
    },
    {
      id: "UCgR7VDoJ12cH20DskSd9CLA",
      videos: "echoes-videos",
      shorts: "echoes-shorts"
    }
  ];

  async function loadChannel(channel) {

    const feedUrl =
      "https://www.youtube.com/feeds/videos.xml?channel_id=" +
      channel.id;

    const proxyUrl =
      "https://proxy.cors.dev/" + feedUrl;

    try {

      const response = await fetch(proxyUrl);

      if (!response.ok) {
        throw new Error("HTTP " + response.status);
      }

      const xmlText = await response.text();

      const xml = new DOMParser().parseFromString(
        xmlText,
        "application/xml"
      );

      if (xml.querySelector("parsererror")) {
        throw new Error("Could not read RSS feed");
      }

      const entries = Array.from(xml.getElementsByTagName("entry"));

      const videos = [];
      const shorts = [];

      entries.forEach(function (entry) {

        const titleElement = entry.getElementsByTagName("title")[0];
        const title = titleElement ? titleElement.textContent : "Untitled video";

        const links = Array.from(entry.getElementsByTagName("link"));

        const alternateLink = links.find(function (link) {
          return link.getAttribute("rel") === "alternate";
        });

        const videoUrl = alternateLink
          ? alternateLink.getAttribute("href")
          : "";

        const videoIdElements = entry.getElementsByTagNameNS(
          "http://www.youtube.com/xml/schemas/2015",
          "videoId"
        );

        const videoId = videoIdElements.length
          ? videoIdElements[0].textContent
          : "";

        const thumbnailElements = entry.getElementsByTagNameNS(
          "http://search.yahoo.com/mrss/",
          "thumbnail"
        );

        const thumbnail = thumbnailElements.length
          ? thumbnailElements[0].getAttribute("url")
          : "https://img.youtube.com/vi/" + videoId + "/hqdefault.jpg";

        if (!videoUrl || !videoId) return;

        const item = {
          title: title,
          url: videoUrl,
          thumbnail: thumbnail
        };

        if (videoUrl.includes("/shorts/")) {
          shorts.push(item);
        } else {
          videos.push(item);
        }

      });

      renderVideos(channel.videos, videos, false);
      renderVideos(channel.shorts, shorts, true);

    } catch (error) {

      console.error("YouTube feed error:", channel.id, error);

      document.getElementById(channel.videos).textContent =
        "Unable to load videos at the moment.";

      document.getElementById(channel.shorts).textContent =
        "Unable to load Shorts at the moment.";

    }
  }

  function renderVideos(containerId, items, isShort) {

    const container = document.getElementById(containerId);
    const heading = container.previousElementSibling;

    container.replaceChildren();

    const latest = items.slice(0, 6);

    if (latest.length === 0) {
      container.style.display = "none";
      heading.style.display = "none";
      return;
    }

    container.style.display = "";
    heading.style.display = "";

    latest.forEach(function (item) {

      const card = document.createElement("div");
      card.className = isShort
        ? "media-short-card"
        : "media-video-card";

      const link = document.createElement("a");
      link.href = item.url;
      link.target = "_blank";
      link.rel = "noopener noreferrer";

      const image = document.createElement("img");
      image.src = item.thumbnail;
      image.alt = item.title;
      image.loading = "lazy";

      const title = document.createElement("p");
      title.textContent = item.title;

      link.appendChild(image);
      link.appendChild(title);
      card.appendChild(link);
      container.appendChild(card);

    });
  }

  channels.forEach(loadChannel);

});
</script>
