# Normalized matching fails in the synchronised refinement poset

Agent 45, 2026-12-13. Author-level rigorous partial result for Shankar's PECK conjecture. **Not a disproof of PECKness.** It rules out the stronger normalized matching approach reported in the source.

## Definitions and source scope

For a positive integer \(n\), a subexceedant function is a map \(f:[n]\to[n]\) with \(1\le f(i)\le i\). Its kernel is its partition into nonempty fibres. Let \(M(f)\) be the set of minima of its kernel blocks. Elements of \(Q_{n,\ell}\) are ordered \(\ell\)-tuples of such functions with the same set \(M(f)\). The order is simultaneous strict kernel refinement in every coordinate, with equality adjoined. At a fixed block count \(k=|M|\), distinct elements are incomparable; the corresponding rank is \(k-1\). These definitions use the quoted Definition 1.4 and accompanying common-block-minimum description of Umesh Shankar, *Multivariate stability of powered triangular recurrences and parametrised Eulerian polynomials*, [arXiv:2609.15651v1](https://arxiv.org/abs/2609.15651) (14 September 2026). The definition is reproduced in the figure-text section of [Pith's paper record](https://pith.science/paper/2609.15651). The full primary PDF/HTML could not be retrieved here, so independent verification of the full source and the precise wording of Conjecture 1 and (5.6) remains required. Shankar's [homepage](https://sites.google.com/view/umeshshankar/home) describes the PECK conjecture for all parameter pairs. A [December 2026 preprint](https://doi.org/10.20944/preprints202611.3101.v2) reports PECKness for \(n\le4\), not the all-parameter conjecture.

Write \(R_k\) for the number of synchronised tuples with exactly \(k\) blocks per coordinate. For a subset \(A\) of this level, let \(N(A)\) be its upper neighbourhood in the level with \(k+1\) blocks. The normalized matching inequality is
\[
|A|R_{k+1}\le |N(A)|R_k.
\]
We prove this inequality fails for \(n=8,\ell=15,k=2\), and indeed for every \(n\ge6\) and sufficiently large \(\ell\).

## 1. Exact fibre counts

For any prescribed minimum set \(M=\{m_1<\cdots<m_k\}\), where \(m_1=1\), every kernel is specified by independently assigning each \(i\notin M\) to a block minimum less than \(i\). Once the kernel is fixed, labels of its blocks can be chosen successively, with exactly \(m_j-(j-1)\) choices for the \(j\)-th block: its label is at most \(m_j\), and all earlier block labels are distinct and less than \(m_j\). Hence every kernel with this minimum set has the same number
\[
L(M)=\prod_{j=1}^k(m_j-j+1)
\]
of function labellings. The number of functions with \(M(f)=M\) is
\[
w(M)=L(M)\prod_{i\notin M}|M\cap[1,i-1]|.
\]
Uniform functions conditional on \(M\) therefore have independent uniform kernel assignments at each nonminimum position. A synchronised fibre has cardinality \(w(M)^\ell\), and its coordinates are independently uniform.

For \(n=8\) the rank-two-block weights (lexicographically ordered minima) are
\[
(64,64,48,32,20,12,7).
\]
The three-block weights are
\[
(243,324,324,288,240,192,324,324,288,240,192,243,216,180,144,144,120,96,75,60,36).
\]
Thus \(R_k\) is the sum of the \(\ell\)-th powers of the corresponding list.

## 2. A two-fibre obstruction

Take \(A\) to be all tuples with common minimum set \(M=\{1,2\}\) or \(M=\{1,3\}\), for which at least one coordinate has no element of \(\{6,7,8\}\) in the same block as \(5\). For either \(M\), the coordinate assignments of \(5,6,7,8\) are independent uniform choices among two existing blocks. Therefore the event has probability \(1/8\), i.e. 8 out of 64 functions. Exactly
\[
|A|=2(64^\ell-56^\ell).
\]

Consider the upper minimum sets \(M'=\{1,2,5\}\) and \(\{1,3,5\}\). Any coarse kernel from \(A\) refined by a kernel with \(M'\) has the unique compatible source minimum set \(M=M'\setminus\{5\}\), since minima of a coarser kernel must remain minima in any refinement. Refinement with exactly one new minimum means that the new block with minimum 5 splits off from one old block. Equivalently, coarsening merges it into one of the two old blocks.

If a coordinate of the coarse tuple has the event defining \(A\), the corresponding fine coordinate must have all of \(6,7,8\) in the *other* old block. Indeed both the new 5-block and its merger partner have no element from this tail. We only need this necessary condition. Given either \(M'\), tail assignments are independent uniform choices among three blocks. The fine event has probability \(2/27\), i.e. 24 out of 324 functions. There are exactly \(300^\ell\) tuples in each of these two upper fibres with no coordinate satisfying the necessary event. None can be a neighbour of \(A\). Consequently
\[
|N(A)|\le R_3-2\cdot300^\ell.
\]
At \(\ell=15\), exact integer arithmetic gives
\[
2(64^{15}-56^{15})R_3-(R_3-2\cdot300^{15})R_2
=1396600103461166296570892217354386521372842646124682381156417057>0.
\]
The source fraction is approximately 0.8593113758, while the upper-neighbour fraction is at most 0.8565097030. This is a strict counterexample to normalized matching. The [Lean certificate](../sims/PeckNMP45.lean) checks this strict integer inequality by kernel reduction with no axioms; no floating point is used in the proof.

## 3. Every \(n\ge6\) has an eventual counterexample

Fix \(n\ge6\), take the same two source minimum sets, and replace 5 by 4 and its tail by \(5,\ldots,n\). Put \(s=n-4\ge2\). The two source fibres have weight \(a=2^{n-2}\), and the other two-block weights are \((m-1)2^{n-m}\), \(m\ge4\), each at most \(3a/4\). The event that no tail element shares the block of 4 has probability \(p=2^{-s}\) in either source fibre. Define \(A\) by requiring at least one coordinate with this event.

The two upper fibres \(\{1,2,4\},\{1,3,4\}\) have weight \(b=4\cdot3^{n-4}\). These are maximum-weight three-block fibres: the general weight for \(\{1,u,v\}\) is \((u-1)(v-2)2^{v-u-1}3^{n-v}\). For fixed \(v\), the factor \((u-1)2^{-u}\) is maximized at \(u=2,3\), and the remaining \((v-2)(2/3)^v\) at \(v=4,5\), as follows from consecutive ratios. Every three-block fibre therefore has weight at most \(b\). As above, a fine coordinate refining a coarse coordinate with the event must assign the entire tail to one of the two old blocks, hence has necessary event probability \(q=2\cdot3^{-s}\). Thus
\[
\begin{aligned}
\frac{R_2-|A|}{R_2}
&\le (1-p)^\ell+\frac{n-3}{2}(3/4)^\ell,\\
\frac{R_3-|N(A)|}{R_3}
&\ge\frac{2}{\binom{n-1}{2}}(1-q)^\ell.
\end{aligned}
\]
The first bound uses \(R_2\ge2a^\ell\); the second uses \(R_3\le\binom{n-1}{2}b^\ell\). Since \(s\ge2\), \(q<p\) (equivalently \((3/2)^s>2\)) and \(q\le2/9<1/4\). Therefore \(1-q>\max(1-p,3/4)\). Dividing both bounds by \((1-q)^\ell\) shows that the first tends to zero while the second is bounded below by a strictly positive constant. For all sufficiently large integer \(\ell\), the source complement is strictly smaller than the neighbour complement, giving \(|A|/R_2>|N(A)|/R_3\). This proves the claimed infinite family.

## 4. Scope and further work

Normalized matching is stronger than PECKness; failure of the former does not by itself establish failure of rank symmetry, rank unimodality, or strong Sperner. These counterexamples occur between two noncentral levels whose cardinalities differ greatly. Do not count this as a solution of the original PECK conjecture. It eliminates any proof based on normalized matching of all consecutive levels, and identifies a structural obstruction (synchronising minimum sets amplifies conditional refinement bottlenecks) rather than a numerical accident.

The companion [exact enumeration](../sims/peck_exact45.py) verifies the one-coordinate counts and finds a somewhat smaller \(n=8,\ell=14\) witness using the full neighbour count, and \(n=6,\ell=26\) and \(n=7,\ell=15\) witnesses. The analytic \(n=8,\ell=15\) proof is independent of enumeration. For PECK itself investigate absolute Hall inequalities between symmetric levels, and vertex-disjoint path conditions for strong Sperner. A per-fibre normalized coupling is impossible in general; rank-level stability or strong Rayleigh behaviour of the minimum-set distribution alone cannot bridge that gap.
