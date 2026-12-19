# Like Father, Like Sons: pitch page

The page for **lfls.iduhouse.com**, rebuilt from the December 18, 2026 refresh brief. It leads with the finished short *Like Father* (stills and a silent hero loop; the trailer is on hold for the festival run), gives visitors two paths (donate through Givebutter, or request investor materials privately), and uses the studio's look from iduhouse.com: cream, charcoal, Idu gold and Instrument Serif, with terracotta and the short's teal as the film's accents.

It is a static site with no build step: `index.html`, one stylesheet, one script, and media files. It is meant for GitHub Pages.

## What's in the repo

```
index.html              the page (sections are marked with comments)
assets/css/site.css     all styles; colors and fonts are variables at the top
assets/js/site.js       hero loop, click-to-load trailer (dormant), header, sticky bar, event hooks
assets/video/           hero-loop.webm + hero-loop.mp4 (8.2 s, silent, 1280 px)
assets/img/stills/      frame grabs from the trailer (two from the full short), 1000 and 2000 px, WebP + JPEG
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
| Leg One paragraph | Leg One, under the raise | A draft is in (pre-production: casting, locations, scheduling). Approve or edit it. |
| Giving levels | Leg One, `.tiers` | Copied word for word from Givebutter's checkout on Dec 18, 2026. If a reward changes on Givebutter, change it here too. Two to review on Givebutter first: the $25 level starts "Everything above" with nothing above it, and the $250 level promises "early streaming access" to *Like Father* while the short is held for festivals. |
| Counsel sign-off | Invest section and the Google Form | Have entertainment or securities counsel approve the page wording and the form. The form offers "Money for profit share", which describes a return on money and is the part most likely to need their review. Keep terms, returns and offering details off the public page. |
| Givebutter wording | The Givebutter campaign page | It still calls the film a "true-story dramedy" (twice, as of Dec 18). The page says "Inspired by a true story"; match it. |
| BTS photos | Why, Made in Columbus (and optionally The Short) | Resize to about 2000 px, save WebP and JPEG in `assets/img/bts/`, and paste the markup that is commented out in Why and Made in Columbus. Only use photos whose subjects agreed. |
| Title font | `--title-font` in `site.css` | The trailer's title card uses a classic serif that is not Instrument Serif. Ask the editor which font it is, load it, and set `--title-font` so the film title matches the trailer. |
| Poster art | The Story | The page uses the poster concept from iduhouse.com (1030 px wide). The new *LFLS hrz poster* and *LFLS vert poster* in the Drive assets folder could replace it. |
| Spelling | The Brothers | "Midnight Conquerer" may be a misspelling of "Conqueror". Match the script. |

## How Donate and Invest work

- **Donate.** Every Donate button (header, hero, Leg One, footer, mobile sticky bar) carries `data-gb-account` and `data-gb-campaign`, so Givebutter's library (in `<head>`) opens its checkout on the page. If the library is blocked or fails to load, the same button opens https://givebutter.com/like-father-like-sons in a new tab. Both paths were tested on Dec 18.
- **Goal Bar.** Leg One shows Givebutter's Goal Bar widget (`<givebutter-widget id="pA7KGz">`), so the amount raised is always Givebutter's live number. The page never shows a fixed bar.
- **Not used:** the Select Amount widget (`L0yO3K`, about 1,600 px tall in testing, and it repeats the giving levels) and the Button widget (`jDrVWv`, the page's own buttons already open the checkout).
- **Request access** opens the Google Form *Like Father, Like Sons Investor Interest Form* in a new tab (name, email, what they would like to contribute, and why this project). Turn on email notifications for new responses in the form's settings and confirm they reach info@iduhouse.com.

**Decided Dec 18, 2026, not blockers:** the trailer waits for the festival run, so The Short leads with stills (the silent hero loop stays); there are no analytics at launch.

**When the trailer is released:** upload it to YouTube with captions, put its video ID (the part after `watch?v=`) in `data-youtube-id` in The Short, and change the hero button back to "Watch the trailer" (the comment above it says how). The play button and click-to-load player are already built.

**Adding analytics later:** paste the Plausible or GA4 snippet into `<head>`. `site.js` already sends `donate_click` (with `location`: header, hero, leg-one, footer or sticky), `investor_request`, and `trailer_play` once the trailer is on. Check the event syntax against the provider's current docs.

## Going live

Approved for launch on Dec 19, 2026. Until the switch, lfls.iduhouse.com is a DNS CNAME to `acaldwell6890.github.io`, so the old page is served from a personal account's Pages site, not from this org. GitHub lets only one Pages site claim a domain, and its docs say to claim the domain on GitHub *before* pointing DNS at it, so nobody else can grab it in between. The switch, in order:

1. **Release the domain from the old site.** Either:
   - in the old repo on the acaldwell6890 account: Settings > Pages, remove the custom domain; or
   - verify iduhouse.com for the idu-house-ac organization (an organization owner does this in Organization settings > Pages, then adds the TXT record GitHub shows at the DNS host). GitHub's docs say a verified domain is released at once from Pages sites owned by other accounts, and verification also covers subdomains like lfls. Worth doing in any case: it stops anyone else from claiming the subdomain later.

   From this moment until step 2 lands, lfls.iduhouse.com shows GitHub's 404 page, so go straight on.
2. **Claim it for this repo** with a `CNAME` file containing `lfls.iduhouse.com` at the root of `main` (push it, or enter the domain in Settings > Pages > Custom domain, which commits the same file).
3. **Point DNS here.** At the DNS host for iduhouse.com (its nameservers are `ns1/ns2.hosting.businessidentity.llc`), change the `lfls` CNAME record from `acaldwell6890.github.io` to `idu-house-ac.github.io`. Leave every other record alone; the main site at iduhouse.com is on Squarespace.
4. **HTTPS.** GitHub's docs say the certificate can take up to an hour, and the **Enforce HTTPS** box in Settings > Pages up to 24 hours. Tick it once it is available. If HTTPS does not come up, the docs suggest removing and re-adding the custom domain. iduhouse.com has no CAA records, so nothing blocks the certificate.

After the switch, check https://lfls.iduhouse.com/ on a phone and a laptop, open the Givebutter checkout, and use a social debugger to refresh the share preview.

## Updating media

When a new trailer export comes in (or the cut changes), rebuild the loop and every still from it:

```bash
scripts/make-media.sh "/path/to/Like Father Trailer V3.mp4"
```

It needs ffmpeg with libx264, libvpx-vp9 and libwebp (`brew install ffmpeg` on a Mac). The in and out points in the script are for *Like Father Trailer V2.mp4*, so check them against a new cut. The loop uses four calm shots (hallway payphone, the look-up, Tracy in the cell, Officer Baines) and leaves out the bar face-off, the scuffle and the bar fight.

Two stills come from the full short instead of the trailer, both from *LikeFather_FullPass_V4.mp4*: `cell-look` (Tracy looking out through the bars, at 1:38; the main image in The Short) and `hospital` (the new mother alone with the baby, at 12:30; the last still in the strip). The script does not rebuild them; the command is in a comment at the end of the script.

Stills made for social, not used on the page: `tracy-cell` (Tracy smiling through the bars; taken off The Short because it did not suit the caption), `cell-talk` (a second Officer Baines frame, swapped out so the strip shows six different scenes), `cell-turned` (Tracy turned away in the cell; the main image until Dec 18), `tracy-cell-2`, `payphone-worry` (2000 px JPEGs are the ones to share).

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
