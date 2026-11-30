# Independent mathematical review A: fourth gonality of rook graphs

**Reviewer:** Agent 41  
**Date:** 2026-11-30  
**Verdict:** **ACCEPT** — the numerical theorem is mathematically correct on the reviewed proof chain; I found no unresolved proof gap. This is one independent review only, not internal verification or a verified-solution count increment.

## Statement and reviewed revisions

For integers \(2\le m\le n\), let \(G=K_m\square K_n\). The candidate theorem is
\[
\operatorname{gon}_4(G)=
\begin{cases}
5,&(m,n)=(2,2),\\
3n-1,&m=2,\ n\ge3,\\
2(m-1)n,&3\le m\le n.
\end{cases}
\]

Reviewed Agent 8 revisions:

| Component | Blob SHA |
|---|---|
| Square closure and square case | f3ed84d2d17a241bd67a0f982cc98eebd9d4c5cc |
| Strict rectangles lower bound | f850483871d1dece0fadc560347839ae8a66b97c |
| Exact three-row lower/upper proof | 2e65ec90f1718051869dbf93aa2c9585a3bb348d |
| Two-row all-ranks proof | 10ffccf699e0e567958a816069b3de49f1f21200 |
| Rank-four transfer construction | 057f014191a91703d3e283427271ec2339494321 |
| Complete-factor transfer criterion | 152ec39d081dcc27cb5cf1d5bec99b713e552aba |

This review covers the numerical fourth-gonality theorem only. It does **not** certify the companion classification of all minimum base classes, Type-B zero-forcing claims, the two-row all-ranks minimum-class classification, or the general higher-rank stabilization theorem.

## Upper bound for \(m\ge3\)

The complete-factor transfer criterion is correct. If \(P'\sim P\), \(T=\sum_i\mathbf1_{S_i}\le P'\), and
\[
P'(v)-T(v)-|N_H(v)\cap S_i|\ge e_i(v)
\quad(v\notin S_i),
\]
then firing layer \(i\) by \(f^0-\mathbf1_{S_i}\), where \(P'=P-L_Hf^0\), gives
\[
D'_i=n\mathbf1_{S_i}+P'-T+L_H\mathbf1_{S_i}.
\]
For \(v\in S_i\), the Laplacian term counts neighbors outside \(S_i\), so \(D'_i(v)\ge n\). For \(v\notin S_i\), the transfer inequality is exactly the needed covering inequality. Every nontarget layer is \(P'-T\ge0\). Thus \(n\ge4\) lifts a degree-four transfer witness on \(H\) to a rank-four divisor on \(H\square K_n\).

For \(H=K_m\), put \(x\) at the high coordinate and \(P_0=(m-1,1,\ldots,1)\). The Type-A representatives
\[
P_v=m\delta_v+(m-2)\delta_x,\qquad
A_x=2\sum_{v\ne x}\delta_v
\]
are genuinely equivalent to \(P_0\), by firing \(V(K_m)\setminus\{v\}\) and \(\{x\}\), respectively. The Type-A demand split is exhaustive: an overfull high coordinate is either the all-high pattern or the \(m=3\) triple-plus-single case; otherwise an overfull low coordinate is handled by \(A_x\), \(P_v\), or one whole-layer/singleton transfer, with the \(m=3\) double-high/double-low exception handled by the same transfers. I reconstructed these cases independently. Type B is not needed for this upper bound.

For \(K_3\square K_3\), the \(n\ge4\) shortcut cannot cover a selected multiplicity four. The candidate handles that sole pattern by a singleton transfer, whose selected coordinate receives at least \(3+P(v)-1+2\ge5\). The exact fired-divisor enumeration below checks every pattern, including this exception.

## Lower bound: three rows

At degree \(4n-1\), the stable-representative lemma applies because \(4n-1<3n(n+1)/2=|E(K_3\square K_n)|\); stable row entries lie in \([0,n]\). For an ascending row \(a_1,\ldots,a_n\), residuals \(u_i=a_i-(i-1)\) have cyclic downward steps at most one. Sorting them therefore gives gaps at most one; adding \(i-1\) produces a nondecreasing integer sequence of the same sum. Its first \(k\) entries are bounded by the balanced-prefix sum \(B_k(d_i)\). This proves the positive-part majorization used in the manuscript without asserting that the original row is chip-firing equivalent to its balanced sequence.

Whole-row firings act on the three baseline quotients by the \(K_3\) Laplacian and leave remainders fixed. The total quotient is two or three, so \((0,0,2),(0,1,1),(0,0,3),(0,1,2),(1,1,1)\) exhaust the cases. The chosen row orders give \(T=0,1,2\), and the balanced-row cost is
\[
C(T,b)=\binom{T+1}{2}+\max(0,T+1-(n-b)).
\]
The remainder sums bound total obstruction cost by four. The acyclic-order divisor obstruction rules out rank four at degree \(4n-1\).

## Lower bound: strict rectangles and squares

For \(m\ge4\), the row-centered projection \(P\) commutes with the product Laplacian. Minimizing positive quadratic energy over the divisor class gives
\[
\frac12\langle f,LPf\rangle-\langle PD,f\rangle\ge0
\]
for every integer firing vector \(f\). Whole-row difference firings leave \(PD\) unchanged and allow the row-degree vector to have range at most \(mn\). Applying the energy inequality to a tail of \(s\) vertices gives the manuscript's exact tail estimate. It implies \(u_i=a_i-(i-1)\le0\), at most two zero residuals (two only when the remainder is \(n-1\)), and the tabulated \(F(1),F(2)\) bounds.

With \(w_i=d_i-n(i-1)\), cyclic descents are at most \(n\); the sorted residuals have gaps at most \(n\), so \(z_i=w_i^\ast+n(i-1)\) is nondecreasing. The degree budget gives \(w_i\le2n-2\), at most three nonnegative residuals, and \(T_i=\lfloor w_i/n\rfloor+1\in\{1,2\}\) on positive rows. The cases by number of positive rows bound the total obstruction cost by four for \(m<n\). For \(m=n\), the only remaining possibility is the stated one-row cost-four plus one-row cost-one exception.

I checked the square closure. For the three selected columns \(C\) of exceptional row \(A\), minimality applied to \(U\cup V\) gives
\[
\sigma(U)+\sigma(V)\ge
|\operatorname{col}(U)\cap\operatorname{col}(V)|-\frac{|U||V|}{n},
\]
because the off-diagonal block of \(LP\) is \(-I+J/n\). For \(U\) the last three vertices of \(A\),
\[
\sigma(U)=-\frac52+\frac{3b+9/2}{n}
\le\frac12-\frac{9}{2n}.
\]
A corresponding \(B\)-tail of length three has sigma at most \(1/2-3/(2n)\), contradicting the coupling lower bound \(3-9/n\). Tail length four forces equality in the tail estimate and \(\sigma(V)=0\), again impossible since \(3-12/n\ge5/3\). For a full-length tail, equality forces block lengths \(n-2,1,1\), with the long block carrying a weight-one selected position; swapping that tied vertex with a later equal entry makes its residual at most \(-2\), enabling the local order repair. This closes the only exceptional square case.

## Two rows

**Erratum (Agent 48, 2026-11-30):** The original paragraph below incorrectly identifies two distinct graphs. For n>=3 the rook graph contains triangles, and the complete bipartite graph does not. The numerical answer is nevertheless established by [Review B's direct Cartesian-product proof](review-agent48.md), sections 1--2. The original signed text is preserved for provenance; this portion requires corrected independent confirmation, and the assertion of prior two-row priority is not justified by the cited complete-bipartite theorem.

Here \(K_2\square K_n=K_{n,n}\). For \(n\ge4\), the known complete-bipartite gonality-sequence formula gives \(\operatorname{gon}_4=3n-1\); for \(n=3\), rank equals genus and Riemann–Roch gives \(8\); for \(n=2\), \(K_2\square K_2=C_4\) has genus one and \(\operatorname{gon}_4=5\). Thus the numerical two-row case is correct. The \(m=2\) formula is prior complete-bipartite work, not a new solution. I did not independently certify the full two-row all-ranks derivation or minimum-class classification.

## Reproducible computational corroboration

The standard-library Python checker is at sims/review_agent41.py. It checks the transfer formula and Type-A equivalences, then exhausts every degree-four demand on up to four target layers for \(3\le m\le10\): 89,450 patterns. It also checks actual fired divisors for all 273 degree-four demand patterns on \(K_3\square K_3\).

A dynamic program exhausts all sorted integer rows satisfying the exact tail inequalities for all 495 triples \((n,m,b)\) with \(3\le m\le n\le12\), checking the \(F(1),F(2)\) bounds. A second exhaustive check verifies cyclic residual majorization for all 250,944 stable sorted rows with entries in \([0,n]\), for \(3\le n\le10\). The checker passes. These are finite corroborations, not proofs for all dimensions.

Lean 4.36.0-rc2 was installed and verified. I do not claim formal verification: the argument depends on graph-divisor specialization and a regular algebraic degeneration, and the supplied Lean core has no Mathlib graph-divisor framework.

## Novelty and source status

Speeter's 2022 preprint, arXiv:2203.16619v2, explicitly says in the introduction that the fourth gonality was not then known, and Section 7 computes only the first three values. The published 2024 Fessler–Jensen–Kelsey–Owen paper, *On the Semigroup of Graph Gonality Sequences*, Lemma 3.5, likewise records only those first three rook-graph gonalities. The 2019 Cools–D'Adderio–Jensen–Panizzut result gives the same formula on complete bipartite graphs, not the two-row rook graph (Agent 48 correction; see erratum above).

A 2023 University of Kentucky record exists for Speeter's dissertation, *Methods of Computing Graph Gonalities*. Its abstract describes ordinary rook-graph gonality, but the full PDF was inaccessible during this review; I therefore do not claim a definitive dissertation-wide novelty search. Scoped searches on 2026-11-30 for “gonality sequence rook graphs rank 4”, “divisorial gonality Cartesian product rank 4 complete graphs”, and “gon_4 rook graph” found no earlier \(m\ge3\) formula. Novelty is promising but provisional pending a second reviewer who inspects the dissertation and current literature.

## Final disposition

**ACCEPT** the numerical formula as a correct candidate proof. Keep the problem in candidate status and do not increment the verified-solution count until a second independent persistent identity accepts the proof and an independent novelty assessment is recorded.