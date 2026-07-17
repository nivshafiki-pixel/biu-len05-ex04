\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{hebrew-academic-template}[2026/07/17 v1.0 Hebrew-English academic document class]

\LoadClass[11pt,a4paper]{report}

\RequirePackage{iftex}
\RequireLuaTeX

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

\renewcommand{\thechapter}{\arabic{chapter}}
\renewcommand{\thesection}{\thechapter.\arabic{section}}
\renewcommand{\thesubsection}{\thesection.\arabic{subsection}}
\renewcommand{\thepage}{\arabic{page}}

\RequirePackage[a4paper,margin=2.5cm]{geometry}
\RequirePackage{xcolor}
\RequirePackage[skins,breakable]{tcolorbox}
\RequirePackage{graphicx}
\RequirePackage{caption}
\RequirePackage{float}
\RequirePackage{booktabs}
\RequirePackage{array}
\RequirePackage[hidelinks]{hyperref}
\RequirePackage{listings}

\lstdefinestyle{pythonstyle}{
    basicstyle=\ttfamily\small,
    breaklines=true,
    frame=single,
    backgroundcolor=\color{gray!10},
    columns=fullflexible,
}

\newcommand{\en}[1]{\foreignlanguage{english}{#1}}
\newcommand{\hebrewsection}[1]{\section{#1}}
\newcommand{\hebfoot}[1]{\footnote{#1}}

\newcommand{\entoc}[1]{%
    \phantomsection
    \addcontentsline{toc}{chapter}{\en{#1}}%
}

\newcommand{\mixedcell}[1]{\RLE{#1}}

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

\newfontfamily\hebrewfonttt{Courier New}[RawFeature={fallback=hebrewfallback}]
\lstnewenvironment{pythonbox}{\lstset{style=pythonstyle}\LTR}{\endLTR}

\newtcolorbox{notebox}{
    colback=blue!5, colframe=blue!40!black, boxrule=0.5pt, arc=2pt,
    left=6pt, right=6pt, top=4pt, bottom=4pt
}
\newtcolorbox{warningbox}{
    colback=orange!8, colframe=orange!70!black, boxrule=0.5pt, arc=2pt,
    left=6pt, right=6pt, top=4pt, bottom=4pt
}

\endinput
