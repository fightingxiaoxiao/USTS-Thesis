# 苏州科技大学本科毕业论文 LaTeX 排版指南

## LaTeX 排版基础

### 1.1 LaTeX 简介

LaTeX 是一种文档排版系统，常用于编写学术论文、专著和技术报告。它将文档结构与排版格式分开处理。写作时，作者用命令标明章节层次、图表和引用关系，模板则统一规定各类内容的格式。对于篇幅较长、需要反复修订的论文，这种分工有助于保持全文格式一致。

在 Word 中撰写论文时，作者可以直接在页面上编辑文字，随即看到排版效果，这就是“所见即所得”。而在使用 LaTeX 时，作者先将正文和排版命令写入扩展名为 `.tex` 的源文件，再由程序按模板排版并生成 PDF，这一过程称为编译。文稿修订后，重新编译即可更新目录、图表编号和交叉引用。展示稿第 6 至 8 页结合章标题和插图示例介绍这些功能。

- **设置章标题**　在 Word 里选中第一行，应用预先设好的“标题 1”样式。在 `demo.tex` 中，第 4 行用 `\chapter{我的第一篇论文}` 标明章标题，模板会在编译时添加章号。图中只展示文稿内容，实际练习页保留页眉和预览标记。
- **插入图片**　在 Word 中插入 `showcase/art/lake.png`，调整宽度，将图片所在段落居中，再插入题注。`photo.tex` 使用同一张图的矢量版 `showcase/art/lake.pdf`。在项目根目录运行 `latexmk -xelatex photo.tex`。把第 8 行的 `8cm` 改为 `6cm` 后重新编译，观察图片宽度和位置。
- **更新图号**　在 Word 中用“交叉引用”插入图号，调整图片顺序后更新域。用 LaTeX 时，在 `photo.tex` 末尾的 `\end{document}` 之前写入 `见\figref{fig:lake}。`，重新编译。第 11 行设置的标签 `fig:lake` 将引用和图片关联起来。在展示稿中引用子图时，直接写 `\figref{fig:editing-word}` 即可得到“图 1.1(a)”，整个引用链接到对应子图。

初次练习用 `demo.tex`。它只有一页，展示章标题和正文。学生写作包中的 `main.tex` 包含完整论文结构，改完标题后重新编译即可更新目录。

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

打开根目录的 **showcase.pdf**，第 1 章在 PDF 第 6 至 11 页。独立展示包供练习和查阅。正式写论文时，可从上面的下载链接取得包含 `main.tex` 的完整写作模板。

## 关于展示稿

本册沿用项目中的 uststhesis.cls。正文围绕 LaTeX 的用法组织，六条模拟采样记录只用于演示排版。蓝色教学框、演示图的配色和讲解段落仅用于本册。第 9.3 节示范可供学生论文使用的黑白代码样式。封面资料是占位信息，译文和外文原文是为演示撰写的短文。提交时请按所在学院的要求替换。

## 重新编译整本展示稿

1. 先打开根目录的 **showcase.pdf**。点目录中的标题跳到示例。附录 C 还可按命令查找，点最后一列的页码跳到相应位置。
2. 在 Windows 安装完整 TeX Live，或在 macOS 安装 MacTeX。示例在 TeX Live 2026 上编译，需 XeLaTeX、latexmk 和 Biber。请保持 Biber 与 BibLaTeX 版本匹配。
3. 正式模式需要宋体 SimSun、黑体 SimHei、Times New Roman 的常规、斜体、粗体与粗斜体，以及封面使用的 KaiTi_GB2312。模板未附带商业字体。缺字体时可在入口文件里显式改用 `fonts=preview`，预览页会有标记。内置的外部插图已编译，无需重复生成。
4. 在包含 showcase.tex 的目录打开终端，执行下面的命令。用 VS Code 时打开整个目录，选中 showcase.tex 后使用 LaTeX Workshop 的编译按钮。

~~~sh
latexmk -xelatex showcase.tex
~~~

默认按 Word 样式、毕业论文、开启封面和逐章编号展示。封面题名默认按纸张中线居中。将 `centertitle=true` 改为 `centertitle=false` 可恢复 Word 题名栏的居中方式。横线和边框保持原位。改为 `mode=spec` 可按项目中的本地撰写规范排版。`type=design` 切换为毕业设计，`cover=false` 关闭封面，`numbering=global` 改为全文连续编号。正式提交前请核对学院当届规定。

## 从示例取用代码

行内代码、选项名与取值、命令、文件路径和代码框中的西文使用 TeX Live 自带的等宽字体 Latin Modern Mono，设置在 `showcase/preamble.tex`。普通正文、标题和公式沿用文档类的字体。

教学链接使用标准蓝（#0000FF），由 `showcase/colors.tex` 中的 `GuideLink` 单独控制。目录、正文交叉引用和文献保持黑色。

蓝色教学框采用白底黑字和群青色圆角细框。标题嵌在框的左上方，文件路径嵌在右上方。代码行距为 15 磅，块前、块后各留 12 磅。连续代码块之间保留一份间距。框线颜色由 `showcase/colors.tex` 中的 `CodeRule` 指定。代码向下的补偿量由 `showcase/preamble.tex` 中的 `\GuideCodeShift` 指定，默认 1.5 磅。调整这两项不会改变框高。

终端命令框右上方标明适用系统，其余代码框标明相对入口文件的路径。优先从对应文件直接复制，可避免从 PDF 复制时丢失反斜线、缩进或数学符号。一个代码框只显示局部行时，完整上下文也在该文件内。多个章节使用同一份代码分别完成展示和排版。

| 章节 | 主要文件 | 用途 |
|---|---|---|
| 1 | demo.tex、hello.tex、photo.tex | LaTeX 简介、Word 操作对照、安装和编译练习 |
| 2 | showcase/chapters/structure.tex | 前置页、标题、脚注和交叉引用 |
| 3 | showcase/snippets/residual.tex、metrics.tex、cases.tex、matrix.tex、align.tex | 独立公式、多行对齐、分段、矩阵、公式引用 |
| 4 | showcase/snippets/insert.tex、panels.tex、subref.tex | 外部图片、子图、子图引用 |
| 5 | showcase/snippets/curve.tex、showcase/art/samples.csv | 从 CSV 绘制坐标曲线 |
| 6 | showcase/snippets/table.tex、long.tex | 三线表、跨页表头、续表 |
| 7 | showcase/art/flow.tex、showcase/snippets/flow.tex | 修改判断条件、分支和汇合箭头 |
| 8 | showcase/art/route.tex、showcase/snippets/route.tex | 修改技术路线的阶段、方法、结果 |
| 9 | showcase/snippets/ 下的 algorithm.tex、check.py、codefile.tex 和 inlinecode.tex | 伪代码、外部源文件及直接输入的程序 |
| 10 | showcase/sources.bib、showcase/snippets/cite.tex | 图书、期刊和在线资料，单篇、多篇和重复引用 |
| 文末 | showcase/chapters/ | conclusion、thanks、translation、original 和 index 各为一个 .tex 文件 |

只取公式、图表或伪代码时，复制 snippets 下相应文件的内容。示例中的 `\snippet`、`\renderexample`、`\samplepair` 和 `\codefile` 是本册的展示命令，无需写入正式论文。复制带标签的片段后检查标签是否重名，同时更新引用。部分代码框按行号截取文件，增删这些文件的行时请同步检查 firstline 和 lastline。

### 学生论文的程序清单

第 9.3 节演示 `ustscode.sty`。学生包已随附该文件。将其放在入口文件旁，在导言区写 `\usepackage{ustscode}`。采用白底黑字、上下横线、灰色行号和上置题名。程序按独立序列编号，跟随文档类的分章或全文编号设置。此样式为可选建议。

- 直接写程序时，复制 `showcase/snippets/inlinecode.tex`。用 `代码\ref{code:mae}` 引用它。
- 从源文件读取时，复制 `showcase/snippets/codefile.tex`，将路径替换为自己的源文件路径。学生包中的示例文件为 `code/check.py`。
- 两种写法都可加 `[numbers=none]` 隐藏行号。选取文件中的一段可用 `[firstline=2,lastline=3]`。编译不会执行程序。

### 图 1.1 和图 1.2 的界面示意图

`showcase/art/editing.pdf` 的前两页演示章标题，后两页演示插图。每组依次是 Word 和 LaTeX。子图题和总图题在 `showcase/chapters/setup.tex` 中设置。日常写作无需重建插图。若需调整界面，请进入 `showcase/art/editing`，修改 `editing.tex` 并运行 `xelatex -output-directory=.. editing.tex`。返回项目根目录后重新编译展示稿。

- 图 1.1 的 Word 和 PDF 窗口分别嵌入 `word-body.pdf` 和 `latex-body.pdf`。两份素材取自 Word 导出稿和 `demo.tex` 的编译稿，只保留章标题和首段。左上图的选区和功能区用 TikZ 绘制，左下图给出选用预设样式后的实际排版效果。不同 Word 版本的控件位置可能略有差异。
- 图 1.2 的 Word 窗口由 `picture.tex` 示意，右侧代码对应独立练习 `photo.tex` 第 6 至 12 行。`photo-body.pdf` 取自该练习编译稿，图号从 1.1 开始。湖景图由 `showcase/art/lake.tex` 绘制，Word 练习使用同源 PNG。若更换练习内容，请同步更新图中的代码行及内页。重绘时使用 Arial、微软雅黑、宋体、Times New Roman 和 Menlo 或 Consolas。
- 窗口图标分别取自 [Microsoft Office CDN 的 Word 图标](https://res.cdn.office.net/files/fabric-cdn-prod_20230815.002/assets/brand-icons/product/svg/word_48x1.svg) 和 [Adobe 官网的 Acrobat 图标](https://www.adobe.com/federal/assets/svgs/acrobat-pro.svg)。用 CairoSVG 将原图转为矢量 PDF，保留原色和比例。两图只用于标识示意窗口中的应用程序。
- 工具栏部分图标取自 [Microsoft Codicons](https://github.com/microsoft/vscode-codicons)，按 [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) 使用。`icons.tex` 以矢量路径保存轮廓，图中调整了尺寸和颜色。

### 展示稿配色

图 1.1 和图 1.2 的控件使用界面原色，湖景图保留插画配色。教学链接、代码示例和其他图形的配色集中在 `showcase/colors.tex`。学校校名、封面、页眉、正文和表格沿用原模板样式。

| 颜色 | LaTeX 名称 | 用途 |
|---|---|---|
| 标准蓝 `#0000FF` | `GuideLink` | 教学超链接 |
| 群青 `#153DA6` | `GuideBlue` | 代码框线、嵌题、命令、参考位置 |
| 朱红 `#CC3218` | `GuideRed` | 采样位置与偏差 |
| 黑、白、灰 | `black`、`white`、`CodePath`、`GuideGrid`、`GuideBand` | 文字、坐标轴、公共箭头、纸面、文件路径、网格和通过区间 |

数据图里，参考位置用虚线，采样位置用实线和圆点。流程图和技术路线图的文字、边框、连线和箭头均为纯黑色。流程图用“是”和“否”标明分支，技术路线图用左右两列分别列出方法和结果。黑白打印时可按线型、标记和标签辨认。

修改图中配色后请在 `showcase/art` 目录运行 `xelatex axis.tex` 更新图 4.1，再从根目录编译展示稿。流程图与技术路线图分别在 `showcase/art/flow.tex` 和 `showcase/art/route.tex` 内固定使用黑色，不随强调色变化。其余图形随正文编译。

### 展示图的线宽

代码框与示例插图使用 `showcase/lines.tex` 中的三档线宽。它们复用原模板中已经出现的数值，不改变封面、页眉、脚注、三线表或公式的排版。线宽用 PDF 磅（bp）表示。

| TikZ 样式 | 线宽 | 参照 | 用途 |
|---|---:|---|---|
| `guide fine` | 0.55 磅 | 封面信息框 | 代码框、普通节点框、尺寸线、刻度、浅色网格 |
| `guide main` | 0.72 磅 | 页眉横线 | 坐标轴、连接箭头、判断框、参考线 |
| `guide bold` | 0.96 磅 | 三线表顶线和底线 | 采样曲线和偏差线段 |

本册已在导言区载入这些样式。在其他文档中使用时，先加载 TikZ，再依次写 `\input{showcase/colors}` 和 `\input{showcase/lines}`。例如 `\draw[guide main,->] (0,0) -- (2,0);`。图 4.1 以原尺寸插入，避免缩放改变线宽。若单独调整这张插图的大小，可修改 `axis.tex` 中的坐标单位并重新编译图片。

### 示例所需的宏包

- 文档类已提供数学环境、graphicx、TikZ、booktabs、longtable 和文献样式。附加宏包和 TikZ 库集中在 `showcase/preamble.tex`。复制绘图代码时，带上 `showcase/colors.tex`、`showcase/lines.tex` 和相应图形文件。
- 并排子图使用 subcaption。曲线需要 pgfplots。流程图使用 arrows.meta、positioning 和 shapes.geometric，路线图使用 arrows.meta 与 calc。
- 伪代码使用 algpseudocode。逐字读取代码使用 fvextra。编译论文无需 Python 或 shell-escape。若需核对示例中的筛选逻辑，可单独运行下列命令，预期输出为 [6]。

~~~sh
python3 showcase/snippets/check.py
~~~

### 修改示例数据和图片

图中的位置单位为厘米，时间单位为秒。CSV 的 t、x、e 三列分别为时间、位置、偏差。参考速度为每秒 2 厘米，偏差按 e = x − 2t 计算。图的实线读取 CSV 的前两列。表格、Python 示例、图中标注和正文中的数值为教学用的独立写法。若改动数据，请同时更新这些位置。

图 4.1 演示插入现成的矢量 PDF。需改图时进入 showcase/art，运行 `xelatex axis.tex` 重新生成 axis.pdf。其他图直接由入口文件编译。外文原件可存为 showcase/art/original.pdf，附录 B 会切换为逐页插入原件的方式。

## 版式参数备查

封面字段在 `showcase.tex` 的 `\thesissetup` 中填写。中文章、节、小节标题依次为小三号、四号、小四号黑体加粗，西文和数字使用 Times New Roman。编号章标题首行基线距纸张顶端 100 磅。正文小四号宋体，基线间距 23.4 磅。图题和表题用五号宋体，图题在下，表题在上。参考文献用五号字，行距 18 磅。

两种模式均使用 A4 纸，封面不印页码。页眉末尾的“毕业论文”或“毕业设计”随 `type` 切换。

| 项目 | Word 样式模式 | 规范模式 |
|---|---|---|
| 上、下边距 | 25.4 mm、25.4 mm | 32 mm、30 mm |
| 左、右边距 | 31.75 mm、31.75 mm | 30 mm、25 mm |
| 页眉开头 | 苏州科技大学本科生 | 苏州科技大学本科 |
| 页码字号 | 9 磅 | 五号（10.5 磅） |

## 资料来源

章节组织参考 [ThuThesis 示例入口](https://github.com/tuna/thuthesis/blob/master/thuthesis-example.tex)和 [SJTUThesis 示例模板](https://github.com/sjtug/SJTUThesis)。本册的代码、图形和示例短文按本项目文档类编写。参考文献详见 showcase/sources.bib。

根目录保留 [biblatex-gb7714-2015](https://ctan.org/pkg/biblatex-gb7714-2015) 的三套样式文件和原作者声明，vendor 保存原发行包。校名矢量稿沿用模板的[学校视觉标识](https://www.usts.edu.cn/xxgk/xxbs.htm)。本展示稿供学习和写作参考。
