---
layout: page
title: Server & Technology
description: Embracing technology at home
img: assets/img/tech.png
importance: 6
category: Server & Technology
giscus_comments: true
---

## Introduction

I'm not what we call a digital native i.e. I am older than the internet and did not use computers growing up. I could see the huge potential of them and did embrace them as soon as the home market appeared in the early 1980's as I left school and went to college. I had a ZX Spectrum and spent a huge amount of time honing my programming skills firstly typing in those programs from magazines and eventually submitting my own to be published.

I got my first 'PC' much later in 1997, costing £1000 but with a £200 disciunt as I worked for Comet at the time. It had a Cyrix processor, 166Mhz and a 1.2Gb hard drive. It came with Windows XP and a CD for connecting to the internet. It was £15 plus the cost of a phone call to get on there and the number was added to 'friends and family' to make it cheaper. I was regularly told to get off the line by my mum as nobody could get through on the phone.

Having been to college to learn programming, and my time on the Spectrum from that point on I was looking for ways for this PC to showcase what it could do. Via lots of upgrades (Trigger's broom?) it now stands as a Ryzen 5, 32Gb, RTX 2060 Super and around 20Tb of drive space on a 1Gb internet so it's more than capable of doing stuff. I also have my laptop which is more comfortable to use in the room.

The great thing about technology is that a lot of it is free/low cost but needs a lot of knowledge. In the age of AI and the internet we have expert advice on hand to guide us, we just need to embrace it.

Here I will post updates on the exciting things I am doing with technology.

## Latest Updates

{% assign related_posts = site.posts | where_exp: "post", "post.tags contains 'Technology'" | sort: "date" | reverse %}

<div class="row row-cols-1 row-cols-md-2">
  {% for post in related_posts %}
    <div class="col mb-4">
      <a href="{{ post.url | relative_url }}" class="text-decoration-none">
        <div class="card h-100 hoverable project-post-card">
          {% if post.img %}
            {% include figure.liquid path=post.img alt=post.title class="card-img-top" %}
          {% endif %}
          <div class="card-body">
            <h3 class="card-title">{{ post.title }}</h3>
            <p class="text-muted small">{{ post.date | date: "%-d %B %Y" }}</p>
            <p class="card-text">{{ post.description | default: post.excerpt | strip_html | truncate: 140 }}</p>
          </div>
        </div>
      </a>
    </div>
  {% endfor %}
</div>