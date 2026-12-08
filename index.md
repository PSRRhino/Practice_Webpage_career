---
layout: default
title: Home
---

<section class="hero py-5 mb-5">
  <div class="container py-lg-4">
    <p class="text-primary fw-semibold text-uppercase small">Career journey</p>
    <h1 class="display-5 fw-bold col-lg-8">I turn curiosity into useful work.</h1>
    <p class="lead col-lg-7">A living record of the projects I build, challenges I solve, and lessons I want to carry into my next role.</p>
    <a class="btn btn-primary" href="{{ '/blog/' | relative_url }}">Read the journal</a>
  </div>
</section>

<section class="container">
  <div class="d-flex justify-content-between align-items-center mb-3">
    <h2 class="h3 mb-0">Latest notes</h2>
    <a href="{{ '/blog/' | relative_url }}">All posts</a>
  </div>
  <div class="row g-4">
    {% for post in site.posts limit: 3 %}
      <article class="col-md-4">
        <div class="card h-100 shadow-sm">
          <div class="card-body">
            <p class="small text-secondary mb-2">{{ post.date | date: '%-d %B %Y' }}</p>
            <h3 class="h5"><a class="stretched-link text-decoration-none" href="{{ post.url | relative_url }}">{{ post.title }}</a></h3>
            <p class="mb-0">{{ post.excerpt | strip_html | truncatewords: 24 }}</p>
          </div>
        </div>
      </article>
    {% endfor %}
  </div>
</section>
