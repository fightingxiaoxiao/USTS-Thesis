%% 苏州科技大学本科毕业设计（论文）教学模板，非校方发行版
\NeedsTeXFormat{LaTeX2e}[2022-06-01]
\ProvidesClass{uststhesis}[2026/12/21 v1.2 USTS undergraduate thesis]
\RequirePackage{iftex}
\RequireXeTeX
\RequirePackage{kvoptions,etoolbox}
\SetupKeyvalOptions{family=USTS,prefix=usts@}
\DeclareStringOption[word]{mode}
\DeclareBoolOption[true]{cover}
\DeclareBoolOption[false]{centertitle}
\DeclareBoolOption[true]{vectorlogo}
\DeclareStringOption[strict]{fonts}
\DeclareStringOption[chapter]{numbering}
\DeclareStringOption[2025]{bibyear}
\DeclareStringOption[mac]{wordmark}
\DeclareBoolOption[false]{teaching}
\ProcessKeyvalOptions*
\newcommand\usts@validate[2]{%
  \edef\usts@val{\csname usts@#1\endcsname}%
  \def\usts@ok{0}\def\do##1{\ifdefstring{\usts@val}{##1}{\def\usts@ok{1}}{}}%
  \docsvlist{#2}\ifnum\usts@ok=0 \ClassError{uststhesis}{Invalid #1=\usts@val}{Use #2}\fi}
\usts@validate{mode}{word,spec}
\usts@validate{fonts}{strict,preview}
\usts@validate{numbering}{chapter,global}
\usts@validate{bibyear}{2025,2015,1987}
\usts@validate{wordmark}{mac,original,shuti}
\newif\ifusts@spec
\ifdefstring{\usts@mode}{spec}{\usts@spectrue}{}
\LoadClass[UTF8,zihao=-4,a4paper,oneside,openany,fontset=none,scheme=chinese]{ctexbook}
\RequirePackage{geometry,graphicx,xcolor,eso-pic,amsmath,unicode-math,booktabs,longtable,caption,tabularx,adjustbox}
\RequirePackage{tikz}
\RequirePackage{float}
\linespread{1}\selectfont
\newcommand\Usize[2]{\fontsize{#1bp}{#2bp}\selectfont}
%% 字体按实际使用检查；预览模式禁止无提示替换
\def\usts@missing{}
\newcommand\Uchoose[3]{\IfFontExistsTF{#2}{\def#1{#2}}{\def#1{#3}\xappto\usts@missing{[#2] }}}
\Uchoose\Usong{SimSun}{FandolSong-Regular.otf}
\Uchoose\Uhei{SimHei}{FandolHei-Regular.otf}
\Uchoose\Ulatin{Times New Roman}{texgyretermes-regular.otf}
% 公式按实际字形分配，避免斜体、粗体缺失时静默退回其他字体。
\ifdefstring{\Ulatin}{Times New Roman}{%
 \Uchoose\Ulatinitalic{Times New Roman Italic}{texgyretermes-italic.otf}
 \Uchoose\Ulatinbold{Times New Roman Bold}{texgyretermes-bold.otf}
 \Uchoose\Ulatinbolditalic{Times New Roman Bold Italic}{texgyretermes-bolditalic.otf}
}{}
\ifusts@cover
 \Uchoose\Ukai{KaiTi_GB2312}{FandolKai-Regular.otf}
 \ifusts@vectorlogo
  \IfFileExists{figures/usts-wordmark.pdf}{}{%
   \ClassError{uststhesis}{Missing figures/usts-wordmark.pdf}{Restore the vector wordmark or set vectorlogo=false.}}
 \else
 \ifdefstring{\usts@wordmark}{mac}{\Uchoose\Ulogo{Arial Unicode MS}{FandolHei-Regular.otf}}{%
  \ifdefstring{\usts@wordmark}{shuti}{\Uchoose\Ulogo{FZShuTi}{FandolHei-Regular.otf}}{%
   \Uchoose\Ulogo{方正新舒体简体}{FandolHei-Regular.otf}}}
 \fi
\fi
\ifusts@teaching\Uchoose\Ufang{FangSong_GB2312}{FandolFang-Regular.otf}\fi
\ifdefempty{\usts@missing}{}{%
 \ifdefstring{\usts@fonts}{strict}{%
 \ClassError{uststhesis}{Missing fonts: \usts@missing}{Install the listed fonts or explicitly use fonts=preview.}%
 \csname @@end\endcsname}{\ClassWarningNoLine{uststhesis}{PREVIEW. Missing fonts: \usts@missing}}}
\ifdefstring{\usts@fonts}{preview}{%
 \AddToShipoutPictureFG{\AtPageUpperLeft{\put(0,-24){\makebox[\paperwidth]{\color{red!80!black}\rmfamily\footnotesize PREVIEW / 预览稿\quad\usts@missing}}}}}{}
\ifdefstring{\Ulatin}{Times New Roman}{\setmainfont{Times New Roman}[
 ItalicFont={\Ulatinitalic},BoldFont={\Ulatinbold},BoldItalicFont={\Ulatinbolditalic}]}{%
 \setmainfont{texgyretermes-regular.otf}[BoldFont=texgyretermes-bold.otf,ItalicFont=texgyretermes-italic.otf,BoldItalicFont=texgyretermes-bolditalic.otf]}
% Times New Roman 提供普通数学字母与数字。伸缩符号和数学参数取自 Termes Math。
\setmathfont{texgyretermes-math.otf}[BoldFont={texgyretermes-math.otf}]
\ifdefstring{\Ulatin}{Times New Roman}{%
 \setmathfont{\Ulatin}[BoldFont={\Ulatinbold},Script=Default,script-features={},sscript-features={},
   range=up/{Latin,latin,Greek,greek,num}]
 \setmathfont{\Ulatinitalic}[BoldFont={\Ulatinbolditalic},Script=Default,script-features={},sscript-features={},
   range=it/{Latin,latin,Greek,greek}->up]
 \setmathfont{\Ulatinbold}[BoldFont={\Ulatinbold},Script=Default,script-features={},sscript-features={},
   range=bfup/{Latin,latin,Greek,greek,num}->up]
 \setmathfont{\Ulatinbolditalic}[BoldFont={\Ulatinbolditalic},Script=Default,script-features={},sscript-features={},
   range=bfit/{Latin,latin,Greek,greek}->up]
}{}
% Times New Roman 斜体 f 的右端伸出字框约 0.196 em。
% 用随数学字号缩放的字距保护右上标。保留直立函数名和显式指定的数学字族。
\ExplSyntaxOn
\cs_new:Npn \usts_math_f: {
  \int_compare:nNnTF {\tex_fam:D} < {0}
    { {\usts_math_f_glyph: \mkern 3mu} }
    { \usts_math_f_glyph: }
}
\ifdefstring{\Ulatin}{Times~New~Roman}{
  \AddToHook{begindocument/end}{
    \Umathcharnumdef\usts_math_f_glyph: = \Umathcodenum 102 \scan_stop:
    \char_set_active_eq:nN {102} \usts_math_f:
    \mathcode 102 = "8000 \scan_stop:
  }
}{}
\ExplSyntaxOff

\setCJKmainfont{\Usong}[AutoFakeBold=2,ItalicFont=\Usong]
\setCJKsansfont{\Uhei}[AutoFakeBold=2.6]
\setCJKmonofont{\Usong}
\newCJKfontfamily\Usongface{\Usong}[AutoFakeBold=2]
\newCJKfontfamily\Uheiface{\Uhei}[AutoFakeBold=2.6]
\ifusts@cover
 \newCJKfontfamily\Ukaiface{\Ukai}[AutoFakeBold=2]
 \ifusts@vectorlogo\else\newCJKfontfamily\Ulogoface{\Ulogo}\fi
\fi
\ifusts@teaching
 \newCJKfontfamily\Ufangface{\Ufang}
 \xeCJKDeclareCharClass{CJK}{"00D7,"2474->"2487}
\fi
\newcommand\Ublack{\rmfamily\Uheiface\bfseries}
\newcommand\Ubody{\normalfont\Usongface\Usize{12}{23.4}\parindent=24bp}
\newcommand\Usmall{\normalfont\Usongface\Usize{10.5}{18}}
%% 模式与实测的页眉文字基线、分隔线、页码基线（自纸张上缘量起）
\ifusts@spec
 \geometry{left=30mm,right=25mm,top=32mm,bottom=30mm,headsep=0pt,headheight=0pt}
 \def\Uheadtext{苏州科技大学本科毕业\thesistype}
 \def\Uheadbase{67.1}\def\Urulebase{71.6}\def\Ufootbase{782.6}
\else
 \geometry{left=31.75mm,right=31.75mm,top=25.4mm,bottom=25.4mm,headsep=0pt,headheight=0pt}
 \def\Uheadtext{苏州科技大学本科生毕业\thesistype}
 \def\Uheadbase{53}\def\Urulebase{57.8}\def\Ufootbase{790.3}
\fi
\pagestyle{empty}
\let\ps@plain\ps@empty
\newif\ifUcoverpage
\AddToShipoutPictureBG{\ifUcoverpage\else
 \AtPageUpperLeft{\setlength{\unitlength}{1bp}%
 \put(\LenToUnit{\dimexpr1in+\oddsidemargin\relax},0){%
 \put(0,-\Uheadbase){\makebox[\textwidth]{\Usmall\Uheadtext}}%
 \put(-1.4,-\Urulebase){\rule{\dimexpr\textwidth+2.8bp}{.72bp}}%
 \put(0,-\Ufootbase){\makebox[\textwidth]{\ifusts@spec\Usmall\else\normalfont\Usize{9}{12}\fi\thepage}}}}%
\fi}
%% 封面各栏沿用学校表单的纸面尺寸；长题目自动折行。
\def\usts@field#1{\expandafter\def\csname U@#1\endcsname{}\define@key{Uinfo}{#1}{\expandafter\def\csname U@#1\endcsname{##1}}}
\forcsvlist{\usts@field}{english,studentid,grade,college,major,cohort,author,advisor,coadvisor,year,type}
% 以封面性质为准。未选性质的教学样张保留 Word 的并列写法。
\newcommand\thesistype{设计（论文）}
\newcommand\thesissetup[1]{%
 \setkeys{Uinfo}{#1}%
 \ifdefempty{\U@type}{\renewcommand\thesistype{设计（论文）}}{%
  \ifdefstring{\U@type}{design}{\renewcommand\thesistype{设计}}{%
   \ifdefstring{\U@type}{thesis}{\renewcommand\thesistype{论文}}{%
    \ClassError{uststhesis}{Invalid type=\U@type}{Use type=design or type=thesis.}}}}}
\ExplSyntaxOn
% 同一份题名，封面接受断行标记，摘要与 PDF 属性使用无标记的文字。
\def\U@covertitle{}
\def\U@title{}
\define@key{Uinfo}{title}{
  \tl_set:Nn \U@covertitle {#1}
  \tl_replace_all:Nnn \U@covertitle {设计（论文）} {\thesistype}
  \tl_replace_all:Nnn \U@covertitle {设计(论文)} {\thesistype}
  \tl_set_eq:NN \U@title \U@covertitle
  \tl_remove_all:Nn \U@title {\\}
}
\cs_new_protected:Npn \Udisplayyear {
  \tl_set_eq:NN \l_tmpa_tl \U@year
  \tl_replace_all:Nnn \l_tmpa_tl {〇} {{\Usongface 〇}}
  \tl_use:N \l_tmpa_tl
}
% 固定封面字格。中文题名允许自然折行，保留全角括号内侧的字距。
\cs_new_protected:Npn \Ucoverlabel #1 {
  \xeCJKsetup{PunctStyle=plain}
  \tl_set:Ne \l_tmpa_tl {#1}
  \tl_if_empty:NTF \U@type
    {\tl_map_inline:Nn \l_tmpa_tl {\makebox[41bp][l]{##1}}}
    {\tl_map_inline:Nn \l_tmpa_tl {\makebox[41bp][c]{##1}}}
}
\cs_new_protected:Npn \Uspacedtitle {
  \xeCJKsetup{PunctStyle=plain,CJKglue={\hskip 4.07bp}}
  \rightskip=4.07bp~plus~1fil\relax
  \tl_set_eq:NN \l_tmpa_tl \U@title
  \tl_replace_all:NnV \l_tmpa_tl {\thesistype} \thesistype
  \tl_replace_all:Nnn \l_tmpa_tl {（} {（\kern4.07bp}
  \tl_replace_all:Nnn \l_tmpa_tl {）} {\kern4.07bp）}
  \tl_use:N \l_tmpa_tl
}
% Word 导出的性质栏为 15.12 磅楷体，每个汉字占 15 磅。
\cs_new_protected:Npn \Utypechars #1 {
  \group_begin:
    \Ukaiface \Usize{15.12}{18} \xeCJKsetup{PunctStyle=plain}
    \tl_map_inline:nn {#1} {\makebox[15bp][l]{##1}}
  \group_end:
}
\ExplSyntaxOff
% Word 封面的方框占一个 15 磅字格，框线外沿宽约 10.1 磅；两项间隔七个半角空格。
\newcommand\Ucheck[1]{\makebox[15bp][l]{\kern2.35bp%
  \tikz[baseline=-.9bp,x=1bp,y=1bp]{%
    \draw[line width=.65bp](0,0)rectangle(9.45,9.45);
    \ifdefstring{\U@type}{#1}{\draw[line width=1bp](1,4.75)--(3.8,1.9)--(8.45,8.45);}{}}}}
\newcommand\Uboxfield[3]{\put(#1,-136.6){\framebox(#2,42.5)[l]{\hspace{5.5bp}\Ukaiface\Usize{15}{18}#3}}}
\newcommand\Urow[3]{\put(157,-#1){\makebox[75bp][l]{\bfseries#2}}\put(248,-#1){%
 \makebox[206bp]{\adjustbox{max width=202bp}{\Ukaiface#3}}%
 \put(-206,-4.8){\rule{206bp}{.5bp}}}}
% 11 位学号用 15 磅字，数字只在水平方向缩至 80%。
\newcommand\Ustudentfield{%
  \ifdefempty{\U@studentid}{\Uboxfield{90}{113.5}{学号：}}{%
    \Uboxfield{90}{113.5}{\kern-.5bp 学号：\kern-7.5bp%
      \adjustbox{max width=66bp}{\scalebox{.8}[1]{\U@studentid}}}}}
\newsavebox\Utitlebox
\newcommand\makecover{\ifusts@cover
 \clearpage\Ucoverpagetrue\thispagestyle{empty}
 \sbox{\Utitlebox}{\vtop{%
   \Ukaiface\Usize{15}{34.3}\centering
   \ifusts@centertitle
     % 第一行避开“题目”栏，第二行以横线右端为限，两行都关于纸张中线对称。
     \hsize=\paperwidth
     \parshape 2 129bp \dimexpr\paperwidth-258bp\relax
       \dimexpr\paperwidth-487.5bp\relax \dimexpr975bp-\paperwidth\relax
     \let\\\break
   \else
     \hsize=358.5bp
   \fi
   \noindent\strut\U@covertitle\strut\par}}%
 \ifdim\dp\Utitlebox>52bp\ClassError{uststhesis}{Cover title exceeds two lines}{Shorten the title or check manual breaks.}\fi
 \AddToShipoutPictureFG*{\AtPageUpperLeft{\begingroup\setlength{\unitlength}{1bp}\linethickness{.55bp}\normalfont\Usize{15}{18}%
 \Ustudentfield%
 \Uboxfield{402}{103.5}{成绩：\adjustbox{max width=50bp}{\U@grade}}%
 % 校名占原有六字的宽度，矢量稿等比缩放，中心距纸张顶端 197 bp。
 \ifusts@vectorlogo
  \put(0,-197){\makebox[\paperwidth]{\raisebox{-.5\height}{\includegraphics[width=222bp]{figures/usts-wordmark.pdf}}}}%
 \else
  \put(0,-211){\makebox[\paperwidth]{\Ulogoface\Usize{37}{45}苏州科技大学}}%
 \fi
 \put(0,-295.9){\makebox[\paperwidth]{\Usongface\Usize{35}{45}\Ucoverlabel{毕业\thesistype}}}%
 \put(78,-389.3){\Ukaiface\bfseries 题\hspace{15bp}目}%
 \put(129,-394.3){\rule{358.5bp}{.5bp}}\put(72,-428.6){\rule{415.5bp}{.5bp}}%
 \put(\ifusts@centertitle 0\else 129\fi,-389.3){\usebox{\Utitlebox}}%
 \put(166.45,-474.96){\Utypechars{性}\hspace{15bp}\Utypechars{质：毕业设计}\Ucheck{design}%
   \hspace{52.5bp}\Utypechars{毕业论文}\Ucheck{thesis}}%
 \Usongface\Urow{522.5}{院\hspace{30bp}系：}{\U@college}\Urow{551.3}{专\hspace{30bp}业：}{\U@major}%
 \Urow{580.4}{年\hspace{30bp}级：}{\U@cohort}\Urow{609.2}{姓\hspace{30bp}名：}{\U@author}%
 \Urow{638}{指导教师：}{\U@advisor}\Urow{666.8}{}{\U@coadvisor}%
 \put(0,-739.2){\makebox[\paperwidth]{\Ukaiface\Udisplayyear 年}}\endgroup}}%
 \null\clearpage\Ucoverpagefalse\fi}
%% 章节和目录。正文使用实测的 Word 1.5 倍行距（15.6×1.5 bp）。
\raggedbottom
\setlength{\emergencystretch}{2em}
\setlength\parskip{0pt}
\setlength\parindent{24bp}
% 脚注序号顶格，正文各行悬挂一字。较长的序号另留四分之一字间距。
\renewcommand\@makefntext[1]{%
  \setbox\@tempboxa\hbox{\@makefnmark}%
  \parindent\z@
  \leftskip=\glueexpr\wd\@tempboxa+.25em\relax
  \ifdim\leftskip<1em \leftskip=1em\relax\fi
  \noindent\llap{\hb@xt@\leftskip{\box\@tempboxa\hfil}}#1}
\setcounter{tocdepth}{2}
\setcounter{secnumdepth}{3}
\providecommand\Ustarhint{}
\providecommand\Uheadhint[1]{}
% 正文与目录共用相对字距。英文编号前四分之一字，后留一字。
\newcommand\Uappname{附录\hspace{.25em}}
\newcommand\Uappgap{\hspace{1em}}
\newcommand\appendixref[1]{\mbox{\Uappname\ref{#1}}}
% 只在标题和目录排印编号时加宽分隔点，不改变交叉引用、书签或计数器。
% 正文保留原编号宽度与原间隔之和，目录沿用编号栏宽。长编号至少留半字。
\ExplSyntaxOn
\box_new:N \l_usts_num_box
\tl_new:N \l_usts_num_tl
\dim_new:N \l_usts_num_width_dim
\cs_new_protected:Npn \Uspacednumber #1#2#3 {
  \group_begin:
  \tl_set:Ne \l_usts_num_tl {#3}
  \hbox_set:Nn \l_usts_num_box { \tl_use:N \l_usts_num_tl }
  \dim_set:Nn \l_usts_num_width_dim { \dim_max:nn {#1} { \box_wd:N \l_usts_num_box + #2 } }
  \tl_replace_all:Nnn \l_usts_num_tl {.} { .\kern .25em\relax }
  \hbox_set:Nn \l_usts_num_box { \tl_use:N \l_usts_num_tl }
  \hbox_to_wd:nn { \dim_max:nn {\l_usts_num_width_dim} { \box_wd:N \l_usts_num_box + .5em } }
    { \box_use:N \l_usts_num_box \hfil }
  \group_end:
}
\ExplSyntaxOff
\def\Uchapfmt{\xeCJKsetup{CJKecglue={\hskip 0pt}}\centering\Ublack\Usize{15}{31.2}}
% 仅为普通章号恢复目录中的四分之一字间距，章名内部和附录仍按原规则。
% 教学复现稿保留原始 DOC 里紧排的章号。
\newcommand\Uchapnumberfmt{\ifusts@teaching\else
  \xeCJKsetup{CJKecglue={\hskip .25em\relax}}\fi}
\def\Usecfmt{\raggedright\Ublack\Usize{14}{23.4}}
\def\Usubfmt{\raggedright\Ublack\Usize{12}{23.4}}
\ctexset{
 chapter={name={第,章},nameformat=\Uchapnumberfmt,number=\arabic{chapter},aftername=\hspace{7.5bp},
  format=\Uchapfmt,beforeskip=16.2bp,afterskip=25.6bp,fixskip=true,afterindent=true},
 section={format=\Usecfmt,beforeskip=4.3bp,afterskip=3.4bp,afterindent=true,nameformat=\Uspacednumber{0pt}{15bp},aftername={}},
 subsection={format=\Usubfmt,beforeskip=0pt,afterskip=0pt,afterindent=true,nameformat=\Uspacednumber{0pt}{12bp},aftername={}},
 subsubsection={format=\Usubfmt,beforeskip=0pt,afterskip=0pt,afterindent=true,nameformat=\Uspacednumber{0pt}{6bp},aftername={}},
 appendix={name={\Uappname,},number=\Alph{chapter}},
 contentsname={目\hspace{15bp}录},figurename=图,tablename=表
}
%% B05：两种版式均从纸张上缘量到编号章首行文字基线。
%% 15 bp 黑体章号的基线在行框上沿下方约 12.422 bp。
\newlength\Uchapterbaseline
\setlength\Uchapterbaseline{100bp}
\newcommand\Unumberedspacing{%
 \ctexset{chapter/beforeskip={\dimexpr\Uchapterbaseline-1in-\voffset-\topmargin-\headheight-\headsep-12.422bp\relax}}%
 \ifusts@spec\ctexset{chapter/afterskip=25.6bp}%
 \else\ctexset{chapter/afterskip=27.33bp}\fi}
\newcommand\Ubackspacing{\ctexset{chapter/beforeskip=8.4bp,chapter/afterskip=23.2bp}}
% 附录目录自行输出字母和标题，避免叠加普通章的编号留白。
\newcommand\Uappsettings{%
 \ctexset{chapter/nameformat={},chapter/aftername=\Uappgap,
  chapter/tocline={\CTEXifname{\CTEXthechapter\Uappgap}{}##2}}}
\AddToHook{cmd/appendix/after}{\Uappsettings\ifusts@spec
 \ctexset{chapter/beforeskip=16.2bp,chapter/afterskip=25.6bp}%
 \else\Ubackspacing\fi}
\newcommand\Ustar[1]{\Ubackspacing\chapter*{\Ustarhint#1}\Unumberedspacing\phantomsection\addcontentsline{toc}{chapter}{#1}}
\newcommand\Uconclusion{\Ustar{结\hspace{15bp}论}}
\newcommand\Uthanks{\Ustar{致\hspace{15bp}谢}}
\newcommand\Urefsname{参\hspace{7.5bp}考\hspace{7.5bp}文\hspace{7.5bp}献}
\newcommand\Uappendixtitle[1]{\par\vspace{-3.5bp}{\centering\Ublack\Usize{15}{31.2}\Uheadhint{45}#1\par}%
 \phantomsection\addcontentsline{toc}{section}{#1}\nobreak\vspace{11bp}}
% 译文题名按样张单列一行并进入目录。英文原题单列但不重复列入目录。
% 空行与样张中的标记占用相同的行高，学生稿不打印标记。
\newcommand\Utranslationblank{\par\noindent\vphantom{（空1行）}\par}
\newcommand\translationtitle[1]{\Utranslationblank\Uappendixtitle{#1}\Utranslationblank}
\newcommand\originaltitle[1]{\par\begingroup
 \centering\normalfont\bfseries\Usize{15}{21}#1\par\endgroup
 \nobreak\vspace{12bp}}
% XeLaTeX 逐页放置外文原件。第一页为附录标题留位，后续页沿用版心和页码。
\ExplSyntaxOn
\NewDocumentCommand\originalpdf{m}{
  \par\group_begin:
  \int_set:Nn \l_tmpa_int {\XeTeXpdfpagecount "#1" }
  \int_compare:nNnF {\l_tmpa_int}>{0}{
    \ClassError{uststhesis}{Cannot~read~PDF~#1}{Check~the~path~and~PDF~format.}
  }
  \int_step_inline:nn {\l_tmpa_int}{
    \int_compare:nNnTF {##1}={1}
      {\dim_set:Nn \l_tmpa_dim {\textheight-62bp}}
      {\clearpage\dim_set:Nn \l_tmpa_dim {\textheight-2bp}}
    \nointerlineskip\noindent
    \makebox[\linewidth][c]{\includegraphics[page=##1,width=\linewidth,
      height=\l_tmpa_dim,keepaspectratio]{#1}}\par
  }
  \group_end:
}
\ExplSyntaxOff
\renewcommand\tableofcontents{\begingroup\ctexset{chapter/beforeskip=17.32bp}\chapter*{\contentsname}\endgroup\vspace{24.68bp}%
 \begingroup\Usize{10.5}{15.6}\parindent\z@\parskip\z@
  % 样张目录中的乘号按西文字体排，正文仍按中文全角排。
  \ifusts@teaching\XeTeXcharclass"00D7=0\relax\fi
  \@starttoc{toc}\endgroup\clearpage}
%% 目录点线按页码实际宽度收尾，兼容罗马页码和多位数。
\renewcommand\@dotsep{0}
\newlength\Upagewidth
\newcommand\Umeasurepage[1]{\settowidth{\Upagewidth}{\normalfont #1}%
 \addtolength{\Upagewidth}{0.75bp}\def\@pnumwidth{\Upagewidth}}
\renewcommand\l@chapter[2]{\addvspace{4.5bp}\begingroup\Umeasurepage{#2}
 \def\numberline##1{##1\hspace{5.25bp}}\@dottedtocline{0}{0pt}{0pt}{{\rmfamily\Uheiface#1}}{#2}\endgroup}
\newcommand\Utocline[5]{\begingroup\Umeasurepage{#5}
 \def\numberline##1{{\rmfamily\Uheiface\Uspacednumber{#3}{0pt}{##1}}}%
 \@dottedtocline{#1}{#2}{#3}{#4}{#5}\endgroup}
\renewcommand\l@section[2]{\Utocline{1}{21bp}{31.5bp}{#1}{#2}}
\renewcommand\l@subsection[2]{\Utocline{2}{42bp}{42bp}{#1}{#2}}
\newcommand\Ublue{\ifusts@teaching\color{blue}\fi}
\providecommand\Uhintbox[1]{}\newcommand\Ublank[1]{\par\ifnum#1=2 \vspace{23.4bp}\fi
 \noindent\ifusts@teaching{\color{red}（空#1行）}\else\strut\fi\par}
\newcommand\Uabstract[3]{%
 \clearpage\begingroup\Ubody
 \ifstrequal{#1}{zh}{%
  \ifusts@teaching\noindent{\raisebox{-8.6bp}[0pt][0pt]{\Usize{14}{23.4}\Ufangface 附件三\Usongface\color{blue}:毕业\ifdefempty{\U@type}{设计(论文)}{\thesistype}样式}}\par\else\null\par\fi
  \vspace{44.2bp}{\centering\Ublack\Usize{18}{30}\Uheadhint{1}\Uspacedtitle\par}
  \vspace{27.3bp}{\centering\Ublack\Usize{16}{31.2}\Uheadhint{2}摘\hspace{16bp}要\par}
 }{%
  \ifusts@teaching\noindent{\raisebox{-8.6bp}[0pt][0pt]{\Usize{14}{23.4}\Ublue\Uhintbox{2}“外文摘要”样式}}\par\else\null\par\fi
  \vspace{42.5bp}{\centering\bfseries\Usize{18}{30}\Ublue\Uheadhint{4}\U@english\par}
  \vspace{24.7bp}{\centering\bfseries\Usize{16}{30}\Uheadhint{5}Abstract\par}%
 }
 \ifstrequal{#1}{zh}{\vspace{2.7bp}}{\vspace{-1.3bp}}\Ublank{1}{\Ublue#2\par}
 \Ublank{2}\noindent
 \ifstrequal{#1}{zh}{{\Ublack\Uheadhint{3}关键词}\hspace{12bp}}{{\bfseries\Uhintbox{2}\Uheadhint{6}Keywords}\hspace{6bp}}%
 {\Ublue#3\par}\endgroup}
\newcommand\CNabstract[2]{\Uabstract{zh}{#1}{#2}}
\newcommand\ENabstract[2]{\Uabstract{en}{#1}{#2}}
\renewcommand\frontmatter{\clearpage\@mainmatterfalse\pagenumbering{Roman}\Ubody}
\renewcommand\mainmatter{\clearpage\@mainmattertrue\Unumberedspacing\pagenumbering{arabic}\Ubody}
%% 三个计数器独立，同一开关切换
\ifdefstring{\usts@numbering}{global}{%
 \counterwithout{figure}{chapter}\counterwithout{table}{chapter}\counterwithout{equation}{chapter}}{%
 \counterwithin{figure}{chapter}\counterwithin{table}{chapter}\counterwithin{equation}{chapter}}
\DeclareCaptionFont{ustssmall}{\Usmall}
\DeclareCaptionLabelFormat{ustslabel}{#1#2}
\captionsetup{font=ustssmall,labelformat=ustslabel,labelsep=quad,justification=centering,skip=5bp}
\captionsetup[table]{position=top}
% 浮动体初始化会恢复正文字号，待其完成后再为图表设置五号字。
\AddToHook{cmd/@floatboxreset/after}{%
 \ifdefstring{\@captype}{table}{\Usmall}{\ifdefstring{\@captype}{figure}{\Usmall}{}}}
\AtBeginEnvironment{longtable}{\Usmall}
\newcommand\Ucontinued[2]{\multicolumn{#1}{r}{续表\thetable}\\*#2}
\renewcommand\tagform@[1]{\maketag@@@{\normalfont（\ignorespaces#1\unskip\@@italiccorr）}}
%% 文献样式随项目提供，不改系统 TeX Live
\edef\usts@bibopts{backend=biber,style=gb7714-\usts@bibyear,sorting=none}
\expandafter\PassOptionsToPackage\expandafter{\usts@bibopts}{biblatex}
\RequirePackage{biblatex}
\renewcommand*{\bibfont}{\Usmall}
\setlength\bibitemsep{0pt}
\setlength\bibparsep{0pt}
\defbibheading{ustsrefs}[\Urefsname]{\Ustar{#1}}
% 仅统计本次文末列表中实际排出的条目，重复引用不重复计算。
\newcounter{ustsrefsprinted}
\AtEveryBibitem{\stepcounter{ustsrefsprinted}}
\newcommand\printreferences{%
 \setcounter{ustsrefsprinted}{0}%
 \printbibliography[heading=ustsrefs]%
 \ifusts@teaching\else
  \ifnum\value{ustsrefsprinted}<10\relax
   \ClassWarningNoLine{uststhesis}{Only \arabic{ustsrefsprinted} reference(s) printed (below 10).\MessageBreak
     参考文献不足 10 篇，请核对学院要求。PDF 继续生成}%
  \fi
 \fi}
\RequirePackage[hidelinks,unicode,bookmarksnumbered,hypertexnames=false]{hyperref}
% 使用子图自己的标签生成完整编号，保留子题注默认的 (a)、(b)。
\AddToHook{package/subcaption/after}{%
  \labelformat{subfigure}{\thefigure(#1)}%
  \captionsetup[subfigure]{hypcap=true}}
% “图”和完整编号共用一个链接，避免“图”和编号在行末分开。
\DeclareRobustCommand{\figref}[1]{\hyperref[#1]{图~\ref*{#1}}}
\pdfstringdefDisableCommands{\def\figref#1{图\ref{#1}}\def\Uappname{附录 }\def\Uappgap{ }\def\hspace#1{}\def\Ublue{}\def\Ublack{}}
\AtBeginDocument{\Ubody\hypersetup{pdftitle={\U@title},pdfauthor={\U@author}}}
\endinput
