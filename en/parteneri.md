---
title: "Partners"
layout: page
description: "Partners of the Association for Entrepreneurship Promotion"
permalink: /en/partners/
ref: partners
lang: en
wide: true
bodyClass: "page-partners"
---

{%- assign lang = page.lang | default: site.lang | default: 'ro' -%}
{% include partners.html variant="page" lang=lang %}
