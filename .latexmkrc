# Hangul requires XeLaTeX (pdfLaTeX cannot typeset Korean).
# Write PDF directly so a missing dummy .aux on the first run is not fatal.
$pdf_mode = 5;
$bibtex_use = 2;
$xelatex = 'xelatex -synctex=1 -interaction=nonstopmode -file-line-error %O %S';

