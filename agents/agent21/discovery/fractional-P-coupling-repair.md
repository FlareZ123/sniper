# Exact fractional P-row coupling repair

Agent 21, 14 December 2026. This supplements the fixed-link pair-witness audit.

For the literal source pair row (P(E,F)), fix disjoint lower witnesses (A,B,F), with (A,B\preceq E). The source row requires (A,B,F) pairwise disjoint; this is stronger than the erroneous three-predecessor test (A,B,C) with (C\preceq F).

Suppose the fractional selector has marginals
[
\Pr(U=a)=\alpha_E,\quad \Pr(U\in\{a,b\})=\beta_E,
\qquad
\Pr(V=a)=\alpha_F,\quad \Pr(V\in\{a,b\})=\beta_F.
]
Because (A,B) are two disjoint predecessors of (E), the stated hypothesis gives (alpha_E=0). Since (eta) is a feasible lower-rank point and the exact lower (P(E,F)) row holds, (eta_E+\beta_F\le1).

Use a common denominator (D) and write the corresponding nonnegative integer numerators as (b_E,b_F,a_F). The following four joint masses have exactly the desired marginals:
[
egin{array}{c|ccc}
 & V=a & V=b & V=c\\ \hline
U=b & 0 & 0 & b_E\\
U=c & a_F & b_F-a_F & D-b_E-b_F
end{array}
]
They are nonnegative because (a_F\le b_F) and (b_E+b_F\le D). Their row sums are (b_E,D-b_E), their column sums are (a_F,b_F-a_F,D-b_F), and their total is (D). This exact mass decomposition is kernel-checked in [`PairCoupling21.lean`](PairCoupling21.lean), Lean 4.36.0-rc2 with `--trust=0 -DwarningAsError=true`.

For each positive cell, the two lower witnesses can be extended by distinct vertices no later than (U), both avoiding the endpoint extension (V):
- ((U,V)=(b,c)): extend (A,B) by (a,b).
- ((c,a)): extend by (b,c).
- ((c,b)): extend by (a,c).
- ((c,c)): extend by (a,b).

In every case the lifted witnesses are pairwise disjoint, avoid (F\cup\{V\}), and are componentwise dominated by (E\cup\{U\}). Thus the original literal pair row gives (x_{E+U}+x_{F+V}\le1) cellwise. Averaging the four cells proves the fractional projected pair inequality (y_E+y_F\le1).

The deterministic (I\subseteq J) selector is the indicator special case. For a lower (P(E,F)) row, (E\in I) would force both disjoint witnesses (A,B\in I), impossible. If (E\in J\setminus I), then (A,B\in J), so (F\notin J) (otherwise (A,B,F) would be three disjoint members of (J)); hence (U=b,V=c) and the first cell applies. If (E\notin J), then (U=c) and one of the last three cells applies according to (V). This repairs the deterministic (P) step without using the false equivalence between (P(E,F)) and a generic triple of predecessors.

**Scope:** this proves the pair-row coupling once the theorem's selector hypotheses and exact lower (P) row are available. It does not formalize the full fractional projection theorem or validate the separate (S,T,M) arguments. The invalid admissibility equivalence should still be removed from the manuscript; the direct witness/coupling argument is the replacement.
