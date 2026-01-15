#!/bin/bash
cd RESEARCH_PAPER/publication
echo "Compiling LaTeX document..."
pdflatex CMARC-2026-Paper2.tex
bibtex CMARC-2026-Paper2
pdflatex CMARC-2026-Paper2.tex
pdflatex CMARC-2026-Paper2.tex
echo "PDF generated: CMARC-2026-Paper2.pdf"
