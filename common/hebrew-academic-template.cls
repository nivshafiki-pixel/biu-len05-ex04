\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{hebrew-academic-template}[2026/07/17 v1.0 Hebrew-English academic document class]

% ==============================================================
% hebrew-academic-template.cls
% Custom LaTeX document class for mixed Hebrew/English academic
% documents, compiled with LuaLaTeX.
% Course: Advanced AI Systems (biu-len05)
% ==============================================================

\LoadClass[11pt,a4paper]{report}

% ---- Require LuaLaTeX engine ----
\RequirePackage{iftex}
\RequireLuaTeX

% ---- Fonts & multilingual support ----
\RequirePackage{fontspec}
\RequirePackage{polyglossia}
\setmainlanguage{hebrew}
\setotherlanguage{english}

\directlua{
    luaotfload.add_fallback("hebrewfallback", {
        "Arial:script=latn;",
    })
}

\setmainfont{David}[RawFeature={fallback=hebrewfallback}]
\newfontfamily\hebrewfont{David}[RawFeature={fallback=hebrewfallback}]
\newfontfamily\englishfont{Times New Roman}

% Keep numbering in Western (Arabic) digits, not Hebrew letters.
%
% CLS NOTE (BiDi): section numbers such as "2.1" contain a period, which
% the bidi algorithm treats as a neutral character and re-orders in an RTL
% context -- rendering "2.1" as "1.2". Wrapping the number in \LRE
% (Left-to-Right Embedding) pins it to LTR order and fixes this.
\renewcommand{\thechapter}{\arabic{chapter}}
\renewcommand{\thesection}{\LRE{\thechapter.\arabic{section}}}
\renewcommand{\thesubsection}{\LRE{\thechapter.\arabic{section}.\arabic{subsection}}}
% Multi-digit page numbers ("10") are likewise re-ordered by BiDi into
% "01", both in the page footer and in the table of contents. \LRE pins
% them to LTR order.
\renewcommand{\thepage}{\LRE{\arabic{page}}}

% Float counters ("Table 4.1") suffer the same reversal as section
% numbers and must also be pinned to LTR.
\renewcommand{\thetable}{\LRE{\thechapter.\arabic{table}}}
\renewcommand{\thefigure}{\LRE{\thechapter.\arabic{figure}}}
\renewcommand{\theequation}{\LRE{\thechapter.\arabic{equation}}}

% ---- Page geometry ----
\RequirePackage[a4paper,margin=2.5cm]{geometry}

% ---- Colors and boxes ----
\RequirePackage{xcolor}
\RequirePackage[skins,breakable]{tcolorbox}

% ---- Math ----
% amsmath provides \text{}, align, etc.
% CLS NOTE: \mathbf must resolve to a Latin font. The Hebrew main font has
% no Latin glyphs in its bold face, and fontspec's fallback does not apply
% inside math mode, which produces "Missing character" warnings for
% \mathbf{u} etc. We therefore redefine \mathbf to typeset through the
% English font family instead of the (Hebrew) math bold alphabet.
\RequirePackage{amsmath}
\newfontfamily\mathlatinbf{Times New Roman}
\renewcommand{\mathbf}[1]{\text{\mathlatinbf\bfseries #1}}

% ---- Graphics, captions, tables ----
\RequirePackage{graphicx}
\RequirePackage{caption}
\RequirePackage{float}
\RequirePackage{booktabs}
\RequirePackage{array}

% ---- Hyperlinks ----
\RequirePackage[hidelinks]{hyperref}

% ---- Bibliography ----
% IEEE-style numbered references are produced via the \bibitem list in
% main.tex (thebibliography). This avoids a biber/biblatex dependency so
% the document compiles on any TeX distribution without extra packages.

% ---- Code listings ----
\RequirePackage{listings}
\lstdefinestyle{pythonstyle}{
    basicstyle=\ttfamily\small,
    breaklines=true,
    frame=single,
    backgroundcolor=\color{gray!10},
    columns=fullflexible,
}

% ==============================================================
% CUSTOM COMMANDS (as introduced in course lecture L07)
% ==============================================================

% \en{...} - inline English (LTR) text within a Hebrew paragraph
\newcommand{\en}[1]{\foreignlanguage{english}{#1}}

% \hebrewsection{...} - styled Hebrew section heading
\newcommand{\hebrewsection}[1]{\section{#1}}

% \hebfoot{...} - Hebrew footnote with correct BiDi rendering
\newcommand{\hebfoot}[1]{\footnote{#1}}

% \entoc{...} - adds an English-labeled entry to the Table of Contents
\newcommand{\entoc}[1]{%
    \phantomsection
    \addcontentsline{toc}{chapter}{\en{#1}}%
}

% \mixedcell{...} - table cell wrapper for mixed Hebrew/English content.
% REQUIRED around EVERY cell inside fancytable: under LuaLaTeX+polyglossia,
% unwrapped cells render right-to-left reversed (letters in wrong order).
% Wrap English runs inside with \en{...}. See CLS notes in README.
\newcommand{\mixedcell}[1]{\RLE{#1}}

% \numcell{...} - table cell containing a bare number (e.g. "0.9973").
% CLS NOTE: \mixedcell forces RTL, which re-orders the digits around the
% decimal point ("0.9973" -> "3799.0"). Numeric cells must stay LTR, so
% use \numcell for them instead of \mixedcell.
\newcommand{\numcell}[1]{\LRE{#1}}

% fancytable environment - captioned, booktabs-styled table.
% NOTE: wrap every cell in \mixedcell{...} for correct BiDi rendering.
\newenvironment{fancytable}[2]{%
    \begin{table}[H]
    \centering
    \caption{#1}
    \begin{tabular}{#2}
    \toprule
}{
    \\\bottomrule
    \end{tabular}
    \end{table}
}

% pythonbox - LTR monospace code box.
% CLS NOTE: code blocks may contain Hebrew comments, but monospace fonts
% typically carry no Hebrew glyphs. A dedicated fallback chain maps any
% missing Hebrew codepoint onto the Hebrew text font.
\directlua{
    luaotfload.add_fallback("monofallback", {
        "David:script=hebr;",
        "Arial:script=latn;",
    })
}
\newfontfamily\hebrewfonttt{Courier New}[RawFeature={fallback=monofallback}]
\setmonofont{Courier New}[RawFeature={fallback=monofallback}]
\lstnewenvironment{pythonbox}{\lstset{style=pythonstyle}\LTR}{\endLTR}

% notebox / warningbox - colored note environments
\newtcolorbox{notebox}{
    colback=blue!5, colframe=blue!40!black, boxrule=0.5pt, arc=2pt,
    left=6pt, right=6pt, top=4pt, bottom=4pt
}
\newtcolorbox{warningbox}{
    colback=orange!8, colframe=orange!70!black, boxrule=0.5pt, arc=2pt,
    left=6pt, right=6pt, top=4pt, bottom=4pt
}

\endinput
