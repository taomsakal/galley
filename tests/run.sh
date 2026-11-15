#!/usr/bin/env bash
# Compile compat.tex under a matrix of class options, package options and engines.
cd "$(dirname "$0")" || exit 1
run() { # name engine classopts galleyopts extras
  local name="$1" engine="$2" c="$3" g="$4" x="$5"
  local arg="\\def\\classopts{$c}\\def\\galleyopts{$g}\\def\\extras{$x}\\input{compat.tex}"
  $engine -interaction=nonstopmode -halt-on-error -jobname="$name" "$arg" > "$name.stdout" 2>&1 \
    && $engine -interaction=nonstopmode -halt-on-error -jobname="$name" "$arg" > "$name.stdout" 2>&1
  if [ $? -eq 0 ]; then
    local w; w=$(grep -E "^(textwidth|LaTeX Warning|Package [a-z0-9]+ Warning)" "$name.log" | grep -v "float specifier\|Font shape\|rerun\|Rerun" | sort | uniq -c | head -4 | tr '\n' ';')
    printf "OK    %-22s pages=%s over=%s  %s\n" "$name" "$(grep -o 'on [^ ]*pdf ([0-9]* page' "$name.log" | grep -o '[0-9]* page' | grep -o '[0-9]*')" "$(grep -c 'Overfull \\hbox' "$name.log")" "$w"
  else
    printf "FAIL  %-22s %s\n" "$name" "$(grep -m1 -A3 -E '^!|^l\.[0-9]|:[0-9]+: ' "$name.stdout" | tr '\n' ' ' | cut -c1-230)"
  fi
}
run default      pdflatex "11pt"            ""            ""
run ten          pdflatex "10pt"            ""            ""
run twelve       pdflatex "12pt"            ""            ""
run a4           pdflatex "11pt,a4paper"    ""            ""
run palatino     pdflatex "11pt"            "palatino"    ""
run times        pdflatex "11pt"            "times"       ""
run nofonts      pdflatex "11pt"            "nofonts"     ""
run super        pdflatex "11pt"            "super"       ""
run authoryear   pdflatex "11pt"            "authoryear"  ""
run unnumbered   pdflatex "11pt"            "unnumbered"  ""
run nohyperref   pdflatex "11pt"            "nohyperref"  ""
run twocolumn    pdflatex "10pt,twocolumn"  ""            ""
run lualatex     lualatex "11pt"            ""            ""
run xelatex      xelatex  "11pt"            ""            ""
run lua-palatino lualatex "11pt"            "palatino"    ""
