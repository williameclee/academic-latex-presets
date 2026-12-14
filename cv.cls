\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{cv}[2025/11/28]

%% Class options
\RequirePackage{xkeyval, xstring, etoolbox}

% Concise option
\newif\if@cv@concise
\@cv@concisefalse
\DeclareOption{concise}{\@cv@concisetrue}
% Font options
\newcommand{\@cv@fontfamily}{fira}
\DeclareOptionX{font}{\def\@cv@fontfamily{#1}}
\ExecuteOptionsX{font=fira} % Preset

% Pass on options
\ProcessOptionsX\relax
\ProcessOptions\relax
\LoadClassWithOptions{article}

%% Personal information options
% author
\let\author\undefined
\def\@info@author@default{Author}
\def\@info@author{\@info@author@default}
\def\@info@author@short{\@info@author@default}
\def\@info@author@title{author}
\newcommand{\author}[2][]{
    \def\@info@author{#2}
    \ifx\relax#1\relax
    \def\@info@author@short{#2}
    \else
    \def\@info@author@short{#1}
    \fi
}
% email
\let\mail\undefined
\let\@info@mail\undefined
\def\@info@mail@title{email}
\newcommand{\mail}[1]{
    \def\@info@mail{#1}
}
% phone
\let\phonenumber\undefined
\let\@info@phone\undefined
\def\@info@phone@title{phone}
\newcommand{\phonenumber}[1]{
    \def\@info@phone{#1}
}
% institute
\let\institute\undefined
\let\@info@institute\undefined
\def\@info@institute@title{school}
\newcommand{\institute}[2][]{
    \def\@info@institute{#2}
    \ifx\relax#1\relax\else
    \def\@info@institute@title{#1}
    \fi
}
% update note
\def\@document@colon{:\ }
\let\updatenote\undefined
\def\@info@updatenote@title{last updated}
\def\@info@updatenote@default{\today}
\def\@info@updatenote{\@info@updatenote@default}
\def\@info@updatenote@short{\@info@updatenote@default}
\newcommand{\updatenote}[2][]{
    \def\@info@updatenote{#2}
    \ifx\relax#1\relax
    \def\@info@updatenote@short{#2}
    \else
    \def\@info@updatenote@short{#1}
    \fi
}

%% Geometry
\RequirePackage{geometry, setspace, titlesec}
\geometry{
    a4paper, margin=2cm
}
\setstretch{1.15}

%% Colour settings
\RequirePackage{color, xcolor}
\input{color.def}
\def\accentcolor{sandgreen}

%% Font settings
% Fira
\ifdefstring{\@cv@fontfamily}{fira}{
    \RequirePackage[T1]{fontenc}
    \RequirePackage{fontspec}
    \setsansfont[
        Numbers=Monospaced,
        Scale=0.95
    ]{Fira Sans}
    \renewcommand{\familydefault}{\sfdefault}
}{}
% SF Pro
\ifdefstring{\@cv@fontfamily}{sf}{
    \RequirePackage[T1]{fontenc}
    \RequirePackage{fontspec}
    \setsansfont[
        Numbers=Monospaced,
        Scale=0.9
    ]{SF Pro Text}
    \renewcommand{\familydefault}{\sfdefault}
}{}
% New York
\ifdefstring{\@cv@fontfamily}{ny}{
    \RequirePackage[T1]{fontenc}
    \RequirePackage{fontspec}
    \setmainfont[
        Numbers=Monospaced,
    ]{New York Small}
    \setsansfont[
        Numbers=Monospaced,
        Scale=0.9
    ]{SF Pro Text}
}{}
% Helvetica Neue
\ifdefstring{\@cv@fontfamily}{hv}{
    \RequirePackage[T1]{fontenc}
    \RequirePackage{fontspec}
    \setsansfont[
        Numbers=Monospaced,
        Scale=0.95
    ]{Helvetica Neue}
    \renewcommand{\familydefault}{\sfdefault}
}{}
% Helvetica Neue
\ifdefstring{\@cv@fontfamily}{libertinus}{
    \RequirePackage[T1]{fontenc}
    \RequirePackage{fontspec}
    \usepackage{libertinus}
}{}

%% Link settings
\RequirePackage[hidelinks, breaklinks=true]{hyperref}
% \RequirePackage{luacolor, lua-ul}

% \newunderlinetype\beginMyUnderline[\number\dimexpr1ex]{\cleaders\hbox{%
%         \setlength\unitlength{.1ex}%
%         \begin{picture}(4,0)(0,1)%
%             % \thicklines
%             \linethickness{1.2pt}%
%             \color{\accentcolor}%
%             \put(-0.1,-1){\line(1,0){4.2}}%
%         \end{picture}%
% }}

%% Icon settings
\RequirePackage{fontawesome5, academicons}

\newcommand{\alliconlinks}{} % will hold all entries
\newcommand{\iconlink}[3]{%
    \expandafter\def\expandafter\alliconlinks\expandafter{%
        \alliconlinks%
        \begin{minipage}{\lmarginwidth}%
            \href{#2}{\color{\accentcolor}{#1} #3}%
        \end{minipage}%
        \hspace*{\gap}%
    }%
}

\newcommand{\printiconlinks}{%
    \par\noindent
    \alliconlinks%
}

%% Figure settings
\RequirePackage{graphicx, pdfpages, tikz, pgfplots}

%% Footnote settings
\RequirePackage{footnote}
\makesavenoteenv{tabular}
\makesavenoteenv{table}
\renewcommand*{\thefootnote}{\fnsymbol{footnote}}

%% List settings
\RequirePackage[inline]{enumitem}
\setlist{leftmargin=\parindent}
\newlist{cvlist}{enumerate}{10}
\setlist[cvlist]{
    labelwidth=\lmarginwidth,
    labelsep=\gap,
    leftmargin=\lmarginwidth+\gap,
    align=left,
    label=[\arabic*],
}
\newlist{cvsublist}{itemize}{10}
\setlist[cvsublist]{
    topsep=0pt,
    parsep=0pt,
    label={\color{\accentcolor}\(\bullet\)},
    leftmargin=\gap,
    labelsep=\gap/2,
}

% Backward enumerate
\RequirePackage{refcount}

\newcounter{rev-cvlisti}
\newcounter{rev-cvlistii}
\newcounter{rev-cvlistiii}
\newcounter{rev-cvlistiv}

\newcommand\revcounter[1]{%
    \setcounter{#1}{\inteval{\value{#1}-2}}%
    \stepcounter{rev-#1}%
    \gdef\afterrev{%
        \refstepcounter{rev-#1}%
\setcounter{rev-#1}{0}}}

\AddEnumerateCounter\revcounter\revcounter{} % the 2nd is dummy

\SetEnumitemKey{reverse}{%
    start = {\inteval{\getrefnumber{enum-\EnumitemId}-1}},
    label = {[\hspace*{0.1em}\arabic*\hspace*{0.1em}]\revcounter*},
    ref = [\arabic*],
    after = \afterrev
\label{enum-\EnumitemId}}

%% Header & footer settings
\RequirePackage{fancyhdr, lastpage}
\renewcommand{\headrulewidth}{0pt}
\renewcommand{\footrulewidth}{0pt}
\fancypagestyle{cv@plain}{%
    \fancyhf{}
    \fancyhead[L]{
        \color{\accentcolor}\footnotesize\sffamily
        \ifdefined\@info@mail%
        \href{mailto:\@info@mail}{\@info@author}%
        \else%
        \@info@author%
        \fi
    }
    \fancyfoot[R]{
        \color{\accentcolor}\footnotesize\sffamily
        \thepage\,/\,\pageref{LastPage}%
    }
}
\fancypagestyle{cv@titlepage}{%
    \fancyhf{}
    \fancyfoot[L]{
        \color{\accentcolor}\footnotesize\sffamily
        \ifdefstring{\@info@updatenote}{\@info@updatenote@default}{
            \capitalise{\@info@updatenote@title}\@document@colon \today
        }{
            \@info@updatenote
        }
    }
    \fancyfoot[R]{
        \color{\accentcolor}\footnotesize\sffamily
        \thepage\,/\,\pageref{LastPage}%
    }
}

\pagestyle{cv@plain}

%% Math settings
\RequirePackage{amsmath, amsthm, amsfonts, mathtools}

\RequirePackage{calc}
\newlength{\lmarginwidth}
\newlength{\rmarginwidth}
\newlength{\gap}
\setlength{\lmarginwidth}{0.3\linewidth}
\setlength{\rmarginwidth}{0.3\linewidth}
\setlength{\gap}{1em}

% Title formats
\titleformat{\section}{\color{\accentcolor}\bfseries\Large\scshape}{}{\baselineskip}{}
% \titleformat{\section}{\color{\accentcolor}\bfseries\Large\MakeUppercase}{}{\baselineskip}{}
\titlespacing*{\section}{0pt}{\baselineskip}{0em}

\titleformat{\subsection}{\bfseries\large}{}{\baselineskip}{}
\titlespacing*{\subsection}{0pt}{0.5\baselineskip}{-0.25\baselineskip}

%% Custom commands
\newcommand{\alert}[1]{{\color{\accentcolor}#1}}
\ifdefined\docOptionChinese
\newcommand{\certif}[2]{#1–\newline #2}
\else
\newcommand{\certif}[2]{#1–\newline #2}
\fi
\newcommand{\sectionline}{\noindent\makebox[\linewidth]{{\color{\accentcolor}\rule{\linewidth}{1pt}}}}

% Insert title
\RequirePackage{mfirstuc} % for capitalising words

% capitalise the first letter of each word
\def\capitalisefirst#1#2{%
    \uppercase{#1}#2%
}
\newcommand{\capitalise}[1]{%
    \expandafter\capitalisefirst#1%
}

\renewcommand{\maketitle}{
    \def\captionstyle{\scshape\capitalise}% Style for captions
    \noindent
    \thispagestyle{cv@titlepage}
    {\Huge\bfseries \@info@author}
    \par
    \vspace{-0.3\baselineskip}
    \sectionline%
    \begin{cvlist}[topsep=0pt, parsep=0pt]
        \ifdefined\@info@mail\ifx\relax\@info@mail\relax\else%
    \item[\captionstyle\@info@mail@title] \href{mailto:\@info@mail}{\@info@mail}
        \fi
        \ifdefined\@info@phone\ifx\relax\@info@phone\relax\else%
    \item[\captionstyle\@info@phone@title] \@info@phone
        \fi
        \ifdefined\@info@institute\ifx\relax\@info@institute\relax\else%
    \item[\captionstyle\@info@institute@title] \@info@institute
        \fi
    \end{cvlist}
    \vspace*{0.5\baselineskip}
    \printiconlinks%
}

%% Events
\RequirePackage{listofitems}

\newcommand{\detail}[2][]{%
    \if@cv@concise#1\else#2\fi%
}

\NewDocumentCommand{\cvitem}{sO{}m}{
    % #1: star (whether to wrap in detail)
    % #2: label
    \IfBooleanTF#1{
        \detail{%
            \ifx\relax#2\relax%
        \item #3%
            \else%
        \item[\scshape#2] #3%
            \fi%
        }%
    }{%
        \ifx\relax#2\relax%
    \item #3%
        \else%
    \item[\scshape#2] #3%
        \fi%
    }%
}

\newcommand{\event}[5]{%
    % #1: time
    % #2: location/event
    % #3: position
    % #4: description
    % #5: secondary institute/host
    \let\timestring\undefined%
    \newcommand{\timestring}{#1}%
    \readlist*\timelist{\timestring}%
    \noindent%
    \begin{minipage}[t]{\lmarginwidth}%
        \ifnum\listlen\timelist[]=1 %
        \timelist[1]%
        \else%
        \timelist[1]--\timelist[2]%
        \fi% date
    \end{minipage}
    \hspace*{\gap}
    \begin{minipage}[t]{\linewidth-\lmarginwidth-\gap}%
        \textbf{#2}%
        \ifx\relax#3\relax\else, #3\fi% event
        \ifx\relax#5\relax\else\par#5\fi % institute
        \ifx\relax#4\relax\else\par#4\par\fi % description
    \end{minipage}
    \newline
}