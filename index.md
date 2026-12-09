---
layout: default
title: Home
---

<section class="hero py-5 mb-5">
  <div class="container py-lg-4">
    <p class="text-primary fw-semibold text-uppercase small">Associate Industry CTO, Automotive</p>
    <h1 class="display-5 fw-bold col-lg-8">Prateek Singh Raghav</h1>
    <p class="lead col-lg-8">I work at the intersection of Automotive GenAI, software-defined vehicles, and go-to-market execution—helping global teams turn scattered work into reusable, high-quality assets and move opportunities forward.</p>
    <div class="d-flex flex-wrap gap-2">
      <a class="btn btn-primary" href="{{ '/career/' | relative_url }}">Explore my journey</a>
      <a class="btn btn-outline-primary" href="https://www.linkedin.com/in/prateeksinghraghav/" rel="noopener noreferrer" target="_blank">Connect on LinkedIn<span class="visually-hidden"> (opens in a new tab)</span></a>
    </div>
  </div>
</section>

<section class="container mb-5" aria-labelledby="explore-heading">
  <h2 class="h3 mb-3" id="explore-heading">Focus areas</h2>
  <div class="row g-4">
    <div class="col-md-4">
      <a class="card h-100 text-decoration-none text-body shadow-sm" href="{{ '/career/' | relative_url }}">
        <div class="card-body">
          <h3 class="h5">Automotive GenAI</h3>
          <p class="mb-0">Exploring how AI can create practical value across the automotive lifecycle.</p>
        </div>
      </a>
    </div>
    <div class="col-md-4">
      <a class="card h-100 text-decoration-none text-body shadow-sm" href="{{ '/projects/' | relative_url }}">
        <div class="card-body">
          <h3 class="h5">Global GTM</h3>
          <p class="mb-0">Connecting technology, commercial narratives, and regional teams around shared opportunities.</p>
        </div>
      </a>
    </div>
    <div class="col-md-4">
      <a class="card h-100 text-decoration-none text-body shadow-sm" href="{{ '/blog/' | relative_url }}">
        <div class="card-body">
          <h3 class="h5">Industrial transformation</h3>
          <p class="mb-0">Sharing lessons on turning strategy, governance, and innovation into real-world execution.</p>
        </div>
      </a>
    </div>
  </div>
</section>

<section class="container mb-5" aria-labelledby="career-snapshot-heading">
  <div class="d-flex justify-content-between align-items-center mb-3">
    <h2 class="h3 mb-0" id="career-snapshot-heading">Career snapshot</h2>
    <a href="{{ '/career/' | relative_url }}">Full timeline</a>
  </div>
  <div class="row g-4">
    <article class="col-md-4">
      <div class="card h-100 shadow-sm">
        <div class="card-body">
          <p class="small text-secondary mb-2">2026 - Present</p>
          <h3 class="h5">Associate Field CTO, Automotive</h3>
          <p class="mb-0">NTT DATA Europe &amp; Latam</p>
        </div>
      </div>
    </article>
    <article class="col-md-4">
      <div class="card h-100 shadow-sm">
        <div class="card-body">
          <p class="small text-secondary mb-2">2024 - 2026</p>
          <h3 class="h5">GenAI GTM and Presales</h3>
          <p class="mb-0">Global Automotive at NTT DATA Europe &amp; Latam</p>
        </div>
      </div>
    </article>
    <article class="col-md-4">
      <div class="card h-100 shadow-sm">
        <div class="card-body">
          <p class="small text-secondary mb-2">2015 - 2021</p>
          <h3 class="h5">Automotive engineering foundation</h3>
          <p class="mb-0">Production engineering, product strategy, and cybersecurity at Toyota and ETAS.</p>
        </div>
      </div>
    </article>
  </div>
</section>

<section class="container" aria-labelledby="latest-notes-heading">
  <div class="d-flex justify-content-between align-items-center mb-3">
    <h2 class="h3 mb-0" id="latest-notes-heading">Latest notes</h2>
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
