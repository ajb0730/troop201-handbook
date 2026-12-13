# Design notes

## Goal
Replace the single Word file with plain-text source that is easy to review and update, renders to a good PDF, and publishes to the web automatically.

## Constraints
- The troop website is Squarespace (classic builder). Per public docs, Squarespace has no API to create or edit page content (Commerce APIs only), so CI cannot push into a Squarespace page.
- Public repo: GitHub Pages and standard Actions runners are free for public repos; Pages sites are 1 GB max, ~100 GB/month soft bandwidth; custom-workflow deploys are not subject to the 10 builds/hour soft cap.

## Approach
- Source: Markdown, split into section files under `content/`; fees, meeting times and roster defined once and referenced.
- Build: pandoc (Markdown to HTML) and WeasyPrint (HTML + CSS to PDF); `make` builds `dist/site/index.html` and `dist/site/handbook.pdf`.
- Publish: GitHub Actions builds every PR, and every merge to `main` deploys to GitHub Pages at `handbook.jenkintowntroop201.org`; the Squarespace site links to it. A merge that bumps `version` in `data.yml` also tags a release with the PDF attached.
- History: the mechanical conversion from the Word file came first (checkable against the docx), then content fixes, reviewed one item at a time.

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
- Link the Squarespace site to the handbook (owner's step).
- Whether the troop moves Venmo to a business profile (committee decision; stay on the personal account for now). Tracked in issue #12.
- A new Troop Resource Survey form. Tracked in issue #23.

## Status
- The handbook is published and versioned; see the changelog (the last section of the handbook) for the current version and its history.
- The conversion and the content review of the Word handbook are done. Outstanding work is tracked as GitHub issues.
