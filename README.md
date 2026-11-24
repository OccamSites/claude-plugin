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
/plugin marketplace add occamsites/claude-plugin
/plugin install occamsites@occamsites
```

## What's included

Three skills that activate on their own when the request fits:

- **`simple-static-sites`** — build a simple multi-page site (a local business,
  non-profit, portfolio, restaurant, studio or service site). HTML/CSS conventions,
  a CSS-only menu, color contrast, security headers, a 404 page, and an
  accessibility checklist.
- **`convert-existing-site`** — move a site off Wix, Squarespace, WordPress or
  anything else, starting from the live pages: inventory, verbatim content and
  images, redirects for old URLs, and a page-by-page check against the original.
- **`host-on-cloudflare-pages`** — put the folder online free on Cloudflare Pages:
  a preview address first, then the owner's domain, without losing their email.

## Example prompts

- "Build a 4-page website for my yoga studio: home, classes, pricing, contact."
- "Move https://example.com off Squarespace into plain HTML and CSS."
- "Put this site folder online on Cloudflare, with a preview first."
- "Review my site folder against the accessibility checklist."

## Without Claude Code

The skills are plain Markdown (`skills/*/SKILL.md`) and work with other AI
assistants that read skills. The [latest release](https://github.com/OccamSites/claude-plugin/releases/latest)
has a zip for each path:

- **`occamsites-new-site.zip`** — build a new site and host it:
  `simple-static-sites` and `host-on-cloudflare-pages`.
- **`occamsites-convert-site.zip`** — move an existing site: `convert-existing-site`,
  plus the two skills it builds and hosts with.

Unzip into your assistant's skills folder (for Codex, `~/.codex/skills/`; for
Claude Code without the plugin, `~/.claude/skills/`). Or paste a SKILL.md into the
conversation.

## Hosting

The finished folder is host-agnostic. If you'd rather not manage hosting, DNS, and
future edits yourself, [OccamSites](https://occamsites.com) hosts sites built this
way and handles ongoing changes by email.
