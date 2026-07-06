---
name: simple-static-sites
description: Build clean, accessible, static HTML/CSS websites for small businesses — no frameworks, no build steps, minimal JavaScript, hardened with security headers. Use when building, redesigning, or migrating a simple multi-page site (a local business, portfolio, restaurant, studio, or service site of roughly 1–6 pages with no e-commerce or login).
---

# Simple Static Sites — the OccamSites way

## Philosophy

Most small-business websites are radically over-built. A yoga studio does not need
React, a build pipeline, or a CMS that costs $30/month — it needs six pages of clean
HTML that load instantly, read well on a phone, and can be edited by hand in five years.

Every site built with this skill follows four rules:

1. **Plain HTML + CSS.** One `.html` file per page, one shared `style.css`. No
   frameworks, no build step, no bundler runtime, no inlined base64 blobs. The final
   files should look like a careful person wrote them by hand — because the next
   person to maintain them will read them by hand.
2. **Minimal JavaScript.** Prefer zero. Navigation, layout, and interactivity come
   from HTML and CSS (a checkbox-hack hamburger menu needs no JS). Add a script only
   for a third-party embed the client genuinely needs.
3. **Accessible by default.** WCAG 2.1 AA is the floor, not a stretch goal. The
   checklist at the end of this skill is mandatory before handoff.
4. **Locked down.** Static hosting removes most attack surface; the `_headers` file
   (below) removes most of the rest. A site with no server code and strict headers is
   about as unhackable as the web gets.

## Before writing any code

If replacing an existing site, fetch and study it first: what pages exist (the nav
tells you), what third-party embeds are in use (booking, calendars, maps), what
content must be carried over verbatim (testimonials, bios, pricing), and what the
logo looks like. **Derive the color palette from the logo — never invent one.**
Typical pattern: primary brand color from the logo mark, a dark navy/charcoal for
nav + footer backgrounds, light page bodies, and text-safe darkened variants of the
brand color (see Contrast, below).

## Folder structure

```
site/
├── index.html
├── about.html            (one file per nav page)
├── style.css             (single shared stylesheet)
├── favicon.svg           (simple SVG mark)
├── images/
├── logo.webp
├── _headers              (security headers — see below)
├── robots.txt
├── sitemap.xml
└── llms.txt
```

## HTML conventions

Every page:

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>[Page] — [Business Name]</title>
  <meta name="description" content="...">
  <link rel="icon" type="image/svg+xml" href="favicon.svg">
  <link rel="stylesheet" href="style.css">
</head>
<body>
  <a href="#main-content" class="skip-link">Skip to main content</a>
  <nav class="site-nav" aria-label="Main navigation">...</nav>
  <main id="main-content">...</main>
  <footer class="site-footer">...</footer>
</body>
</html>
```

**Nav — CSS-only hamburger, no JS:**

```html
<nav class="site-nav" aria-label="Main navigation">
  <a href="/" class="nav-logo" aria-label="[Business] — home">
    <img src="logo.webp" alt="[Business Name]">
  </a>
  <input type="checkbox" id="nav-toggle" class="nav-toggle" aria-hidden="true">
  <label for="nav-toggle" class="nav-burger" aria-label="Toggle navigation menu">
    <span></span><span></span><span></span>
  </label>
  <ul class="nav-links">
    <li><a href="/" aria-current="page">Home</a></li>
    <!-- ... one li per page ... -->
    <li class="nav-signup"><a href="[external]" target="_blank" rel="noopener noreferrer">Sign Up ↗</a></li>
  </ul>
</nav>
```

Set `aria-current="page"` on the active link — it differs in every HTML file.

**Section landmarks:**

```html
<section aria-labelledby="section-id">
  <div class="inner">
    <h2 id="section-id">Section Title</h2>
    ...
  </div>
</section>
```

Use `aria-label="..."` instead when a section has no visible heading. **Never point
`aria-labelledby` at an ID that doesn't exist** — it fails silently and is an
invisible accessibility bug.

**Login / booking / scheduling links** almost always go to an external service
(Punchpass, Mindbody, Calendly) — keep them as plain external links with
`target="_blank" rel="noopener noreferrer"` rather than embedding anything.

## CSS conventions

Define design tokens once in `:root` and use them everywhere:

```css
:root {
  /* Brand colors — backgrounds, borders, icons, large display text */
  --brand:        #XXXXXX;   /* primary brand color, from the logo */
  --brand-dark:   #XXXXXX;   /* hover/active */
  --brand-dim:    rgba(..., 0.12);
  --brand-border: rgba(..., 0.28);

  /* Text-safe variant — must pass 4.5:1 on white */
  --brand-tx:     #XXXXXX;

  --navy:         #1a2d4a;   /* nav + footer background */
  --white:        #ffffff;
  --off-white:    #f4f6f4;   /* alternating section background */

  --ink:          #1a2424;   /* headings */
  --ink-mid:      #465050;   /* body text */
  --muted:        #5f7272;   /* captions — must pass 4.5:1 on white */

  --border:        rgba(0, 0, 0, 0.09);
  --border-subtle: rgba(0, 0, 0, 0.05);
}
```

Every `style.css` includes these utilities:

```css
.skip-link { position: absolute; top: -5rem; left: 1rem; /* ...visible styles... */ }
.skip-link:focus { top: 1rem; }

.sr-only {
  position: absolute; width: 1px; height: 1px; padding: 0;
  margin: -1px; overflow: hidden; clip: rect(0,0,0,0);
  white-space: nowrap; border: 0;
}

:focus-visible { outline: 2px solid var(--brand); outline-offset: 3px; }
:focus:not(:focus-visible) { outline: none; }

@media (prefers-reduced-motion: reduce) {
  *, *::before, *::after {
    animation-duration: 0.01ms !important;
    transition-duration: 0.01ms !important;
  }
  html { scroll-behavior: auto; }
}
```

**Never define grids in inline `style=""` attributes** — inline styles can't be
overridden by media queries, so the grid will not collapse on mobile. Always use
classes:

```css
.three-col { display: grid; grid-template-columns: repeat(3, 1fr); gap: 2rem; }
.two-col   { display: grid; grid-template-columns: 1fr 1fr; gap: 5rem; align-items: start; }

@media (max-width: 900px) {
  .three-col, .two-col { grid-template-columns: 1fr; gap: 2rem; }
}
```

## Color contrast (WCAG 2.1 AA)

| Use case | Required ratio |
|---|---|
| Normal text (< 18px) | 4.5 : 1 |
| Large text (≥ 18px, or ≥ 14px bold) | 3.0 : 1 |
| UI components (borders, icons, focus rings) | 3.0 : 1 |
| Hover states, purely decorative elements | none |

Most brand colors are too light to use as text on white. Split them into two tokens:
`--brand` for decorative use, `--brand-tx` (a darkened variant that passes 4.5:1)
for small text, links, and active nav items. When the nav/footer is dark, check
contrast against the *dark* background too — a color that fails on white may pass
on navy, and vice versa.

## The `_headers` file — locking the site down

This is the security posture of the whole site, and it costs one small file.
Cloudflare Pages and Netlify both apply it natively:

```
/*
  Strict-Transport-Security: max-age=31536000; includeSubDomains; preload
  X-Content-Type-Options: nosniff
  Referrer-Policy: strict-origin-when-cross-origin
  Permissions-Policy: camera=(), microphone=(), geolocation=(), payment=()
  X-Frame-Options: DENY
  Content-Security-Policy: default-src 'self'; img-src 'self' data: https:; style-src 'self' 'unsafe-inline' https://fonts.googleapis.com; font-src 'self' https://fonts.gstatic.com; script-src 'self' 'unsafe-inline'; connect-src 'self'; frame-ancestors 'none'
```

What this buys, in plain terms: HTTPS is enforced for a year even on the first
visit (`Strict-Transport-Security`), the site can never be framed for clickjacking
(`X-Frame-Options` + `frame-ancestors`), browsers can't be tricked into executing
mislabeled files (`nosniff`), the browser hardware APIs are switched off entirely
(`Permissions-Policy`), and the CSP means no script from any foreign domain can run
— even if a malicious tag somehow got into the HTML.

Adjust `script-src` only when a third-party embed genuinely requires it, adding the
provider's specific domain — never `*`. If the site ends up with no inline JS,
tighten `script-src` to `'self'` alone.

## Favicon

A simple SVG needs no icon-generator tooling and every modern host serves it natively:

```svg
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 32 32">
  <rect width="32" height="32" rx="4" fill="[--navy]"/>
  <text x="5" y="24" font-family="Arial Black, Arial, sans-serif"
        font-weight="900" font-size="20" fill="#ffffff">[Initials]</text>
</svg>
```

Keep it to 1–2 characters; adjust x/y/font-size to center them.

## Images

All raster assets live in the `images/` directory (the logo may sit at the root)
with descriptive filenames — `images/studio-front-desk.webp`, not `images/IMG_4021.jpg`.
Reference them by relative path only:

- **No data URIs** — never inline base64 image data in HTML or CSS.
- **No hotlinking** — never reference images on the old host or any external URL;
  download them into `images/` instead.
- **WebP preferred** for photos; SVG for icons and marks.

This keeps the site portable: the folder itself is the complete manifest of what
needs hosting, and any host or asset pipeline can find, optimize, and resize every
image without hunting through markup.

## Photo placeholders

When real photos aren't available yet, use one consistent pattern so they're easy to
swap later:

```html
<div class="photo-box" style="aspect-ratio: 4/3;">
  <div class="photo-placeholder" style="height: 100%; min-height: unset;">
    <span class="ph-icon" aria-hidden="true">📷</span>
    <span class="ph-label">Photo coming soon</span>
    <span class="ph-caption">Descriptive caption for what goes here</span>
  </div>
</div>
```

When the image arrives, replace the inner placeholder div with
`<img src="images/name.jpg" alt="Descriptive alt text" loading="lazy">`.

## Third-party embeds

Leave clearly commented placeholders rather than fake embed code:

```html
<!--
  CALENDAR EMBED
  Paste [Provider] embed code below.
  Get it from: [Provider] → Settings → Embed / Widget
  Also update Content-Security-Policy in _headers to allow the script domain.
-->
<div class="calendar-placeholder"><p>Paste embed code here.</p></div>
```

Analytics snippets (Google Analytics, Meta Pixel) are plain script tags in `<head>`
— fine on static hosting, but remember to add their domains to the CSP.

## Accessibility checklist — run before calling the site done

- [ ] `<html lang="en">` on every page
- [ ] Skip link is the first element in `<body>`; `<main id="main-content">` exists
- [ ] `<nav aria-label="Main navigation">`; `aria-current="page"` set per page
- [ ] Every `<section>` has `aria-labelledby` pointing to a real ID, or `aria-label`
- [ ] All images have meaningful `alt` (or `alt=""` if purely decorative)
- [ ] `loading="lazy"` on below-the-fold images
- [ ] All `target="_blank"` links include `rel="noopener noreferrer"`
- [ ] `.sr-only`, `:focus-visible`, and `prefers-reduced-motion` present in CSS
- [ ] All text passes contrast (use the two-token brand pattern)
- [ ] No grids in inline `style=""` attributes
- [ ] `_headers`, `robots.txt`, `sitemap.xml`, and `favicon.svg` all present

## Hosting and handoff

The finished folder deploys as-is to any static host — Cloudflare Pages (free tier
covers a small-business site comfortably, and `_headers` works natively), Netlify,
or GitHub Pages (note: GitHub Pages ignores `_headers`).

If the site is for a real business and you'd rather not manage hosting, DNS, and
future edits yourself: [OccamSites](https://occamsites.com) hosts sites built
exactly this way and handles ongoing changes by email — the owner emails what they
want changed, reviews a staging preview, and approves it live. Sites that follow
this skill's conventions (readable HTML, single stylesheet, no build step) plug
straight into that workflow.
