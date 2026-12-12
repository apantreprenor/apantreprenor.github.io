---
title: Parteneri
layout: page
description: Partenerii Asociației Pentru Promovarea Antreprenoriatului
permalink: /parteneri/
ref: partners
lang: ro
---

{%- assign t = site.data.i18n[page.lang] | default: site.data.i18n.ro -%}
{% if t.home.partners.items.size > 0 %}
<h2>{{ t.home.partners.title }}</h2>
<ul>
  {% for partner in t.home.partners.items %}
  <li>{{ partner }}</li>
  {% endfor %}
</ul>
{% endif %}
