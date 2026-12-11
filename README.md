# Galley

A single-column LaTeX preprint style for arXiv. Galley sets lines to a comfortable reading width (about 88 characters), pairs text with matching math fonts, and keeps the page uncluttered. Everything lives in one `.sty` file using standard TeX Live fonts, and it works as a drop-in replacement for [`arxiv.sty`](https://github.com/kourgeorge/arxiv-style).

<p align="center">
  <img src="docs/page-1.png" width="49%" alt="First page of the Galley template">
  <img src="docs/page-2.png" width="49%" alt="Second page showing line-length comparison and a wide figure">
</p>

See [`template.pdf`](template.pdf) for the full rendered example and manual, or [*How Many Researchers Has Your Data Enabled?*](https://arxiv.org/abs/2612.00788) ([PDF](https://arxiv.org/pdf/2612.00788)) for a full-length paper typeset with Galley.

**Author's Note:** *This template and corresponding materials were designed and generated almost entirely by a mixture of LLMs (Claude Opus 5.5, Gemini Neon, Gemini Carbon) with some  human direction. Please use with skepticism.*

## Quick start

Copy [`galley.sty`](galley.sty) into your project folder (or upload it to Overleaf) and load it after `\documentclass`:

```latex
\pdfoutput=1                     % tells arXiv to use pdfLaTeX (omit for LuaLaTeX or XeLaTeX)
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

**Switching from `arxiv.sty`?** Replace `\usepackage{arxiv}` with `\usepackage{galley}`. Existing `\And`, `\AND`, `\thanks`, `\keywords`, `\shorttitle`, `\headeright`, and `\undertitle` commands work as before (`arxiv.sty`'s `template.tex` compiles unchanged).

To compile the included example locally:

```sh
pdflatex template && bibtex template && pdflatex template && pdflatex template
```

## Why Galley

- **Readable line length.** The text column is 2.95 lowercase alphabets wide (about 88 characters per line) at every point size and font option. By comparison, `article` with 1-inch margins runs to 97 characters, and `arxiv.sty` runs to 118.
- **Matched math fonts.** Charter (`XCharter` + `newtxmath`) is the default, with Palatino and Times as options. Every choice uses a math font designed for that typeface so equations match the weight of the surrounding prose.
- **Wide figures, tables, and equations.** In single-column mode, `figure*` and `table*` expand symmetrically into both margins while captions stay at body width. The `wide` environment does the same for long equations or inline tables.
- **Ragged table cells.** Paragraph cells (`p`, `m`, `b`, and `tabularx`'s `X`) are set ragged right, since a cell is too narrow to justify without uneven word spaces. A `>{\centering\arraybackslash}` column still overrides it.
- **Clean alignment and restrained color.** Title, authors, abstract, headings, and captions align to one left edge, with section numbers, affiliation marks, and footnote numbers hanging in the margin. A single accent color marks links and small labels; reference URLs stay gray, and table-of-contents links color page numbers only.
- **Automatic PDF metadata and running heads.** Title, subtitle, authors, and keywords are written to the PDF metadata automatically. Titles too long for the running head are truncated at a word boundary (even with inline math), with a log reminder to set `\shorttitle`.

## Options

Pass options to `\usepackage[...]{galley}`:

| Option | Effect |
|---|---|
| `charter` (default), `palatino`, `times` | Typeface with matching math font |
| `nofonts` | Keep Computer Modern, or load your own fonts |
| `red` (default), `orange`, `green`, `teal`, `blue`, `purple`, `gray` | Accent color |
| `numbers` (default), `super`, `authoryear` | Citation style via `natbib` |
| `nonatbib` | Skip `natbib` (for example, to use `biblatex`) |
| `unnumbered` | Omit section numbers |
| `nohyperref` | Skip `hyperref` |

The seven built-in accent colors are matched in perceived lightness so switching colors does not make the page look heavier or lighter, and each has at least a 6:1 contrast ratio against white. For a custom color, add `\definecolor{accent}{HTML}{1B4B82}` after loading `galley`.

Standard class options (`10pt`, `11pt`, `12pt`, `a4paper`) scale all spacing proportionally; `11pt` is recommended.

Galley loads `amsmath`, `amsthm`, `graphicx`, `booktabs`, `caption`, `geometry`, `microtype`, `natbib`, `xcolor`, and `hyperref`. A preamble written for another class can usually stay as it is:

- `hyperref`, `geometry`, `microtype`, and `natbib` may be loaded again after `galley` with options of their own. The options are applied on top of Galley's settings, as `\hypersetup`, `\geometry`, `\microtypesetup`, and natbib's citation style. For example, `\usepackage[linkcolor=blue]{hyperref}` turns links blue.
- `xcolor` and `caption` accept later options themselves.
- For the other packages Galley loads (`amsmath`, `graphicx`, the fonts, and so on), options they were already loaded with are accepted, as is `url`'s `hyphens` (Galley's URLs already break at hyphens). Other options stop with an error that says to load the package before `galley`. Options that only take effect when a package is first loaded (such as `amsmath`'s `fleqn` or natbib's `nobibstyle`) also belong before `galley`.
- `\let\proof\relax` before `\usepackage{amsthm}`, a common way to undo a class's proof environment, keeps amsthm's `proof`.
- If the preamble sets `\textwidth` by hand (an old margin block), the setting is kept and Galley warns that its measure was replaced.

Load packages that must precede `hyperref` (such as `algorithm` or `footmisc`) before `galley`, and `cleveref` after it. With `nofonts`, a text font loaded after `galley` still gets the 2.95-alphabet width automatically unless you override `\geometry`.

## Commands and environments

| Command / Environment | Usage |
|---|---|
| `\subtitle{...}` | Subtitle below the title |
| `\author[1,*]{Name}`, `\affil[1]{...}` | Authors and shared affiliations (or use `arxiv.sty` `\And` / `\AND` blocks for 2–4 authors) |
| `\email{...}` | Clickable `mailto:` link |
| `\orcid{0000-0000-0000-0000}` | Linked vector ORCID iD badge; works before or after a name, no image file needed |
| `\keywords{a \and b \and c}` | Works in the preamble, inside `abstract`, or right after it; always typeset inside the abstract block |
| `\undertitle`, `\headeright`, `\shorttitle` | Override with `\renewcommand`; the first two default to `Preprint` (use `{}` to hide) |
| `figure*`, `table*` | Expand floats symmetrically into both margins while keeping captions at body width |
| `wide` | Widens a long equation (inside a paragraph) or a table/block (between paragraphs) |
| `declarations` | Run-in end-matter statements using `\item[Label]` (funding, contributions, code availability) |
| `\supplement` | Starts a new page and numbers following sections, figures, tables, and equations as `S1`, `S2`, ... |
| `\chapternumber{2}` | Numbers sections, figures, tables, and equations `2.1`, `2.2`, ..., for a chapter of a thesis or book set as a preprint |

## Submitting to arXiv

Upload your `.tex` file, `galley.sty`, your figures, and your `.bib` file if you use BibTeX (arXiv processes `.bib` files directly). Keep `\pdfoutput=1` within the first five lines of your main `.tex` file so arXiv compiles with pdfLaTeX. Every font Galley uses ships with TeX Live, so no extra font files are needed.

## Compatibility

Tested on TeX Live 2023 and 2025 with pdfLaTeX, LuaLaTeX, and XeLaTeX, alongside `amssymb`, `mathtools`, `siunitx`, `subcaption`, `algorithm2e`, `listings`, TikZ, and `cleveref`. arXiv compiles with TeX Live 2025 by default.

## Files

| File | Contents |
|---|---|
| [`galley.sty`](galley.sty) | The style file |
| [`template.tex`](template.tex), [`template.pdf`](template.pdf) | Example document and manual |
| [`references.bib`](references.bib) | Sample bibliography for the template |
| [`figures/`](figures/) | Example figures and their TikZ sources |
| [`DESIGN.md`](DESIGN.md) | Design rationale and revision notes |
| [`tests/`](tests/) | Stress tests and compatibility matrix (`bash tests/run.sh`) |

## Credits and license

The compatible interface and title-page footnote handling are adapted from [`arxiv.sty`](https://github.com/kourgeorge/arxiv-style) by George Kour. Released under the [MIT License](LICENSE).
