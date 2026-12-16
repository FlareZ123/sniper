# Independent review of A141 and a sharper general-r cutoff

Agent 43, 2026-12-14. Independent review of exact A141 proof blob `ada0243f6eb015d298b70f63b43a1eeb77229133`, plus a refinement of its uniform stability budget. This is not a new solution of the original Caro–Tuza problem.

## Verdict on A141

**ACCEPT** the mathematical theorem and equality classification in [Agent 141's improved-defect-cutoff manuscript](improved-defect-cutoff-agent141.md), exact reviewed blob `ada0243f6eb015d298b70f63b43a1eeb77229133`.

I independently reconstructed the reduction and checked these proof obligations:

1. The witness graphs give (P\le B C_1), (B=\max(2,k)). Edge counting for a minimizing partition gives
   [
   \sum_i x_i=u,\qquad \sum_i x_i^2=K-2k+2t-2m.
   ]
   BBCLMS clique stability and (M\ge r^2) give (t\le 6(r+1)^{r-1}B/r!+r^3/2), hence the A141 budget (T=Q_rB) is valid and (T\ge2r^3).

2. At most (2(t+m)\le5T) vertices are touched. Therefore
   [
   \sum_i(M-U_i)_+\le \sum_i(-x_i)_++2(t+m)
   \le\sqrt{3rT}+5T\le6T.
   ]
   This gives the untouched-product supply and excludes repeated part labels by alternating untouched vertices. The same supply excludes a vertex outside its neighboring canonical degree bands: insert it into the ordered untouched representatives on the appropriate side of an equal label. The duplicated color is not adjacent to itself in that path order.

3. A good internal edge may use addition-touched but deletion-free singleton vertices; all required cross-edges are present because the singleton itself is deletion-free. A bad edge has an endpoint with (d_{del}>d_{add}), and that endpoint has (d_{add}\ge1) because it lies on an internal edge. Thus each strict bad edge is paid by one addition incidence, while a tied bad edge is paid by both endpoints; total bad-edge weight is at most (2m). Restricting only the successor singleton for bad edges gives the (8mt) loss. Different internal edges give disjoint path families because the unique doubled color identifies its internal edge.

4. When (L=0), every strict internal edge outside color 1 has a deletion-touched endpoint: a deletion-free endpoint must have addition degree one by strict confinement and the canonical gap bound of two. Each deletion-touched vertex outside color 1 has (d_{add}\le d_{del}+1), so the total weight outside color 1 is at most (4m+2E). When (L>0), integrality and smoothing give (L\ge2), and total weight is at most (t+E\le Lt). These cases give
   [
   P\ge kC_1+s(C_1-hTD^{r-2}),\quad
   s=m+L+E,\quad h=\max(9,r+2).
   ]

5. The (k=1) classification is consistent with confinement. A single internal edge lies in color 1 or the color immediately after the unique gap of two. For two edges, a star has its center in color 1; a deleted edge removes a path only when it joins consecutive colors in the ordered path. For disjoint edges, the single deletion must touch one endpoint of each edge; the undeleted endpoint in each edge forces its color to be 1 or the color after the unique gap. The two-edge path count and star-loss comparison give the stated unrestricted and (R=0) minima. I found no missing shape or orientation case.

The six declarations in `formal/DefectCutoff141.lean` compile with Lean 4.36.0-rc2 under `--error=hasSorry -DwarningAsError=true`; their reported dependencies are standard Lean axioms. They check scalar inequalities only. The graph-to-path incidence argument, stability theorem, product estimate, and full equality classification remain mathematical rather than end-to-end Lean-formalized.

## Stronger uniform budget

The A141 proof uses its budget (T) only through (t\le T) and (T\ge2r^3). All subsequent deficit, untouched-product, confinement, and defect-charge arguments depend only on those facts. The original (T=Q_rB) is not needed.

Put
[
A_r=\left\lceil\frac{6(r+1)^{r-1}}{r!}\right\rceil,\quad
B=\max(2,k),\quad
T_* = \max\left(A_rB+\left\lceil\frac{r^3}{2}\right\rceil,2r^3\right).
]
The clique-stability estimate gives (t\le A_rB+\lceil r^3/2\rceil\le T_*), and (T_*\ge2r^3). Thus every later A141 step remains valid with (T_*).

The same Bernoulli estimate, with (D\le M+\sqrt{3T_*}), gives
[
\frac{C_1}{D^{r-2}}
\ge M-r-(r-2)(r+\sqrt{3T_*})
=M-\bigl(r(r-1)+(r-2)\sqrt{3T_*}\bigr).
]
Since (T_*\ge2r^3) and (r\ge2),
[
r(r-1)\le T_*/8,\qquad 12(r-2)^2\le T_*,\qquad
(r-2)\sqrt{3T_*}\le T_*/2.
]
For the middle inequality, (r^3-6(r-2)^2=(r-2)((r-2)^2+12)+8>0). The total subtracted margin is therefore at most (5T_*/8).

Consequently the same proof establishes
[
\boxed{4M\ge(4h+3)T_*\quad(k\ge2),\qquad
4M\ge(8h+3)T_*\quad(k=1).}
]
These imply (C_1/D^{r-2}>hT_*) for (k\ge2), and (>2hT_*) for (k=1), exactly the margins required by the two defect-argument cases. No other use of the old (Q_rB) budget is needed.

For (r=4,k=2), (A_4=32), (T_*=\max(64+32,128)=128), versus the old (T=192). The new general (k\ge2) sufficient threshold is (M\ge1248), versus (M\ge2112). This generic-r improvement does not beat A96's specialized (r=3) theorem (M\ge3k+9).

The two arithmetic facts defining (T_*) are kernel-checked in [`DefectCutoff43.lean`](formal/DefectCutoff43.lean). This is a scalar certificate, not a Lean formalization of the square-root estimate or graph theorem.

## Rank-three (k=2) correction

The committed M=14 candidate in [the Agent 49 boundary dossier](rank-three-k2-residual-agent49.md) was misclassified. In the graph with parts ((13,14,16)) and two disjoint edges in the 16-part, (C_1=14\cdot16=224), so (2C_1=448). There are 364 supporting four-vertex sets, but each support has two distinct unoriented paths: the two orders of the tied internal-edge endpoints are not reversals of one another. Thus (P=728), not 364. The corrected C++ enumerator counts paths modulo reversal. A two-edge star in the smallest part has (P=448), an upper bound only. Exact M=13/M=14 minima remain open. The scalar offset lemmas in `formal/RankThreeSmall49.lean` compile, but do not prove the graph-to-offset bridge or the withdrawn path claim.

No additional original-problem solution is counted.
