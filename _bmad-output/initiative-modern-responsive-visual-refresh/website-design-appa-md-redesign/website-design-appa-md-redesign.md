---
title: "Website design — APA / appa.md modern responsive refresh"
template: website-design
version: 1.0.0
status: final
created: 2026-12-02
updated: 2026-12-02
sources:
  - "../brief-modern-visual-refresh.md"
  - "../initiative-modern-responsive-visual-refresh.md"
  - "../../../index.md"
  - "../../../_data/menus.yml"
  - "../../../_config.yml"
  - "../../../assets/css/style.scss"
  - "../../../about.md"
  - "../../../contact.md"
  - "https://www.business.com/articles/website-design-tips/"
  - "../../../_data/features.json"
  - "../../../_data/social.json"
companions: [DESIGN.md, EXPERIENCE.md]
---

# Website design — APA / appa.md modern responsive refresh

## Table of Contents

- [Site goal and audience awareness](#site-goal-and-audience-awareness)
- [Narrative and Golden Circle](#narrative-and-golden-circle)
- [Sitemap and page choreography](#sitemap-and-page-choreography)
- [Copy voice and conversion](#copy-voice-and-conversion)
- [Findability and page metadata](#findability-and-page-metadata)
- [Visual system and responsive rules](#visual-system-and-responsive-rules)
- [Mockups and visual references](#mockups-and-visual-references)
- [Open questions](#open-questions)
- [Assumptions](#assumptions)

## Site goal and audience awareness

| Decision | Value |
|---|---|
| Stated goal | "Atrage mai mulți vizitatori" through better-structured, more accessible information in a distinctive business design (brief B1, B2). |
| Primary conversion action | The visitor contacts APA for training, consultancy or mentoring — "Contactează-ne". |
| Secondary action | Read a current announcement / open a program card. |
| Hard guardrails | Existing public URLs must not change (initiative constraint); site stays Jekyll + Netlify; no content rewriting, only structure and presentation. |

| Visitor segment | Awareness | Likely arrival | Needs first |
|---|---|---|---|
| Potențiali antreprenori, tineri din mediul rural | Unaware → Problem aware | Search, social share | "Ce câștig eu și pentru cine e?" in plain Romanian |
| Antreprenori și IMM existente | Solution aware | Referral, partner site | Concrete programs, format, proof it works |
| Parteneri instituționali și finanțatori | Most aware | Direct link, EU/CNAM context | Results, reports, financial transparency |
| Presă și public general | Unaware | Social, news search | Dated, scannable announcements |

The homepage must serve the first two segments; the reports page serves the third without asking them to pass through a sales narrative.

## Narrative and Golden Circle

| Arc | Draft |
|---|---|
| WHY | Antreprenoriatul crește comunitățile; APA există ca să transforme ideile în afaceri reziliente, inclusiv în zone rurale și pentru femei. |
| HOW | Instruire, consultanță, mentorat și coaching, împreună cu parteneri precum CNAM, APL, ADR Sud și Rețeaua Națională a Incubatoarelor de Afaceri. |
| WHAT | Programele, noutățile, echipa, rapoartele și datele de contact. |

Above-the-fold value proposition — three headline options to react to:

1. "Împreună realizăm cu succes ideile tale" — the existing line, safest continuity.
2. `[RECOMMENDED]` "De la idee la afacere: instruire, mentorat, consultanță." — names the offer immediately.
3. "Antreprenoriat care crește comunitățile." — most institutional, best for partner audiences.

Trust proof band (numbers already in [about.md](../../../about.md), GEA programme 2017–2018): **2 175** antreprenori instruiți · **79** de cursuri · **160** de ore de mentorat · **60%** femei.

Partner band (endorsement proof): a grayscale logo row of APL, Rețeaua Națională a Incubatoarelor de Afaceri, ADR Sud, CNAM and the EU delegation, placed directly under the impact band. This replaces the testimonials block a generic small-business site would use; APA has no reviews, but it does have named institutional partners, which is the credible equivalent.

Deliberately rejected from generic small-business advice: scarcity and countdown CTAs, auto-playing video, AI website-builder migration, breadcrumb navigation for a six-page site, and popup opt-ins. Each one costs trust with the partner audience or contradicts the initiative's Jekyll-on-Netlify boundary.

| Objection | Where it is answered |
|---|---|
| "E gratuit / pentru cine?" | Program card: audience, format, cost label |
| "Cum mă înscriu?" | Primary CTA on hero and every program card |
| "Sunt credibili?" | Impact band + transparency page link |
| "Ce se întâmplă acum?" | Noutăți page with visible dates |

Primary CTA: **Vezi programele**. Secondary: **Contactează-ne**. Conversion rhythm and form states live in [EXPERIENCE.md](EXPERIENCE.md).

## Sitemap and page choreography

| Page | Purpose | Entry point | CTA | URL status |
|---|---|---|---|---|
| Acasă — `/` | Orient and route every awareness stage | Nav, search | Vezi programele | unchanged |
| Noutăți — `/services/` | Announcements, press releases, campaign posts | Nav, homepage cards | Citește noutatea | label/title only; URL unchanged |
| Programe — `/programe/` | Curated program themes, replaces "servicii" ambiguity | Nav, hero CTA | Contactează-ne | new page; new URL allowed |
| Despre noi — `/about/` | Mission, credibility, partner context | Nav | Vezi rapoartele | unchanged |
| Echipa — `/team/` | The three people behind the work | Despre noi section + footer | Scrie-ne | unchanged; nav slot freed for Programe |
| Rapoarte și transparență — `/activity/` | Activity and financial reports | Footer, Despre noi | Descarcă raportul | label/title only; URL unchanged |
| Contact — `/contact/` | Address, hours, phone, email | Nav, footer | Trimite e-mail | label only; URL unchanged |

Only `_data/menus.yml` labels and the two page titles in `services.md` / `activity.md` change. No public URL is removed or renamed. Full section-by-section choreography for each page is recorded in [EXPERIENCE.md](EXPERIENCE.md#page-choreography).

## Copy voice and conversion

| Block | Content Purpose |
|---|---|
| Hero | `[Convert]` Unaware/Problem-aware visitor → understands the offer in one sentence and picks a path |
| Impact band | `[Convince]` Solution-aware visitor → sees proof before being asked to act |
| Program cards | `[Guide]` Problem-aware visitor → matches their situation to a concrete program |
| Noutăți cards | `[Reassure]` Returning visitor → sees what is current and dated |
| Contact box | `[Act]` Most-aware visitor → reaches a human without friction |

Tone of voice: calm, plain Romanian, respectful, verb-first. Keep the association's existing editorial text; do not add marketing hyperbole. UI chrome stays emoji-free while editorial content emoji are preserved.

Contact stays low-friction: `tel:` and `mailto:` links plus the existing opening-hours table in [contact.md](../../../contact.md); no new contact form is introduced in this refresh. Empty, loading, error and confirmation states for nav and embeds are specified in [EXPERIENCE.md](EXPERIENCE.md#states-and-edge-cases).

## Findability and page metadata

| Page | H1 | H2 skeleton | Title | Meta description |
|---|---|---|---|---|
| `/` | Asociația Pentru Promovarea Antreprenoriatului | De ce APA · Ce facem · Rezultate · Noutăți | Asociația Pentru Promovarea Antreprenoriatului — appa.md | Instruire, consultanță și mentorat pentru antreprenori din Republica Moldova. Vezi programele și noutățile APA. |
| `/services/` | Noutăți și anunțuri | Anunțuri · Comunicate · Campanii | Noutăți și anunțuri — APA | Anunțuri, comunicate și campanii ale Asociației pentru Promovarea Antreprenoriatului. |
| `/programe/` | Programele noastre | Instruire și formare · Antreprenoriat social · Femei în afaceri · Sănătate și comunitate | Programe — APA | Programe de instruire, mentorat și consultanță pentru antreprenori și comunități. |
| `/about/` | Despre noi | Misiune · Rezultate · Parteneri | Despre noi — APA | Misiunea, rezultatele și partenerii Asociației pentru Promovarea Antreprenoriatului. |
| `/team/` | Echipa | [existing structure] | Echipa — APA | Echipa Asociației pentru Promovarea Antreprenoriatului. |
| `/activity/` | Rapoarte și transparență | Rapoarte de activitate · Situații financiare | Rapoarte și transparență — APA | Rapoarte de activitate și situații financiare ale Asociației pentru Promovarea Antreprenoriatului. |
| `/contact/` | Date de contact | Adresă · Orar · Contact | Contact — APA | Datele de contact și orarul Asociației pentru Promovarea Antreprenoriatului din Chișinău. |

Clean slugs, `H1 → H2` hierarchy and copy are in scope here. Technical SEO, structured-data changes, Core Web Vitals budgets and `sitemap.xml` implementation go to Winston (`bmad-agent-architect`) or `bmad-build`. Note: `sitemap.xml` is hand-maintained and covers `site.pages` only — the new Programe page and any title change must be added there manually.

## Visual system and responsive rules

Full tokens live in [DESIGN.md](DESIGN.md); behavior and states in [EXPERIENCE.md](EXPERIENCE.md). Locked decisions:

| Decision | Value |
|---|---|
| Posture | **Modern glow** — chosen by the user on 2026-12-02 from the three treatments in [directions-compare.html](mockups/directions-compare.html). Dark aurora hero, frosted glass, 24px radii, blue→amber gradient CTA, Space Grotesk + Inter. The existing logo and `{colors.ink}` navy stay as the brand anchor. |
| Hero image | Remove the clipart businesswoman (already removed from `index.md`); use a real event photograph at desktop, type-led layout at mobile. |
| Breakpoints | `sm 576`, `md 768`, `lg 992`, `xl 1200`. |
| Hero stacking | Text first always; photo appears right at `md+`, moves below or hides at smaller widths. |
| Navigation | Horizontal at `lg+`; hamburger drawer below `lg`, with full keyboard and no-JS fallback. |
| Cards | 3-up `lg`, 2-up `md`, 1-up below; impact band 4-up `lg`, 2-up `sm`, 1-up below. |
| Motion | 150–200 ms ease only, no parallax, honour `prefers-reduced-motion`. |
| Partner band | Grayscale logo row under the impact band; color on hover only. |
| Performance budgets | LCP ≤ 2.5 s, CLS < 0.1, INP < 200 ms, total page load ≤ 3 s; hero photo `loading="lazy"`, images compressed, embeds click-to-load. Implementation and measurement route to Winston (`bmad-agent-architect`) / `bmad-build`. |
| Accessibility target | No formal WCAG level was requested — apply readable type, visible focus and no horizontal overflow (initiative R3). |

**Known content bug:** [_data/features.json](../../../_data/features.json) has an empty `title` and `description`, so the homepage grey features strip currently renders a title-less image block. Either populate it or drop the strip — it is exactly the "clutter that serves no purpose" this refresh removes.

## Mockups and visual references

- [Responsive homepage prototype](mockups/home-redesign.html) — desktop and mobile hero, new nav labels, impact band, program/news card treatments. Open it in a browser and resize to see the stacking.
- Source imagery already in the repo: [Căușeni event photos](../../../images/fii-smart-causeni-2026-09-18/01-panel.jpg) and [team portraits](../../../images/team/). Usage rights and the final hero crop still need confirming.
- `images/illustrations/orig.png` is retained in the repository but no longer referenced by the homepage.

## Open questions

| Question | Revisit condition |
|---|---|
| Which visitor metric, baseline, target and review date prove growth? | Initiative R4; owner is the visitor-measurement work, not this design run. |
| Confirm primary CTA "Vezi programele" and the secondary "Contactează-ne" | Before `bmad-build` writes nav and hero markup. |
| Confirm the three audience segments and their awareness stages | Before final copy is locked. |
| Is any formal accessibility standard (e.g. WCAG 2.1 AA) in scope? | Before accessibility acceptance criteria are written. |
| Verify the historical GEA figures before publishing them as current proof | Before release. |

## Assumptions

- **Primary conversion action** (Site goal and audience awareness): the visitor contacts APA for training, consultancy or mentoring. No conversion research was supplied; the action follows the initiative's stated goal of attracting more visitors.
- **Headline and CTA copy** (Narrative and Golden Circle): option 2, "De la idee la afacere: instruire, mentorat, consultanță." with "Vezi programele" / "Contactează-ne", was kept when the user finished the run without picking among the three options.
- **Proof numbers** (Narrative and Golden Circle): 2 175 / 79 / 160 / 60% are 2017–2018 GEA programme figures from `about.md`, presented as historical proof, not current totals.
- **Partner band** (Narrative and Golden Circle, Visual system): no partner logo assets exist in the repository; the band ships as text wordmarks until real logos are sourced.
- **New page** (Sitemap and page choreography): `/programe/` is new. It adds a URL without changing any existing one, which the initiative permits.
- **Echipa placement** (Sitemap and page choreography): the team page keeps `/team/` but loses its main-nav slot to Programe, reachable from Despre noi and the footer.
- **Contact form** (Copy voice and conversion): no new form; contact stays `tel:` / `mailto:` plus the existing hours table.
- **Photo rights** (Mockups and visual references): usage rights for the Căușeni event photos and the final hero crop are unconfirmed.
- **Accessibility** (Visual system and responsive rules, EXPERIENCE.md): no formal WCAG level was requested, so readable type, visible focus and no horizontal overflow are applied without certification.
- **Reference sites** (Narrative and Golden Circle): none were supplied; the direction was chosen from the three treatments offered.
- **Color accents** (DESIGN.md): the amber accent and absence of a rebrand are settled by the Modern glow choice of 2026-12-02.
