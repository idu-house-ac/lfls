# Like Father, Like Sons: pitch page

The page for **lfls.iduhouse.com**, rebuilt from the December 18, 2026 refresh brief. It leads with the finished short *Like Father* (stills and a silent hero loop; the trailer is on hold for the festival run), gives visitors two paths (donate through Givebutter, or request investor materials privately), and uses the studio's look from iduhouse.com: cream, charcoal, Idu gold and Instrument Serif, with terracotta and the short's teal as the film's accents.

It is a static site with no build step: `index.html`, one stylesheet, one script, and media files. It is meant for GitHub Pages.

## What's in the repo

```
index.html              the page (sections are marked with comments)
assets/css/site.css     all styles; colors and fonts are variables at the top
assets/js/site.js       hero loop, click-to-load trailer (dormant), header, sticky bar, event hooks
assets/video/           hero-loop.webm + hero-loop.mp4 (8.2 s, silent, 1280 px)
assets/img/stills/      frame grabs from the trailer, 1000 and 2000 px, WebP + JPEG
assets/img/concept/     concept images kept for the feature (each labeled on the page)
assets/img/logo/        Idu House logo and house mark (from iduhouse.com)
og-image.jpg            1200x630 share image: a trailer still plus the title
scripts/make-media.sh   rebuilds the loop and stills from a trailer export
scripts/preflight.sh    launch check: lists what still blocks going live
```

The full trailer is **not** in this repo. It is on hold until the festival run; when it is released it goes on YouTube, and the full short goes on private Vimeo for investors.

## Preview it

From the repo folder:

```bash
python3 -m http.server 8000
```

Then open http://localhost:8000. Or turn on GitHub Pages for this repo (see *Going live*, step 1) and review it at https://idu-house-ac.github.io/lfls/ before the domain moves.

## Still open before launch

Run `scripts/preflight.sh` to see what is left. Every open spot is also marked `TODO(...)` in `index.html`.

| What | Where | What to do |
| --- | --- | --- |
| Givebutter Goal Bar | `.goal-widget` in Leg One | The library code is already in `<head>`. Paste the Goal Bar embed (campaign > Sharing > Widgets > Embed) into `.goal-widget`. Givebutter documents it as `<givebutter-widget id="..."></givebutter-widget>`. Until then the section shows "Initial raise: $75,000" with no bar, never a fixed one. |
| Google Form link | `data-invest-link` button in Invest | Create a Google Form with Name, Email and Organization (optional), turn on email notifications for new responses, and replace the button's `mailto:` href with the form's share link, adding `target="_blank" rel="noopener"`. Until then the button opens an email to info@iduhouse.com. |
| Leg One paragraph | Leg One, under the raise | A draft is in (pre-production: casting, locations, scheduling). Approve or edit it. If Leg One is pre-production, check the tier lines too: "feeds the crew for a day on set" and "license a piece of the 90s music" read as production costs. |
| Counsel sign-off | Invest section | Have entertainment or securities counsel approve the wording. Keep terms, returns and offering details off the public page. |
| BTS photos | Why, Made in Columbus (and optionally The Short) | Resize to about 2000 px, save WebP and JPEG in `assets/img/bts/`, and paste the markup that is commented out in Why and Made in Columbus. Only use photos whose subjects agreed. |
| Title font | `--title-font` in `site.css` | The trailer's title card uses a classic serif that is not Instrument Serif. Ask the editor which font it is, load it, and set `--title-font` so the film title matches the trailer. |
| Poster art | The Story | The page uses the poster concept from iduhouse.com (1030 px wide). The new *LFLS hrz poster* and *LFLS vert poster* in the Drive assets folder could replace it. |
| Spelling | The Brothers | "Midnight Conquerer" may be a misspelling of "Conqueror". Match the script. |

**Decided Dec 18, 2026, not blockers:** the trailer waits for the festival run, so The Short leads with stills (the silent hero loop stays); there are no analytics at launch.

**When the trailer is released:** upload it to YouTube with captions, put its video ID (the part after `watch?v=`) in `data-youtube-id` in The Short, and change the hero button back to "Watch the trailer" (the comment above it says how). The play button and click-to-load player are already built.

**Adding analytics later:** paste the Plausible or GA4 snippet into `<head>`. `site.js` already sends `donate_click` (with `location`: header, hero, leg-one, footer or sticky), `investor_request`, and `trailer_play` once the trailer is on. Check the event syntax against the provider's current docs.

## Going live

lfls.iduhouse.com currently resolves to `acaldwell6890.github.io`, so the old page is served from a personal account's Pages site, not from this org. To move the domain here:

1. In this repo: **Settings > Pages**, deploy from the `main` branch, root folder. Check the preview at https://idu-house-ac.github.io/lfls/.
2. Run `scripts/preflight.sh` until it reports no blockers, and finish the manual sign-offs it lists.
3. In the **old** repo (on the acaldwell6890 account): Settings > Pages, remove the custom domain. GitHub only lets one Pages site claim a domain.
4. At the DNS host for iduhouse.com: change the `lfls` CNAME record from `acaldwell6890.github.io` to `idu-house-ac.github.io`.
5. Back in this repo: Settings > Pages > Custom domain, enter `lfls.iduhouse.com` (this adds a `CNAME` file). Turn on **Enforce HTTPS** once the certificate is issued.

Consider verifying iduhouse.com for the idu-house-ac organization in GitHub, so no other account can claim the subdomain. Check GitHub's Pages docs for the current steps; the settings may have moved.

## Updating media

When a new trailer export comes in (or the cut changes), rebuild the loop and every still from it:

```bash
scripts/make-media.sh "/path/to/Like Father Trailer V3.mp4"
```

It needs ffmpeg with libx264, libvpx-vp9 and libwebp (`brew install ffmpeg` on a Mac). The in and out points in the script are for *Like Father Trailer V2.mp4*, so check them against a new cut. The loop uses four calm shots (hallway payphone, the look-up, Tracy in the cell, Officer Baines) and leaves out the bar face-off, the scuffle and the bar fight.

Stills made for social, not used on the page: `tracy-cell-2`, `payphone-worry` (2000 px JPEGs are the ones to share).

## Design notes

- **Colors** come from iduhouse.com and the brief. Two adjustments for WCAG AA contrast: on cream sections, eyebrows use rust instead of gold (gold on cream is 2.3:1); and Donate buttons use a slightly deeper terracotta, `#B04E2E` (4.7:1 with cream text), while the title keeps the exact terracotta `#C75B39`.
- **Rhythm** alternates the way the homepage does: dark hero and short, cream story and brothers, a dark photo band for The Sound, cream quote, rust band for Made in Columbus, dark Leg One, cream Invest, charcoal studio block.
- **Motion**: only the hero loop autoplays, silently. It does not load with reduced motion or Save-Data, and pauses when scrolled away. Sections fade up slightly on scroll, which reduced motion turns off.
- **Images**: real footage leads and is credited. Concept images appear only for the feature (The Story, The Brothers, The Sound) and each is labeled. The AI Columbus skyline from the summer page is gone.

## Share links

Tag every link to the page so each platform's traffic is counted, for example:

```
https://lfls.iduhouse.com/?utm_source=instagram&utm_medium=social&utm_campaign=trailer_launch
```

Use `utm_source=tiktok`, `youtube`, `linkedin` or `email` for the others.
