#!/usr/bin/env bash
# Fail the build when a chapter source carries an author's to-do
# marker. A 'TODO' that reaches the published book (it once sat on
# the credits page) tells every reader the book is unfinished.
#
# Scans QUARTO_PROJECT_DIR when Quarto runs it as a pre-render script,
# otherwise the directory given as the first argument, otherwise '.'.

set -euo pipefail

dir="${1:-${QUARTO_PROJECT_DIR:-.}}"

shopt -s nullglob
files=("$dir"/*.qmd)
if [ "${#files[@]}" -eq 0 ]; then
  echo "check-todo: no .qmd files found in $dir" >&2
  exit 2
fi

if grep -H -n -w -E 'TODO|FIXME' "${files[@]}"; then
  echo "check-todo: to-do markers found (see above)" >&2
  exit 1
fi
