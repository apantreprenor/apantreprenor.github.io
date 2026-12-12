- source_plan: `_bmad-output/initiative-modern-responsive-visual-refresh/tickets/epic-design-system/tickets/story-homepage-renders-in-the-modern-glow-system-at-every-width-plan.md`
  summary: The Contact page overflows horizontally at desktop widths because its OpenStreetMap frame is a fixed 480px wide.
  evidence: Measured `scrollWidth 1332` at a 1280 viewport on `/contact/`; the overflow comes from `IFRAME#mapsource` (w=480) inside the `col-lg-4` column, and it predates the homepage change. Story 2, which restyles the remaining key pages, should make the map fluid.
