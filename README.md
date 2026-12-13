
# Instructions

To run the project locally, navigate to the project directory and run:

```
bundle install
``` 

To start the Jekyll local development server.

```
bundle exec jekyll serve
bundle exec jekyll serve --livereload
``` 

To build static content

```
jekyll build
```

Clean up your jekyll build and cache

```
bundle exec jekyll clean
```

Languages:
---

Romanian is the default and lives at the site root. English is served from `/en/` and Russian
from `/ru/`. A flag-only language switcher in the header moves between the translated versions
of the current page.

- UI strings, menus and homepage copy: `_data/i18n/<lang>.yml` (one file per language).
- Static pages: `en/` and `ru/` folders at the root; Romanian pages stay at the root.
- Collection documents: `_services/<lang>/`, `_programe/<lang>/`, `_team/<lang>/`,
  `_activities/<lang>/`, `_media/<lang>/`; the Romanian documents stay in the collection root.
- Every document needs `lang:` and a `ref:` shared by all its translations. The switcher and the
  `hreflang` alternates match pages by `ref`.
- To add a language: append it to `languages:` in `_config.yml`, add `images/flags/<code>.svg`
  and a `_data/i18n/<code>.yml` pack, then add the translated pages and documents.

Team portraits:
---

Team cards and profile pages render every portrait at `aspect-ratio: 4/5` with `object-fit: cover`,
so photos have to be cropped to 4:5 up front — a square file silently loses its sides.

`scripts/team-portrait.swift` crops any photo to 4:5 around the detected face and writes both files
the `_includes/team-portrait.html` include expects (the 1x file named in `image:` front matter and
`name@2x.jpg` beside it):

```
swift scripts/team-portrait.swift ~/Downloads/georgeta.jpg images/team/georgeta
```

It uses Vision + CoreImage from the macOS SDK, so there is nothing to install. For group photos add
`--pick right` (or `left`, or a 1-based index from the printed face list) to choose which face to
keep. Sources should be at least 720 px wide or the `@2x` file gets upscaled and looks soft.

Issues:
---

Edit the Gemfile.lock and remove the -x64-mingw32 for eventmachine

```
bundle config set install.eventmachine --platform=ruby
bundle config set install.ffi --platform=ruby
gem install eventmachine --platform ruby
```

gemfile.lock

```
gem install eventmachine --platform ruby
```