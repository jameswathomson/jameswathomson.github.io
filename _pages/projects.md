---
layout: page
title: Projects
permalink: /projects/
description: A collection of things I've designed, built, experimented with and brought to life.
subtitle: From ideas and experiments to things I've made.
banner_image: /assets/img/projects-banner.jpg
nav: true
nav_order: 2
---

{% include page-banner.liquid %}

<div class="projects">
  {% assign sorted_projects = site.projects | sort: "importance" %}
  <div class="row row-cols-1 row-cols-md-3">
    {% for project in sorted_projects limit: 6 %}
      {% include projects.liquid %}
    {% endfor %}
  </div>
</div>
