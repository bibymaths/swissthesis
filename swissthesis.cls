%% swissthesis.cls
%% A two-column, Swiss-style thesis class: grotesque sans, baseline grid,
%% ragged-right text, light coloured headings, dark chapter-opener pages
%% and an optional decorative edge strip.
%%
%% Compile with LuaLaTeX (recommended) or XeLaTeX, and Biber.
%%
%% Released under the MIT licence (see LICENSE). The bundled Inter fonts
%% are under the SIL Open Font Licence 1.1 (see fonts/OFL.txt).
\NeedsTeXFormat{LaTeX2e}[2022/11/01]
\ProvidesClass{swissthesis}[2026/12/26 v1.0 Swiss-style two-column thesis class]

% ---------------------------------------------------------------------------
%  Options
% ---------------------------------------------------------------------------
\DeclareKeys[swissthesis]{
  paper         .store    = \st@paper,       % thesis (170x240 mm) | a4 | b5
  twocolumn     .if       = st@twocol,       % two-column running text
  edgestrip     .if       = st@strip,        % decorative stripe on left edge
  chaptermarks  .if       = st@marks,        % chapter tabs inside the stripe
  numbered      .if       = st@numbered,     % numbered sections
  biblatex      .if       = st@bib,          % load biblatex (per-chapter refs)
  systemfonts   .if       = st@sysfonts,     % use installed Inter, not ./fonts
  fontpath      .store    = \st@fontpath,
  language      .store    = \st@language,
  seed          .store    = \st@seed,        % random seed for the stripe
  openright     .if       = st@openright,    % chapters start on right pages
  darkverso     .if       = st@darkverso,    % blank page before opener is dark
}
\SetKeys[swissthesis]{
  paper=thesis, twocolumn=true, edgestrip=true, chaptermarks=true,
  numbered=false, biblatex=true, systemfonts=false, fontpath=fonts/,
  language=english, seed=1980, openright=true, darkverso=true,
}
\DeclareUnknownKeyHandler[swissthesis]{\PassOptionsToClass{\CurrentOption}{book}}
\ProcessKeyOptions[swissthesis]

\LoadClass[10pt,oneside,openany]{book}

% ---------------------------------------------------------------------------
%  Packages
% ---------------------------------------------------------------------------
\RequirePackage{iftex}
\RequirePackage{xcolor}
\RequirePackage{graphicx}
\RequirePackage{calc}
\RequirePackage{etoolbox}
\RequirePackage{ragged2e}
\RequirePackage{titlesec}
\RequirePackage{titletoc}
\RequirePackage{fancyhdr}
\RequirePackage{eso-pic}
\RequirePackage{tikz}
\RequirePackage{caption}
\RequirePackage{enumitem}
\RequirePackage{booktabs}
\RequirePackage{lmodern}% scalable maths fonts
\RequirePackage{amsmath,amssymb}
\RequirePackage[\st@language]{babel}

% ---------------------------------------------------------------------------
%  Colours  (redefine any of these in your preamble with \definecolor)
% ---------------------------------------------------------------------------
\definecolor{thesisaccent}{HTML}{F8ABA6}         % headings, chapter titles
\definecolor{thesissecondary}{HTML}{718F99}      % figure labels, stripe
\definecolor{thesissecondarylight}{HTML}{B8C7CC} % stripe
\definecolor{thesisdark}{HTML}{000000}           % opener / title pages
\definecolor{thesistext}{HTML}{000000}           % body text

% ---------------------------------------------------------------------------
%  Size presets: base size / baseline grid
% ---------------------------------------------------------------------------
\def\st@thesis{thesis}\def\st@afour{a4}\def\st@bfive{b5}
\ifx\st@paper\st@afour
  \def\st@s{1.2}
\else
  \def\st@s{1}
\fi
\def\st@fs#1#2{\fontsize{\fpeval{#1*\st@s}}{\fpeval{#2*\st@s}}\selectfont}

% body: 8.5 pt on an 11.34 pt (= 4 mm) grid for the 170x240 mm page
\renewcommand\normalsize{%
  \@setfontsize\normalsize{\fpeval{8.5*\st@s}}{\fpeval{11.34*\st@s}}%
  \abovedisplayskip 0.5\baselineskip \@plus 2pt
  \belowdisplayskip \abovedisplayskip
  \abovedisplayshortskip \z@ \@plus 2pt
  \belowdisplayshortskip 0.5\baselineskip \@plus 2pt
  \let\@listi\@listI}
\renewcommand\small       {\@setfontsize\small       {\fpeval{7.5*\st@s}}{\fpeval{11.34*\st@s}}}
\renewcommand\footnotesize{\@setfontsize\footnotesize{\fpeval{6.5*\st@s}}{\fpeval{9.45*\st@s}}}
\renewcommand\scriptsize  {\@setfontsize\scriptsize  {\fpeval{5.5*\st@s}}{\fpeval{7*\st@s}}}
\renewcommand\tiny        {\@setfontsize\tiny        {\fpeval{5*\st@s}}{\fpeval{6*\st@s}}}
\renewcommand\large       {\@setfontsize\large       {\fpeval{11*\st@s}}{\fpeval{13.6*\st@s}}}
\renewcommand\Large       {\@setfontsize\Large       {\fpeval{14*\st@s}}{\fpeval{17*\st@s}}}
\renewcommand\LARGE       {\@setfontsize\LARGE       {\fpeval{26*\st@s}}{\fpeval{34.02*\st@s}}}
\renewcommand\huge        {\@setfontsize\huge        {\fpeval{32*\st@s}}{\fpeval{45.36*\st@s}}}
\renewcommand\Huge        {\@setfontsize\Huge        {\fpeval{44*\st@s}}{\fpeval{56.7*\st@s}}}
\normalsize

% ---------------------------------------------------------------------------
%  Page geometry
% ---------------------------------------------------------------------------
\setlength\topskip{\baselineskip}
\ifx\st@paper\st@afour
  \RequirePackage[a4paper, left=56mm, textwidth=142mm, top=14mm,
    textheight=\dimexpr 53\baselineskip+\topskip\relax,
    headheight=0pt, headsep=0pt, footskip=\baselineskip,
    marginparwidth=40mm, marginparsep=5mm, columnsep=5mm]{geometry}
  \def\st@footx{12mm}\def\st@stripx{0mm}\def\st@stripw{9mm}
\else\ifx\st@paper\st@bfive
  \RequirePackage[paperwidth=176mm, paperheight=250mm, left=44mm,
    textwidth=124mm, top=11mm,
    textheight=\dimexpr 55\baselineskip+\topskip\relax,
    headheight=0pt, headsep=0pt, footskip=\baselineskip,
    marginparwidth=30mm, marginparsep=4mm, columnsep=3.6mm]{geometry}
  \def\st@footx{8.5mm}\def\st@stripx{0mm}\def\st@stripw{6.5mm}
\else
  \RequirePackage[paperwidth=170mm, paperheight=240mm, left=42.8mm,
    textwidth=119.5mm, top=10mm,
    textheight=\dimexpr 53\baselineskip+\topskip\relax,
    headheight=0pt, headsep=0pt, footskip=\baselineskip,
    marginparwidth=30mm, marginparsep=4mm, columnsep=3.6mm]{geometry}
  \def\st@footx{8.5mm}\def\st@stripx{0mm}\def\st@stripw{6.5mm}
\fi\fi
\reversemarginpar
\raggedbottom

% ---------------------------------------------------------------------------
%  Fonts
% ---------------------------------------------------------------------------
\ifPDFTeX
  \ClassWarningNoLine{swissthesis}{%
    pdfLaTeX detected. The intended fonts need LuaLaTeX or XeLaTeX.\MessageBreak
    Falling back to Helvetica (in Overleaf: Menu > Compiler > LuaLaTeX)}
  \RequirePackage[T1]{fontenc}
  \RequirePackage[scaled=0.92]{helvet}
  \renewcommand\familydefault{\sfdefault}
  \newcommand\lightfont{}
  \newcommand\displayfont{}
\else
  \RequirePackage{fontspec}
  \ifst@sysfonts
    \def\st@fontopts{}
  \else
    \edef\st@fontopts{Path=\st@fontpath,Extension=.otf,}
  \fi
  % Text face (regular / italic, medium used as "bold")
  \expandafter\setmainfont\expandafter[\st@fontopts
      UprightFont=*-Regular, ItalicFont=*-Italic,
      BoldFont=*-Medium, BoldItalicFont=*-MediumItalic,
      Ligatures=TeX]{Inter}
  \expandafter\setsansfont\expandafter[\st@fontopts
      UprightFont=*-Regular, ItalicFont=*-Italic,
      BoldFont=*-Medium, BoldItalicFont=*-MediumItalic,
      Ligatures=TeX]{Inter}
  % Light face for headings and captions
  \expandafter\newfontfamily\expandafter\st@light\expandafter[\st@fontopts
      UprightFont=*-Light, ItalicFont=*-LightItalic,
      BoldFont=*-Regular, BoldItalicFont=*-Italic]{Inter}
  % Display cut for large titles
  \expandafter\newfontfamily\expandafter\st@display\expandafter[\st@fontopts
      UprightFont=*-Light, ItalicFont=*-LightItalic,
      BoldFont=*-Light, BoldItalicFont=*-LightItalic]{InterDisplay}
  \newcommand\lightfont{\st@light}
  \newcommand\displayfont{\st@display}
\fi
\newcommand\medfont{\bfseries}
% sans-serif letters and digits in maths, to match the text face
\IfFileExists{mathastext.sty}{\RequirePackage[italic]{mathastext}}{}

% ---------------------------------------------------------------------------
%  Paragraphs: ragged right, no indent, one empty grid line between
% ---------------------------------------------------------------------------
\setlength\parindent{0pt}
\setlength\parskip{\baselineskip}
\setlength\RaggedRightParindent{0pt}
\setlength\RaggedRightRightskip{0pt plus 4em}
\AtBeginDocument{\RaggedRight\color{thesistext}}
\setlist{noitemsep, topsep=0pt, parsep=0pt, partopsep=0pt, leftmargin=1.2em}
\setlist[enumerate]{label=\arabic*}
\renewcommand\labelitemi{–}
\setlength\footnotesep{\baselineskip}
\renewcommand\footnoterule{\vspace*{-3pt}\noindent\rule{2em}{0.4pt}\vspace*{2.6pt}}

% ---------------------------------------------------------------------------
%  Internal state
% ---------------------------------------------------------------------------
\newif\if@stnostrip
\newif\ifst@inmain
\def\st@footcolor{thesistext}
\def\st@stripseed{\st@seed}

% Make the *current* page dark (or any colour) and switch footer to white
\newcommand\st@fillpage[2]{% #1 page colour, #2 footer colour
  \AddToShipoutPictureBG*{\AtPageLowerLeft{%
    \color{#1}\rule{\paperwidth}{\paperheight}}}%
  \AddToShipoutPictureFG*{\global\@stnostripfalse
    \gdef\st@footcolor{thesistext}}%
  \gdef\st@footcolor{#2}\global\@stnostriptrue}
\newcommand\darkpage{\st@fillpage{thesisdark}{white}}
\newcommand\accentpage{\st@fillpage{thesisaccent}{white}}

% Start a right-hand page; the filler page can be dark
\newcommand\st@cleartoright{%
  \clearpage
  \ifst@openright
    \ifodd\c@page\else
      \ifst@darkverso\darkpage\fi
      \thispagestyle{thesis}\null\clearpage
    \fi
  \fi}

% Start a left-hand page (used for part pages, which then face the
% chapter opener)
\newcommand\st@cleartoleft{%
  \clearpage
  \ifst@openright
    \ifodd\c@page
      \ifst@darkverso\darkpage\fi
      \thispagestyle{thesis}\null\clearpage
    \fi
  \fi}

% ---------------------------------------------------------------------------
%  Footer: chapter number and page number, bottom left in the margin
% ---------------------------------------------------------------------------
\newcommand\st@footer{%
  {\color{\st@footcolor}\normalsize
   \ifst@inmain\ifnum\c@chapter>\z@{\lightfont\thechapter}\hspace{0.6em}\fi\fi
   \thepage}}
\fancypagestyle{thesis}{%
  \fancyhf{}%
  \renewcommand\headrulewidth{0pt}%
  \renewcommand\footrulewidth{0pt}%
  \fancyfoot[L]{\st@footer}}
\fancypagestyle{plain}{\pagestyle{thesis}}
\AtBeginDocument{\fancyhfoffset[L]{\dimexpr\Gm@lmargin-\st@footx\relax}}
\pagestyle{thesis}

\renewcommand\frontmatter{\cleardoublepage\@mainmatterfalse\st@inmainfalse
  \pagenumbering{arabic}}
\renewcommand\mainmatter{\clearpage\@mainmattertrue\st@inmaintrue}
\renewcommand\backmatter{\clearpage\@mainmatterfalse\st@inmainfalse}

% ---------------------------------------------------------------------------
%  Edge strip with per-chapter tab
% ---------------------------------------------------------------------------
\newsavebox\st@stripbox
\newcommand\st@buildstrip{%
  \pgfmathsetseed{\st@stripseed}%
  \sbox\st@stripbox{%
    \begin{tikzpicture}[x=1pt,y=1pt]
      \pgfmathsetmacro\st@W{\st@stripw/1pt}%
      \pgfmathsetmacro\st@H{2*\paperheight/1pt}%
      \useasboundingbox (0,0) rectangle (\st@W,\st@H);
      \def\st@y{0}%
      \loop
        \pgfmathrandominteger{\st@h}{1}{5}%
        \pgfmathrandominteger{\st@c}{0}{4}%
        \pgfmathsetmacro\st@yy{\st@y+0.45*\st@h}%
        \ifcase\st@c\relax
          \fill[thesissecondary] (0,\st@y) rectangle (\st@W,\st@yy);
        \or
          \fill[thesissecondarylight] (0,\st@y) rectangle (\st@W,\st@yy);
        \or
          \fill[thesissecondary] (0,\st@y) rectangle (\st@W,\st@yy);
        \or
          \fill[thesissecondarylight!60] (0,\st@y) rectangle (\st@W,\st@yy);
        \fi
        \pgfmathsetmacro\st@y{\st@yy+0.25}%
      \ifdim\st@y pt<\st@H pt\repeat
    \end{tikzpicture}}}
\newlength\st@shift
\newcommand\st@drawstrip{%
  \ifst@inmain
    \pgfmathsetlength\st@shift{mod(\c@chapter*73mm,\paperheight)}%
  \else
    \setlength\st@shift{0pt}%
  \fi
  \AtPageLowerLeft{\makebox[0pt][l]{\hspace*{\st@stripx}%
    \raisebox{-\st@shift}{\usebox\st@stripbox}}}%
  \ifst@marks\ifst@inmain\ifnum\c@chapter>\z@
    \pgfmathsetlength\st@shift{14mm + mod(\c@chapter-1,9)*24mm}%
    \AtPageUpperLeft{\makebox[0pt][l]{\hspace*{\st@stripx}%
      \raisebox{-\dimexpr\st@shift+12mm\relax}[0pt][0pt]{%
        \color{thesisdark}\rule{\st@stripw}{12mm}%
        \hspace{0.8mm}\raisebox{1mm}{\rotatebox{90}{%
          \color{thesissecondary}\fontsize{4.5}{5}\selectfont
          \chaptername\ \thechapter}}}}}%
  \fi\fi\fi}
\ifst@strip
  \AtBeginDocument{\st@buildstrip}
  \AddToShipoutPictureBG{\if@stnostrip\else\st@drawstrip\fi}
\fi

% ---------------------------------------------------------------------------
%  Chapters
% ---------------------------------------------------------------------------
\renewcommand\thepart{\arabic{part}}
\newcommand\st@ci@pub{}\newcommand\st@ci@auth{}\newcommand\st@ci@aff{}
% \chapterinfo{publication}{authors}{affiliations}  -- set before \chapter
\newcommand\chapterinfo[3]{%
  \gdef\st@ci@pub{#1}\gdef\st@ci@auth{#2}\gdef\st@ci@aff{#3}}
\newcommand\aff[1]{\textsuperscript{#1}}
\newcommand\affil[2]{\par\hangindent=1.6em\hangafter=1\noindent
  \makebox[1.6em][l]{#1}#2\par}

\newcommand\st@makeopener[2]{% #1 number (may be empty), #2 title
  \begingroup
    \color{white}%
    {\raggedright\color{thesisaccent}\huge\displayfont
     \ifx\relax#1\relax\else#1\hspace{0.32em}\fi#2\par}%
    \ifx\st@ci@pub\@empty\else
      \vspace{\baselineskip}{\small\lightfont\st@ci@pub\par}\fi
    \ifx\st@ci@auth\@empty\else
      \vspace{\baselineskip}{\RaggedRight\st@ci@auth\par}\fi
    \vfill
    \ifx\st@ci@aff\@empty\else
      {\hfill\parbox[b]{\dimexpr0.5\textwidth-0.5\columnsep\relax}{%
        \footnotesize\RaggedRight\st@ci@aff}\par}\fi
  \endgroup
  \gdef\st@ci@pub{}\gdef\st@ci@auth{}\gdef\st@ci@aff{}}

\newcommand\st@afteropener{%
  \clearpage\ifst@twocol\twocolumn\fi}

\renewcommand\chapter{%
  \st@cleartoright
  \if@twocolumn\onecolumn\fi
  \darkpage\thispagestyle{thesis}%
  \global\@topnum\z@
  \secdef\st@chapter\st@schapter}
\def\st@chapter[#1]#2{%
  \if@mainmatter
    \refstepcounter{chapter}%
    \typeout{\@chapapp\space\thechapter.}%
    \addcontentsline{toc}{chapter}{\protect\numberline{\thechapter}#1}%
    \chaptermark{#1}%
    \st@makeopener{\thechapter}{#2}%
  \else
    \phantomsection\addcontentsline{toc}{chapter}{#1}%
    \chaptermark{#1}%
    \st@makeopener{}{#2}%
  \fi
  \st@afteropener}
\def\st@schapter#1{\st@makeopener{}{#1}\st@afteropener}

% Light-weight chapters for front and back matter: big accent title at
% the top of a white page, text continues below.
%   \frontchapter{Preface}        two columns
%   \frontchapter[wide]{Outline}  one column
\newcommand\st@bigtitle[1]{%
  {\color{thesisaccent}\LARGE\displayfont\raggedright#1\par}%
  \vspace{2\baselineskip}}
\def\st@wide{wide}
\newif\ifst@notoc
\NewDocumentCommand\unnumberedchapter{O{} m}{%
  \def\st@tmp{#1}%
  \ifx\st@tmp\st@wide
    \clearpage\if@twocolumn\onecolumn\fi
    \ifst@notoc\else\phantomsection\addcontentsline{toc}{chapter}{#2}\fi
    \st@bigtitle{#2}%
  \else
    \ifst@twocol
      \twocolumn[{\phantomsection\addcontentsline{toc}{chapter}{#2}%
        \st@bigtitle{#2}}]%
    \else
      \clearpage\phantomsection\addcontentsline{toc}{chapter}{#2}%
      \st@bigtitle{#2}%
    \fi
  \fi
  \markboth{#2}{#2}}
\NewDocumentCommand\frontchapter{O{} m}{\unnumberedchapter[#1]{#2}}
\NewDocumentCommand\backchapter{O{} m}{%
  \ifst@bib\newrefsection\fi\unnumberedchapter[#1]{#2}}

% Parts: full accent-coloured page
\renewcommand\part{%
  \st@cleartoleft
  \if@twocolumn\onecolumn\fi
  \accentpage\thispagestyle{empty}%
  \secdef\st@part\st@spart}
\def\st@part[#1]#2{%
  \refstepcounter{part}%
  \addcontentsline{toc}{part}{\protect\numberline{\thepart}#1}%
  {\color{white}\large\lightfont\partname\ \thepart\par}%
  \vspace{\baselineskip}%
  {\raggedright\color{white}\huge\displayfont#2\par}%
  \st@afteropener}
\def\st@spart#1{%
  {\raggedright\color{white}\huge\displayfont#1\par}\st@afteropener}

% ---------------------------------------------------------------------------
%  Sections
% ---------------------------------------------------------------------------
\ifst@numbered\setcounter{secnumdepth}{2}\else\setcounter{secnumdepth}{0}\fi
\setcounter{tocdepth}{0}
\titleformat{\section}
  {\color{thesisaccent}\large\lightfont\RaggedRight}{\thesection}{0.6em}{}
\titleformat{\subsection}
  {\normalsize\medfont\RaggedRight}{\thesubsection}{0.6em}{}
\titleformat{\subsubsection}[runin]
  {\normalsize\medfont}{}{0pt}{}[\hspace{0.5em}]
\titleformat{\paragraph}[runin]
  {\normalsize\itshape}{}{0pt}{}[\hspace{0.5em}]
\titlespacing*{\section}{0pt}{0pt}{0pt}
\titlespacing*{\subsection}{0pt}{0pt}{0pt}
\titlespacing*{\subsubsection}{0pt}{0pt}{0pt}
\titlespacing*{\paragraph}{0pt}{0pt}{0pt}

% Narrow single-column summary page directly after an opener
\newenvironment{summary}[1][Summary]{%
  \if@twocolumn\onecolumn\fi
  \begin{list}{}{\setlength\leftmargin{0.22\textwidth}%
      \setlength\rightmargin{0.06\textwidth}%
      \setlength\topsep{0pt}\setlength\parsep{\baselineskip}%
      \setlength\itemsep{0pt}}%
  \item\relax{\color{thesisaccent}\large\lightfont#1\par}%
  \vspace{\baselineskip}}{%
  \end{list}\clearpage\ifst@twocol\twocolumn\fi}

% ---------------------------------------------------------------------------
%  Floats and captions
% ---------------------------------------------------------------------------
\renewcommand\thefigure{\arabic{figure}}
\renewcommand\thetable{\arabic{table}}
\DeclareCaptionFont{stlabel}{\color{thesissecondary}\large\lightfont}
\DeclareCaptionJustification{stragged}{\RaggedRight}
\captionsetup{labelsep=newline, labelfont=stlabel, textfont=small,
  justification=stragged, singlelinecheck=false, position=top,
  skip=0.5\baselineskip}
\setlength\floatsep{\baselineskip}
\setlength\textfloatsep{\baselineskip}
\setlength\intextsep{\baselineskip}
\setlength\dblfloatsep{\baselineskip}
\setlength\dbltextfloatsep{\baselineskip}
\renewcommand\topfraction{0.85}\renewcommand\dbltopfraction{0.85}
\renewcommand\textfraction{0.1}\renewcommand\floatpagefraction{0.75}
\renewcommand\dblfloatpagefraction{0.75}
\setlength\heavyrulewidth{0.6pt}\setlength\lightrulewidth{0.3pt}

% Supplementary material: Figure S1, Table S1 ...
\newcommand\supplementary{%
  \setcounter{figure}{0}\setcounter{table}{0}%
  \renewcommand\thefigure{S\arabic{figure}}%
  \renewcommand\thetable{S\arabic{table}}%
  \renewcommand\theHfigure{\thechapter.S\arabic{figure}}%
  \renewcommand\theHtable{\thechapter.S\arabic{table}}}

% ---------------------------------------------------------------------------
%  Table of contents
% ---------------------------------------------------------------------------
\newlength\st@tocpage \setlength\st@tocpage{3em}
\newlength\st@tocnum  \setlength\st@tocnum{1.8em}
\titlecontents{part}[\dimexpr\st@tocpage+\st@tocnum]
  {\addvspace{\baselineskip}\medfont}
  {\hspace*{-\dimexpr\st@tocpage+\st@tocnum}%
   \makebox[\dimexpr\st@tocpage+\st@tocnum][l]{\partname~\thecontentslabel}}
  {\hspace*{-\dimexpr\st@tocpage+\st@tocnum}}{}
\titlecontents{chapter}[\dimexpr\st@tocpage+\st@tocnum]
  {\addvspace{0.5\baselineskip}}
  {\hspace*{-\dimexpr\st@tocpage+\st@tocnum}%
   \makebox[\st@tocpage][l]{\thecontentspage}%
   \makebox[\st@tocnum][l]{{\color{thesisaccent}\thecontentslabel}}}
  {\hspace*{-\dimexpr\st@tocpage+\st@tocnum}%
   \makebox[\st@tocpage][l]{\thecontentspage}\hspace*{\st@tocnum}}
  {}
\renewcommand\tableofcontents{%
  \st@notoctrue\frontchapter[wide]{\contentsname}\st@notocfalse
  {\RaggedRight\@starttoc{toc}}}

% ---------------------------------------------------------------------------
%  Outline (annotated chapter guide)
% ---------------------------------------------------------------------------
%   \begin{outline}
%     \outlinepart{Part 1}{Methods}
%     \outlineentry{chap:method}{\textbf{Chapter 2} describes ...}
%   \end{outline}
\newcommand\st@olpart{}
\newcommand\outlinepart[2]{\gdef\st@olpart{#1\hspace{0.6em}\textbf{#2}}}
\newenvironment{outline}{\par}{\par}
\newcommand\outlineentry[2]{%
  \par\noindent
  \makebox[0.42\textwidth][r]{\st@olpart}\hspace{1.2em}%
  \makebox[2.4em][l]{\pageref{#1}}%
  \parbox[t]{\dimexpr0.58\textwidth-3.6em\relax}{\RaggedRight#2}%
  \par\vspace{\baselineskip}%
  \gdef\st@olpart{}}

% ---------------------------------------------------------------------------
%  Glossary and publications lists
% ---------------------------------------------------------------------------
\newenvironment{termlist}[1][7em]{%
  \begin{description}[style=sameline, leftmargin=#1, labelwidth=#1,
    labelsep=0pt, font=\normalfont, itemsep=0pt]}{\end{description}}
\newcommand\term[2]{\item[#1]#2}

\newcommand\me[1]{\textbf{#1}}
\newenvironment{publications}{%
  \footnotesize
  \begin{enumerate}[label=\arabic*, leftmargin=2em, labelwidth=1.4em,
    labelsep=0.6em, align=left, itemsep=\baselineskip]}{\end{enumerate}}
\newcommand\pub[3]{\item #1\\ \textit{#2}\\ #3}

% ---------------------------------------------------------------------------
%  Title matter
% ---------------------------------------------------------------------------
\newcommand\st@title{}\newcommand\st@author{}
\renewcommand\title[1]{\gdef\st@title{#1}\gdef\@title{#1}}
\renewcommand\author[1]{\gdef\st@author{#1}\gdef\@author{#1}}
\newcommand\st@ttitle{}\newcommand\translatedtitle[1]{\gdef\st@ttitle{#1}}
\newcommand\st@ttype{Thesis}\newcommand\thesistype[1]{\gdef\st@ttype{#1}}
\newcommand\st@ptext{}\newcommand\promotiontext[1]{\gdef\st@ptext{#1}}
\newcommand\st@imprint{}\newcommand\imprint[1]{\gdef\st@imprint{#1}}
\newcommand\st@supervisors{}
\newcommand\supervisor[2]{% #1 role, #2 names (use \\ between names)
  \gappto\st@supervisors{%
    {\color{thesisaccent}#1\par}#2\par\vspace{\baselineskip}}}

% Front cover: accent background
\newcommand\makecover{%
  \begingroup
  \clearpage\if@twocolumn\onecolumn\fi
  \accentpage\thispagestyle{empty}%
  {\raggedright\color{white}\huge\displayfont\st@title\par}%
  \vspace{2\baselineskip}%
  \ifx\st@ttitle\@empty\else
    \marginpar{\footnotesize\RaggedRight\st@ttitle}\fi
  \vspace{2\baselineskip}%
  {\raggedright\color{white}\LARGE\displayfont\st@author\par}%
  \clearpage
  \endgroup}

% Title page: dark background
\newcommand\maketitlepage{%
  \begingroup
  \st@cleartoright\if@twocolumn\onecolumn\fi
  \darkpage\thispagestyle{empty}%
  {\raggedright\color{thesisaccent}\huge\displayfont\st@title\par}%
  \vspace{2\baselineskip}%
  \color{white}%
  \ifx\st@ttitle\@empty\else
    \marginpar{\footnotesize\RaggedRight\st@ttitle}\fi
  \vspace{3\baselineskip}%
  {\st@ttype\par}%
  \vspace{\baselineskip}%
  \parbox[t]{0.75\textwidth}{\footnotesize\RaggedRight
    \setlength\parskip{\baselineskip}\st@ptext}\par
  \clearpage
  \endgroup}

% Verso of the title page: supervisors and imprint
\newcommand\makesupervisorpage{%
  \begingroup
  \clearpage\if@twocolumn\onecolumn\fi
  \thispagestyle{empty}%
  \st@supervisors
  \vfill
  {\footnotesize\RaggedRight\st@imprint\par}%
  \clearpage
  \endgroup}

\renewcommand\maketitle{\makecover\maketitlepage\makesupervisorpage}

% Colophon on its own page
\newcommand\colophon[1]{%
  \clearpage\if@twocolumn\onecolumn\fi
  \frontchapter[wide]{Colophon}%
  {\footnotesize\RaggedRight#1\par}}

% ---------------------------------------------------------------------------
%  Bibliography: per-chapter numeric references, superscript citations
% ---------------------------------------------------------------------------
\ifst@bib
  \RequirePackage{csquotes}
  \RequirePackage[backend=biber, style=numeric-comp, sorting=none,
    refsection=chapter, giveninits=true, terseinits=true,
    maxbibnames=6, minbibnames=6, maxcitenames=2, mincitenames=1,
    url=false, isbn=false, eprint=false, doi=true, date=year,
    autocite=superscript, uniquename=false, uniquelist=false]{biblatex}
  % Names as "Doe JA, Smith B"
  \DeclareNameAlias{default}{family-given}
  \DeclareNameAlias{sortname}{family-given}
  \renewcommand*{\revsdnamepunct}{}
  \renewcommand*{\finalnamedelim}{\multinamedelim}
  % Year directly after the authors, plain titles and journals
  \renewbibmacro*{author}{%
    \ifboolexpr{test \ifuseauthor and not test {\ifnameundef{author}}}
      {\printnames{author}%
       \setunit{\addspace}\printtext[parens]{\printdate}}
      {}}
  \renewbibmacro*{issue+date}{\printfield{issue}\newunit}
  \renewbibmacro*{date}{}
  \renewbibmacro*{publisher+location+date}{%
    \printlist{publisher}\setunit*{\addcomma\space}\printlist{location}%
    \newunit}
  \renewbibmacro*{in:}{%
    \ifentrytype{article}{}{\printtext{\bibstring{in}\intitlepunct}}}
  \DeclareFieldFormat*{title}{#1}
  \DeclareFieldFormat{journaltitle}{#1}
  \DeclareFieldFormat[article]{volume}{#1}
  \DeclareFieldFormat[article]{number}{\mkbibparens{#1}}
  \DeclareFieldFormat{pages}{#1}
  \renewbibmacro*{volume+number+eid}{%
    \printfield{volume}\printfield{number}%
    \setunit{\addcomma\space}\printfield{eid}}
  \renewcommand*{\bibpagespunct}{%
    \ifentrytype{article}{\addcolon}{\addcomma\space}}
  \DeclareFieldFormat{labelnumberwidth}{#1}
  \DeclareFieldFormat{doi}{doi\addcolon\space\url{#1}}
  \DeclareFieldFormat{url}{\url{#1}}
  \AtBeginDocument{\urlstyle{same}}
  \setlength\biblabelsep{0.8em}
  \renewcommand*{\bibfont}{\footnotesize}
  \setlength\bibitemsep{0.5\baselineskip}
  \defbibheading{stbib}[\refname]{\section*{#1}}
  \newcommand\chapterreferences[1][\refname]{%
    \printbibliography[heading=stbib, title={#1}]}
\fi

% ---------------------------------------------------------------------------
%  Hyperlinks (load last)
% ---------------------------------------------------------------------------
\RequirePackage[hidelinks, bookmarksnumbered]{hyperref}
\AtBeginDocument{\hypersetup{pdftitle={\st@title}, pdfauthor={\st@author}}}
\pdfstringdefDisableCommands{\def\\{ }}

\endinput
