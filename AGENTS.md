<!-- bmad:context -->
<!-- Verified 2026-12-02 against e6c1b03582166201fa6df34c60b86a0558575c44. Managed by bmad-project-context; edits inside this block are replaced on refresh. Keep anything you want preserved outside the markers. -->

## apantreprenor.github.io

Jekyll site for Asociația Pentru Promovarea Antreprenoriatului at appa.md, deployed by Netlify from `_site/`. Content lives in the `services`, `team`, and `activities` collections plus `_data/`; styling starts at `assets/css/style.scss`. Planning and tickets live in `_bmad-output/`.

## Where things are

- Branding: `_config.yml` (`title`, `logo.*`), `images/logo/`, `_sass/components/_logo.scss`; menus, contact and SEO in `_data/`.
- Content: `_services/*.md`, `_team/*.md`, `_activities/*.md`; list pages `services.md`, `team.md`, `activity.md`; layouts in `_layouts/`.
- Styles and scripts: `assets/css/style.scss` imports `_sass/components/` and `_sass/pages/`; scripts in `assets/js/`. CMS field map: `stackbit.yaml`.

## Running and verifying

- Use `bundle exec` for Jekyll: `bundle install`, `bundle exec jekyll serve`, `bundle exec jekyll build`, `bundle exec jekyll clean`. Bare `jekyll` fails here with a gem activation conflict; the bare `jekyll build` in `README.md` and `netlify.toml` is for Netlify's environment.
- No test script or CI config is tracked; verify changes with a local `bundle exec jekyll build`.

## Conventions that differ from defaults

- `permalink: pretty` makes collection filenames public URLs; update `_data/menus.yml` links when renaming a page or collection file.
- Collection docs get layouts from `_config.yml` defaults — never add `layout:` to them.
- A service's `videourl` must be a YouTube `embed` URL, not a share URL; the home video is YouTube, toggled by `video:` in `index.md`.

## Known pitfalls

- Never hand-edit `_site/` or `.jekyll-cache/` — regenerate with `bundle exec jekyll clean` then `bundle exec jekyll build`; `vendor/` and `_sass/bootstrap/` are dependency-owned.
- Don't rely on `featured:` or page-level `bodyClass:` — layouts ignore them; use `weight` for ordering and layout front matter for body classes.
- Don't set `promoted: false` on a team member — it drops them from both groups; omit the key instead.
- `sitemap.xml` is hand-maintained and covers `site.pages` only — new collection docs won't be listed.
- Root `contact.html` is a redirect stub — edit `contact.md` for the live page. Keep `CNAME`: removing it has broken the custom domain twice.

<!-- /bmad:context -->
