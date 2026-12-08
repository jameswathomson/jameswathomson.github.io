---
layout: page
title: 3D Printing
description: My journey into 3D printing, from the Flashforge AD5X to designing and creating my own models.
img: /assets/img/ad5x.png
importance: 1
category: 3D Printing
giscus_comments: true
---

![image](/assets/img/pasted_20261206-225140.png){: .float-right}

## My 3D Printing Journey

I've always enjoyed designing and making things, and 3D printing brings those two interests together.

This project follows my journey into 3D printing, exploring the capabilities of my Flashforge AD5X, experimenting with multicolour printing and developing my own designs. Being able to think of an idea and actually physically make it is something else.

As I make new projects I will add posts which will appear on this page

<div class="clear-float"></div>

## Latest Updates

{% assign related_posts = site.posts | where_exp: "post", "post.tags contains '3d-printing'" | sort: "date" | reverse %}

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
