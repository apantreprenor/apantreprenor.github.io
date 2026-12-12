---
type: initiative
title: A modern, responsive visual refresh of the site
parent: none
sources: ["_bmad-output/initiative-modern-responsive-visual-refresh/brief-modern-visual-refresh.md"]
companions: [
  "website-design-appa-md-redesign/website-design-appa-md-redesign.md",
  "website-design-appa-md-redesign/DESIGN.md",
  "website-design-appa-md-redesign/EXPERIENCE.md"
]
after: []
risk: medium
---

# A modern, responsive visual refresh of the site

## Description

A visual and structural refresh of the existing site so it presents the association's services, team and activities clearly and looks modern from phone to desktop. It comes from the user's 2026-12-02 request to attract more visitors by restructuring information and making it accessible in a distinctive business design (B1, B2).

## Outcome

Visitors find what they came for and see a credible modern identity on every screen, with more visitors as the intended effect (B1, B2).

## Requirements

- R1 (B1, B2): A defined modern business visual system gives the site a distinctive identity, shown by an approved design reference applied consistently on every key page.
- R2 (B2): Services, team, activities and contact information are restructured so a first-time visitor finds each in a guided walkthrough without asking.
- R3 (B1): Every key page is usable from mobile through desktop, shown by readable text, reachable navigation and no horizontal overflow at each width.
- R4 (B2): Visitor growth is observable, shown by an agreed metric with a recorded baseline and target.

## Constraints

- C1 (B1): The refresh covers every screen size from mobile phone to desktop; a desktop-only treatment does not satisfy it.
- C2 (B2): Information becomes more accessible while being restructured; hiding content behind interactions is out.

## Done when

- An approved design reference exists and the key pages render consistently with it at phone, tablet and desktop widths.
- A first-time visitor finds services, team, activities and contact without guidance in a walkthrough.
- All key pages show readable text, reachable navigation and no horizontal overflow at each width.
- An agreed visitor metric is recorded with a baseline and target and reviewed at initiative closure after release.
- The built site passes `bundle exec jekyll build` and the refreshed pages are reviewed on a deployed preview.

## Boundaries

- Out: CMS or framework migration, backend work, and changes to how content is authored.
- Out: rewriting the association's content; this initiative covers structure and presentation.
- Must not change: existing public URLs.
- Touch point: `_includes/google-analytics.html`, `_data/seo.yml` — analytics configured by epic-visitor-measurement; page inclusion stays with epic-information-structure.
- Touch point: `stackbit.yaml` — CMS field mirror consumed by epic-information-structure; no epic changes the CMS.

## References

- brief — _bmad-output/initiative-modern-responsive-visual-refresh/brief-modern-visual-refresh.md, sections 2026-12-02 B1, B2
- website design blueprint — _bmad-output/initiative-modern-responsive-visual-refresh/website-design-appa-md-redesign/website-design-appa-md-redesign.md
- visual tokens — _bmad-output/initiative-modern-responsive-visual-refresh/website-design-appa-md-redesign/DESIGN.md
- page choreography and states — _bmad-output/initiative-modern-responsive-visual-refresh/website-design-appa-md-redesign/EXPERIENCE.md

## Notes

- Assumption: The site stays Jekyll on Netlify; no framework migration (2026-12-02, the user asked for a visual refresh, not a stack change).
- Assumption: No CMS or framework migration is in scope because none was requested; the user may overrule (2026-12-02).
- Open question: What proves more visitors — which metric, baseline, target and review date? The initiative's visitor check and the measurement work wait on it.
- Decision: Initiative created and set active at the user's request (2026-12-02).
- Decision: The design system epic is first in build order because it owns the visual contract the other epics wait on (2026-12-02).
- Decision: Visitor measurement follows the design system but precedes page-changing epics so the baseline is captured first (2026-12-02).
- Decision: The website-design run is adopted as a companion; it settles the open "wow business design" question and is the approved visual reference epic2 was gated on (2026-12-02).
- Decision: Three language variants moved out of this initiative to a future translation epic and deferred, not cancelled (2026-12-02, user instruction).
- Parked: R4's metric, baseline, target and review date were not supplied (2026-12-02); the measurement epic holds the baseline setup and the post-release review waits on the decision.
- Parked: Three language variants — Romanian, English and Russian — wait in their own epic. R5 and C3 are written with their ids reserved and no epic covers them; the who-pages, switcher and addressing questions travel with them (2026-12-02).
