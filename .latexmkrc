# XeLaTeX + Biber，源文件可在项目目录以相对路径编译。
$pdf_mode = 5;
$xelatex = 'xelatex -no-pdf -halt-on-error -interaction=nonstopmode -file-line-error %O %S';
$max_repeat = 6;
$bibtex_use = 1.5;
