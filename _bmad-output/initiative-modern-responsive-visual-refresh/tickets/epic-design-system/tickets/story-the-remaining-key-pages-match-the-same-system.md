---
id: 2
type: story
title: "The remaining key pages match the same system"
parent: epic-design-system
covers: [R1]
after: [1]
refined: true
hitl: false
risk: low
---

# The remaining key pages match the same system

## Description

The services, about, team, activity and contact pages, together with their individual service, activity and team detail pages, are restyled from the token layer and components story 1 establishes, so every page reads as one site at phone, tablet and desktop. It inherits that token layer and the header and footer styling rather than restyling them in parallel, and leaves the menu labels unchanged.

## Requirements

1. **Every existing page shares the homepage's system** (R1)
   **Given** the homepage rebuilt from the approved tokens
   **When** I open services, about, team, activity and contact
   **Then** each uses the same colours, type and button styles as the homepage
   **And** the header and footer match the homepage exactly

2. **Detail pages match their lists** (R1)
   **Given** an individual service, activity and team member page
   **When** I open each one
   **Then** it uses the same tokens and components as the list page that leads to it
   **And** no detail page still shows the previous styling

3. **Every page holds at every width** (R1)
   **Given** the built pages
   **When** I view each at 360px, 768px and 1280px
   **Then** body copy renders at the approved body size and stays readable at each width
   **And** no page overflows horizontally

4. **Navigation survives without JavaScript** (R1)
   **Given** any key page with JavaScript disabled
   **When** I open it on a narrow viewport
   **Then** the navigation links still render as a readable plain list

5. **Empty and missing content degrades cleanly** (R1)
   **Given** a page whose content is absent — no news published, no reports listed, a team member with no portrait
   **When** I open that page
   **Then** the empty state reads as a plain sentence in the page's own words
   **And** no broken-image icon or blank framed box is left behind

6. **The site still builds** (R1)
   **Given** the changed styles and markup
   **When** I run `bundle exec jekyll build`
   **Then** it completes without error

## Boundaries

- Must not change: existing public URLs.
- Must not change: the navigation labels.
- Must not change: the report downloads on the activity page.
- Must not change: the section order of these pages — only their styling changes.

## References

- parent — _bmad-output/initiative-modern-responsive-visual-refresh/tickets/epic-design-system/epic-design-system.md, Requirements R1
- design — _bmad-output/initiative-modern-responsive-visual-refresh/website-design-appa-md-redesign/DESIGN.md, Colors and Components
- design — _bmad-output/initiative-modern-responsive-visual-refresh/website-design-appa-md-redesign/EXPERIENCE.md#responsive-rules
- design — _bmad-output/initiative-modern-responsive-visual-refresh/website-design-appa-md-redesign/EXPERIENCE.md#navigation-states
- design — _bmad-output/initiative-modern-responsive-visual-refresh/website-design-appa-md-redesign/EXPERIENCE.md#states-and-edge-cases
- design — _bmad-output/initiative-modern-responsive-visual-refresh/website-design-appa-md-redesign/mockups/home-redesign.html, homepage reference
- design — _bmad-output/initiative-modern-responsive-visual-refresh/website-design-appa-md-redesign/website-design-appa-md-redesign.md, sitemap and page metadata

## Notes

- Decision: Only styling changes on these pages; their section order stays as it is today, and the mockup's navigation labels are illustrative (2026-12-02).
- Decision: Body copy uses the approved body size; smaller type for metadata, cards and the footer is intentional and is not a failure of the criteria (2026-12-02).
