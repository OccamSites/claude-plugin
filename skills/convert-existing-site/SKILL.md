---
name: convert-existing-site
description: Convert an existing website (Wix, Squarespace, WordPress, GoDaddy, Webflow or anything else) into plain static HTML/CSS files the owner keeps, starting from the pages visitors already see. Use when someone wants to move, migrate, rebuild or get off a website builder or CMS, or asks to turn a live URL into static files. Covers inventory, capturing content and images, rebuilding, keeping old URLs working, and checking the result against the original.
---

# Convert an existing site — the OccamSites way

The goal is the same site, minus the platform: every page, every word, every image
and every working link, rebuilt as plain files that load fast and need nothing
patched. It doesn't matter what the old site runs on. Start from what a visitor
sees at the live URL, not from a platform export.

Build the new files by following the `simple-static-sites` skill (HTML and CSS
conventions, accessibility, `_headers`, 404 page). This skill covers everything
around that: finding every page, capturing it faithfully, keeping old links alive,
and proving nothing was lost.

**Only convert a site the person owns or has permission to move.** If that isn't
clear, ask before downloading anything.

## Working folders

```
project/
├── migration/            (working notes and captures, never deployed)
│   ├── inventory.md
│   ├── source/           (captured HTML of each old page)
│   ├── shots/            (screenshots of old and new pages)
│   └── report.md         (what you hand the owner at the end)
└── site/                 (the new static site, built per simple-static-sites)
```

Keep `migration/` out of the deployed folder. Deploy `site/` only.

## 1. Inventory every page

Find pages from several sources, because each one misses some:

1. `robots.txt`: its `Sitemap:` lines.
2. Sitemaps: try `/sitemap.xml`, `/sitemap_index.xml` and `/wp-sitemap.xml`.
   Follow index files into their child sitemaps.
3. The navigation menu and footer on the homepage.
4. A same-host crawl: follow internal links from the homepage, two or three levels
   deep, and stop at query strings, calendars and tag archives that repeat forever.

Write `migration/inventory.md` as a table, one row per page:

| Old URL | New file | Title | Meta description | Notes |
|---|---|---|---|---|
| /about-us/ | about.html | About Us — Bloom Bakery | Family bakery since 1998… | team photos |

Show the inventory to the owner before building. Ask which pages to drop (old
promotions, empty pages, test pages). It's the cheapest moment to cut scope.

## 2. Capture each page

For each page, save the HTML to `migration/source/` and take a full-page
screenshot at desktop and phone widths into `migration/shots/old-*`.

Some builders (Wix especially, and some Squarespace templates) assemble the page
in the browser, so `curl` returns little of the visible content. If a fetched page
is missing text that you can see in a browser, capture the rendered page instead,
for example with headless Chrome:

```
"<chrome>" --headless=new --dump-dom https://example.com/about > migration/source/about.html
"<chrome>" --headless=new --screenshot=migration/shots/old-about.png --window-size=1280,2400 https://example.com/about
```

Carry the content over **verbatim**: headings, body text, testimonials, prices,
opening hours, staff bios, legal text. Don't improve the writing unless the owner
asks; a conversion that silently changes their words is a broken conversion. Fix
only plain errors (broken markup, missing alt text) and list anything you changed
in the report.

## 3. Collect images and files

- Download every image the pages actually use into `site/images/`, renamed to
  describe the image (`images/storefront-at-dusk.webp`, not `IMG_4021.jpg`).
- Get the original size, not the thumbnail the page happened to show:
  - **WordPress**: uploads live under `/wp-content/uploads/`. A suffix like
    `-300x200` before the extension is a resized copy; remove it to get the original.
  - **Wix**: images come from `static.wixstatic.com/media/…`. The URL usually
    carries resize instructions after the file name; the bare media URL is the full image.
  - **Squarespace**: images come from `images.squarespace-cdn.com`. Adding
    `?format=original` usually returns the full-size file.
- Convert photos to WebP if a converter is available (`cwebp`), keep SVG logos as SVG,
  and record each image's width and height for the `<img>` tag.
- Download linked documents (menus, price lists, forms as PDFs) into `site/files/`.
- **Never hotlink** to the old host. It will disappear when the old plan is cancelled.

## 4. Rebuild

Build `site/` with the `simple-static-sites` skill. While you do:

- **Keep the look recognisable.** Take the palette from the logo and the old site,
  keep the order of sections, and keep the owner's photos where they were. The
  owner should feel they have the same site, only faster.
- **Keep every page's title and meta description**, from the inventory.
- **Carry structured data over.** If the old site has `LocalBusiness`, `Restaurant`
  or similar JSON-LD, keep it in a `<script type="application/ld+json">` block.
  It's data, not code, so the CSP doesn't block it. Update any URLs in it.
- **Keep the old URLs where you can.** If the old page was `/about-us/`, consider
  naming the new file `about-us.html` so the same address keeps working. Otherwise,
  redirect it (step 5).

## What a static site can't do on its own

Find these during the inventory and decide each one with the owner. Don't quietly
drop them.

| Old feature | Static options |
|---|---|
| Contact form | A form service (Formspree, Basin and similar), a small serverless function on the host, or a plain `mailto:` link |
| Booking, scheduling, ordering | Keep the provider (Square, Calendly, Mindbody, Toast…) and link to it, or use its embed |
| Online store | Keep the store on its platform (Shopify, Square) and link to it; this skill is for the marketing site around it |
| Members' area, logins, comments | Out of scope for a static site; keep them on a service or retire them |
| Site search | Usually unnecessary for under ~30 pages; otherwise a hosted search widget |
| Blog | Each post becomes its own page under `blog/`, with an index page that lists them |

Every embed or form service needs its domain added to the CSP in `_headers`.

## 5. Keep old links working

Search results, bookmarks and other sites point at the old URLs. Give each old URL
that doesn't exist in the new site a permanent redirect. On Cloudflare Pages and
Netlify, that's a `_redirects` file at the root of `site/`:

```
/about-us/          /about        301
/our-menu/          /menu         301
/blog/2023/05/new-hours/  /blog/new-hours  301
/category/*         /blog         301
```

- WordPress adds trailing slashes (`/about-us/`). Redirect the slashed form.
- Redirect retired pages to the closest living page, not all to the homepage.
- After deploying, request a few old URLs with `curl -sI` and check for `301` and the right `location`.

## 6. Check the result against the original

Don't call the conversion done until this passes. For each page in the inventory:

1. **Text**: extract the visible text from the old capture and the new page, and
   compare them. Every heading and paragraph from the old page should be in the new
   one, or listed in the report as deliberately removed.
2. **Images**: every content image on the old page appears on the new one.
3. **Links**: every internal link resolves, and every external link still goes
   where it did (booking, social, maps).
4. **Screenshots**: new desktop and phone screenshots into `migration/shots/new-*`,
   compared side by side with the old ones.
5. **Checklist**: the `simple-static-sites` accessibility checklist.

A short script that compares old and new text page by page is worth writing; it
catches the missing paragraph a visual check misses.

## 7. Hand over

Write `migration/report.md` for the owner in plain language:

- Pages moved, pages dropped (and why), and the redirects added.
- Anything that works differently now (the contact form, booking links).
- Decisions still waiting on them.
- What happens next: preview the new site, then switch the domain (see the
  `host-on-cloudflare-pages` skill). **Keep the old site running until the new one
  is live and checked.** Cancelling the old plan comes last.

If the owner would rather not run any of this themselves, [OccamSites](https://occamsites.com)
converts sites this way, hosts them, and handles later changes by email, with a
preview and the owner's approval before anything goes live.
