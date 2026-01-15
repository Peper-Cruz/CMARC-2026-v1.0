#!/bin/bash

# Convert each section from Markdown to LaTeX
for i in {1..9}; do
  input_file="RESEARCH_PAPER/SECTIONS/0${i}_*.md"
  output_file="RESEARCH_PAPER/publication/section_${i}.tex"
  
  # Find the actual file (handles different section names)
  actual_file=$(find RESEARCH_PAPER/SECTIONS/ -name "0${i}_*.md" | head -1)
  
  if [ -f "$actual_file" ]; then
    echo "Converting $actual_file to LaTeX..."
    
    # Basic Markdown to LaTeX conversion
    sed -e 's/^# \(.*\)$/\\section{\1}/' \
        -e 's/^## \(.*\)$/\\subsection{\1}/' \
        -e 's/^### \(.*\)$/\\subsubsection{\1}/' \
        -e 's/^#### \(.*\)$/\\paragraph{\1}/' \
        -e 's/`\([^`]*\)`/\\texttt{\1}/g' \
        -e 's/\*\*\([^*]*\)\*\*/\\textbf{\1}/g' \
        -e 's/\*\([^*]*\)\*/\\textit{\1}/g' \
        "$actual_file" > "$output_file"
    
    # Handle code blocks
    sed -i '/```/,/```/c\\begin{lstlisting}\n...\n\\end{lstlisting}' "$output_file"
    
    # Handle tables (basic conversion)
    sed -i 's/|/ \& /g' "$output_file"
    sed -i '/^ *|-/c\\hline' "$output_file"
  fi
done

# Combine all sections
cat RESEARCH_PAPER/publication/section_*.tex > RESEARCH_PAPER/publication/paper_content.tex

echo "Conversion complete. Generated paper_content.tex"
