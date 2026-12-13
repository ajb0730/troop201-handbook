# Design notes

## Goal
Replace the single Word file with plain-text source that is easy to review and update, renders to a good PDF, and publishes to the web automatically.

## Constraints
- The troop website is Squarespace (classic builder). Per public docs, Squarespace has no API to create or edit page content (Commerce APIs only), so CI cannot push into a Squarespace page.
- Public repo: GitHub Pages and standard Actions runners are free for public repos; Pages sites are 1 GB max, ~100 GB/month soft bandwidth; custom-workflow deploys are not subject to the 10 builds/hour soft cap.

## Proposed approach
- Source: Markdown, split into section files under `content/`; fees, meeting times and roster defined once and referenced.
- Build: pandoc (Markdown to HTML) and WeasyPrint (HTML + CSS to PDF); `Makefile` with `pdf`, `web`, `all`.
- Publish: GitHub Actions builds on push to `main` and deploys to GitHub Pages on a troop subdomain; the Squarespace site links to it. Fallback: paste the HTML into a Squarespace Code block.
- Sequence: mechanical conversion first (checkable against the docx), content fixes as separate commits.

## Decisions (2026-12-13)
1. **Layout:** section files under `content/`, concatenated by the build.
2. **Web:** GitHub Pages on a troop subdomain, deployed by GitHub Actions on push to `main`; the Squarespace site links to it.
3. **Repeated facts:** fees, meeting times, roster and payment handle live once in a YAML data file and are referenced as pandoc variables.
4. **Privacy (public repo):**
   - Youth are named as first name and last initial only (Scouting America policy for unprotected public content). Applies to award winners and to history names.
   - The Venmo link may be published. It is a variable, since the troop may move to a Venmo business profile under its own EIN.
   - Adult volunteer names (current and former, including deceased) may be published in full.
   - The informal tone of the history section is kept.

## Still open
- GitHub Pages subdomain: DNS is managed in Squarespace, so the CNAME is added there. Subdomain name still to choose (e.g. `handbook.jenkintowntroop201.org`). Then add the Actions workflow and Pages setting.
- Whether the troop moves Venmo to a business profile (committee decision, later; stay on the personal account for now).
- Logos and appendix forms (see `docs/open-items.md`).
- Content fixes from `docs/open-items.md`, as separate commits.

## Status
- 2026.1: mechanical conversion done; builds to HTML and PDF with `make`. Version appears on the cover and in the footer; changelog is the last section.
