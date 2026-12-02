---
id: 1
type: story
title: "Homepage renders in the Modern glow system at every width"
parent: epic-design-system
covers: [R1]
after: []
refined: true
hitl: false
risk: medium
unknown: "Confirm the hero CTA text (\"Vezi programele\") and the hero photo choice before nav and hero markup is written."
---

# Homepage renders in the Modern glow system at every width

## Description

The homepage is built from the approved Modern glow reference — dark aurora hero, frosted navigation, gradient call to action, impact band — from one shared token layer, and it holds together from phone to desktop. It owns that token layer plus the header and footer styling every other page inherits, so the next story inherits rather than rebuilds.

## Requirements

1. **The homepage matches the approved reference** (R1)
   **Given** the approved Modern glow design and its tokens
   **When** I open the built homepage at desktop width
   **Then** the aurora hero, frosted navigation, hero call to action and impact band render as the reference shows them
   **And** every colour, type size and radius on the page matches the approved tokens

2. **The homepage holds at every width** (R1)
   **Given** the built homepage
   **When** I view it at 360px, 768px and 1280px
   **Then** body text stays at 16px and remains readable at each width
   **And** nothing overflows horizontally
   **And** the hero keeps the text first, with the photograph below or hidden on narrow screens

3. **One action leads** (R1)
   **Given** the built homepage at any width
   **When** I look at the hero
   **Then** exactly one primary call to action carries the gradient fill
   **And** the secondary action is visually distinct from it

4. **Navigation survives without JavaScript** (R1)
   **Given** the built homepage with JavaScript disabled
   **When** I open it on a narrow viewport
   **Then** the navigation links still render as a readable plain list
   **And** no visible control is left doing nothing

5. **A missing hero photograph degrades cleanly** (R1)
   **Given** the hero photograph fails to load
   **When** I open the homepage
   **Then** the type-led layout still fills the hero
   **And** no broken-image icon or empty framed box is left behind

6. **The site still builds** (R1)
   **Given** the changed styles and markup
   **When** I run `bundle exec jekyll build`
   **Then** it completes without error
   **And** the built homepage is the one I reviewed

## Boundaries

- Must not change: existing public URLs.
- Must not change: the navigation labels.
- Must not change: the homepage video stays below the hero and still plays.

## References

- parent — _bmad-output/initiative-modern-responsive-visual-refresh/tickets/epic-design-system/epic-design-system.md
- design — _bmad-output/initiative-modern-responsive-visual-refresh/website-design-appa-md-redesign/DESIGN.md
- design — _bmad-output/initiative-modern-responsive-visual-refresh/website-design-appa-md-redesign/EXPERIENCE.md#page-choreography
- design — _bmad-output/initiative-modern-responsive-visual-refresh/website-design-appa-md-redesign/EXPERIENCE.md#responsive-rules
- design — _bmad-output/initiative-modern-responsive-visual-refresh/website-design-appa-md-redesign/EXPERIENCE.md#key-interactions
- design — _bmad-output/initiative-modern-responsive-visual-refresh/website-design-appa-md-redesign/EXPERIENCE.md#states-and-edge-cases
- design — _bmad-output/initiative-modern-responsive-visual-refresh/website-design-appa-md-redesign/mockups/home-redesign.html
