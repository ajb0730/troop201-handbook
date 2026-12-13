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

## Open decisions
1. Section files vs one file.
2. Web: GitHub Pages on a subdomain (automatic, indexed by Google, not by Squarespace site search) vs manual paste into a Code block (on-site search, manual) vs Pages content fetched into a Code block.
3. Who manages DNS for the troop domain.
4. Template fees and roster, or plain text.
5. Privacy: whether volunteer names, youth award winners and the Venmo link belong in a public repo.

## Content review
Findings from the review of the current handbook will be added as `docs/review.md` once the privacy decision is made.
