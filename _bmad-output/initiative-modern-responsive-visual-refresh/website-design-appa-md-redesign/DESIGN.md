---
name: "APA — modern glow"
description: "Dark aurora hero, frosted-glass surfaces, large radii and a blue-to-amber gradient accent for the appa.md website."
status: final
created: 2026-12-02
updated: 2026-12-02
colors:
  night: '#0A1724'
  night-soft: '#12233A'
  paper: '#FFFFFF'
  paper-tint: '#F4F9FC'
  ink: '#104865'
  ink-soft: '#2F2F41'
  sky: '#5B9FE3'
  sky-glow: '#8FD3FF'
  amber: '#E8A33D'
  amber-soft: '#FFD37A'
  teal: '#2DC4B6'
  muted: '#5C5A5A'
  muted-dark: '#B9CBD8'
  line: '#D8E4EC'
  glass: 'rgba(255,255,255,0.12)'
  glass-border: 'rgba(255,255,255,0.25)'
  gradient-cta: 'linear-gradient(90deg, #5B9FE3, #E8A33D)'
  aurora: 'radial-gradient(45% 55% at 20% 20%, rgba(91,159,227,0.55), transparent 70%), radial-gradient(40% 50% at 85% 15%, rgba(232,163,61,0.42), transparent 70%), radial-gradient(50% 60% at 60% 90%, rgba(45,196,182,0.30), transparent 70%)'
typography:
  display:
    fontFamily: '"Space Grotesk", Helvetica, sans-serif'
    fontSize: '46px'
    fontWeight: 700
    letterSpacing: '-0.02em'
    lineHeight: '1.08'
  display-mobile:
    fontFamily: '"Space Grotesk", Helvetica, sans-serif'
    fontSize: '34px'
    fontWeight: 700
    letterSpacing: '-0.02em'
    lineHeight: '1.1'
  heading:
    fontFamily: '"Space Grotesk", Helvetica, sans-serif'
    fontSize: '30px'
    fontWeight: 700
    letterSpacing: '-0.01em'
    lineHeight: '1.2'
  subheading:
    fontFamily: '"Space Grotesk", Helvetica, sans-serif'
    fontSize: '20px'
    fontWeight: 500
    lineHeight: '1.4'
  body:
    fontFamily: 'Inter, Helvetica, Arial, sans-serif'
    fontSize: '16px'
    lineHeight: '1.6'
  eyebrow:
    fontFamily: '"Space Grotesk", Helvetica, sans-serif'
    fontSize: '12px'
    fontWeight: 700
    letterSpacing: '0.18em'
    lineHeight: '1.4'
rounded:
  DEFAULT: 16px
  sm: 8px
  md: 16px
  lg: 24px
  pill: 9999px
spacing:
  '1': 4px
  '2': 8px
  '3': 12px
  '4': 16px
  '6': 24px
  '8': 32px
  '12': 48px
  '16': 64px
  '24': 96px
  '32': 128px
  gutter: 24px
  editorial-gap: 64px
  margin-mobile: 20px
components:
  button-primary:
    background: '{colors.gradient-cta}'
    color: '{colors.night}'
    borderRadius: '{rounded.pill}'
    padding: '14px 28px'
    fontSize: '{typography.body.fontSize}'
    fontWeight: 700
    boxShadow: '0 10px 30px rgba(232,163,61,0.28)'
  button-glass:
    background: '{colors.glass}'
    color: '{colors.paper}'
    border: '1px solid {colors.glass-border}'
    borderRadius: '{rounded.pill}'
    padding: '14px 28px'
    fontSize: '{typography.body.fontSize}'
    fontWeight: 700
    backdropFilter: 'blur(8px)'
  button-secondary:
    background: 'transparent'
    color: '{colors.ink}'
    border: '1px solid {colors.ink}'
    borderRadius: '{rounded.pill}'
    padding: '14px 28px'
    fontSize: '{typography.body.fontSize}'
    fontWeight: 700
  card:
    background: '{colors.paper}'
    border: '1px solid {colors.line}'
    borderRadius: '{rounded.lg}'
    padding: '{spacing.8}'
  card-glass:
    background: '{colors.glass}'
    border: '1px solid {colors.glass-border}'
    borderRadius: '{rounded.lg}'
    padding: '{spacing.8}'
    backdropFilter: 'blur(12px)'
  stat-number:
    color: '{colors.paper}'
    fontFamily: '{typography.display.fontFamily}'
    fontSize: '{typography.display.fontSize}'
    fontWeight: 700
    letterSpacing: '{typography.display.letterSpacing}'
    lineHeight: '{typography.display.lineHeight}'
  stat-label:
    color: '{colors.sky-glow}'
    fontSize: '{typography.eyebrow.fontSize}'
    letterSpacing: '{typography.eyebrow.letterSpacing}'
    fontWeight: 700
  nav-link:
    color: '{colors.ink-soft}'
    fontSize: '{typography.body.fontSize}'
    fontWeight: 600
  nav-link-dark:
    color: 'rgba(255,255,255,0.85)'
    fontSize: '{typography.body.fontSize}'
    fontWeight: 600
  accent-text:
    background: 'linear-gradient(90deg, {colors.amber-soft}, {colors.amber})'
    backgroundClip: 'text'
    color: 'transparent'
---

# DESIGN.md — APA modern glow

## Brand & Style

A modern glow posture: the association's blue identity pushed into a dark, luminous presentation. Deep night surfaces carry a soft three-colour aurora, frosted-glass panels float over them, corners are generous, and the single gradient runs blue → amber so every primary action glows without shouting. Space Grotesk gives the headlines a contemporary geometric voice while Inter keeps long Romanian copy effortless to read. The logo and `{colors.ink}` navy remain the brand anchor — this is the same APA, seen in a current light.

## Colors

- `{colors.night}` — hero, footer and any full-bleed dark band. Never used as body text on light surfaces.
- `{colors.night-soft}` — elevated dark panels, stat cards inside the hero.
- `{colors.paper}` / `{colors.paper-tint}` — content sections below the hero; tint alternates to keep rhythm.
- `{colors.ink}` / `{colors.ink-soft}` — headings and body on light surfaces only.
- `{colors.sky}` → `{colors.amber}` — `{colors.gradient-cta}` for primary buttons and accent words; never for large fills.
- `{colors.sky-glow}` — eyebrow labels and stat labels on dark; never on light.
- `{colors.teal}` — third aurora stop only; never a standalone UI colour.
- `{colors.glass}` / `{colors.glass-border}` — frosted panels. Never over photography, where it destroys legibility.
- `{colors.muted}` / `{colors.muted-dark}` — metadata on light / secondary copy on dark.

Contrast rule: body copy on `{colors.night}` uses `{colors.paper}` or `{colors.muted-dark}`; glass panels carry text only on dark, never on photos. No formal contrast level was requested, so pairings are chosen for legibility rather than certified.

## Typography

`{typography.display}` leads the hero at 46px desktop / `{typography.display-mobile}` 34px mobile, tightened to `-0.02em` for a contemporary fit. One word per headline may take `{components.accent-text}`; more than one turns the glow into decoration. `{typography.heading}` carries section titles, `{typography.subheading}` opens cards. `{typography.body}` stays 16px on every screen — readability is a hard requirement (initiative R3). `{typography.eyebrow}` is uppercase with wide tracking, `{colors.sky-glow}` on dark.

## Layout & Spacing

`{spacing.gutter}` drives the grid; `{spacing.editorial-gap}` separates major sections on desktop, collapsing to `{spacing.12}` below `md`. Page margins use `{spacing.margin-mobile}` on phones. Breakpoints `sm 576`, `md 768`, `lg 992`, `xl 1200`. Hero: text first at every width, photograph right at `md+`, below the text or hidden below. Cards 3-up `lg`, 2-up `md`, 1-up below. Impact and partner bands 4-up / 6-up `lg` with graceful wrapping. No horizontal overflow at any width.

## Elevation & Depth

Depth comes from three layers, not stacked shadows: the aurora sits behind, glass panels float above it, and paper cards below the hero rest on 1px `{colors.line}` borders. Soft shadows are permitted only on the primary button and on card hover; the resting state stays flat. The aurora appears once per dark section — never repeated down the page.

## Shapes

`{rounded.pill}` for buttons and badges, `{rounded.lg}` for cards, photos and glass panels, `{rounded.sm}` only for small inline chips. Nothing sharp: hard corners belong to the brutalist option the user declined. Photos take `{rounded.lg}` and never bleed to the viewport edge on desktop.

## Components

- **button-primary** — `{components.button-primary}`. Exactly one per viewport region; blue→amber gradient, pill shape, glow shadow.
- **button-glass** — `{components.button-glass}`. Secondary action on dark only; on light surfaces use `{components.button-secondary}` equivalent: outlined `{colors.ink}`.
- **card** — `{components.card}`. Content sections below the hero.
- **card-glass** — `{components.card-glass}`. Only inside `{colors.night}` sections; never over a photo.
- **stat-number / stat-label** — `{components.stat-number}` and `{components.stat-label}`. Numeral above label, never inline.
- **nav-link / nav-link-dark** — `{components.nav-link}` on light, `{components.nav-link-dark}` over the hero. Active state is a gradient underline.

Behavioral rules, states and responsive stacking are in [EXPERIENCE.md](EXPERIENCE.md#key-interactions).

## Do's and Don'ts

**Do** keep one aurora per dark section; let whitespace and glow carry hierarchy; use real event photography; keep the existing logo; keep UI chrome emoji-free while preserving editorial emoji; honour `prefers-reduced-motion` by freezing the aurora.

**Don't** put glass over photography; don't run the gradient on anything but the primary CTA and one accent word per headline; don't add parallax or scroll-jacking; don't shrink body type on mobile; don't stack shadows to fake depth; don't reuse the aurora as a repeating background pattern.
