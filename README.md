# swissthesis

A LaTeX thesis class with a Swiss-style layout: a grotesque sans-serif
face, ragged-right text in two columns on a 4 mm baseline grid, light
accent-coloured headings, dark chapter-opener pages and a decorative
stripe along the page edge. It suits paper-based (cumulative) PhD
theses: each chapter opener can carry the publication reference, the
author list and the affiliations, and every chapter has its own
reference list.

![Preview](docs/preview.png)

See [`docs/example.pdf`](docs/example.pdf) for the compiled example.

## Using it on Overleaf

1. Download this repository as a zip (**Code → Download ZIP**).
2. In Overleaf: **New Project → Upload Project**, and choose the zip.
3. The included `latexmkrc` makes Overleaf compile with **XeLaTeX** and
   Biber. If it doesn't, set **Menu → Compiler → XeLaTeX** (LuaLaTeX
   also works).

pdfLaTeX also compiles, but it falls back to Helvetica, without the
light weights the design relies on.

## Building locally

```sh
latexmk -r latexmkrc main.tex
```

You need TeX Live 2023 or newer (or MiKTeX) with XeLaTeX and Biber. The
Inter fonts are bundled in `fonts/`, so you don't need to install
anything else. A GitHub Action (`.github/workflows/build.yml`) builds
the PDF on every push and attaches it as an artifact.

## Files

```
main.tex                  example document: start here
swissthesis.cls           the class
references.bib            example bibliography
frontmatter/              preface, outline
chapters/                 one file per chapter
backmatter/               summaries, acknowledgements, publications, CV
figures/                  put your figures here
fonts/                    Inter (SIL Open Font Licence)
latexmkrc                 build settings (XeLaTeX + Biber)
```

## Class options

```latex
\documentclass[paper=thesis, twocolumn=true, edgestrip=true]{swissthesis}
```

| Option           | Default   | Effect |
|------------------|-----------|--------|
| `paper`          | `thesis`  | `thesis` (170 × 240 mm), `b5` (176 × 250 mm) or `a4` (type scaled by 1.2) |
| `twocolumn`      | `true`    | two-column running text; `false` for one column |
| `edgestrip`      | `true`    | decorative stripe along the left edge |
| `chaptermarks`   | `true`    | chapter tab inside the stripe |
| `numbered`       | `false`   | numbered section headings |
| `openright`      | `true`    | chapters start on right-hand pages |
| `darkverso`      | `true`    | the blank page before an opener is dark |
| `biblatex`       | `true`    | load biblatex with per-chapter references |
| `language`       | `english` | babel language |
| `seed`           | `1980`    | random seed for the stripe pattern |
| `systemfonts`    | `false`   | use an installed Inter instead of `fonts/` |
| `fontpath`       | `fonts/`  | where the bundled fonts live |

## Commands

**Title matter** (preamble): `\title`, `\author`, `\translatedtitle`,
`\thesistype`, `\promotiontext`, `\supervisor{role}{names}` (repeatable),
`\imprint`. In the document: `\makecover`, `\maketitlepage`,
`\makesupervisorpage` (or `\maketitle` for all three).

**Chapters**

```latex
\chapterinfo{Journal, 2030;1:1--10}                    % publication
            {A Author\aff{1}, B Author\aff{1,2}}         % authors
            {\affil{1}{Dept., University}\affil{2}{...}} % affiliations
\chapter{Title of the article}
\label{chap:method}

\begin{summary} Abstract on its own narrow page. \end{summary}
...
\chapterreferences      % reference list for this chapter
\supplementary          % figures and tables become S1, S2, ...
```

`\chapter` without `\chapterinfo` gives a plain opener. `\part{Title}`
gives an accent-coloured page facing the next chapter opener.

**Unnumbered chapters**: `\frontchapter{Preface}`,
`\backchapter{Summary}`; with `[wide]` they are set in one column.

**Other**: `outline` environment with `\outlinepart{Part 1}{Title}` and
`\outlineentry{label}{text}` (prints the chapter's page number);
`termlist` with `\term{term}{definition}` for a glossary; `publications`
with `\pub{authors}{title}{venue}` and `\me{Your Name}` for bold;
`\colophon{text}`.

**Citations**: `\autocite{key}` gives superscript numbers, `\cite{key}`
inline numbers. References are numbered per chapter in order of
citation.

**Figures**: captions go above the content; the label is set on its own
line in the secondary colour. Use `figure*` / `table*` for page-wide
floats in two-column mode.

## Customising

Colours can be redefined after `\documentclass`:

```latex
\definecolor{thesisaccent}{HTML}{F8ABA6}         % headings, titles
\definecolor{thesissecondary}{HTML}{718F99}      % captions, stripe
\definecolor{thesissecondarylight}{HTML}{B8C7CC} % stripe
\definecolor{thesisdark}{HTML}{000000}           % opener pages
```

To use another typeface, put its `.otf` files in `fonts/` and edit the
`fontspec` block in `swissthesis.cls`. The class expects
`<Name>-Regular/Italic/Medium/MediumItalic/Light/LightItalic` files and
a display cut for large titles.

## Credits

The layout is modelled on the PhD thesis of Lude Franke, *Genome-wide
approaches towards identification of susceptibility genes in complex
diseases* (Utrecht University, 2008), designed by Clever°Franke. That
book was set in Akzidenz-Grotesk, a commercial typeface; this template
uses [Inter](https://github.com/rsms/inter) by Rasmus Andersson instead.
This is an independent re-implementation, not affiliated with the
original authors or designers.

## Licence

The class and example files are MIT-licensed (see `LICENSE`). The
bundled Inter fonts are under the SIL Open Font License 1.1
(`fonts/OFL.txt`).
