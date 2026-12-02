---
id: 2
type: epic
title: Modern business design system
parent: initiative-modern-responsive-visual-refresh
covers: ["R1"]
sources: ["../../initiative-modern-responsive-visual-refresh.md"]
companions: [
  "../../website-design-appa-md-redesign/website-design-appa-md-redesign.md",
  "../../website-design-appa-md-redesign/DESIGN.md",
  "../../website-design-appa-md-redesign/EXPERIENCE.md"
]
after: []
refined: true
risk: medium
---

# Modern business design system

## Description

One approved visual reference governs the site's identity across components and pages; it supplies the visual contract later page work builds on.

## Outcome

Visitors see a consistent modern business identity on every key page.

## Requirements

- R1 (parent R1): A defined modern business visual system gives the site a distinctive identity, shown by an approved design reference applied consistently on every key page.

## Boundaries

- Out: page layout implementation and content hierarchy outside the homepage — nav label changes across the site, section order on other pages, and the new Programe page; those belong to page work deferred from this initiative.
- In: the homepage is built to the approved reference exactly as the mockup shows it, including the impact band, the partner band and the fate of the features strip (2026-12-02, user-approved decision, recorded in Notes).
- Must not change: existing public URLs.

## Done when

- An approved visual reference exists and the key pages render consistently with it at phone, tablet and desktop widths.

## References

- parent — _bmad-output/initiative-modern-responsive-visual-refresh/initiative-modern-responsive-visual-refresh.md, sections Requirements R1, Constraints
- brief — _bmad-output/initiative-modern-responsive-visual-refresh/brief-modern-visual-refresh.md, sections 2026-12-02 B1, B2
- website design blueprint — _bmad-output/initiative-modern-responsive-visual-refresh/website-design-appa-md-redesign/website-design-appa-md-redesign.md
- visual tokens — _bmad-output/initiative-modern-responsive-visual-refresh/website-design-appa-md-redesign/DESIGN.md
- page choreography and states — _bmad-output/initiative-modern-responsive-visual-refresh/website-design-appa-md-redesign/EXPERIENCE.md

## Notes

- Decision: No epic PRD is needed — parent R1 plus the adopted design companions already settle how it works, its rules and what proves it, so refinement derives straight from them (2026-12-02).
- Decision: The open "wow business design" question is settled by the adopted website-design run — the Modern glow direction, its tokens and its states (2026-12-02).
- Decision: The design reference itself is finished; what remains in this epic is applying it consistently across the key pages (2026-12-02).
- Decision: No epic-scoped UX pass — the user chose to go straight to slicing with DESIGN.md, EXPERIENCE.md and the mockups as the UX artifacts (2026-12-02).
- Decision: The homepage story comes first and the remaining-pages story follows it; both restyle the same `_sass/` files, so the first owns the token layer and the second waits on it (2026-12-02).
- Decision: Two-story split approved by the user — homepage first, remaining key pages second (2026-12-02).
- Decision: The homepage builds to the reference exactly as the mockup shows it. "Page layout implementation" in Boundaries is read as the deferred page-hierarchy work — nav label changes across the site, section order on other pages, and the new Programe page; navigation styling stays in (2026-12-02, user approved the pick).
- Decision: `/programe/` is not a key page for this epic — it is new-page work deferred with information-structure, so R1 covers the six existing pages (2026-12-02, user approved the pick).
- Decision: Collection detail pages — an individual service, activity and team member — count as key pages and are restyled in story 2 (2026-12-02, user approved the pick).
- Decision: Menu labels stay unchanged in this epic; navigation is restyled, never renamed (2026-12-02).
