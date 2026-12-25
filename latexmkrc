# Build with XeLaTeX and Biber (Overleaf reads this file too).
# LuaLaTeX also works: set $pdf_mode = 4.
$pdf_mode = 5;
$xelatex = 'xelatex -interaction=nonstopmode -synctex=1 %O %S';
$bibtex_use = 2;
