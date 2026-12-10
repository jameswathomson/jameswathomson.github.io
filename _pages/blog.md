---
layout: default
permalink: /blog/
title: Writing
subtitle: Notes, reflections and ideas on technology, education and the things that interest me.
banner_image: /assets/img/writing-banner.png
nav: true
nav_order: 1
pagination:
  enabled: true
  collection: posts
  permalink: /page/:num/
  per_page: 10
  sort_field: date
  sort_reverse: true
  trail:
    before: 1
    after: 3
---

{% include page-banner.liquid %}

<div class="post">

{% assign blog_name_size = site.blog_name | size %}
{% assign blog_description_size = site.blog_description | size %}

{% if blog_name_size > 0 or blog_description_size > 0 %}

  
  {% endif %}

{% comment %}
{% if site.display_tags and site.display_tags.size > 0 or site.display_categories and site.display_categories.size > 0 %}

  <div class="tag-category-list">
    <ul class="p-0 m-0">
      {% for tag in site.display_tags %}
        <li>
          <i class="fa-solid fa-hashtag fa-sm"></i> <a href="{{ tag | slugify | prepend: '/blog/tag/' | relative_url }}">{{ tag }}</a>
        </li>
        {% unless forloop.last %}
          <p>&bull;</p>
        {% endunless %}
      {% endfor %}
      {% if site.display_categories.size > 0 and site.display_tags.size > 0 %}
        <p>&bull;</p>
      {% endif %}
      {% for category in site.display_categories %}
        <li>
          <i class="fa-solid fa-tag fa-sm"></i> <a href="{{ category | slugify | prepend: '/blog/category/' | relative_url }}">{{ category }}</a>
        </li>
        {% unless forloop.last %}
          <p>&bull;</p>
        {% endunless %}
      {% endfor %}
    </ul>
  </div>
  {% endif %}
  {% endcomment %}

<div class="blog-filters">

  {% assign sorted_tags = site.tags | sort %}
  <details class="blog-filter-group">
    <summary>
      <span>Tags</span>
      <span class="blog-filter-count">{{ sorted_tags.size }}</span>
    </summary>
    <div class="blog-filter-links">
      {% for tag in sorted_tags %}
        <a href="{{ tag[0] | slugify | prepend: '/blog/tag/' | append: '/' | relative_url }}">
          {{ tag[0] }}
        </a>
      {% endfor %}
    </div>
  </details>

  {% assign sorted_categories = site.categories | sort %}

<div class="blog-filter-group blog-categories">
  <div class="blog-filter-label">
    <span>Categories</span>
    <span class="blog-filter-count">{{ sorted_categories.size }}</span>
  </div>

  <div class="blog-filter-links">
    {% for category in sorted_categories %}
      <a href="{{ category[0] | slugify | prepend: '/blog/category/' | append: '/' | relative_url }}">
        {{ category[0] }}
      </a>
    {% endfor %}
  </div>
</div>

  {% assign years = "" | split: "" %}
  {% for post in site.posts %}
    {% assign year = post.date | date: "%Y" %}
    {% unless years contains year %}
      {% assign years = years | push: year %}
    {% endunless %}
  {% endfor %}

  {% assign sorted_years = years | sort | reverse %}

  <div class="blog-filter-group blog-year-filter">
    <span class="blog-filter-label">Years</span>
    <div class="blog-filter-links">
      {% for year in sorted_years %}
        <a href="{{ year | prepend: '/blog/' | append: '/' | relative_url }}">
          {{ year }}
        </a>
      {% endfor %}
    </div>
  </div>

</div>


{% assign featured_posts = site.posts | where: "featured", "true" %}
{% if featured_posts.size > 0 %}
<br>

<div class="container featured-posts">
{% assign is_even = featured_posts.size | modulo: 2 %}
<div class="row row-cols-{% if featured_posts.size <= 2 or is_even == 0 %}2{% else %}3{% endif %}">
{% for post in featured_posts %}
<div class="col mb-4">
<a href="{{ post.url | relative_url }}">
<div class="card hoverable">
<div class="row g-0">
<div class="col-md-12">
<div class="card-body">
<div class="float-right">
<i class="fa-solid fa-thumbtack fa-xs"></i>
</div>
<h3 class="card-title text-lowercase">{{ post.title }}</h3>
<p class="card-text">{{ post.description }}</p>

                    {% if post.external_source == blank %}
                      {% assign read_time = post.content | number_of_words | divided_by: 180 | plus: 1 %}
                    {% else %}
                      {% assign read_time = post.feed_content | strip_html | number_of_words | divided_by: 180 | plus: 1 %}
                    {% endif %}
                    {% assign year = post.date | date: "%Y" %}

                    <p class="post-meta">
                      {{ read_time }} min read &nbsp; &middot; &nbsp;
                      <a href="{{ year | prepend: '/blog/' | relative_url }}">
                        <i class="fa-solid fa-calendar fa-sm"></i> {{ year }} </a>
                    </p>
                  </div>
                </div>
              </div>
            </div>
          </a>
        </div>
      {% endfor %}
      </div>
    </div>
    <hr>

{% endif %}

  {% if page.pagination.enabled %}
    {% assign postlist = paginator.posts %}
  {% else %}
    {% assign postlist = site.posts %}
  {% endif %}

  <div class="blog-post-grid">

    {% for post in postlist %}

      {% if post.external_source == blank %}
        {% assign read_time = post.content | number_of_words | divided_by: 180 | plus: 1 %}
      {% else %}
        {% assign read_time = post.feed_content | strip_html | number_of_words | divided_by: 180 | plus: 1 %}
      {% endif %}

      {% assign year = post.date | date: "%Y" %}
      {% assign tags = post.tags | join: "" %}
      {% assign categories = post.categories | join: "" %}
      {% assign post_category = post.categories | first %}

      <article class="blog-post-card">

        <div class="blog-post-content">

          {% if post_category %}
            <span class="blog-post-category">{{ post_category }}</span>
          {% endif %}

          <h3>
            {% if post.redirect == blank %}
              <a class="post-title" href="{{ post.url | relative_url }}">{{ post.title }}</a>
            {% elsif post.redirect contains '://' %}
              <a class="post-title" href="{{ post.redirect }}" target="_blank" rel="noopener noreferrer">{{ post.title }}</a>
            {% else %}
              <a class="post-title" href="{{ post.redirect | relative_url }}">{{ post.title }}</a>
            {% endif %}
          </h3>

          {% if post.description %}
            <p class="blog-post-description">{{ post.description }}</p>
          {% endif %}

          <p class="post-meta">
            {{ read_time }} min read
            &nbsp; · &nbsp;
            {{ post.date | date: '%B %d, %Y' }}

            {% if post.external_source %}
              &nbsp; · &nbsp; {{ post.external_source }}
            {% endif %}
          </p>

          <p class="post-tags">

            <a href="{{ year | prepend: '/blog/' | append: '/' | relative_url }}">
              <i class="fa-solid fa-calendar fa-sm"></i> {{ year }}
            </a>

            {% if tags != "" %}
              &nbsp; · &nbsp;
              {% for tag in post.tags %}
                <a href="{{ tag | slugify | prepend: '/blog/tag/' | append: '/' | relative_url }}">
                  <i class="fa-solid fa-hashtag fa-sm"></i> {{ tag }}
                </a>
                {% unless forloop.last %}&nbsp;{% endunless %}
              {% endfor %}
            {% endif %}

            {% if categories != "" %}
              &nbsp; · &nbsp;
              {% for category in post.categories %}
                <a href="{{ category | slugify | prepend: '/blog/category/' | append: '/' | relative_url }}">
                  <i class="fa-solid fa-tag fa-sm"></i> {{ category }}
                </a>
                {% unless forloop.last %}&nbsp;{% endunless %}
              {% endfor %}
            {% endif %}

          </p>
        </div>

        {% if post.thumbnail %}
          <div class="blog-post-thumbnail">
            <img
              src="{{ post.thumbnail | relative_url }}"
              alt="{{ post.title }}"
              loading="lazy">
          </div>
        {% endif %}

      </article>

    {% endfor %}

  </div>

{% if page.pagination.enabled %}
{% include pagination.liquid %}
{% endif %}

</div>
