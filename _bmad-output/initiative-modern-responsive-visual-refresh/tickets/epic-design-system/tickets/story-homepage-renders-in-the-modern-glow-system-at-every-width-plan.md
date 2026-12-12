---
title: 'Homepage renders in the Modern glow system at every width'
type: feature
ticket: '1'
created: '2026-12-02'
status: built
baseline_revision: 'c07f378cc61908184f857c04dbea196f3e34746a'
route: full
route_source: auto
risk: medium
review: quick
review_source: pinned
lenses_ran: [quick]
review_loop_iteration: 0
context:
  - _bmad-output/initiative-modern-responsive-visual-refresh/website-design-appa-md-redesign/DESIGN.md
  - _bmad-output/initiative-modern-responsive-visual-refresh/website-design-appa-md-redesign/EXPERIENCE.md
  - _bmad-output/initiative-modern-responsive-visual-refresh/website-design-appa-md-redesign/mockups/home-redesign.html
  - about.md
---

<frozen-after-approval reason="human-owned intent — do not modify unless human renegotiates">

## Intent

**Problem:** The homepage still ships the old light Bootstrap layout — white header, Playfair heading, phone/email call box, service list and a title-less features strip — while the approved Modern glow reference was never implemented. No shared token layer exists, so the next story would rebuild rather than inherit.

**Approach:** Define the design tokens once, then rebuild the homepage to the approved mockup (dark aurora hero with one gradient CTA, frosted sticky header, impact band, partner band, program and news cards, video, about band) and restyle the shared header and footer every other page inherits.

## Boundaries & Constraints

**Always:** existing public URLs and `_data/menus.yml` labels unchanged; the homepage video stays below the hero and still plays; body copy 16px at every width; no horizontal overflow at 360/768/1280; exactly one gradient primary CTA in the hero; navigation readable with JavaScript disabled and no dead control; `bundle exec jekyll build` stays green; every colour, type size and radius comes from DESIGN.md.

**Never:** create or link `/programe/` or any new URL (later tickets own new pages); rename navigation labels; rewrite existing announcement or service copy; touch `_includes/google-analytics.html`, `_data/seo.yml`, `sitemap.xml`, `_site/`, `vendor/`; change non-home layouts; add front-matter fields to `_services`.

## I/O & Edge-Case Matrix

| Scenario | Input / State | Expected Output / Behavior | Error Handling |
|----------|--------------|---------------------------|----------------|
| No JavaScript, narrow viewport | homepage, 360px | nav links render as a plain list; no visible hamburger | CSS-only fallback in `<noscript>` |
| Hero photograph missing | image request fails | type-led hero fills the band; no broken icon or empty frame | `onerror` hides the media wrapper |
| Empty collection | no `_services` docs | news band shows the empty-state line from EXPERIENCE.md | static Romanian text, no skeleton |
| Narrow viewport | 360px, any section | no horizontal scrollbar; aurora clipped inside the hero | aurora parent keeps `overflow: hidden` |

**Decisions:**

- Program band: ship the mockup's three theme cards from `_data/home.yml` with the mockup's copy, each linking to `/contact/`; the hero CTA "Vezi programele" anchors to the in-page band (`#programe`). (2026-12-03, user approved the pick.)
- About band: include it, with one factual paragraph in `index.md` built from `about.md` (2014, nationwide, APL / Rețeaua Incubatoarelor / ADR Sud) plus the two outline buttons — Echipa (`/team/`) and Rapoarte (`/activity/`). (2026-12-03, user approved the pick.)
- Page H1: the value proposition is the H1 ("De la idee la afacere: instruire, mentorat, consultanță.") and the association name is the eyebrow, as the mockup shows. (2026-12-03, user approved the pick.)

</frozen-after-approval>

## Code Map

- `_layouts/home.html` — full rebuild; today: `.intro` grid, `call.html`, fixed-size iframe, services strip, `site.data.features` strip (empty title) to delete.
- `index.md` — front matter feeds `<title>`, OG, JSON-LD; body currently `# title` + description.
- `_layouts/default.html` — loads Playfair Display only; `<html lang="en">`; renders `main-menu-mobile`, `header`, content, `footer`, `sub-footer`, `scripts.js`.
- `_includes/header.html` (`site.logo.desktop` + `.logo-mobile`), `main-menu.html`, `main-menu-mobile.html`, `hamburger.html`, `footer.html`, `sub-footer.html`, `social.html` — shared chrome.
- `_sass/components/{header,logo,main-menu,main-menu-mobile,hamburger,buttons,footer,sub-footer,type}.scss`; `_sass/pages/_page-home.scss` is empty today. Legacy partials still compiled for the other pages: `_intro.scss`, `_intro-image.scss`, `_strip.scss`, `_feature.scss`, `_call.scss`, `_title.scss`, `_content.scss` — do not delete them (story 2 owns them; `_layouts/services.html`, `teams.html`, `activities.html`, `contact.html` and `page.html` use them).
- `_sass/_bootstrap-variables.scss` — grid breakpoints (`xl: 1300px`), container max widths (`xl: 1140px`), spacer scale 1–10 in 10px steps (so `pt-6` = 60px). The mockup's 1200px container / 24px gutter need a deliberate choice here, and `xl` is 1300px, not the 1200px DESIGN.md names.
- `assets/css/style.scss` — Sass palette (`$primary #5a98b8`, `$footer-background-color: $primary`) then imports components and pages; height of `<body>` text is set here and in `_type.scss`.
- `_data/menus.yml`, `_data/contact.yml`, `_data/social.json`, `_data/seo.yml` (copyright empty) — read-only sources for footer/nav.
- `assets/js/scripts.js` — bare `#toggle-main-menu-mobile` toggle (adds `.open` to `#main-menu-mobile`, `.is-active` to the button, `lock-scroll` on body), no keyboard or focus handling.
- `_sass/libraries/hamburgers/` — imported by `style.scss`; only `_includes/hamburger.html` (`.hamburger--slider`, inner spans) uses it. Dropping the import requires replacing that markup too.
- `images/logo/appa_fullname_right.png` (3359×865 source, dark text on transparency, rendered at 480×128 from `site.logo`), `appa_logo.png` (691×690 source, rendered 64×64), hero `images/fii-smart-causeni-2026-09-18/02-vorbitor.jpg`, about-band candidate `images/fii-smart-causeni-2026-09-18/01-panel.jpg` — all present on disk.
- Facts both bands must reuse instead of inventing: `about.md` states 79 courses, 2 175 trainees, ~60% women, 160 mentoring hours, founded 19 Dec 2014, nationwide, partners APL / Rețeaua Națională a Incubatoarelor de Afaceri / ADR Sud; CNAM and the EU appear in service posts.
- Homepage video URL is hardcoded in `_layouts/home.html` (`sZ0ksg2nJA4`); `index.md` carries only `video: true`, so the rebuilt layout must keep the URL.

## Tasks & Acceptance

**Execution:**
- [x] `_sass/_tokens.scss` (new) + `assets/css/style.scss` + `_sass/_bootstrap-variables.scss` — DESIGN.md tokens as `:root` custom properties (colours, gradients, radii, type sizes, spacing), imported before components; keep the Sass palette as literal hex values matching the tokens (never `var()`, because `lighten()`/`darken()`/`$link-hover-color` need Sass colours) and set the container to 1200px at `xl`; stop importing `libraries/hamburgers`.
- [x] `_sass/components/_header.scss`, `_logo.scss`, `_main-menu.scss`, `_main-menu-mobile.scss`, `_hamburger.scss` — frosted sticky night bar, white-chip logo, gradient active underline, frosted drawer, glass pill; horizontal nav from 992px.
- [x] `_sass/components/_buttons.scss` — `.button` becomes the gradient pill; add `.button-glass` and `.button-outline`.
- [x] `_sass/components/_footer.scss`, `_sub-footer.scss`, `_type.scss` — night footer, display/body families, 16px/1.6 body.
- [x] `_sass/pages/_page-home.scss` — hero 7/5 grid with text first, impact, partners, cards, about, 16:9 video; breakpoints 576/768/992/1200.
- [x] `_includes/header.html`, `hamburger.html`, `main-menu-mobile.html` — brand markup, `aria-controls`/`aria-expanded`, drawer panel.
- [x] `_includes/footer.html`, `social.html` — contact links and `rel="noopener noreferrer"`.
- [x] `_layouts/default.html` — `lang="ro"`, Space Grotesk + Inter instead of Playfair, `<noscript>` navigation fallback.
- [x] `_layouts/home.html`, `index.md`, `_data/home.yml` — hero from front matter; impact, partners, program cards from data; news from the 3 newest `site.services`; video; about via `{{ content }}`.
- [x] `assets/js/scripts.js` — open/close with Escape and outside click, focus moves in and returns, no-ops when the toggle is absent.
- [x] `stackbit.yaml` — remove the now-unused `show_call_box` field.

**Acceptance Criteria:**
- Given the built homepage at 1280, when opened, then the aurora hero, frosted header, hero CTA, impact band and partner band match `mockups/home-redesign.html`.
- Given the built homepage, when viewed at 360/768/1280, then body copy is 16px, nothing overflows horizontally, and the hero photo sits below the text or is hidden.
- Given the hero at any width, then exactly one gradient CTA is present and the secondary action is visually distinct.
- Given JavaScript disabled at 360, then navigation renders as a plain link list and no visible control is inert.
- Given the hero photograph fails to load, then the type-led hero fills the band with no broken-image box.
- Given `bundle exec jekyll build`, then it exits 0 and `_site/index.html` is the reviewed homepage.

## Implementation Notes

- News band data: `{% assign news = site.services | sort: "date" | reverse %}` then the first three, each card showing `date | date: "%-d %B %Y"` and the link title; rendered 3 newest are *Fii SMART* (18 Sep 2026), *Baner animat* (28 Aug 2026), *Apa selectează…* (28 Apr 2026), so the mockup's third card differs — expected, data wins.
- Hero, impact, partner, program and about copy lives in a new `_data/home.yml`; `index.md` keeps `title`/`description`/`type`/`video` and its body becomes the about paragraph. The eyebrow carries the association name and the H1 carries the value proposition, per the decisions above; anchor ids `#programe`, `#noutati`, `#despre` are what the hero CTA and any in-page links target.
- `_includes/main-menu-mobile.html` is included in `_layouts/default.html` before `#wrapper`, outside `.header`; keep it there and keep the `#main-menu-mobile` / `#toggle-main-menu-mobile` ids so `scripts.js` keeps binding.
- The no-JavaScript fallback is a `<noscript><style>` block in `_layouts/default.html`: force `.main-menu { display: block }` and hide the hamburger below 992px, since `_main-menu.scss` currently hides it and `_main-menu-mobile.scss` parks the drawer off-screen.
- Video: keep the 16:9 wrapper and `loading="lazy"`, below the hero and below the news band; the existing iframe width/height attributes go away (the verification grep checks for them).
- Footer: keep `_data/menus.footer` links and the `social.html` include in the sub-footer, and add the mailto/tel links from `_data/contact.yml`; `seo.copyright_text` is empty, so guard the copyright block as it already is.
- `_data/features.json` becomes unused by the homepage; leave the file and its stackbit model in place (no other template reads it, and deleting it is outside this story).

## Plan Change Log

- 2026-12-02 — Investigation pass before approval: corrected the token task so the Sass palette stays literal (var() there breaks `lighten`/`darken`), added `_bootstrap-variables.scss` (1200 vs 1300 breakpoint, 1140 container), recorded actual logo source sizes, the hardcoded video URL, the news sort expression, the noscript mechanism and legacy partials that must survive.

## Review Triage Log

Quick lens ran as a same-session inspection: this session has no subagent capability, so the reviewer ran against the staged diff with the plan, AGENTS.md and the context files at hand. Six findings were verified against the built site; four were real and patched, one was refuted, one was deferred.

| # | Finding | Verdict | Route | Evidence |
|---|---------|---------|-------|----------|
| 1 | Hero lead rendered at 17px while the intent requires body copy at the approved size on every width | medium | patch | Computed style at 1280 read `17px`; changed to `var(--fs-body)` and re-measured `16px`. |
| 2 | Navigation links rendered at 15px, below DESIGN.md `nav-link` which is the 16px body size | low | patch | DESIGN.md sets `nav-link` to `{typography.body.fontSize}`; now `var(--fs-body)`, measured 16px. |
| 3 | Global `h1` at md used 44px, a size in neither DESIGN.md nor the token layer | low | patch | `_type.scss` now uses `var(--fs-display)`; the hero keeps its mockup 44/46 ramp. |
| 4 | A drawer left open at 768px survives a resize to desktop: the panel stays visible over the page and `lock-scroll` keeps the body unscrollable with the toggle hidden | medium | patch | Reproduced by opening the drawer at 768 then emulating 1280; added `display: none` at lg plus a `matchMedia` close, re-tested: panel hidden, `aria-expanded=false`, body scrolls. |
| 5 | `.card p` at 15px and metadata at 12px sit below body size | false | — | The story's Notes record smaller type for cards and metadata as intentional; AC covers body copy, and the hero lead is now 16px. |
| 6 | `/contact/` overflows horizontally at 1280 because `#mapsource` is a fixed 480px iframe | defer | defer | Measured `scrollWidth 1332` at 1280 on `/contact/`, caused by the map iframe, present before this change; story 2 owns that page. |

## Design Notes

- Two token mechanisms: CSS custom properties for the new component rules, Sass variables for legacy partials that compile Sass colour maths. New rules read `var(--…)` so story 2 reuses them untouched.
- `.button` keeps its name (used by `_includes/call.html` on Contact) and becomes the gradient pill; variants are modifiers, so no second button system appears.
- The full-name logo is dark text on transparency, so the header puts it on a white chip exactly as the mockup treats the square logo.
- News cards show date and title only: `_services` has no category field and adding one means editing nine content files, which this story excludes.
- Hero photo keeps `loading="lazy"` per EXPERIENCE.md; no image re-encoding in this story.
- Sass variables stay literal colours even where a token has the same value: `lighten()`/`darken()` and `$link-hover-color` are evaluated at compile time, and a `var()` there fails the build. New rules read `var(--…)`; that is how story 2 inherits them.
- Container: raise the `xl` entry in `$container-max-widths` to 1200px and use 24px gutters at `lg+`, matching the mockup; where DESIGN.md's 1200px breakpoint matters, write an explicit `@media (min-width: 1200px)` rather than `media-breakpoint-up(xl)`, which is 1300px in this codebase.
- EXPERIENCE.md asks for click-to-load on slow connections and a YouTube fallback link; this story ships a plain lazy iframe plus the fallback link, because the story's boundaries only require the video to stay below the hero and play. Recorded as a deliberate deviation, not an oversight.
- Header and footer are shared chrome: restyling them visibly changes every page, which is intended by the epic (story 2 restyles page bodies). Contact's call box keeps working through the restyled `.button`.

## Verification

**Commands:**
- `bundle exec jekyll build` — expected: exit 0.
- `grep -c -- "--night" _site/assets/css/style.css` — expected: at least `1` (token layer compiled).
- `grep -c "Rezultate care vorbesc" _site/index.html` — expected: `1`.
- `grep -n 'iframe width="414"' _site/index.html` — expected: no match.
- `bundle exec jekyll serve --port 4000` then headless Chrome screenshots at 360/768/1280 — expected: reviewed layout, no clipped content.

**Manual checks:** hero CTA count, nav with JavaScript disabled, hero photo failure, 16px body copy.
