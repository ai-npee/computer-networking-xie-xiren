\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{networkbook}[2026/12/18 Networking eighth edition proof]
\LoadClass[10pt,twoside,openany]{book}
\RequirePackage{iftex}\RequireXeTeX
\RequirePackage{fontspec,geometry,fancyhdr,tikz,amsmath,amssymb,perpage,fix-cm,longtable,array,needspace}
    \usetikzlibrary{shapes.geometric,shapes.symbols,shapes.arrows,decorations.pathmorphing,decorations.pathreplacing}
\RequirePackage[unicode,hidelinks,bookmarksnumbered]{hyperref}
% Proof uses the scan canvas. Imprint describes parent sheet, not final trim.
\geometry{paperwidth=525bp,paperheight=743bp,inner=20.1mm,outer=16.5mm,top=20.2mm,bottom=21.2mm,footskip=6.7mm,headheight=12pt,headsep=0pt}
\setmainfont[Path=fonts/,FakeStretch=0.979,BoldFont=NotoSerifCJKsc-Bold.otf]{NotoSerifCJKsc-Regular.otf}
\setsansfont[Path=fonts/,BoldFont=NotoSansCJKsc-Bold.otf]{NotoSansCJKsc-Regular.otf}
\newfontfamily\booklatinfont[Path=fonts/,BoldFont=LiberationSerif-Bold.ttf,ItalicFont=LiberationSerif-Italic.ttf,BoldItalicFont=LiberationSerif-BoldItalic.ttf]{LiberationSerif-Regular.ttf}
\newcommand{\bookword}[1]{\mbox{{\booklatinfont #1}}}
\XeTeXlinebreaklocale "zh"\relax
\XeTeXlinebreakskip=0pt plus 0.06em\relax
\setlength{\parindent}{2em}\setlength{\parskip}{0pt}\setlength{\emergencystretch}{0.65em}
\pretolerance=800\tolerance=4500\raggedbottom
\AtBeginDocument{\fontsize{10.52bp}{15.55bp}\selectfont\setlength{\parindent}{2em}}
\pagestyle{fancy}\fancyhf{}\renewcommand{\headrulewidth}{0pt}\renewcommand{\footrulewidth}{0pt}
\fancyfoot[LE,RO]{{\fontsize{9bp}{10bp}\selectfont\textbullet\,\thepage\,\textbullet}}
\newcounter{bookitem}
\newcounter{bookitemgroup}
\providecommand{\theHbookitem}{}
\renewcommand{\theHbookitem}{\arabic{bookitemgroup}.\arabic{bookitem}}
\counterwithin{figure}{chapter}
\numberwithin{equation}{chapter}
\renewcommand{\theequation}{\thechapter-\arabic{equation}}
\newenvironment{BookEquation}[1]{\begin{equation}\label{#1}}{\end{equation}}
\newenvironment{BookRepeatedEquation}[1]{\begin{equation*}\tag{\ref*{#1}}}{\end{equation*}}
\renewcommand{\thefigure}{\thechapter-\arabic{figure}}
\newcounter{bookrunin}[subsection]
\providecommand{\theHbookrunin}{}\renewcommand{\theHbookrunin}{\theHsubsection.\arabic{bookrunin}}

\newenvironment{BookChapter}[2]{\par\refstepcounter{chapter}\label{#2}\addcontentsline{toc}{chapter}{第\thechapter 章\texorpdfstring{\quad}{ }#1}\vspace*{25.2bp}{\centering\fontsize{16.5bp}{20bp}\selectfont 第\,\thechapter\,章\hspace{1.35em}#1\par}\vspace{17bp}}{\par}
\renewcommand{\thesection}{\thechapter.\arabic{section}}
\newenvironment{BookSection}[2]{\par\addvspace{15bp}\refstepcounter{section}\label{#2}\addcontentsline{toc}{section}{\protect\numberline{\thesection}#1}{\noindent\fontsize{14bp}{17bp}\selectfont\sffamily\thesection\quad #1\par}\nobreak\vspace{14bp}}{\par}
\newenvironment{BookSubsection}[2]{\par\addvspace{9bp}\refstepcounter{subsection}\label{#2}\addcontentsline{toc}{subsection}{\protect\numberline{\thesubsection}#1}{\noindent\fontsize{11.25bp}{15.5bp}\selectfont\thesubsection\quad #1\par}\nobreak\vspace{6bp}}{\par}
\newenvironment{BookRunInHeading}[2]{\par\addvspace{9bp}\refstepcounter{bookrunin}\label{#2}\indent\sffamily\bfseries\arabic{bookrunin}.\hspace{0.45em}#1\par\nobreak\vspace{7bp}}{\par}
\newenvironment{BookFigure}[2]{\par\addvspace{7bp}\centering\leavevmode\refstepcounter{figure}\label{#2}\def\savedcaption{#1}\ignorespaces}{\par\nobreak\vskip6bp{\fontsize{8.8bp}{12bp}\selectfont 图\,\thefigure\quad\savedcaption\par}\vskip6bp}
% A full-width drawing that begins on its own new page in the original.
\newenvironment{BookOpeningFigure}[2]{\par\ifdim\pagetotal>1pt\clearpage\fi\begin{BookFigure}{#1}{#2}}{\end{BookFigure}}
\NewDocumentCommand{\bookfigref}{o m}{\hyperref[#2]{\mbox{图\,\ref*{#2}\IfValueT{#1}{(#1)}}}}
\MakePerPage{footnote}\renewcommand{\thefootnote}{\ifcase\value{footnote}\or①\or②\or③\or④\or⑤\or⑥\or⑦\or⑧\or⑨\else\arabic{footnote}\fi}
\newenvironment{BookParagraph}{\par}{\par}
\newenvironment{BookItems}{\par\stepcounter{bookitemgroup}\setcounter{bookitem}{0}}{\par}
\newenvironment{BookInlineItems}{\stepcounter{bookitemgroup}\setcounter{bookitem}{0}}{}
\newcommand{\bookinlineitem}{\stepcounter{bookitem}(\arabic{bookitem})\,}
\newenvironment{BookRunInItem}[1]{\par\refstepcounter{bookitem}\if\relax\detokenize{#1}\relax\else\label{#1}\fi\indent(\arabic{bookitem})\hspace{0.45em}\ignorespaces}{\par}
\newenvironment{BookCircledItem}[1]{\par\refstepcounter{bookitem}\if\relax\detokenize{#1}\relax\else\label{#1}\fi\indent\ifcase\value{bookitem}\or①\or②\or③\or④\or⑤\or⑥\or⑦\or⑧\or⑨\else\arabic{bookitem}\fi\hspace{.5em}\ignorespaces}{\par}
\newenvironment{BookOrdinalItem}[1]{\par\refstepcounter{bookitem}\if\relax\detokenize{#1}\relax\else\label{#1}\fi\indent 第\ifcase\value{bookitem}\or 一\or 二\or 三\or 四\or 五\or 六\or 七\or 八\or 九\or 十\else\arabic{bookitem}\fi，\ignorespaces}{\par}
\newcommand{\booknote}[1]{\footnote{注：#1}}
\newenvironment{BookTopic}{\par\indent\sffamily\bfseries}{\par\nobreak}
\newcommand{\bookshaded}[1]{\begingroup\setlength{\fboxsep}{.65pt}\colorbox{black!13}{#1}\endgroup}
\newenvironment{BookBulletTopic}{\par\indent\textbullet\hspace{1.04em}\ignorespaces}{\par\nobreak}
\newenvironment{BookBoxedNotation}{\par\addvspace{7bp}\centering\begin{lrbox}{\@tempboxa}\ignorespaces}{\end{lrbox}\fbox{\usebox{\@tempboxa}}\par\addvspace{7bp}}
\newenvironment{BookDefinition}{\par\addvspace{5bp}\sffamily\bfseries}{\par\addvspace{5bp}}
\counterwithin{table}{chapter}
\renewcommand{\thetable}{\thechapter-\arabic{table}}
\newenvironment{BookTable}[2]{\par\addvspace{9bp}\centering\leavevmode\refstepcounter{table}\label{#2}{\fontsize{9.1bp}{12bp}\selectfont 表\,\thetable\quad#1\par}\nobreak\vspace{5bp}\ignorespaces}{\par\addvspace{8bp}}
\newcommand{\bookaddress}[1]{\texttt{#1}}
\newenvironment{BookDisplayAddress}{\par\addvspace{7bp}\centering\ttfamily}{\par\addvspace{7bp}}
\newenvironment{BookAddressExamples}{\par\addvspace{3bp}\centering\begin{tabular}{@{}lll@{}}}{\end{tabular}\par\addvspace{3bp}}
\newsavebox{\BookConsoleBox}
\newenvironment{BookConsole}{\begin{lrbox}{\BookConsoleBox}\begin{minipage}{.88\linewidth}\color{white}\fontsize{7.55bp}{9.86bp}\selectfont\setlength{\leftskip}{4bp}\setlength{\rightskip}{4bp}}{\end{minipage}\end{lrbox}\colorbox{black}{\usebox{\BookConsoleBox}}}
\newcounter{booktablepanel}[table]
\renewcommand{\thebooktablepanel}{\thetable(\alph{booktablepanel})}
\providecommand{\theHbooktablepanel}{}
\renewcommand{\theHbooktablepanel}{\theHtable.\arabic{booktablepanel}}
\newenvironment{BookTablePanels}{\par\stepcounter{table}}{\par}
\newenvironment{BookTablePanel}[2]{\par\addvspace{7bp}\centering\leavevmode\refstepcounter{booktablepanel}\label{#2}{\fontsize{9.1bp}{12bp}\selectfont 表\,\thebooktablepanel\quad#1\par}\nobreak\vspace{4bp}\fontsize{8.3bp}{11.5bp}\selectfont\ignorespaces}{\par\addvspace{6bp}}
\newenvironment{BookDecisionBranch}{\par\advance\leftskip by 2em}{\par}
\newcounter{bookexplanation}
\newcounter{bookexplanationgroup}
\providecommand{\theHbookexplanation}{}
\renewcommand{\theHbookexplanation}{\arabic{bookexplanationgroup}.\arabic{bookexplanation}}
\newenvironment{BookExplanations}{\par\stepcounter{bookexplanationgroup}\setcounter{bookexplanation}{0}}{\par}
\newenvironment{BookExplanation}[1]{\par\refstepcounter{bookexplanation}\label{#1}\indent\textbf{解释 \arabic{bookexplanation}：}\ignorespaces}{\par}
\newenvironment{BookContinuedTable}{\par\addvspace{5bp}{\raggedleft\fontsize{8.1bp}{11bp}\selectfont\bfseries 续表\par}\centering\fontsize{8.1bp}{10.7bp}\selectfont}{\par\addvspace{8bp}}
\newenvironment{BookUnnumberedTable}{\par\addvspace{5bp}\centering\fontsize{8.15bp}{11bp}\selectfont}{\par\addvspace{5bp}}
\newenvironment{BookLongTable}[4]{\par\fontsize{8.1bp}{11.2bp}\selectfont
\setlength\LTpre{7bp}\setlength\LTpost{7bp}\begin{longtable}{#3}
\multicolumn{#4}{c}{\label{#2}\fontsize{9.1bp}{12bp}\selectfont 表\,\thetable\quad #1}\\}
{\end{longtable}\par}
\newcommand{\booktableref}[1]{\hyperref[#1]{\mbox{表\,\ref*{#1}}}}
\newcommand{\bookreftext}[2]{\@ifundefined{r@#1}{#2}{\hyperref[#1]{#2}}}
\newcounter{bookexample}[chapter]
\renewcommand{\thebookexample}{\thechapter-\arabic{bookexample}}
\newenvironment{BookExample}[1]{\par\refstepcounter{bookexample}\label{#1}\indent\textbf{【例 \thebookexample】}\ignorespaces}{\par}
\newenvironment{BookSolution}{\par\indent\textbf{【解】}\ignorespaces}{\par}
\newenvironment{BookChapterSummary}[1]{\par\addvspace{12bp}\phantomsection\label{#1}\addcontentsline{toc}{section}{本章的重要概念}{\noindent\fontsize{13bp}{17bp}\selectfont\sffamily 本章的重要概念\par}\nobreak\vspace{8bp}}{\par}
\newcounter{bookexercise}[chapter]
\renewcommand{\thebookexercise}{\thechapter-\ifnum\value{bookexercise}<10 0\fi\arabic{bookexercise}}
\newenvironment{BookExercises}[1]{\par\addvspace{12bp}\phantomsection\label{#1}\addcontentsline{toc}{section}{习题}{\noindent\fontsize{13bp}{17bp}\selectfont\sffamily 习题\par}\nobreak\vspace{8bp}}{\par}
\newenvironment{BookExercise}[1]{\par\refstepcounter{bookexercise}\label{#1}\leftskip=3.15em\parindent=0pt\noindent\llap{\makebox[3.15em][l]{\bfseries\thebookexercise}}\ignorespaces}{\par}
\newenvironment{BookExerciseParts}{\begin{BookItems}}{\end{BookItems}}
\newenvironment{BookExercisePart}[1]{\par\refstepcounter{bookitem}\label{#1}\noindent(\arabic{bookitem})\,\ignorespaces}{\par}
\newenvironment{BookIntro}{\par\noindent{\centering\bfseries 内\enspace 容\enspace 简\enspace 介\par}\vspace{2bp}}{\par}
\newcommand{\bookinput}[1]{\input{#1}}
\newcommand{\booksourcepage}[1]{\Hy@raisedlink{\hyper@anchorstart{sourcepage.#1}\hyper@anchorend}}
\newcommand{\bookbookmarkmodule}[2]{\clearpage\pdfbookmark[0]{#1}{#2}}
\newenvironment{BookPreface}{\bookbookmarkmodule{前言}{front_preface}\vspace*{38bp}{\centering\sffamily\fontsize{16.5bp}{20bp}\selectfont 前\hspace{2.1em}言\par}\vspace{17bp}}{\par}
\newenvironment{BookSignature}{\par\addvspace{11bp}\raggedleft}{\par\addvspace{18bp}}
\newcommand{\bookmaketoc}{\bookbookmarkmodule{目录}{front_toc}\vspace*{41bp}{\centering\sffamily\fontsize{16.5bp}{20bp}\selectfont 目\hspace{2.1em}录\par}\vspace{17bp}\@starttoc{toc}}
\renewcommand*{\l@chapter}[2]{\vskip .4em\@dottedtocline{0}{0em}{0em}{\sffamily\bfseries #1}{#2}\vskip .45em}
\renewcommand*{\l@section}{\@dottedtocline{1}{2.0em}{2.1em}}
\renewcommand*{\l@subsection}{\@dottedtocline{2}{4.1em}{2.65em}}
\setcounter{tocdepth}{2}
\renewcommand{\@dotsep}{1.1}
\endinput
