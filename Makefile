# Build the handbook. Requires pandoc, weasyprint, python3 with PyYAML.
DATE := $(shell date '+%B %-d, %Y')
VERSION := $(shell python3 -c "import yaml;print(yaml.safe_load(open('data.yml'))['version'])")
PANDOC := pandoc --from gfm+smart --toc --toc-depth=2 -M title="Troop 201 Handbook for Parents and Scouts" -M subtitle="Version $(VERSION)" -M date="$(DATE)" -H dist/version.html -B build/cover.html --resource-path=. --css style/handbook.css

.PHONY: all site pdf clean
all: site

dist/handbook.md: content/*.md data.yml build/render.py
	@mkdir -p dist
	echo '<style>@page { @bottom-left { content: "Troop 201 Handbook · Version $(VERSION)"; font: 9pt Helvetica, sans-serif; } }</style>' > dist/version.html
	python3 build/render.py > $@

site: dist/site/index.html dist/site/handbook.pdf

dist/site/index.html: dist/handbook.md style/handbook.css build/cover.html images/jenkintown-scouting-logo.png
	@mkdir -p dist/site
	$(PANDOC) -s --embed-resources -o $@ dist/handbook.md

dist/site/handbook.pdf: dist/site/index.html
	weasyprint -q dist/site/index.html $@

clean:
	rm -rf dist
