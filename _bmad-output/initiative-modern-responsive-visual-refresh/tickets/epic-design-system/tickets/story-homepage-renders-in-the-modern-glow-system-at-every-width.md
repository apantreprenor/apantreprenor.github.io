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
---

# Homepage renders in the Modern glow system at every width

## Description

The homepage is built from the approved Modern glow reference — dark aurora hero, frosted navigation, gradient call to action, impact band — from one shared token layer, and it holds together from phone to desktop. It owns that token layer plus the header and footer styling every other page inherits, so the next story inherits rather than rebuilds.

## Requirements

1. **The homepage matches the approved reference** (R1)
   **Given** the approved Modern glow design and its tokens
   **When** I open the built homepage at desktop width
   **Then** the aurora hero, frosted navigation, hero call to action, impact band and partner band render as the reference shows them
   **And** every colour, type size and radius on the page matches the approved tokens

2. **The homepage holds at every width** (R1)
   **Given** the built homepage
   **When** I view it at 360px, 768px and 1280px
   **Then** body copy renders at the approved body size and stays readable at each width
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

- parent — _bmad-output/initiative-modern-responsive-visual-refresh/tickets/epic-design-system/epic-design-system.md, Requirements R1
- design — _bmad-output/initiative-modern-responsive-visual-refresh/website-design-appa-md-redesign/DESIGN.md, Colors and Components
- design — _bmad-output/initiative-modern-responsive-visual-refresh/website-design-appa-md-redesign/EXPERIENCE.md#page-choreography
- design — _bmad-output/initiative-modern-responsive-visual-refresh/website-design-appa-md-redesign/EXPERIENCE.md#responsive-rules
- design — _bmad-output/initiative-modern-responsive-visual-refresh/website-design-appa-md-redesign/EXPERIENCE.md#navigation-states
- design — _bmad-output/initiative-modern-responsive-visual-refresh/website-design-appa-md-redesign/EXPERIENCE.md#key-interactions
- design — _bmad-output/initiative-modern-responsive-visual-refresh/website-design-appa-md-redesign/EXPERIENCE.md#states-and-edge-cases
- design — _bmad-output/initiative-modern-responsive-visual-refresh/website-design-appa-md-redesign/mockups/home-redesign.html, homepage reference

## Notes

- Decision: The hero call to action reads "Vezi programele" and the hero photograph is the Căușeni event photo `02-vorbitor.jpg` (2026-12-02, user approved the pick).
- Decision: The empty features strip is dropped from the rebuilt homepage rather than populated; it currently renders a title-less image block (2026-12-02, user approved the pick).
- Decision: The mockup's navigation labels and drawer items are illustrative. The real site keeps its current labels — this epic restyles navigation without renaming it (2026-12-02).
- Decision: Body copy uses the approved body size; smaller type for metadata, cards and the footer is intentional and is not a failure of the criteria (2026-12-02).
