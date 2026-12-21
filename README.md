# 苏州科技大学本科毕业设计（论文）LaTeX 模板

本模板供教学和写作使用，由学校 Word 样式整理而成。学校未审定本 LaTeX 实现。正式提交前请核对学院当届要求，尤其是文献著录、篇数、外文翻译与装订顺序。

## LaTeX 排版基础

### 1.1 LaTeX 简介

LaTeX 是一种文档排版系统，常用于编写学术论文、专著和技术报告。它将文档结构与排版格式分开处理。写作时，作者用命令标明章节层次、图表和引用关系，模板则统一规定各类内容的格式。对于篇幅较长、需要反复修订的论文，这种分工有助于保持全文格式一致。

在 Word 中撰写论文时，作者可以直接在页面上编辑文字，随即看到排版效果，这就是“所见即所得”。而在使用 LaTeX 时，作者先将正文和排版命令写入扩展名为 `.tex` 的源文件，再由程序按模板排版并生成 PDF，这一过程称为编译。文稿修订后，重新编译即可更新目录、图表编号和交叉引用。展示稿第 6 至 8 页结合章标题和插图示例介绍这些功能。

- **设置章标题**　在 Word 里选中第一行，应用预先设好的“标题 1”样式。在 `demo.tex` 中，第 4 行用 `\chapter{我的第一篇论文}` 标明章标题，模板会在编译时添加章号。图中只展示文稿内容，实际练习页保留页眉和预览标记。
- **插入图片**　在 Word 中插入 `showcase/art/lake.png`，调整宽度，将图片所在段落居中，再插入题注。`photo.tex` 使用同一张图的矢量版 `showcase/art/lake.pdf`。在项目根目录运行 `latexmk -xelatex photo.tex`。把第 8 行的 `8cm` 改为 `6cm` 后重新编译，观察图片宽度和位置。
- **更新图号**　在 Word 中用“交叉引用”插入图号，调整图片顺序后更新域。用 LaTeX 时，在 `photo.tex` 末尾的 `\end{document}` 之前写入 `见\figref{fig:lake}。`，重新编译。第 11 行设置的标签 `fig:lake` 将引用和图片关联起来。在展示稿中引用子图时，直接写 `\figref{fig:editing-word}` 即可得到“图 1.1(a)”，整个引用链接到对应子图。

初次练习用 `demo.tex`。它只有一页，展示章标题和正文。正式写作从 `main.tex` 开始，修改标题后重新编译即可更新目录。

### 1.2 下载模板

[项目主页](https://github.com/fightingxiaoxiao/USTS-Thesis)　|　[GitHub 直连下载](https://codeload.github.com/fightingxiaoxiao/USTS-Thesis/zip/refs/heads/main)

打开项目主页，点击 `Code`，选择 `Download ZIP`。如果主页打不开，试试第二个链接，它直接访问 GitHub 的文件下载服务。如果下载域名也打不开，可换用手机热点，或用老师发的压缩包。解压整个文件夹，找到同时放有 `demo.tex` 和 `install` 文件夹的目录，保留其他文件。

### 1.3 配置 LaTeX 环境

首次安装时，只选自己系统对应的一种方法。已经装过 LaTeX 的同学直接检查版本。

#### 一条命令安装

使用随模板提供的脚本，从[清华大学 TUNA 镜像站](https://mirrors.tuna.tsinghua.edu.cn/help/CTAN/)下载完整发行版。无需安装 Git、Chocolatey 或 Homebrew。请留出足够的磁盘空间，保持联网，等安装结束再关窗口。

**Windows**　在放着 `demo.tex` 的文件夹地址栏输入 `cmd`，按回车。复制下面这行命令到新窗口，按回车。

~~~bat
install\windows.cmd
~~~

脚本使用 Windows 自带的 curl、PowerShell 和 tar，校验安装程序后，再从同一个清华镜像安装完整 TeX Live。旧版 Windows 缺少这些命令或网络不稳定时，建议使用下面的 ISO 安装方法。

**macOS**　按 Command + 空格键，搜索并打开“终端”。输入 `cd` 和一个空格，把含有 `demo.tex` 的文件夹拖进窗口，按回车。再运行下面的命令。

~~~sh
bash install/macos.sh
~~~

脚本下载完整的 MacTeX 安装包，检查 SHA-512 和安装包签名。确认来源后，按提示输入 Mac 管理员密码并按回车。输入时屏幕上不会显示字符。

两个脚本检测到已有 XeLaTeX 时会跳过安装。如果校验失败，请稍后重试或改用手动安装。

#### 手动安装

- **Windows**　从[清华镜像](https://mirrors.tuna.tsinghua.edu.cn/CTAN/systems/texlive/Images/)下载 `texlive.iso`，双击打开，在虚拟光驱里运行 `install-tl-windows.bat`。保留默认的完整安装选项，点击“安装”。下载完成后可离线安装。也可使用 [TeX Live 官方安装程序](https://www.tug.org/texlive/windows.html#install)。
- **macOS**　从[清华镜像下载 MacTeX.pkg](https://mirrors.tuna.tsinghua.edu.cn/CTAN/systems/mac/mactex/MacTeX.pkg)，双击后按提示完成安装。也可使用 [MacTeX 官方下载页](https://www.tug.org/mactex/mactex-download.html)。

#### 检查安装结果

安装完成后，关闭原来的窗口。Windows 用户按 Win + R，输入 `cmd`，按回车。macOS 用户按 Command + 空格键，搜索并打开“终端”。在新窗口中逐行输入下面的命令，每行按一次回车。

~~~sh
xelatex --version
latexmk -v
biber --version
~~~

依次看到 XeTeX、Latexmk 和 Biber 的版本信息，就可以开始编译了。如果找不到命令，先关闭窗口，重新打开后再试。如果仍有一条不能运行，检查是否完整安装，并尝试用 TeX Live Manager（Windows）或 TeX Live Utility（macOS）更新后重试。

### 1.4 编译示例文件

Windows 用户在放着 `demo.tex` 的文件夹地址栏输入 `cmd`，按回车。macOS 用户在终端输入 `cd` 和一个空格，把这个文件夹拖进终端窗口，再按回车。

~~~sh
latexmk -xelatex demo.tex
~~~

打开新生成的 `demo.pdf`，查看章标题“我的第一篇论文”。如果提示找不到 `demo.tex`，请确认进入的是能直接看到这个文件的那一层文件夹。

**可选的编辑器**　安装 [VS Code](https://code.visualstudio.com/download)，在左侧“扩展”中安装 James Yu 发布的 [LaTeX Workshop](https://marketplace.visualstudio.com/items?itemName=James-Yu.latex-workshop)。打开包含 `demo.tex` 的整个文件夹，选中 `demo.tex`。从“查看”菜单打开“命令面板”，执行“构建 LaTeX 项目”，完成后再执行“查看 LaTeX PDF 文件”。模板已在 `.vscode/settings.json` 中配置好编译命令。

### 1.5 写一个最小示例 Hello, World!

运行 `latexmk -xelatex hello.tex`，打开 `hello.pdf`。用文本编辑器把 `hello.tex` 里的 `Hello, World!` 改成“你好，苏州科技大学！”，保存后再运行同一条命令。重新打开 PDF，看看正文是否已经换成中文。

两个练习都跳过封面，页顶会显示“预览稿”。练习时保留全部文件，无需修改字体设置。

## 练习之后

- **查找示例**　打开[展示稿](showcase.pdf)。第 1 章在 PDF 第 6 至 11 页。第 2 至 10 章介绍论文结构、公式、插图、数据曲线、表格、流程图、技术路线图、算法和文献引用。附录 C 提供 64 个示例入口。
- **开始写论文**　打开 [main.tex](main.tex) 填写封面信息，再修改 `chapters` 文件夹里的章节。正式稿默认严格检查字体。
- **重新生成展示稿**　在项目根目录执行 `latexmk -xelatex showcase.tex`。详见[展示模板使用说明](showcase/README.md)。

## 编译正式稿

1. 建议使用 2026 版 TeX Live 或 MacTeX，并保持 Biber 与 BibLaTeX 版本匹配。正式排版还需要下表列出的字体。
2. 打开项目文件夹。先看 **main.pdf** 的填写示例，再修改 **main.tex** 开头的个人信息。题目、姓名、学号、指导教师、摘要和各章文字均需替换。示例中的工期数据为虚构数据。
3. 编辑 chapters 下各文件，图片放入 figures，文献放入 references.bib。始终从项目根目录编译 main.tex。首次生成目录和文献表需要运行多轮，latexmk 会自动处理。
4. 核对实际生成的 main.pdf。提交前确认没有预览标记、问号引用、超出版心的图表或缺字。请从日志确认本次编译成功，编译失败时文件夹中可能还留有上次的 PDF。

~~~sh
latexmk -xelatex main.tex
~~~

已安装 VS Code 和 LaTeX Workshop 时，打开**整个目录**，在 main.tex 中执行 “Build LaTeX project”。项目自带 .vscode/settings.json，默认使用 XeLaTeX 和 Biber。只打开单个章节会丢失部分工作区设置。

用命令行排查时，可依次运行 xelatex main.tex、biber main、xelatex main.tex、xelatex main.tex。切换著录版本后如果缓存未刷新，先执行 latexmk -c main.tex，再重新编译。

学生稿按文末实际列出的文献计数。低于 10 篇时，日志显示“参考文献不足 10 篇”，PDF 仍会生成。重复引用同一条只计一次，未列入文末的 .bib 记录不计。首次编译请以 Biber 运行后的最后一轮日志为准。样稿只有 2 条，因此会出现该提示。具体篇数与外文文献要求请核对学院规定。

## 如何选择模式

在 main.tex 首行文档类选项中修改，其他章节不变。示例中的完整配置如下。

~~~latex
\documentclass[mode=word,cover=true,fonts=strict,numbering=chapter,
               bibyear=2025,vectorlogo=true,centertitle=true,wordmark=mac]{uststhesis}
~~~

| 选项 | 默认值 | 其他可选值 |
|---|---|---|
| mode | word，按样式文件排版 | spec，按本地撰写规范调整页边距、页眉和页码 |
| cover | true，含封面 | false，从中文摘要开始。正文仍从 1 起算 |
| fonts | strict，缺字体停止 | preview，按需用替代字体，每页标记预览 |
| numbering | chapter，分章计数 | global，全篇连续。图、表、公式各自计数 |
| bibyear | 2025 | 2015 或 1987 |
| centertitle | true，封面题名每行按纸张中线居中 | false，按 Word 封面右侧题名栏居中 |
| vectorlogo | true，使用随模板提供的新版矢量手写校名 | false，改用 wordmark 指定的字体 |
| wordmark | mac，使用 macOS Word 实际导出的 Arial Unicode MS | original 选用 Word 文件指定的方正新舒体简体，shuti 选用方正舒体。仅在 vectorlogo=false 时生效 |

正式稿与展示稿默认都用手写校名。保留 figures/usts-wordmark.pdf，这是按学校[形象标识](https://www.usts.edu.cn/xxgk/xxbs.htm)新版横式标志提取的中文校名，按封面要求使用单色。矢量模式不需要安装校名字体。若要重现本机 Word 的替代字体效果，设置 vectorlogo=false,wordmark=mac。cover=false 时忽略两个校名参数。

在 main.tex 的 \thesissetup 中设置一次性质。type=design 用“毕业设计”，type=thesis 用“毕业论文”。封面主标题、性质勾选、各页页眉和示例正文同步切换。关闭封面后，页眉仍按性质显示。封面四字主标题用 35 磅宋体，每字占 41 磅，整行居中。

题名里的“设计（论文）”或“设计(论文)”随性质切换。自己写正文时，可用“本\thesistype{}”或“毕业\thesistype{}”同步称谓。普通正文、文献和外来原件不会被全局替换。教师验收包中的 example.tex 默认不选性质，保留 Word 样张的并列写法和空白勾选框。在开头的 \thesissetup 中加上 type 后，教学稿也会切换。

cohort 填年级，grade 填成绩，可留空。coadvisor 填第二位指导教师。封面题目自动换行，超过两行会提示缩短。标题或姓名中出现百分号和下划线等特殊字符时，分别写成 \% 和 \_。

### 章标题位置

两种模式下，正文章号的数字与“第”“章”之间各留四分之一字宽（15 磅字为 3.75 磅），无需手动输入空格。以纸张顶边为起点，章标题首行文字基线设在 100 磅（约 35.28 mm）处。目录、结论、致谢、参考文献和附录使用各自的标题设置。规范版保留 32 mm 正文上边距，章标题字形上沿约高出版心 1.2 mm。

### 封面长题目与双导师

封面默认按纸张中线排列题名。若需沿用 Word 表格的对齐方式，将文档类选项改为 `centertitle=false`。此开关只影响封面题名，不移动横线或“题目”栏。11 位学号采用 15 磅 Times New Roman，数字宽度缩至 80%，边框保持原尺寸。

短题目在第一行居中，长题目自动换行。需要按语义断行时，在 main.tex 已有的 \thesissetup 中按下例填写对应字段。题名只写一次，`\\` 仅作用于封面，摘要标题自动排版，PDF 标题保留完整文字。

~~~latex
title={多项目资源约束条件下装配式建筑\\施工进度偏差的识别与工期调整研究},
advisor={指导教师甲}, coadvisor={指导教师乙},
~~~

两位导师各占一行。只有一位时填写 coadvisor={}，第二道横线保留。封面沿用学校表格，不另设签名栏。

### 字体检查

| 使用部位 | 严格模式需要的字体 | 缺失时手动开启预览所用字体 |
|---|---|---|
| 正文、标题 | SimSun 宋体、SimHei 黑体 | FandolSong、FandolHei |
| 正文和公式中的英文、数字及希腊字母 | Times New Roman 常规、斜体、粗体、粗斜体 | TeX Gyre Termes 系列 |
| 数学符号及可伸缩定界符 | TeX Gyre Termes Math（完整 TeX Live 自带） | 同左 |
| 封面 | KaiTi_GB2312 楷体。仅在文字模式另需所选校名字体 | FandolKai、FandolHei |
| 完整样式示例的附件题头 | FangSong_GB2312 仿宋 | FandolFang |

模板没有附带商业字体。请使用有权使用的字体并重启编辑器。KaiTi 与 KaiTi_GB2312 的字体名不同。若只写正文，可临时关闭封面。若临时缺字体，可显式设 fonts=preview。恢复 fonts=strict 并重新编译后再交稿。严格模式检查字体是否存在，生僻字仍需检查日志中的 Missing character。

### 英文、数字和公式

两种模式都使用 Times New Roman 排印封面信息、目录、各级标题、正文、图表、文献、附录和页码中的英文与数字。标题中的西文跟随标题加粗。规范模式页码保留五号，Word 模式保留 9 磅。英文与数字请用半角输入，公式编号的全角圆括号由模板添加。

行内公式与独立公式共用一套设置。变量用 Times New Roman 斜体，数字、函数名和单位用正体。写作时可用 $t_a$、$\max(t_a,t_b)$、$\Delta T$，单位用 $\mathrm{mm}$。粗体向量可用 $\boldsymbol{x}$。根号、积分号、可伸缩括号、黑板粗体等专用字形由 TeX Gyre Termes Math 提供。模板已加载 amsmath 和 unicode-math，无需再次加载数学字体包。插入的外部 PDF、图片和校名矢量图保留原有字形。

## 写正文、插图和表格

- 摘要在 chapters/abstract.tex。按顺序填写 \CNabstract{摘要}{关键词} 和 \ENabstract{摘要}{关键词}。摘要中不插入文献标注。
- 新增一章时创建 chapters/review.tex，在文件开头写 \chapter{文献综述}，然后在 main.tex 的对应位置加 \input{chapters/review}。正文用 \section、\subsection、\subsubsection，目录自动列出前三层。目录和正文的层级编号会在每个分隔点后增加四分之一字宽，无需手工加空格。普通小数、交叉引用、图表和公式编号沿用原间距。结论和致谢使用 \Uconclusion 和 \Uthanks。
- 图表代码放在首次引用附近，优先使用 [htbp]。图题写在图后，表题写在表前，均居中。图表文字默认为五号，编号与标题间隔一字。外部图片内的文字需在原图中调整。将 \label 放在 \caption 后，正文写 `\figref{fig:network}`、`表\ref{tab:time}`、`式\eqref{eq:finish}`。使用子图时，在导言区加载 `\usepackage{subcaption}`，再将子图的标签填入 `\figref`。数学环境和插图示例见 chapters/methods.tex，普通表格见 chapters/results.tex。
- 多页表格参照 chapters/appendix.tex，使用 longtable。续表命令 \Ucontinued{列数}{表头} 中列数要与表格一致。

## 在论文中插入程序

按需在 main.tex 的文档类声明后、正文开始前加上 `\usepackage{ustscode}`。宏包文件 `ustscode.sty` 与 main.tex 同级。原有论文不需要改动。此样式为写作建议，提交前请核对学院要求。

程序题名居中置于上方。代码用黑色等宽字、15 磅行距和上下两道 0.72 磅黑线，行号默认为灰色。代码独立计数，跟随文档类的 `numbering=chapter` 或 `numbering=global`。在正文中用 `代码\ref{code:mean}` 引用。

短程序可直接写在章节中。两个必填参数依次为题名和标签，标签不需要时可填 `{}`。起止命令各占一行。

~~~latex
平均绝对误差的计算见代码\ref{code:mean}。
\begin{thesiscode}{计算平均绝对误差}{code:mean}
# 偏差的单位为厘米
errors = [0.2, -0.1, 0.2, -0.2, 0.1, 1.1]
mae = sum(abs(e) for e in errors) / len(errors)
print(round(mae, 3))
\end{thesiscode}
~~~

已有源文件时，按题名、标签和文件路径的顺序写。下面的示例读取学生包中的 `code/check.py`。实际写作时换成自己的 UTF-8 源文件，路径相对于 main.tex。

~~~latex
\inputthesiscode{筛选需要复核的采样点}{code:check}{code/check.py}
~~~

两种写法都接受 `fvextra` 的可选参数。隐藏行号可写 `\begin{thesiscode}[numbers=none]{题名}{标签}`。只取文件第 2 至 3 行可写 `\inputthesiscode[firstline=2,lastline=3]{题名}{标签}{code/check.py}`，默认行号对应原文件。程序较长时允许跨页。编译只排版，不运行程序，无需 Python 或 shell-escape。

## 译文、外文原文和补充材料

学生稿按 main.tex 中 \appendix 后的文件顺序自动编号。每份附录单独起页，页码接续正文，目录自动更新。中英文短文仅演示排版，提交前请换成所选文献的译文与原文，按学院要求核对篇幅和装订顺序。

- 附录 A 在 chapters/translation.tex。用 \translationtitle{中文题名} 单列题名并加入目录，之后填写译文。
- 附录 B 在 chapters/original.tex。可以用 \originaltitle{英文题名} 排入英文全文，也可以将原件放到 figures/original.pdf。编译时优先使用该 PDF，移走后重新编译即可恢复英文排版。原件逐页等比缩放，首页为附录标题留位。原件自带的页眉、页码仍会保留。
- 附录 C 在 chapters/appendix.tex。新增材料时，在 \appendix 之后用 \chapter{标题} 起一份附录。正文可用 \appendixref{app:cases} 引用带有 \label{app:cases} 的附录。
- 不需要某份附录时，在 main.tex 注释掉对应的 \input 行。后续字母会自动调整。删除计算表示例时，也要删除或替换 chapters/results.tex 中对 app:cases 的引用。

## 用 Zotero 管理文献

1. 在 Zotero 建立论文专用分类。核对条目类型、作者次序、题名、年份、页码及 DOI，删除重复记录。
2. 右键分类选择“导出分类”，或选中若干条目后右键选择“导出条目”。选择 BibLaTeX 格式，保存为 UTF-8 的 references.bib。详见 [Zotero 导出说明](https://www.zotero.org/support/kb/exporting)。
3. 找到每条记录开头的文献标识。例如 @book{pinedo2016, 的标识为 pinedo2016。正文用 \cite{pinedo2016}，多篇合引写 \cite{kelley1959,pinedo2016}。导出更新前先备份自行填写的记录，避免覆盖或改变已引用的标识。
4. 运行 latexmk -xelatex main.tex。文献按首次引用顺序列出，同一标识只列一次。没有在正文引用的文献默认不出现。条目缺失时先检查标识、逗号和花括号，再查 main.blg。

也可直接编辑 references.bib。下列为字段示意，请用真实书目信息替换。项目文献库另有一篇会议论文和一本图书的实际示例。

~~~bibtex
@article{journalkey,
  author = {作者甲 and 作者乙},
  title = {期刊论文题名},
  journaltitle = {刊名},
  year = {2026}, volume = {12}, number = {3}, pages = {20--28},
  langid = {chinese}
}
@book{bookkey,
  author = {作者姓名}, title = {书名},
  location = {出版地}, publisher = {出版社}, year = {2026},
  langid = {chinese}
}
@thesis{thesiskey,
  author = {作者姓名}, title = {学位论文题名},
  type = {硕士学位论文}, institution = {学位授予单位},
  location = {城市}, year = {2026}, langid = {chinese}
}
~~~

## 文件与来源

- tex 文件与文献库统一使用 UTF-8。根目录六个 gb7714 文件是 [biblatex-gb7714-2015](https://ctan.org/pkg/biblatex-gb7714-2015) 中三个版本的原始样式，按 LPPL 1.3c 或更高版本发布。vendor 中保留所用 CTAN 原始发行包。请保留它们，以免使用系统中其他版本。项目不修改系统宏包或字体。
- 教师验收包另含 Word 复现稿 `example.tex`、版式比对报告、格式核对清单和验收记录。公开下载包只包含写作与排版示例。
