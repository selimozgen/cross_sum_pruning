# Pruning for Cross-Sum Addition in POMDPs with Multiple Objective Functions

**Authors:** Gerhard Kurz, Selim Özgen, Mübeccel Demirekler

> **Status:** Work in progress (private collaborative draft).

## Building the Paper

Compile `JAIR2.tex` with `pdflatex` and `bibtex`:

```bash
pdflatex JAIR2.tex
bibtex JAIR2
pdflatex JAIR2.tex
pdflatex JAIR2.tex
```

Or using `latexmk`:

```bash
latexmk -pdf JAIR2.tex
```

## Repository Contents

- `JAIR2.tex` — Main LaTeX manuscript
- `thesis.bib` — BibTeX references
- `jair.sty`, `theapa.sty`, `theapa.bst`, `theapa.txt` — JAIR & bibliography style files
- `figures/` — Figure sources (`.pdf`, `.eps`, `.svg`) and MATLAB plot scripts (`.m`)

## Collaboration Notes

- Compiled PDFs (`JAIR2.pdf`) and LaTeX build artifacts are gitignored to avoid merge conflicts; build locally when reviewing.
- Always run `git pull --rebase` (or work on a branch and open a Pull Request) before pushing changes.
- For new or edited paragraphs, prefer one sentence per line to keep Git diffs clean.
