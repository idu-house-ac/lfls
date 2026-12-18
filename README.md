# Like Father, Like Sons: pitch page

The page for **lfls.iduhouse.com**, rebuilt from the December 18, 2026 refresh brief. It leads with the finished short *Like Father*, gives visitors two paths (donate through Givebutter, or request investor materials privately), and uses the studio's look from iduhouse.com: cream, charcoal, Idu gold and Instrument Serif, with terracotta and the short's teal as the film's accents.

It is a static site with no build step: `index.html`, one stylesheet, one script, and media files. It is meant for GitHub Pages.

## What's in the repo

```
index.html              the page (sections are marked with comments)
assets/css/site.css     all styles; colors and fonts are variables at the top
assets/js/site.js       hero loop, click-to-load trailer, form, header, analytics events
assets/video/           hero-loop.webm + hero-loop.mp4 (8.2 s, silent, 1280 px)
assets/img/stills/      frame grabs from the trailer, 1000 and 2000 px, WebP + JPEG
assets/img/concept/     concept images kept for the feature (each labeled on the page)
assets/img/logo/        Idu House logo and house mark (from iduhouse.com)
og-image.jpg            1200x630 share image: a trailer still plus the title
scripts/make-media.sh   rebuilds the loop and stills from a trailer export
scripts/preflight.sh    launch check: lists what still blocks going live
```

The full trailer is **not** in this repo. Per the brief it goes on YouTube, and the full short goes on private Vimeo.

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
| Trailer on YouTube | `data-youtube-id=""` in The Short | Upload the trailer (with captions), then paste its video ID, the part after `watch?v=`. Until it is set, the poster shows with no play button. |
| Givebutter Goal Bar | `<head>`, and `.goal-widget` in Leg One | The campaign must be live first: it showed "Campaign Ended" on Dec 18. Then paste the library code (Givebutter: Settings > Developers > Widgets) into `<head>`, and the Goal Bar embed (campaign > Sharing > Widgets > Embed) into `.goal-widget`. Givebutter documents the embed as `<givebutter-widget id="..."></givebutter-widget>`. Until both are in, the section shows "Initial raise: $75,000" with no bar, never a fixed one. |
| Leg One paragraph | Leg One, under the raise | Paste the approved Leg One copy as `<p class="leg-one">...</p>`. |
| Invest form service | `action="mailto:..."` on the form | Pick Formspree, Tally, Basin or similar (check plan limits), set `action` to its endpoint, and delete `enctype="text/plain"`. Until then the button opens an email to info@iduhouse.com. |
| Counsel sign-off | Invest section | Have entertainment or securities counsel approve the wording. Keep terms, returns and offering details off the public page. |
| Analytics | `<head>` | Paste the Plausible or GA4 snippet. `site.js` already sends `trailer_play` (with `source`: hero or player), `donate_click` (with `location`: header, hero, leg-one, footer or sticky) and `investor_request` to whichever is installed. Check the event syntax against the provider's current docs. |
| BTS photos | The Short strip, Why, Made in Columbus | Resize to about 2000 px, save WebP and JPEG in `assets/img/bts/`, and paste the markup that is commented out in Why and Made in Columbus. Swap the four trailer stills in The Short for 4 to 6 BTS photos. Only use photos whose subjects agreed. |
| Title font | `--title-font` in `site.css` | The trailer's title card uses a classic serif that is not Instrument Serif. Ask the editor which font it is, load it, and set `--title-font` so the film title matches the trailer. |
| Poster art | The Story | The page uses the poster concept from iduhouse.com (1030 px wide). The new *LFLS hrz poster* and *LFLS vert poster* in the Drive assets folder could replace it. |
| Spelling | The Brothers | "Midnight Conquerer" may be a misspelling of "Conqueror". Match the script. |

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

Stills made for social, not used on the page: `tracy-cell-2`, `payphone-worry`, `look-up` (2000 px JPEGs are the ones to share).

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
