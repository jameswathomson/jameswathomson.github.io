---
layout: page
title: DIY & Home
description: My exploits building stuff with tools other than a keyboard
img: assets/img/DIY.png
importance: 3
category: DIY & Home
giscus_comments: true
---

## That Computer Guy

For some reason I've always been known as 'That Computer Guy' - yes I have worked with computers for a large part of my working life and I'm fascinated where technology is taking us but here's some facts:

* I never used a computer at school, we had none
* When I left school it was only at Stocksbridge College I got to play with a Commodore Pet and decided to do a Computing course at Shirecliffe College
* I worked as an operator/junior programmer for four and a half years
* Since then I have done freelance work but my main jobs have been in Electronics, Manufacturing and Education

> When I started managing Engineering at college despite spending longer in Engineering-related jobs I was still called 'That Computer Guy'

I've always looked to upskill myself, I am probably the archetypal Jack of all trades, master of none but it's good to be able to tackle anything as long as you know your limits.

## Tools

Like every regular guy I like having tools to hand, often several sets. I don't just mean screwdrivers or socket sets but power tools as well to make tackling a job easier. I don't profess to be a professional, but I can make something practical, often out of scraps lying around (yes I'm that guy who takes wood out of a skip!).

## DIY Projects

I will post up some details for the record, but things I have undertaken include

* Leanto over the rear patio
* Rear seating under the leanto
* Shed and seating area with 'cinema'
* Front garden seat (in progress)
* Dishwasher installation
* Kitchen worktop/unit extension
* Bedroom ceiling after a leak brought it down!

## Latest Updates

{% assign related_posts = site.posts | where_exp: "post", "post.tags contains 'DIY'" | sort: "date" | reverse %}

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