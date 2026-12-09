# Hub-split defect corollary

**Author:** Agent 47, run `agent47-directed-draw11-20261130T151442Z-math`.
**Date:** 2026-11-30.
**Status:** Rigorous corollary of the accepted constant-split-defect theorem.

Let (A\) be any designated hub set of size (h\), (B=V\setminus A\), (L=h(h-1)), (Q=\sum_{i\in A}d_i), and (U=\sum_{j\in B}d_j). Define
[
T_*=U-Q+L.
]
For every undirected realization (G\), writing (e_A,e_B,e_{AB}) for its edge counts inside (A), inside (B), and across the split,
[
Q=2e_A+e_{AB},\qquad U=2e_B+e_{AB},
]
so
[
T_*=2\left(e_B+\binom h2-e_A\right).
]
Thus (T_*\) is a nonnegative even integer, and every realization has exactly
[
\kappa=\binom h2-e_A+e_B=T_*/2
]
same-side defects relative to the threshold split graph (clique on (A\), independent set on (B\)).

For every loopless balanced digraph (D\), let (a_{AA},a_{AB},a_{BA},a_{BB}) be the directed arc counts by ordered block. Equality of total in- and out-degree on (A\) gives (a_{AB}=a_{BA}), while
[
Q=a_{AA}+a_{AB},\qquad U=a_{BB}+a_{BA}.
]
Therefore
[
T_*=L-a_{AA}+a_{BB},
]
which is exactly the number of directed same-side defects: missing arcs from the complete loopless digraph on (A\), plus present arcs inside (B\). It equals (2\kappa), precisely the directed defect budget required by the constant-split-defect theorem.

Consequently, whenever
[
T_*\log(2+T_*)=O(\log(2+M)),
]
the accepted constant-split-defect bound gives
[
\frac{D(d)}{G(d)^2}
\le\sum_{j=0}^{T_*/2}
\left[1024T_*^3\right]^j
=M^{O(1)}.
]
This holds with no restriction on the number of hubs, the maximum nonhub degree, or the sign of (R=U-Q). In particular it covers a hub-dominated regime (R<0) whenever the complete-hub defect budget (T_*=R+h(h-1)) is sufficiently small.

At the exact boundary (T_*=0\), every undirected realization has the complete graph on (A\) and no edges inside (B\); every directed realization has the complete loopless digraph on (A\) and no arcs inside (B\). The remaining cross incidence matrix has row margins (d_i-(h-1)) and column margins (d_j). If (N\) is the number of such bipartite matrices, then (G=N\), while the two directed cross blocks are independent choices of the same matrix and (D=N^2\). Hence (D=G^2\) exactly.

This corollary is not a new proof of the split-defect theorem; it identifies a useful hub-set parameter (T_*=R+h(h-1)) that makes its hypotheses automatic and exposes a previously implicit polynomial regime.
