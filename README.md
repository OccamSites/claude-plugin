# OccamSites Plugin for Claude Code

Build clean, accessible, static HTML/CSS websites for small businesses — the
[OccamSites](https://occamsites.com) way.

Most small-business websites are radically over-built. This plugin teaches Claude
to build the opposite: plain HTML and CSS, one file per page, one shared
stylesheet, no frameworks, no build step, WCAG 2.1 AA accessibility, and a
`_headers` file that locks the site down with strict security headers. The result
deploys as-is to Cloudflare Pages, Netlify, or any static host — and stays
readable and hand-editable for years.

## Install

```
/plugin marketplace add <repo-url-or-owner/repo>
/plugin install occamsites@occamsites
```

## What's included

- **`simple-static-sites` skill** — activates automatically when you ask Claude to
  build a simple multi-page site (a local business, portfolio, restaurant, studio,
  or service site). Covers HTML/CSS conventions, a CSS-only hamburger nav, color
  contrast rules, security headers, and a pre-handoff accessibility checklist.

## Example prompts

- "Build a 4-page website for my yoga studio: home, classes, pricing, contact."
- "Migrate this WordPress site to plain HTML and CSS." (paste or link the site)
- "Review my site folder against the accessibility checklist."

## Hosting

The finished folder is host-agnostic. If you'd rather not manage hosting, DNS, and
future edits yourself, [OccamSites](https://occamsites.com) hosts sites built this
way and handles ongoing changes by email.
