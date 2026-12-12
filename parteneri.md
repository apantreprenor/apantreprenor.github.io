---
title: Parteneri
layout: page
description: Partenerii Asociației Pentru Promovarea Antreprenoriatului
permalink: /parteneri/
---

{% if site.data.home.partners.items.size > 0 %}
<h2>{{ site.data.home.partners.title }}</h2>
<ul>
  {% for partner in site.data.home.partners.items %}
  <li>{{ partner }}</li>
  {% endfor %}
</ul>
{% endif %}
