#!/bin/sh
# Check for lfls.iduhouse.com (live since Dec 19, 2026). Run it before
# pushing a change to main:
#
#   scripts/preflight.sh
#
# Exit code 0: nothing in the code is broken (the manual sign-offs at the end
# still apply). Exit code 1: something below is marked BLOCKER.
set -u
cd "$(dirname "$0")/.." || exit 2

# index.html with HTML comments removed, so the commented-out examples and
# TODO notes do not count as real markup.
LIVE=$(perl -0pe 's/<!--.*?-->//gs' index.html)
has() { printf '%s' "$LIVE" | grep -qiE "$1"; }

blockers=0
block() { echo "  BLOCKER  $1"; blockers=$((blockers + 1)); }
note()  { echo "  check    $1"; }
ok()    { echo "  ok       $1"; }

echo "In the page"
if has 'data-youtube-id=""'; then note "Trailer on hold for festivals: The Short shows stills (not a blocker)"; else ok "Trailer YouTube ID is set"; fi
if has '<givebutter-widget'; then ok "Givebutter Goal Bar widget is in place"; else block "Givebutter Goal Bar widget is not in the Leg One section"; fi
if has '<script[^>]*givebutter'; then ok "Givebutter library code is in <head>"; else block "Givebutter library code is not in <head> (the Goal Bar needs it)"; fi
if has 'class="leg-one"'; then ok "Leg One paragraph is in"; else block "Leg One paragraph is missing"; fi
if has 'plausible|gtag'; then ok "Analytics snippet is in <head>"; else note "No analytics at launch (decided Dec 18; not a blocker)"; fi
if has 'href="mailto:[^"]*"[^>]*data-invest-link'; then block "Request access still opens email: add the Google Form link"; else ok "Request access opens the Google Form"; fi
if ls assets/img/bts/* >/dev/null 2>&1; then ok "BTS photos folder has files"; else note "No BTS photos yet: The Short shows trailer stills; Why and Made in Columbus have no photo"; fi

echo
echo "Files the page points to"
missing=0
for f in $(printf '%s' "$LIVE" \
  | grep -oE '(src|srcset|href|poster)="[^"]+"' \
  | sed -E 's/^[a-z]+="//; s/"$//' | tr ',' '\n' | awk '{print $1}' \
  | grep -vE '^(https?:|mailto:|#|data:|$)' | sort -u); do
  if [ ! -e "$f" ]; then block "Missing file: $f"; missing=1; fi
done
[ "$missing" -eq 0 ] && ok "Every local file the page uses exists"

echo
echo "Domain"
if [ "$(cat CNAME 2>/dev/null)" = "lfls.iduhouse.com" ]; then ok "CNAME file: lfls.iduhouse.com"; else block "CNAME file missing or changed: the site would drop off lfls.iduhouse.com (see README, The domain)"; fi

cat <<'EOF'

Manual sign-offs (not checkable from code)
  [ ] Givebutter page says "inspired by a true story", not "true-story dramedy"
  [ ] Leg One paragraph approved (drafted Dec 18 as pre-production)
  [ ] Google Form emails info@iduhouse.com on each response
  [ ] Counsel approved the Invest section wording and the Google Form ("profit share")
  [ ] Giving levels still match Givebutter; $25 "Everything above" and $250 "early streaming access" reviewed
  [ ] Everyone in the BTS photos agreed to appear on a fundraising page
  [ ] "Midnight Conquerer" spelling matches the script
  [ ] Test donation and test investor request, on a phone and a laptop
EOF

echo
if [ "$blockers" -gt 0 ]; then echo "$blockers blocker(s) left."; exit 1; fi
echo "No blockers in the code."
