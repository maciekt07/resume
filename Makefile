.PHONY: all pdf txt watch format clean release help

.DEFAULT_GOAL := help

DOC := resume
LATEXMK := latexmk -xelatex -synctex=1 -interaction=nonstopmode -halt-on-error -file-line-error

all: pdf txt ## Build PDF and extracted text

pdf: ## Build resume.pdf
	$(LATEXMK) $(DOC).tex

txt: pdf ## Build PDF and extract text to resume-parsed.txt
	sh scripts/parse.sh $(DOC).pdf $(DOC)-parsed.txt

watch: ## Rebuild continuously on change
	$(LATEXMK) -pvc -view=none $(DOC).tex

format: ## Format resume.tex and resume.sty with latexindent
	latexindent -s -l -m -w -y="onlyOneBackUp: 1, backupExtension: .bak0" $(DOC).tex $(DOC).sty

clean: ## Remove build artifacts
	latexmk -C $(DOC).tex
	rm -f $(DOC)-parsed.txt *.bak0

release: ## Tag and push a release
	sh scripts/release.sh

help: ## Show this help
	@awk 'BEGIN {FS = ":.*## "} /^[a-zA-Z_-]+:.*## / {printf "  \033[36m%-8s\033[0m %s\n", $$1, $$2}' $(MAKEFILE_LIST)
