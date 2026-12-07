
---
layout: page
title: Projects
permalink: /projects/
description: A collection of things I've designed, built, experimented with and brought to life.
subtitle: From ideas and experiments to things I've made.
banner_image: /assets/img/projects-banner.jpg
nav: true
nav_order: 2
display_categories:
  - 3D Printing
  - T-Shirt Printing
  - DIY & Home
  - Vlogging & Media
  - Electronics
  - Server & Technology
horizontal: false
---

{% include page-banner.liquid %}

<div class="projects">
  {% for category in page.display_categories %}
    {% assign categorized_projects = site.projects | where: "category", category %}
    {% assign sorted_projects = categorized_projects | sort: "importance" %}

    <h2 class="category" id="{{ category | slugify }}">{{ category }}</h2>

    <div class="row row-cols-1 row-cols-md-3">
      {% for project in sorted_projects %}
        {% include projects.liquid %}
      {% endfor %}
    </div>
  {% endfor %}
</div>
