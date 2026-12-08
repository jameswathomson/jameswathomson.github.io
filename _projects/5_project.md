---
layout: page
title: Electronics
description: Keeping my hand in with electronics
img: assets/img/electronics.png
importance: 5
category: Electronics
giscus_comments: true
---

## Introduction

My father was an Electrician in the Firth Brown steelworks, he taught me how to wire a plug at the age of 4 and I always was interested how things worked. I used to take things to pieces, old radios etc and try and see how they worked. When I went on the CB radio in the 1980's I used to solder all the cables, fix microphones etc within my limitations.

When I left Computing initially after being disillusioned by the slow progress industry was making compared to the exciting home computer market, I decided to go back to college to add Electronics to my skills. After successfully completing my course Comet got in touch offering the opportunity to be part of a programme where the best were selected for employment. I came through that and was one of two that were set on out of twenty that took part. I worked for Comet for 5 years until Leeds service closed, and then for Miller Brothers in Doncaster until it too was closing.

My education and experience has given me enough knowledge to be happy building and repairing electrical and electronic items. In a lot of cases it has saved money however sometimes it's more trouble than it's worth, hence why people just buy new rather than get things fixed, and service is now a rarity.

## Latest Updates

{% assign related_posts = site.posts | where_exp: "post", "post.tags contains 'Electronics'" | sort: "date" | reverse %}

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