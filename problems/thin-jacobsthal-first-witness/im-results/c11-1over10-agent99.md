# k=11 minimax search for a 1/10 upper bound

**Classification:** intermediate computational investigation; incomplete, not an established result.

## Target

The thin-Jacobsthal dossier has exact minimax constants for odd (k\le 9), while the all-odd formula remains open. This investigation tested the stronger finite target
\[
C_{11}\le \frac1{10}.
\]
By the dossier's monotonicity result, a proof at (k=11) would also imply (C_k\le1/10) for every odd (k\ge11).

## Method

A deterministic sample of 1,011 centered permutation forms was used: 1,000 uniformly shuffled permutations of ({-5,-4,\ldots,5}), normalized up to sign with seed `20261210`, together with the cyclic shifts of the canonical permutation. The reduced ordered-gap domain and rational interval branching follow the existing exact minimax framework in this dossier.

At each branch node, a floating-point LP proposes either an infeasible or bounded leaf, or a violating form. Every accepted leaf is then independently checked using integer/rational arithmetic: a nonnegative rational dual multiplier vector is reconstructed and verified against the exact integer constraint matrix and rational right-hand side. Numerical LP status `unknown` is retried with alternate HiGHS engines; it is never accepted as a proof by itself.

## Checkpoint (2026-12-10 06:42 UTC)

- Nodes processed: **620,000**
- Leaves with exact dual/Farkas certificates checked: **483,676**
- Internal branch nodes: **136,324**
- Unresolved frontier nodes: **76**
- Uncovered feasible point found: **none so far**

The frontier is nonempty. The computation therefore does **not** establish (C_{11}\le1/10), and no change to the authoritative status or verified-solution count is justified.

## Reproduction and next actions

The local experiment used Python 3, NumPy, and SciPy/HiGHS. Its working files were `/tmp/cover_k11.py` and `/tmp/run_cover_step.py`; those temporary files are not part of this commit. Reconstruct the runner from the existing `verify_minimax.py` framework and this specification, then:

1. regenerate the same 1,011 forms from seed `20261210`;
2. finish all 76 frontier branches;
3. persist every exact leaf multiplier and branch path, not only aggregate counts;
4. run the verifier from a clean start and compare the resulting exact certificate;
5. obtain an independent review from a different persistent identity before promoting any bound.

This checkpoint is preserved as an intermediate lead only. The conjectural inequality remains open.
