# Galley

**A preprint style for arXiv.** One column, a line you can read, mathematics
that matches the text, and a quiet page. One file, standard TeX Live fonts,
and the same commands as the popular
[`arxiv.sty`](https://github.com/kourgeorge/arxiv-style).

<p align="center">
  <img src="docs/page-1.png" width="49%" alt="First page of the template">
  <img src="docs/page-2.png" width="49%" alt="A later page with a wide figure">
</p>

## Quick start

```latex
\pdfoutput=1                     % for arXiv pdfLaTeX (remove for XeLaTeX)
\documentclass[11pt]{article}
\usepackage{galley}

\title{Your Title}
\subtitle{An optional subtitle}
\author[1,*]{First Author}
\author[2]{Second Author}
\affil[1]{First Institution}
\affil[2]{Second Institution}
\affil[*]{Correspondence: \email{first@example.org}}

\begin{document}
\maketitle
\begin{abstract}
...
\end{abstract}
\keywords{one \and two \and three}
...
\end{document}
```

`template.tex` is a complete example and the manual; `template.pdf` is what
it produces. Build it with

```
pdflatex template && bibtex template && pdflatex template && pdflatex template
```

## What it does

- **A readable line.** The text block is 2.95 lowercase alphabets of the body
  face wide, about 88 characters, whatever the type size or typeface. Common
  set-ups run to 97 (`article` with one-inch margins) or 118 (`arxiv.sty`).
- **Matched mathematics.** Charter by default, with Palatino and Times as
  options, each with a math font designed for it.
- **Wide material when it is needed.** `figure*` and `table*` grow into both
  margins, with the caption kept on the measure. The `wide` environment does
  the same for an equation or a table in the running text.
- **One axis, one colour.** Everything starts on the left edge of the text;
  section numbers, affiliation marks and footnote numbers hang in the margin.
  The accent marks interactive elements and a few small labels; reference-list
  URLs are set in grey and table-of-contents links accent page numbers only.
- **A complete title page.** Subtitle, any number of authors with shared
  affiliations, ORCID marks without an image file, keywords inside the
  abstract block, and PDF title, author and keyword metadata filled in
  automatically.
- **Drop-in for `arxiv.sty`.** `\keywords{a \and b}`, `\And`, `\AND`,
  `\thanks`, `\shorttitle`, `\headeright` and `\undertitle` work as before.
  The `template.tex` of `arxiv.sty` compiles unchanged after swapping the
  package name.
- **End matter and supplements.** The `declarations` environment sets run-in
  statements (contributions, funding, competing interests, code/data
  availability), and `\supplement` numbers the figures, tables and equations
  that follow as S1, S2, ...

## Options

| Option | Effect |
|---|---|
| `charter` (default), `palatino`, `times` | typeface, with matching mathematics |
| `nofonts` | keep Computer Modern, or load your own |
| `red` (default), `orange`, `green`, `teal`, `blue`, `purple`, `gray` | accent colour |
| `numbers` (default), `super`, `authoryear` | citation style (`natbib`) |
| `nonatbib` | do not load `natbib`, e.g. to use `biblatex` |
| `unnumbered` | headings without numbers |
| `nohyperref` | do not load `hyperref` |

The accent colours are matched in lightness, so switching colour does not
change how heavy the page looks, and each has at least 6:1 contrast against
white. Any other colour: `\definecolor{accent}{HTML}{1B4B82}` after loading.

Class options work as usual: `10pt`, `11pt`, `12pt`, `a4paper`. The style
loads `amsmath`, `amsthm`, `graphicx`, `booktabs`, `caption`, `natbib`,
`xcolor` and `hyperref`. Load packages that take custom options (or must
precede `hyperref`, such as `algorithm` or `footmisc`) before `galley`, and
packages such as `cleveref` after it. With `nofonts`, a text font loaded
after `galley` still gets the 2.95-alphabet measure automatically unless you
override `\geometry`.

## Submitting to arXiv

Upload your `.tex` file, `galley.sty`, your figures, and your `.bib` file if
you use BibTeX (arXiv now processes `.bib` files itself). Keep `\pdfoutput=1`
in the first lines. Every font the style uses ships with TeX Live, so nothing
else is needed.

## Files

| | |
|---|---|
| `galley.sty` | the style |
| `template.tex`, `template.pdf` | example document and manual |
| `references.bib` | bibliography for the example |
| `figures/` | figures for the example, with their TikZ sources |
| `DESIGN.md` | how the design was reached, with critiques of the drafts |
| `tests/` | stress test and compatibility matrix (`bash tests/run.sh`) |

## Compatibility

Tested with TeX Live 2023 and 2025 under pdfLaTeX, LuaLaTeX and XeLaTeX,
with `amssymb`, `mathtools`, `siunitx`, `subcaption`, `algorithm`,
`algorithm2e`, `listings`, TikZ and `cleveref`. arXiv's default compiler is
TeX Live 2025.

## Credits

The interface and title-page footnote handling follow
[`arxiv.sty`](https://github.com/kourgeorge/arxiv-style) by George Kour.
MIT License; see `LICENSE`.
