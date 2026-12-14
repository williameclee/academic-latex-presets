\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{basic}[2024/07/28]

%% Declare options
\input{options.def}
% Reports and title page
\def\@document@reporttype{false}
\DeclareOption{report}{\def\@document@reporttype{true}}
\DeclareOption{mla}{\def\@document@reporttype{mla}\def\@document@citation{mla}}
\DeclareOption{engl}{\def\@document@reporttype{english}}
% Pass on options to article class
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClassWithOptions{article}

%% Load custom packages
\RequirePackage{etoolbox}
\RequirePackage{default}

%% Class-specific settings
\mail{williameclee@arizona.edu}
\information{\today}
\def\accentcolour{black}

% Header and footer settings
\f@nch@setoffs
\pagestyle{basic@plain}

% Title
\input{maketitle.def}
\renewcommand{\maketitle}{\maketitle@basic}

\AtBeginDocument{\raggedright}

%% Language settings
\RequirePackage{xstring}
\IfSubStr{\@document@language}{chinese}{
    \author{李恩齊\ En-Chi\ Lee}
}{
    %    \usepackage[english]{babel}
    \author{En-Chi Lee}
}