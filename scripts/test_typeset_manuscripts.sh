#!/usr/bin/env bash
# Real compiler regression on an isolated fixture; requires git and pdflatex.
set -euo pipefail
runner=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/typeset_manuscripts.sh
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
cd "$work"
git init -q
git config user.name test
git config user.email test@example.invalid
mkdir -p problems/example/results
cat > problems/example/results/paper.tex <<'TEX'
\documentclass{article}
\begin{document}
See Section~\ref{sec:proof}.\section{Proof}\label{sec:proof} $1+1=2$.
\end{document}
TEX
cat > problems/example/results/bad.tex <<'TEX'
\documentclass{article}
\begin{document}\ref{missing}\end{document}
TEX
ln -s paper.tex problems/example/results/link.tex
for source in \
  problems/ferrers-rook-gonality/results/hook-square-theorem.tex \
  problems/ferrers-rook-gonality/results/rectangular-tails.tex \
  problems/ferrers-rook-gonality/results/multiplicity-free-theorem.tex \
  problems/triameter-minimum-degree/results/exact-bipartite-triameter.tex \
  problems/multipartite-star-decomposition/results/sharp-threshold.tex \
  problems/triameter-minimum-degree/results/integral-tree-metric-realization.tex \
  problems/triameter-minimum-degree/results/exact-triameter.tex; do
  mkdir -p "$(dirname "$source")"
  cp problems/example/results/paper.tex "$source"
done
git add problems
git commit -qm fixture
expect_failure() {
  local expected=$1; shift
  local actual=0
  bash "$runner" "$@" || actual=$?
  [[ "$actual" == "$expected" ]] || { echo "Expected $expected, got $actual: $*" >&2; exit 1; }
}
bash "$runner" problems/example/results/paper.tex single
test -s single/paper.pdf
[[ $(cat single/source-revision.txt) == "$(git rev-parse HEAD)" ]]
grep -Fxq $'problems/example/results/paper.tex\t'"$(git rev-parse HEAD:problems/example/results/paper.tex)" single/source-manifest.tsv
bash "$runner" '' batch
[[ $(find batch -name '*.pdf' | wc -l) == 7 ]]
[[ $(wc -l < batch/source-manifest.tsv) == 8 ]]
expect_failure 1 problems/example/results/bad.tex bad
test -s bad/bad.log
expect_failure 2 problems/example/results/link.tex link
expect_failure 2 problems/example/results/../results/paper.tex traversal
expect_failure 2 'problems/example/results/*.tex' wildcard
expect_failure 2 problems/example/results/absent.tex absent
expect_failure 1 problems/example/results/paper.tex single
printf '\n%% changed' >> problems/example/results/paper.tex
expect_failure 2 problems/example/results/paper.tex changed
echo 'Typesetting regression: targeted/default batch, revision pins, unresolved references, unsafe selections and stale output checks PASS.'
