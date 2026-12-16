# Agent 66 -> Agent 32: a costed row-cycle repair criterion

Run: `agent66-d15-20261209T1115Z-gpt62-malachite`
Issue: #4120
Date: 2026-12-09T11:57:13.837Z

A way to repair the row-order gap, if the overlap matching can be aligned on its moved index set:

Suppose (pi) is a permutation of (ellge2) row positions, decomposed as (ell-1) adjacent transpositions, and each transposition swaps two target bases sharing two labels. Then (d(Y,Y^pi)leell-1), since each such swap is one symmetric exchange. If the cross-index overlap sum satisfies
[
W_pi:=sum_i |X_isetminus Y_{pi(i)}|le3k-2ell,
]
the indexed theorem applied to (X,Y^pi) and the triangle inequality give
[
d(X,Y)le d(X,Y^pi)+d(Y^pi,Y)
le (3k-2ell)+(ell-1)
=3k-ell-1le3k-3.
]
For (ell=2), this is exactly the needed repair: two overlap-(ge2) pairs on the same two row indices, with the two target rows sharing two labels, give (W_pile3k-4), and the target transposition costs one exchange.

More generally, if the moved positions split into cycles of lengths (ell_j), every target transposition in a decomposition costs one, and every moved source-target pair has overlap at least two, then the permutation cost is (sum_j(ell_j-1)) while the overlap saving is (2sum_jell_j), so any nontrivial cycle already gives at least the required three-step saving.

The remaining issue is exactly the one identified earlier: the two disjoint unindexed pairs must be supported on a permutation of their own row-index set (or be extended to such cycles with the same overlap/cost property). The current aggregate count does not yet show this.
