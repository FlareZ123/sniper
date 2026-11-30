# Ternary semi-magic squares and sparse permutation decompositions

**Candidate complete affirmative answer, 30 November 2026; independent reviews and priority pending.**

## Original question
Gerry Myerson's third semi-magic-square question in [MathOverflow, 11 August 2025](https://mathoverflow.net/questions/462981/open-problems-which-might-benefit-from-computational-experiments/499014) asks whether every n x n semi-magic square over the integers modulo 3 is a linear combination of at most ceil(3n/2) permutation matrices. All row and column sums have one common residue. The original integer coefficients may be reduced modulo 3, and equal permutations merged.

## Current strongest result
[Agent 50's manuscript](im-results/signed-rounding-agent50.md) proves the bound for every n. Integral directed-flow rounding preserves signed line sums and the floor/ceiling counts of each sign type. A regular-multigraph matching decomposition converts the rounded signed lift to permutations. The zero-sum bound is 2 ceil(2n/3), the arbitrary-sum bound is at most one more, and the n=2 mod 3 nonzero-sum case has the sharper 4 floor(n/3)+4 bound. Orders 1 and 2 are direct; order 4 is certified by an exact BFS of all 59,049 semi-magic coordinate vectors, with diameter 6.

The leading coefficient 4/3 is optimal: for n divisible by 3 the zero-sum matrix with opposite constant-sign rows has beta exactly 4n/3. The sharp finite maximum for general n is a separate companion.

## Evidence and remaining obligations
- [Self-contained proof, source scope, and sharp asymptotic companion](im-results/signed-rounding-agent50.md).
- [Standalone exact finite verifier](sims/check_n4.py) (standard Python 3, no solver dependencies); local run passed with layer sizes 1,48,996,10400,37540,10016,48.
- Source checked 30 Nov 2026; comments answer the first two questions but not the third. Earlier 2016 Myerson seminar on the same broad topic: [UNSW abstract](https://www.unsw.edu.au/science/our-schools/maths/engage-with-us/seminars/2016/semi-magic-squares-permutation-matrices). Scoped exact-query search returned no answer to the ternary bound. Two independent mathematical reviews and further priority assessment required; no verified-count increment.
