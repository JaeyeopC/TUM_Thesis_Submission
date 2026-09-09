# Hangul requires XeLaTeX (pdfLaTeX cannot typeset Korean).
# Write PDF directly so a missing dummy .aux on the first run is not fatal.
$pdf_mode = 5;
$bibtex_use = 2;
$xelatex = 'xelatex -synctex=1 -interaction=nonstopmode -file-line-error %O %S';

# After tlmgr updates, the user-level biber PAR cache can go stale and biber
# then exits without writing a .bbl (citations print as raw keys).
BEGIN {
  my $cache = "$PWD/.biber-tmp";
  mkdir $cache unless -d $cache;
  $ENV{TMPDIR} = $cache;
}

