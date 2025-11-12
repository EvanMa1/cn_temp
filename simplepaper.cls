% 初始化
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{simplepaper}[2023/1/28 v0.01 SimplePaper class]

% 设置参数
\RequirePackage{kvoptions}
\RequirePackage{etoolbox}
\RequirePackage{calc}

\SetupKeyvalOptions{family=SIMPLE, prefix=SIMPLE@, setkeys=\kvsetkeys}
\newcommand{\skv}[1]{\kvsetkeys{SIMPLE}{#1}}

% 获取语言参数，默认英文
\DeclareStringOption[en]{lang}
\DeclareVoidOption{cn}{\skv{lang=cn}}
\DeclareVoidOption{en}{\skv{lang=en}}

% 获取中文字体参数，默认plain
\DeclareStringOption[plain]{chinesefont}
% Minimal simplepaper class: thin wrapper around article with basic Chinese and bibliography support.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{simplepaper}[2025/11/12 v0.1 Minimal simplepaper class]

% Pass unknown options to article
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass{article}

% Basic packages
\RequirePackage{iftex}
\RequirePackage[left=1.25in,right=1.25in,top=1in,bottom=1in]{geometry}
\RequirePackage{hyperref}

% Basic Chinese support when using XeTeX/LuaTeX (kept minimal)
\ifXeTeX\RequirePackage[UTF8,scheme=plain]{ctex}\fi
\ifLuaTeX\RequirePackage[UTF8,scheme=plain]{ctex}\fi

% Bibliography (numeric, no sorting)
\RequirePackage[backend=biber,style=numeric,sorting=none]{biblatex}
\addbibresource{ref.bib}

% Simple heading for references
\defbibheading{simplepaper}[参考文献]{\section*{#1}}