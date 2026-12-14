# High-order SCC rigidity and half-span Schur reduction

**Status: rigorous structural partial theorem; no universal determinant proof or counterexample.** This result sharpens the order-graph reduction at half the block span. It is independent of the finite prime scans and uses no probabilistic distribution hypothesis.

## Exact setup

Let a source block be the consecutive odd primes
\[
a=p_1<p_2<\cdots<p_n=b,\qquad W=b-a.
\]
Write \(d_j=\operatorname{ord}_{p_j}(2)\) and
\[
h_j=\operatorname{lcm}(2,d_j).
\]
Because \(d_j\mid p_j-1\), and every \(p_i\) is odd, the source matrix satisfies
\[
M_{ij}=1
\iff d_j\mid p_i-1
\iff h_j\mid(p_i-p_j).
\]
The last equivalence uses that \(p_i-p_j\) is even. For \(i\ne j\), the gap is nonzero and has magnitude at most \(W\).

Let
\[
H=\{j:h_j>W/2\}.
\]

## Theorem: high-order targets have a unique predecessor

If \(j\in H\) and \(i\ne j\) has an arc \(i\to j\), then
\[
|p_i-p_j|=h_j.
\]
Indeed, \(h_j\) divides this positive gap, while
\[
0<|p_i-p_j|\le W<2h_j.
\]
Therefore the quotient is exactly one.

For fixed target \(j\), there is at most one source prime in the whole block at distance \(h_j\). The only possible source values are \(p_j-h_j\) and \(p_j+h_j\); both cannot lie in \([a,b]\), since that would imply \(2h_j\le b-a=W\). Thus every vertex in \(H\) has **at most one incoming off-diagonal arc**, even when sources outside \(H\) are allowed.

The arithmetic statement is kernel-checked in [HighOrder109.lean](../sims/HighOrder109.lean): a nonzero gap in an interval of width \(W\), divisible by \(h\) with \(2h>W\), must equal \(h\); two interval points at that fixed target distance coincide. Lean 4.36.0-rc2 reports only propext and Quot.sound for the exact-gap, unique-source, and generic unique-path-length theorems. The final theorem formalizes that in an acyclic directed graph with at most one predecessor per vertex, two directed paths with the same endpoints have the same length. The formal file proves the interval/divisibility and path-length cores; the multiplicative-order-to-effective-order bridge and the forest-to-Schur argument above are given analytically.

## Corollary: every SCC contained in H is an even directed cycle

Take a nontrivial strongly connected component \(S\subseteq H\). Every vertex has at least one incoming and one outgoing edge within \(S\). Since every target in \(H\) has at most one incoming edge in the entire graph, each vertex of \(S\) has exactly one incoming edge from \(S\). Hence the number of internal edges is \(|S|\). Strong connectivity gives every vertex at least one outgoing internal edge, so every vertex has exactly one outgoing internal edge as well. Therefore the induced directed graph on \(S\) is exactly one directed cycle.

Every such edge has length \(h_j>W/2\). Two points in the same half of \([a,b]\) are at distance at most \(W/2\), so each edge crosses the midpoint partition. The cycle alternates between the two halves and consequently has even length.

The diagonal principal block of \(M\) on \(S\) is therefore \(I+P\), where \(P\) is the permutation matrix of one even cycle. Its determinant is
\[
\det(I+P)=1-(-1)^{|S|}=0.
\]
The SCC condensation orders the full matrix into block upper-triangular form, so this zero SCC block forces
\[
\boxed{\det M=0.}
\]

Thus **any nontrivial SCC consisting entirely of effective orders above half the block span is an immediate counterexample to the original determinant-one assertion**. This is stronger than merely saying a cycle exists: for this high-order region, every SCC is a single even cycle and its determinant cannot be cancelled by other SCCs.

## Exact Schur-complement reduction to the half-span core

First remove the standard-basis columns with \(h_j>W\), as in the existing order-graph reduction. The remaining active vertices are
\[
C=\{j:h_j\le W\}.
\]
Split them into
\[
L=\{j:h_j\le W/2\},\qquad H=\{j:W/2<h_j\le W\}.
\]

If the induced graph on \(H\) contains a directed cycle, its strongly connected component is wholly in \(H\), so the theorem above gives \(\det M=0\). Therefore, in the only case compatible with the conjectured value \(\det M=1\), the induced graph on \(H\) is a DAG.

Write \(A\) for the off-diagonal adjacency matrix on \(C\), with \(A_{ij}=1\) for an arc \(i\to j\). In the block order \(L,H\),
\[
M=I+A=
\begin{pmatrix}
I_L+A_{LL} & A_{LH}\\
A_{HL} & I_H+A_{HH}
\end{pmatrix}.
\]
Since the \(H\)-graph is acyclic, a topological ordering makes \(A_{HH}\) strictly triangular. Hence \(A_{HH}^{|H|}=0\), \(\det(I_H+A_{HH})=1\), and
\[
(I_H+A_{HH})^{-1}
=\sum_{r=0}^{|H|-1}(-A_{HH})^r.
\]
The exact block determinant / Schur-complement identity gives
\[
\boxed{
\det M=\det K,\qquad
K=I_L+A_{LL}-A_{LH}(I_H+A_{HH})^{-1}A_{HL}.
}
\]
Equivalently,
\[
K=I_L+A_{LL}
- A_{LH}A_{HL}
+ A_{LH}A_{HH}A_{HL}
- A_{LH}A_{HH}^2A_{HL}
+\cdots.
\]
All entries of \(K\) are integers. The term with \(A_{HH}^r\) is the signed count of directed paths from a low-order vertex to a low-order vertex with exactly \(r+1\) internal high-order vertices. Thus the original determinant is reduced exactly to a matrix indexed only by effective orders \(h_j\le W/2\), unless a high-only SCC has already certified determinant zero.

The reduction is exact over \(\mathbb Q\) by the Schur-complement identity; the displayed finite path sum shows that the resulting matrix is integral. It is not a positivity claim: path contributions alternate in sign, and cancellations remain possible.

## Forest path-sum formula

There is a further simplification specific to this graph. Since every vertex of \(H\) has at most one incoming edge even from outside \(H\), the acyclic graph on \(H\) is an out-forest: each high vertex has at most one parent. Each component of this forest either has no incoming low-order edge, or has a unique low-order root \(u\in L\) feeding its root. For every high vertex \(y\in H\) reachable from a low vertex, let \(\rho(y)\in L\) be that unique low root and let \(t(y)\ge1\) be the number of high vertices on the unique path from \(\rho(y)\) to \(y\). The Schur-complement entries therefore have the explicit form
\[
K_{uv}=\delta_{uv}+\mathbf 1_{u\to v}
+\sum_{\substack{y\in H:\ \rho(y)=u,\ y\to v}}(-1)^{t(y)}.
\]
Each summand corresponds to exactly one low-to-low path with internal vertices in \(H\); uniqueness follows from the unique-parent property. Thus one can compute \(K\) by traversing the high-order forest once and accumulating signed exit edges at low-order vertices, rather than forming matrix powers or enumerating all paths. Multiple high vertices may exit to the same low vertex, so the sum can have magnitude greater than one; no cancellation or sign claim is implicit.

## Complete classification when the low-order core is empty

As an immediate special case, if \(L=\varnothing\) after removing the standard-basis columns \(h_j>W\), then the entire active graph is \(H\). If it is acyclic, its adjacency matrix is nilpotent and \(I+A\) has determinant \(1\). If it contains a cycle, the high-only SCC theorem gives determinant \(0\). Thus for every block with no active order at or below \(W/2\),
\[
\boxed{\det M\in\{0,1\},\quad
\det M=1\iff G[H]\text{ is acyclic}.}
\]
This is a complete classification of that structural regime, not a claim that the regime occurs for infinitely many blocks.

A reference implementation of the exact reduction is provided in [forest_schur.py](../sims/forest_schur.py). It constructs the active graph by enumerating the arithmetic progressions for each target, detects high-order cycles, propagates low roots/depths through the high forest, assembles K by signed exit accumulation, checks the general indegree stratification and every two-edge segment ending at high vertices against the gcd obstruction, and computes its determinant with fraction-free Bareiss elimination. Its self-tests use synthetic even divisibility labels to check the graph algebra and Schur identity; they are not additional prime-block data or a new finite scan.

## General indegree stratification

The high-order uniqueness lemma is the first case of a general bound. For any target \(j\), every source satisfies \(p_i=p_j+k h_j\) for a nonzero integer \(k\). Hence
\[
\deg^-(j)\le
\left\lfloor\frac{p_j-a}{h_j}\right\rfloor+
\left\lfloor\frac{b-p_j}{h_j}\right\rfloor
\le \left\lfloor\frac{W}{h_j}\right\rfloor.
\]
Thus targets with \(h_j>W/r\) have at most \(r-1\) incoming off-diagonal edges. The high-order forest is the \(r=2\) stratum; lower-order layers have quantitatively bounded indegree even when uniqueness fails.

## Divisor bound on high-order branching

For any source vertex \(x\), every high-order target \(y\in H\) of an outgoing edge satisfies \(h_y\mid p_x-1\), since \(h_y\mid(p_x-p_y)\) and \(h_y\mid(p_y-1)\). Distinct high targets of the same source have distinct effective orders: if \(h_y=h_z>W/2\), then both \(p_y,p_z\) would be at distance \(h_y\) from \(p_x\), but at most one of \(p_x-h_y,p_x+h_y\) lies in the block. Consequently
\[
\deg^+_H(x)\le \#\{d\mid p_x-1: W/2<d\le W\}\le \tau(p_x-1).
\]
This is an exact local bound on branching in the high-order forest. It is not a uniform constant bound, but it reduces every branch count to a divisor-counting question for the source prime minus one.

## Exact two-edge arithmetic obstruction

A two-edge segment \(z\to x\to y\) whose two targets \(x,y\) lie in \(H\) (the source \(z\) may be low or high) gives more than alternating sides. Since every high edge crosses the midpoint, \(z\) and \(y\) lie in the same half and
\[
|p_z-p_y|=|h_x-h_y|.
\]
Both \(h_x\) and \(h_y\) divide \(p_x-1\): the first by definition, and the second because \(h_y\mid(p_x-p_y)\) and \(h_y\mid(p_y-1)\). Therefore, with \(g=\gcd(h_x,h_y)\),
\[
g\mid |p_z-p_y|,\qquad
\operatorname{lcm}(h_x,h_y)\mid p_x-1.
\]
Using \(g\,\operatorname{lcm}(h_x,h_y)=h_xh_y\) and \(h_x,h_y>W/2\),
\[
\boxed{W^2<4g(p_x-1).}
\]
In particular the same-half prime gap \(|p_z-p_y|\) must have a divisor exceeding \(W^2/(4(p_x-1))\), hence exceeding \(W^2/(4(b-1))\). This is an exact necessary condition for every length-two path in the high forest, not a statistical heuristic. The underlying inequality for two divisors of one integer is kernel-checked as theorem gcd_large_of_common_divisors in [HighOrder109.lean](../sims/HighOrder109.lean), with only propext and Quot.sound. The prime-path identification of the gcd divisor with the endpoint gap is the short midpoint/divisibility argument above.

This bound may help reject a proposed high-order parent/child configuration using the factorization of a single same-half prime gap. It does not by itself exclude all such paths; no universal upper bound on prime-gap divisors is established here.

## Exact remaining frontier

For each block, there are now two exhaustive branches:

1. If the high-order induced graph has a cycle, its SCC is an even directed cycle and \(\det M=0\).
2. If the high-order induced graph is acyclic, compute or structurally control the exact smaller determinant \(\det K\) on \(L=\{j:h_j\le W/2\}\).

The result does **not** prove that branch 1 ever occurs or that branch 2 always has determinant one. It does not alter the finite checked range or any solution count. It replaces the former full active-core determinant problem by an exact half-span low-order determinant problem, with all high-order effects encoded as signed path sums.
