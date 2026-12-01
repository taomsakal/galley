# Design notes

Galley was arrived at in three passes, each tested on the same two documents:
a real preprint (prose, eleven figures, nine tables, a supplement) and a
stress test of long equations, theorems, lists, code and footnotes
(`tests/stress.tex`).

1. **v1**, designed from first principles.
2. **v2**, built on [`arxiv.sty`](https://github.com/kourgeorge/arxiv-style)
   by George Kour, the most widely used arXiv template.
3. **v3**, Galley: the strengths of both, then refined and polished.

| | `arxiv.sty` | v1 | v2 | Galley |
|---|---|---|---|---|
| Typeface | Times, Computer Modern math | Charter, matched math | Times, matched math | Charter, matched math (Palatino, Times as options) |
| Characters per line, measured | 118 | 83 | 100 | 88 at every size and face |
| Leading | 10/11 pt | 11/14.5 pt | 11/13.6 pt | 11/14.5 pt |
| Paragraphs | spaced, flush bottom | indented, ragged bottom | spaced, flush bottom | indented, ragged bottom |
| Title | centred small caps between bars | flush left, bold | centred small caps between bars | flush left, bold |
| Author syntax | `\And` blocks | `\author[1]{}` + `\affil` | `\And` blocks | both |
| Wide material | none | `wide`, by hand | not needed | `figure*`, `table*`, `wide` |
| Overfull lines on the preprint | n/a | 13 | 2 | 0 |

## v1: first principles

Premises: a preprint is read on a screen first and on paper second; the line
is the unit of reading, so the measure is derived from the typeface and the
margins are what is left; one typeface, one accent colour, one left axis.

**Strengths.** The 83-character line at 14.5 pt leading was the only one of
the three that is comfortable for pages at a time, and the narrower block
comes up larger under fit-to-width on a laptop. Charter holds up on screens
where Times goes thin, and its matching mathematics keeps formulas the same
colour as the text. Kicker, title, authors, abstract, headings and captions
all start on one axis, with section numbers hung in the margin. The title
block is compact, so the abstract and the start of the body fit on page one.
Small things are done properly: letterspaced capitals for labels, hung
footnote numbers, hairlines instead of bars, real small caps, PDF metadata.

**Weaknesses.** It invented its own author commands, so nothing written for
`arxiv.sty` worked without edits. The narrow measure collided with the
ten-column results table (13 overfull lines) and with long equations, and the
escape hatch had an unfamiliar name. Rubric red on every link made the
reference list busy. Sizes were fixed in points, so the 10pt and 12pt class
options gave a mismatched page. It was fragile in ways users meet in the
first hour: loading `amsthm` after it was a fatal error, and three "is this
empty?" tests silently never fired. It set the paper in three more pages.

## v2: on `arxiv.sty`

Kept the interface, the centred small-caps title between bars, the "A
Preprint" line, the ruled running head and spaced paragraphs. Changed the
measure (6.5 in to 6 in), set 11 pt Times with matching mathematics, real
small caps, `microtype` instead of `\sloppy`, captions, coloured links, and a
drawn ORCID mark instead of `orcid.pdf`.

**Strengths.** Familiar to readers and to authors: an existing paper compiles
by changing one line. The wide block swallows big tables and long equations
without help. Name, affiliation and e-mail under each author is the most
informative form for two to four authors. `\thanks`, `\keywords` and
`\shorttitle` work as documented upstream.

**Weaknesses.** Still 100 characters a line; the eye loses its place on the
return sweep, and Times at 11/13.6 is dense. Spaced paragraphs on a flush
bottom put rubber between every paragraph, so pages stretch unevenly and
lists look double-spaced. A two-line title in centred small capitals is hard
to read, the bars are heavy, and a subtitle has to be faked with `\\`, which
then leaks into the PDF metadata. The title block spends a third of page one
on white space, prints "A Preprint" twice, and its centred blocks do not
scale past four authors or to shared affiliations. The `\thanks` footnote
link is broken under `hyperref` (inherited).

## What each taught the other

1. The typography of v1 and the interface of v2 are independent. Take both.
2. A narrow measure is right for prose and wrong for a ten-column table. The
   answer is not a wider page but a familiar way to let floats use the
   margins: `figure*` and `table*` already mean "full width" to every author.
3. Deriving the measure from the alphabet makes every font and size option
   give the same line. Every other dimension should be relative too.
4. Indented paragraphs on a ragged bottom give even pages; spaced paragraphs
   on a flush bottom do not.
5. Robustness is part of the design: load order, no `\sloppy`, sanitised PDF
   strings, tests against the common packages and all three engines.
6. Colour should mark what is interactive, and little else.

## v3, Galley: self-critique and refinement

The first build of v3 combined the two and was then checked against the
preprint, the stress test, the unmodified `arxiv.sty` template, and a
compatibility matrix (`tests/run.sh`: three sizes, A4, three typefaces,
`nofonts`, four citation modes, `unnumbered`, `nohyperref`, two-column,
pdfLaTeX, LuaLaTeX and XeLaTeX, with `amssymb`, `mathtools`, `siunitx`,
`subcaption`, `algorithm2e`, `listings`, TikZ and `cleveref` loaded).

Problems found and fixed:

- **Running head.** A three-line title ran off the page in the head. Long
  titles are now cut at a word with an ellipsis, with a log message
  suggesting `\shorttitle`.
- **XeLaTeX.** `microtype` cannot letterspace under XeTeX and stopped with an
  error. Labels are now set without tracking there.
- **Wide floats.** `figure*` captions ran the full 6.9 in, much harder to
  read than the text beside them. The float now grows but its caption stays
  on the measure.
- **The `wide` environment.** A display at the start of `wide` sat one empty
  line low. It now widens only the display when started inside a paragraph
  (the text carries on undisturbed) and widens text and tables when started
  between paragraphs.
- **Table spacing.** The extra row spacing for tables also loosened matrices
  in running text. It is now confined to `table` floats.
- **URLs.** `xurl` broke addresses inside words (`https://www.` / `nih.gov`).
  Addresses now break by preference after punctuation.
- **PDF metadata.** Authors written as `\And` blocks carried stray spaces, a
  title ending in "?" got a colon before the subtitle, and keywords were
  joined by " , ". All fixed.
- **Edge cases.** A document with no `\title`, an abstract with no keywords,
  keywords with no abstract, a late abstract, `\date{}`, an empty
  `\undertitle`, and `\and` between authors all behave.
- **Float pages** now start at the top of the page, like text pages.
- **Colour.** The accent became arXiv red by default, with six alternatives
  matched in lightness (CIE L\* 36 to 41) so that changing colour does not
  change the weight of the page, each at least 6:1 against white.

## Final polish

Leading of 10pt and 12pt checked against 11pt; heading space scaled to the
type size; author-block rows given air when they wrap; the title set without
hyphenation; reference lists set a size down with or without `natbib`;
section numbers sit un-hung in two-column mode so they do not fall into the
gutter.

## v1.1 refinements

A full template audit and test pass on TeX Live 2025 (plus lessons from
typesetting the full S-index preprint) surfaced concrete edge cases and
quiet-corner inconsistencies, all fixed in v1.1:

- **Measure.** Widened slightly from 2.8 to 2.95 lowercase alphabets (~88
  characters per line; 5.68 in text with 1.41 in side margins on US Letter at
  11pt Charter) so the side margins sit in proportion with the 1.30 in bottom
  margin while keeping comfortable line tracking and room for hung numbers.
- **Math-safe running head and dynamic `\headeright`.** Long titles
  containing inline math with spaces (`$O(n \log n)$`, `\(L^2(\mathbb{R}^d)\)`)
  or `\\[..]` no longer crash word truncation, and `\gly@headmax` now
  subtracts the measured width of `\headeright` instead of hardcoding
  `0.7\textwidth`.
- **`wide` with `multline`.** Removing the duplicate `\@totalleftmargin`
  shift in horizontal mode keeps `equation`, `align`, `gather` and `multline`
  identically aligned in both horizontal and vertical mode.
- **`nofonts` and package hygiene.** `amsmath`, `amsthm` and pdfLaTeX `T1`
  encoding now always load; under `nofonts`, a user font loaded after
  `galley` is re-measured at `begindocument/before` (unless `\geometry` was
  overridden). Pre-loading `natbib`, `microtype` or `hyperref` with custom
  options no longer causes option clashes.
- **One true left axis.** Affiliation marks and footnote numbers now hang in
  the left margin in single-column mode (solving `10+` affiliation collisions
  and wrapped-line snap-back), `subsubsection` numbers stay upright in the
  margin, and opening text after an abstract-less `\maketitle` starts flush
  left. `\@thanks` runs before `\addvspace{16\gly@u}` so it no longer doubles
  the space above `abstract`.
- **Quiet navigation and end matter.** Table-of-contents links accent page
  numbers only (`linktoc=page`); bibliographies are set ragged-right with
  grey URLs; URLs break before dots and hyphens (Chicago rule) by safely
  appending to `\UrlSpecials` with a higher mid-word penalty (`9500`); and
  the `declarations` environment handles end-matter statements cleanly.
- **Engine polish.** Loading math fonts before OpenType text packages under
  LuaLaTeX/XeLaTeX removes `OT1/XCharter(0)` warnings; `sourcesanspro` and
  `sourcecodepro` pair with Charter on Unicode engines; `\orcid` scales with
  `\gly@u`, works prefix or suffix, and uses `\sffamily\bfseries`; `beramono`
  sits at `.81` with `\small` verbatim blocks; tracked-cap labels tighten
  from `90` to `70`; and `\gly@afterabstract` matches `\end`'s exact trailing
  conditional so other hooks on `env/abstract/after` pass through untouched.

## Known limits

- Tested with TeX Live 2023 and 2025. The one kernel-dependent feature
  (picking up `\keywords` written after `\end{abstract}`) detects the kernel
  and, if it does not recognise it, prints the keywords just below the
  abstract instead.
- Two-column mode works but is not the design's purpose.
- `\And` author blocks suit two to four authors; use `\author[..]` and
  `\affil` beyond that.
