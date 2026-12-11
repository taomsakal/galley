#!/usr/bin/env bash
# Compile compat.tex under a matrix of class options, package options and
# engines, plus standalone edge/stress/palette/regression tests.
cd "$(dirname "$0")" || exit 1
if [ -z "${TEXMFVAR:-}" ] && [ ! -w "${HOME}/.texlive" ] 2>/dev/null; then
  export TEXMFVAR="/tmp/texmf-var"
  mkdir -p "$TEXMFVAR"
fi

fail=0

check_log() { # name log
  local name="$1" log="$2"
  local w undef fontw
  w=$(grep -E "^(textwidth|LaTeX Warning|Package [a-z0-9]+ Warning)" "$log" \
    | grep -v "float specifier\|rerun\|Rerun\|requested package" \
    | sort | uniq -c | head -4 | tr '\n' ';')
  undef=$(grep -c "There were undefined references\|Citation.*undefined" "$log")
  fontw=$(grep -c "LaTeX Font Warning" "$log")
  local pages over
  pages=$(grep -o 'on [^ ]*pdf ([0-9]* page' "$log" | grep -o '[0-9]* page' | grep -o '[0-9]*')
  over=$(grep -c 'Overfull \\hbox' "$log")
  if [ "$undef" -gt 0 ] || [ "$fontw" -gt 0 ]; then
    printf "WARN  %-22s pages=%s over=%s undef=%s fontw=%s  %s\n" "$name" "$pages" "$over" "$undef" "$fontw" "$w"
    fail=1
  else
    printf "OK    %-22s pages=%s over=%s  %s\n" "$name" "$pages" "$over" "$w"
  fi
}

run() { # name engine classopts galleyopts extras
  local name="$1" engine="$2" c="$3" g="$4" x="$5"
  local arg="\\def\\classopts{$c}\\def\\galleyopts{$g}\\def\\extras{$x}\\input{compat.tex}"
  $engine -interaction=nonstopmode -halt-on-error -jobname="$name" "$arg" > "$name.stdout" 2>&1 \
    && $engine -interaction=nonstopmode -halt-on-error -jobname="$name" "$arg" > "$name.stdout" 2>&1
  if [ $? -eq 0 ]; then
    check_log "$name" "$name.log"
  else
    printf "FAIL  %-22s %s\n" "$name" "$(grep -m1 -A3 -E '^!|^l\.[0-9]|:[0-9]+: ' "$name.stdout" | tr '\n' ' ' | cut -c1-230)"
    fail=1
  fi
}

run_file() { # name engine file [runs]
  local name="$1" engine="$2" file="$3" runs="${4:-2}"
  local ok=1 i
  for i in $(seq 1 "$runs"); do
    if ! $engine -interaction=nonstopmode -halt-on-error -jobname="$name" "$file" > "$name.stdout" 2>&1; then
      ok=0; break
    fi
  done
  if [ "$ok" -eq 1 ]; then
    check_log "$name" "$name.log"
  else
    printf "FAIL  %-22s %s\n" "$name" "$(grep -m1 -A3 -E '^!|^l\.[0-9]|:[0-9]+: ' "$name.stdout" | tr '\n' ' ' | cut -c1-230)"
    fail=1
  fi
}

run default      pdflatex "11pt"            ""            ""
run ten          pdflatex "10pt"            ""            ""
run twelve       pdflatex "12pt"            ""            ""
run a4           pdflatex "11pt,a4paper"    ""            ""
run palatino     pdflatex "11pt"            "palatino"    ""
run times        pdflatex "11pt"            "times"       ""
run nofonts      pdflatex "11pt"            "nofonts"     ""
run nofonts-ebg  pdflatex "11pt"            "nofonts"     "\\usepackage{ebgaramond}"
run super        pdflatex "11pt"            "super"       ""
run authoryear   pdflatex "11pt"            "authoryear"  ""
run unnumbered   pdflatex "11pt"            "unnumbered"  ""
run nohyperref   pdflatex "11pt"            "nohyperref"  ""
run twocolumn    pdflatex "10pt,twocolumn"  ""            ""
run lualatex     lualatex "11pt"            ""            ""
run xelatex      xelatex  "11pt"            ""            ""
run lua-palatino lualatex "11pt"            "palatino"    ""
run xe-palatino  xelatex  "11pt"            "palatino"    ""
run lua-times    lualatex "11pt"            "times"       ""
run xe-times     xelatex  "11pt"            "times"       ""

run_file edge           pdflatex edge.tex        2
run_file stress         pdflatex stress.tex      2
run_file palette        pdflatex palette.tex     2
run_file regressions    pdflatex regressions.tex 3
run_file regressions-lu lualatex regressions.tex 3
run_file regressions-xe xelatex  regressions.tex 3
run_file longform       pdflatex longform.tex    2
run_file longform-lu    lualatex longform.tex    2
run_file longform-xe    xelatex  longform.tex    2
run_file reload         pdflatex reload.tex      2
run_file reload-lu      lualatex reload.tex      2
run_file reload-xe      xelatex  reload.tex      2

exit "$fail"
