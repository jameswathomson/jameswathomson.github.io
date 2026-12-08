---
layout: page
title: T-Shirt Printing
description: How I got into making my own shirts on the cheap
img: assets/img/t-shirt-press.png
importance: 2
category: T-Shirt Printing
giscus_comments: true
---

## Introduction

I like a load of bands that produced music in the early 1970's, some do not exist anymore. I like to wear shirts from my favourite bands and some of these early ones either do not exist or you can buy one off a craft website for an excessive fee. I decided to revisit printing my own shirts after some very poor experimentation in the early days of home colour printing.

## Colour Printing

I had a very old HP Laserjet colour printer that cost me £70 over 20 years ago. It was in very poor printing condition and needed taking apart to get it back printing crisp and fast, but it's quite a big job that I have experienced before and so I was reluctant to take it on. My brother had just bought a new home office inkjet printer which was pretty quick, inexpensive and very fast so I started to research what options for a new printer that could be a useful part of the workshop. I wanted to print standard documents, photos, shirts and stickers. I had worked previously in signmaking and so understood that some form of plotter/cutter would be useful.

I settled on an Epson Ink-tank printer. These are the next generation of printers that do not dry up, and actually instead of the expensive multi-colour cartridges they can be topped up with bottles of ink for a very cheap cost. They print on gloss paper (photos), heat transfer vinyl (t-shirts) and adhesive-backed vinyl (stickers). It all seemed too good to be true, and the printer itself was only £140.

<div class="row">
    <div class="col-sm-4 mt-3 mt-md-0">
        {% include figure.liquid loading="eager" path="/assets/img/202612Mo-223359.png" title="Epson ET-2860" class="img-fluid rounded z-depth-1" %}
    </div>
    <div class="col-sm-4 mt-3 mt-md-0">
        {% include figure.liquid loading="eager" path="/assets/img/202612Mo-223453.png" title="Cricut Air 2 Explorer" class="img-fluid rounded z-depth-1" %}
    </div>
    <div class="col-sm-4 mt-3 mt-md-0">
        {% include figure.liquid loading="eager" path="/assets/img/202612Mo-223622.png" title="HTVRONT Heat Press" class="img-fluid rounded z-depth-1" %}
    </div>
</div>

## Cutting

Coupled with this I bought a second-hand Cricut Air curring machine from Ebay for £60. This takes A4 width sheets but much longer. I can feed it paper, card, and HTV (Heat Transfer Vinyl). It uses a free bit of software that prints registration markers when the artwork is printed, and automatically knows where to cut on an image, or you can design your own in the software or apps like Illustrator. This means I can get my own artwork onto HTV and then cut it out before applying with a heat press.

## Heat Transfer

I initially used an iron, but it doesn't heat a large area and can be a bit hit and miss. I opted for a HTVRONT Heat Press Machine which was £70 and has a 10" squared surface, temperature set and timer, so each print is perfect every time.

## Vinyl

There are two main types of HTV Vinyl, white and black. The white shirt vinyl is basically transparent and uses the short colour to show the ink off. The black shirt vinyl is white and so the print is very vibrant. Of course having a Cricut I can just cut plain HTV in many colours. I have silver and gold, and can also get fluorescent and illuminous.

## Issues

Issues I have had whilst getting a decent workflow are:

**Vinyl peeling off** - this isn't much of an issue now I have the heat press machine, as long as I make sure that all the edges have had 20 seconds of 300F through a teflon protective sheet which comes with the vinyl.

**Washing** - this is something we have to watch out for, ideally shirts are washed inside out, 30c and on a lower spin such as 800rpm. A couple of shirts went in at 60c 1400rpm and started to peel but were rescued by pressing again

**Centring** - The trick is to fold the shirt in two and give it a quick press. That will then give you a centre line to work from

**Smaller cuts and odd shapes** - I bought some reusable transfer vinyl to make it easier to apply shapes with lots of cuts e.g. text

## Latest Updates

{% assign related_posts = site.posts | where_exp: "post", "post.tags contains 'T-Shirt Printing'" | sort: "date" | reverse %}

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
