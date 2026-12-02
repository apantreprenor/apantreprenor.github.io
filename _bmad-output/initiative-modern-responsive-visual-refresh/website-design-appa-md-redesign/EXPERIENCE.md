---
name: "APA website experience"
description: "Page choreography, responsive behavior, states and microcopy for the appa.md visual refresh."
status: final
created: 2026-12-02
updated: 2026-12-02
---

# EXPERIENCE.md — APA website

## Page choreography

Each page follows WHY → HOW → WHAT. Sections are listed in order; each ends with the CTA matched to that awareness stage.

| Page | Section sequence |
|---|---|
| Acasă `/` | WHY: eyebrow + headline + one-line offer + primary "Vezi programele" / secondary "Contactează-ne" → HOW: impact band (4 numerals), partner logo band, 3 program cards → WHAT: Noutăți cards with dates → footer: Rapoarte, Echipa, Contact. |
| Noutăți `/services/` | WHY: "Ce se întâmplă acum" intro → HOW: dated card grid, one card per post, theme badge (instruire / campanie / anunț) → WHAT: "Contactează-ne" for clarification. |
| Programe `/programe/` | WHY: who the programs are for → HOW: four theme blocks (instruire și formare, antreprenoriat social, femei în afaceri, sănătate și comunitate) with format, audience, cost label → WHAT: "Contactează-ne". |
| Despre noi `/about/` | WHY: mission line → HOW: results band and partner context → WHAT: link to Echipa and Rapoarte. |
| Echipa `/team/` | WHY: "Cine face treaba asta" → HOW: portrait cards with role → WHAT: mailto link per person. |
| Rapoarte `/activity/` | WHY: transparency statement → HOW: report list with year and direct PDF link → WHAT: contact for questions. |
| Contact `/contact/` | WHY: short invitation → HOW: phone, email and opening-hours table → WHAT: tel/mailto actions. |

The homepage illustration is gone; the hero is type-led with a real event photograph at `md+`. The YouTube embed keeps `video: true` in `index.md` but moves below the hero text and uses a responsive 16:9 wrapper. The partner band sits between the impact band and the program cards, so endorsement proof lands before the visitor is asked to act. Social links already render in the sub-footer from `_data/social.json`; keep them there, hardened to `target="_blank" rel="noopener noreferrer"`.

## Responsive rules

| Width | Hero | Nav | Cards | Impact band |
|---|---|---|---|---|
| `< 576` | Text only, photo hidden | Hamburger drawer | 1 column | 1 column |
| `576–767` | Text, photo below | Hamburger drawer | 1 column | 2 columns |
| `768–991` | Text 7 / photo 5 | Hamburger drawer | 2 columns | 2 columns |
| `992–1199` | Text 7 / photo 5 | Horizontal | 3 columns | 4 columns |
| `≥ 1200` | Text 7 / photo 5 | Horizontal | 3 columns | 4 columns |

Body text stays 16px throughout. Page margins are `{spacing.margin-mobile}` below `md`, `{spacing.gutter}` above. No horizontal overflow at any width (initiative R3). The partner band wraps freely — logos are text-sized wordmarks until real assets arrive, 5–6 across at `lg`, 3 at `md`, 2 below. The aurora is frozen under `prefers-reduced-motion: reduce` (blur removed, no colour drift).

## Navigation states

| State | Behavior |
|---|---|
| Rest (light) | `{colors.ink-soft}` text, 600 weight. |
| Rest (over hero) | `{components.nav-link-dark}` on the frosted header bar. |
| Active | Blue→amber gradient underline; text goes to `{colors.paper}`. |
| Hover / focus | Underline fades in over 150 ms; focus ring in `{colors.amber}`, never removed. |
| Drawer closed | Hamburger pill, `aria-expanded="false"`, off-canvas panel not focusable. |
| Drawer open | Frosted `{colors.night}` panel with `backdrop-filter: blur(12px)` slides in ≤200 ms, `aria-expanded="true"`, focus moves into first link. |
| Escape / backdrop | Closes drawer and returns focus to the hamburger. |
| No JavaScript | Links remain a plain inline list; hamburger hidden, nav visible. |

## Key interactions

| Surface | Rule |
|---|---|
| Primary CTA | One per viewport region; verb-first, 2–4 words; amber fill, ink text. |
| Secondary CTA | Outlined; never amber. |
| Report card | Entire card is a link to the PDF; year shown as metadata. |
| Noutăți card | Title is the link; badge is decorative, never the only category cue. |
| YouTube embed | 16:9 wrapper, lazy-loaded, `title` attribute set; click-to-load on slow connections. |
| Photo hover | No scale/parallax; a static crop only. |

## States and edge cases

| Surface | Cold / empty | Loading | Error / failure | Permission / offline |
|---|---|---|---|---|
| Noutăți grid | "Momentan nu există anunțuri publicate." | Skeleton cards only if data is fetched; static Jekyll build needs none | Link to contact if page fails | Static page remains readable offline once cached |
| Hero photo | Type-led layout stands alone when no photo is supplied | Photo uses `loading="lazy"` | Broken image hides itself via `onerror`, layout keeps full width | n/a |
| YouTube embed | Poster/thumbnail with a play label | Spinner while iframe loads | Fallback link "Vezi video pe YouTube" | Same fallback when offline |
| Nav drawer | Inline link list without JS | n/a | n/a | Links work without JS |
| Report list | "Rapoartele vor fi publicate aici." | n/a | PDF link opens in new tab with a label | Cached PDFs remain available |
| Contact actions | tel/mailto always visible | n/a | n/a | Works offline |

Missing-state copy is written in Romanian, plain register, no emoji.

## Microcopy

| Location | Copy |
|---|---|
| Hero eyebrow | ASOCIAȚIA PENTRU PROMOVAREA ANTREPRENORIATULUI |
| Hero subline | "De la idee la afacere: instruire, mentorat, consultanță." |
| Primary CTA | "Vezi programele" |
| Secondary CTA | "Contactează-ne" |
| Impact band intro | "Rezultate care vorbesc" |
| Empty news | "Momentan nu există anunțuri publicate." |
| Video fallback | "Vezi video pe YouTube" |

Headlines use sentence case. Buttons use infinitive verbs. No "Click aici", no exclamation marks in UI chrome.

## Accessibility

No formal WCAG level was requested. Applied by default: visible focus on every interactive element, 16px minimum body text, text labels that never rely on color alone, semantic `H1 → H2 → H3`, `aria-expanded` on the drawer, `title` on the iframe, and no horizontal overflow. Formal contrast certification and screen-reader testing are out until a standard is opted into. Touch targets are at least 44×44px.

## Analytics touchpoint

Visitor growth is initiative R4. This design defines where measurement would attach — primary CTA clicks, drawer opens, report downloads, video plays — but the metric, baseline, target and the actual analytics implementation belong to `epic-visitor-measurement` and `bmad-build`. `_includes/google-analytics.html` and `_data/seo.yml` stay untouched here.
