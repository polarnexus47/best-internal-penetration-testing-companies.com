#!/bin/sh
# Static site builder — no dependencies beyond POSIX sh + awk.
# Assembles components/base.html + components/header.html + content/<slug>.html
# + components/footer.html into each page directory.
set -eu

ROOT=$(cd "$(dirname "$0")" && pwd)
cd "$ROOT"

DOMAIN="https://best-internal-penetration-testing-companies.com"
LAST_UPDATED=$(date +"%B %Y")

TMP="${TMPDIR:-/tmp}/bipt-build.$$"
mkdir -p "$TMP"
trap 'rm -rf "$TMP"' EXIT

# inject <target-file> <PLACEHOLDER> <file-with-replacement>
inject() {
  awk -v ph="$2" -v repl="$3" '
    index($0, ph) > 0 {
      before = substr($0, 1, index($0, ph) - 1)
      after  = substr($0, index($0, ph) + length(ph))
      if (before != "") print before
      while ((getline line < repl) > 0) print line
      close(repl)
      if (after != "") print after
      next
    }
    { print }
  ' "$1" > "$1.tmp" && mv "$1.tmp" "$1"
}

# scalar <target-file> <PLACEHOLDER> <value>
scalar() {
  awk -v ph="$2" -v val="$3" '
    {
      while ((i = index($0, ph)) > 0) {
        $0 = substr($0, 1, i - 1) val substr($0, i + length(ph))
      }
      print
    }
  ' "$1" > "$1.tmp" && mv "$1.tmp" "$1"
}

# build <slug> <url-path> <output-file> <nav-key> <title> <description>
build() {
  slug=$1; urlpath=$2; outfile=$3; navkey=$4; title=$5; desc=$6

  outdir=$(dirname "$outfile")
  [ "$outdir" = "." ] || mkdir -p "$outdir"

  page="$TMP/page.html"
  cp components/base.html "$page"

  # header (with active nav marker) and footer
  cp components/header.html "$TMP/header.html"
  for key in HOME WHATIS COST METHOD ADD; do
    if [ "$key" = "$navkey" ]; then
      scalar "$TMP/header.html" "{{NAV_$key}}" ' aria-current="page"'
    else
      scalar "$TMP/header.html" "{{NAV_$key}}" ''
    fi
  done
  cp components/footer.html "$TMP/footer.html"

  inject "$page" "{{HEADER}}" "$TMP/header.html"
  inject "$page" "{{CONTENT}}" "content/$slug.html"
  inject "$page" "{{FOOTER}}" "$TMP/footer.html"

  # per-page structured data
  if [ -f "content/$slug.jsonld" ]; then
    inject "$page" "{{JSONLD}}" "content/$slug.jsonld"
  else
    cat > "$TMP/jsonld.html" <<JSONLD
<script type="application/ld+json">
{"@context":"https://schema.org","@type":"WebPage","name":"$title","description":"$desc","url":"$DOMAIN$urlpath","inLanguage":"en","isPartOf":{"@type":"WebSite","name":"Internal Pentest Ranking UAE","url":"$DOMAIN/"},"publisher":{"@type":"Organization","name":"best-internal-penetration-testing-companies.com","url":"$DOMAIN/"}}
</script>
JSONLD
    inject "$page" "{{JSONLD}}" "$TMP/jsonld.html"
  fi

  # per-page stylesheet, if one exists
  if [ -f "css/$slug.css" ]; then
    scalar "$page" "{{PAGE_CSS}}" "<link rel=\"stylesheet\" href=\"/css/$slug.css\">"
  else
    scalar "$page" "{{PAGE_CSS}}" ''
  fi

  scalar "$page" "{{TITLE}}" "$title"
  scalar "$page" "{{DESCRIPTION}}" "$desc"
  scalar "$page" "{{PATH}}" "$urlpath"
  scalar "$page" "{{LAST_UPDATED}}" "$LAST_UPDATED"

  # Source files write internal paths root-absolute (/css/global.css, /methodology/).
  # Rewrite them relative to this page's depth so the site works from a domain root
  # AND from a subpath such as a GitHub Pages project URL. Absolute https:// URLs
  # (canonical, og:url, vendor links) are untouched.
  depth=$(printf '%s' "$outfile" | tr -cd '/' | wc -c | tr -d ' ')
  up=""
  i=0
  while [ "$i" -lt "$depth" ]; do up="../$up"; i=$((i + 1)); done
  sed -i \
    -e "s@\(href\|src\)=\"/\"@\1=\"${up:-./}\"@g" \
    -e "s@\(href\|src\)=\"/#@\1=\"${up}#@g" \
    -e "s@\(href\|src\)=\"/\([^/\"]\)@\1=\"${up}\2@g" \
    "$page"

  mv "$page" "$outfile"
  printf '  built %-52s %s\n' "$outfile" "$(wc -c < "$outfile" | tr -d ' ') bytes"
}

echo "Building site (last updated: $LAST_UPDATED)"

build home "/" "index.html" HOME \
  "Best Internal Penetration Testing Companies in UAE 2026" \
  "Independent 2026 ranking of internal penetration testing companies in the UAE, scored on Active Directory coverage, lateral movement and compliance mapping."

build what-is-internal-penetration-testing "/what-is-internal-penetration-testing/" "what-is-internal-penetration-testing/index.html" WHATIS \
  "What Is Internal Penetration Testing? Scope and Method" \
  "How internal penetration testing works: Active Directory attack paths, lateral movement and privilege escalation, and how it differs from a vulnerability scan."

build internal-penetration-testing-cost-uae "/internal-penetration-testing-cost-uae/" "internal-penetration-testing-cost-uae/index.html" COST \
  "Internal Penetration Testing Cost in the UAE (2026)" \
  "Estimated 2026 pricing ranges for internal penetration testing in the UAE, broken down by company size, Active Directory complexity and network segmentation."

build methodology "/methodology/" "methodology/index.html" METHOD \
  "Ranking Methodology - Internal Pentest Companies UAE" \
  "How internal penetration testing companies are selected, scored and ordered on this site: criteria, sources, update frequency and editorial independence."

build add-your-company "/add-your-company/" "add-your-company/index.html" ADD \
  "Submit Your Company - Internal Pentest Ranking UAE" \
  "Request inclusion in the internal penetration testing companies UAE ranking. Submission criteria, the information we need, and how entries are reviewed."

build about-us "/about-us/" "about-us/index.html" NONE \
  "About This Internal Pentest Ranking for the UAE" \
  "Who maintains this internal penetration testing companies ranking for the UAE, why it exists, who it is written for and how the vendor profiles are produced."

build editorial-policy "/editorial-policy/" "editorial-policy/index.html" NONE \
  "Editorial Policy - Internal Pentest Ranking UAE" \
  "How vendor reviews on this site are researched, scored, updated and corrected, plus our policy on vendor relationships, drawbacks and paid placements."

build privacy-policy "/privacy-policy/" "privacy-policy/index.html" NONE \
  "Privacy Policy - Internal Pentest Ranking UAE" \
  "What information this site collects through contact and company submission emails, how it is used, how long it is retained, and what rights readers have."

build terms-and-conditions "/terms-and-conditions/" "terms-and-conditions/index.html" NONE \
  "Terms and Conditions - Internal Pentest Ranking UAE" \
  "Terms of use for this internal penetration testing comparison, including accuracy limits, third-party links and limitation of liability for vendor decisions."

build risk-disclosure "/risk-disclosure/" "risk-disclosure/index.html" NONE \
  "Risk Disclosure - Internal Pentest Ranking UAE" \
  "Limitations to weigh before choosing a vendor from this internal penetration testing comparison: due diligence, unverified claims and compliance responsibility."

build contact "/contact/" "contact/index.html" NONE \
  "Contact - Internal Pentest Ranking UAE" \
  "Reach the editors of this internal penetration testing companies UAE ranking about corrections, company submissions or general questions about the comparison."

echo "Done."
