\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{note}[2023/12/18]

%% Declare options
\input{options.def}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
% \DeclareKeys
% {
%     level   .tl_set:N         = \l__mytheorem_level_tl
%     ,level   .initial:n        = section
% }

% \ProcessKeyOptions
\ProcessOptions\relax
\LoadClassWithOptions{article}

%% Load custom packages
\RequirePackage{default}

\def\accentcolour{myblue}
\def\lightcolour{mybluelight}
\def\secondarycolour{mygreen}

% Title page
\input{maketitle.def}
\let\maketitle\maketitle@note@titlepage

% Label settings
\numberwithin{equation}{section}
\numberwithin{table}{section}
\numberwithin{figure}{section}

\RequirePackage{sectsty}
\setcounter{tocdepth}{2}

% Header and footer settings
\f@nch@setoffs
\pagestyle{note@plain}