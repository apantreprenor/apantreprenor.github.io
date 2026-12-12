---
title: "Partners"
layout: page
description: "Partners of the Association for Entrepreneurship Promotion"
permalink: /en/partners/
ref: partners
lang: en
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
