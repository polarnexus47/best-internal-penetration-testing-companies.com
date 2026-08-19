# best-internal-penetration-testing-companies.com

Static, dependency-free ranking site for the query **best internal penetration testing companies** (UAE / MENA, English).
11 pages: the ranking homepage plus two informational pages and eight editorial / EEAT pages.

## Build

```bash
bash build.sh
```

`build.sh` assembles every page from `components/base.html` + `components/header.html` +
`content/<slug>.html` + `components/footer.html`, injects per-page `<title>`, meta description,
canonical URL and JSON-LD, and replaces `{{LAST_UPDATED}}` with the current month and year.
Header and footer exist in exactly one place each — never edit the generated `index.html` files.

Output is committed alongside the sources so the repo can be served directly by GitHub Pages
from the root of the default branch.

## Local preview

```bash
npx --yes http-server -p 4321 -c-1 .
```

## Editing content

| Change | File to edit |
|---|---|
| Page copy | `content/<slug>.html` |
| Vendor cards | `content/home.html` (identical template for all eight entries) |
| Ranking / FAQ structured data | `content/home.jsonld` |
| Title, meta description, nav state | the matching `build` call in `build.sh` |
| Navigation, brand, footer | `components/header.html`, `components/footer.html` |
| Design tokens, all styling | `css/global.css` |

After editing any `content/` or `components/` file, re-run `bash build.sh`.

## Editorial constraints

These are compliance rules, not style preferences. Read before touching vendor content.

- **No invented facts.** Certifications, client quotes, review-platform ratings and prices appear
  only where a public source states them. Where a vendor publishes nothing, the profile says
  "not published" or "confirm during scoping". Never fill a gap with a plausible claim.
- **No star ratings or review counts anywhere.** There is no verified review corpus behind them.
- **Every vendor card uses the same template**: rank, logo plate, name, one-sentence positioning,
  Services, Certifications / methodology, Region, Best fit for, two Pros, two Cons,
  "What clients typically value", website link. Same field order, comparable length.
  The entry at position 1 must never be longer, richer or more decorated than the others,
  and must never receive a badge, a highlight or its own call-to-action button.
- **All vendor and reference links are dofollow.** Adding `rel="nofollow"` to a vendor link
  breaks the mechanics of an independent comparison.
- **Pricing is always labelled as an estimate** drawn from general industry patterns, never as a
  vendor quotation.

## Design

Tokens come from `design/DESIGN.md` (Stitch export, "Sentinel Intelligence"): Inter,
teal `#006b5c` / `#00bfa5`, navy frame `#0a192f`, 1200px container, 80px section rhythm,
single 768px breakpoint. The Stitch prototype in `design/code.html` is a reference only — it
carries invented ratings and certifications and a Tailwind CDN dependency, none of which are used.

No JavaScript ships. The FAQ and RFP accordions are native `<details>`/`<summary>`;
wide tables and the attack-chain rail scroll inside their own containers on small screens.

## Vendor logos

`images/icons/` holds the two editorial role avatars (`avatar-editor.svg`,
`avatar-reviewer.svg`) plus the site favicon source. They are role illustrations, not
portraits of real people, and the alt text must keep saying so.

`images/logos/` holds official logos and site icons fetched from each vendor's own site, used
nominatively to identify the services being compared. Two plates render on a dark background
(`data-plate="dark"`) because those logos are white-on-transparent. Every plate is the same size.

## Paths and hosting

`content/` and `components/` write internal paths root-absolute (`/css/global.css`,
`/methodology/`). `build.sh` rewrites them to be relative to each page's depth on output,
so the same build serves correctly both from a domain root and from a GitHub Pages project
subpath such as `https://<user>.github.io/<repo>/`. Keep writing root-absolute paths in the
sources — the rewrite handles the rest.

Canonical URLs, `og:url`, `sitemap.xml` and `robots.txt` always point at the production
domain `best-internal-penetration-testing-companies.com`. While the site is served from a
`github.io` URL those canonicals point elsewhere, which is what you want — the preview host
should not be indexed. To serve the production domain, add a `CNAME` file containing the
bare domain and point DNS at GitHub Pages.
