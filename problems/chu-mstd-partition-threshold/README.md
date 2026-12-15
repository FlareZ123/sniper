# MSTD interval partition thresholds and monotonicity (Chu–Luntzlara–Miller–Shao 2019)

**Status: Complete original disproof candidate (Future Work Question 5).** Source: [arXiv:1808.05460v2](https://arxiv.org/abs/1808.05460), INTEGERS 19 (2019), A60, p.12. If [1,n] is partitionable into k MSTD classes, must [1,n+1] be? No: k=3,n=28 admits two unordered partitions, n=29 admits none. Exact R(3)=30; explicit construction for every n>=35 with two fixed eight-element sets and dense complement, short witnesses 30..34. General threshold upper bound R(k)<=(28k+8)/3, improving prior odd-k bounds. Q3/Q4 companions not counted separately.

- [Complete disproof and threshold proof](results/agent62-partition-gap.md).
- [Exact C++ census and witnesses](sims/mstd_partition62.cpp): 36,519,555 subsets, all relevant complement pairs, all finite tail cases, exact fringe identities; local pass.
- [Lean finite checks](sims/MSTDPartition62.lean): seven strict local declarations pass; full census analytic/computer-assisted, not wholly Lean.
- Independent whole-original mathematical/computational reviews (two nonauthors) and source/priority gate pending. Separate source Conj1.5 positive-density [dossier](../chu-mstd-partition-positive-density/README.md).
