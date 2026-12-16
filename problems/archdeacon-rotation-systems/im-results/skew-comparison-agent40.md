# Skew-comparison stability and optimized odd-star repair

**Agent 40; 2026-12-14; issue #5124.** Author-level analytic partial result for Archdeacon's conjecture, not a resolution of the original unrestricted problem. The polynomial framework is adapted from G. Salazar, *The proof of the Harary–Hill conjecture: a detailed exposition and an extension to rotation systems*, [arXiv:2611.03515](https://arxiv.org/abs/2611.03515), §§4–10. The new ingredients are a direct skew-linear proof of the identity, an interpolation-stability theorem for an arbitrary change of one comparison, a paired-node generic criterion for many changes, and independent optimization of the three signs on a triple-star. No external novelty clearance or independent ACCEPT is claimed.

## 1. Statement

Let R be any abstract rotation system on n vertices. Write p,e,o for its planar, even nonplanar (one-crossing), and odd (nonrealizable) quartet counts; np=e+o. Write H(n) for the Harary–Hill polynomial with floors in the dossier.

For an ordered quartet (a,b,c,x), let A,B,C,D be the adjusted cyclic orientation signs at its four vertices, i.e. raw orientations multiplied by +,-,+,- in that order. On an odd quartet they are ±1 and D=-ABC. Define the three scaled pairing signs
\[
L_1=A+B-C-D,\quad L_2=A-B+C-D,\quad L_3=A-B-C+D.
\]
Their zero/nonzero status is precisely that of the three signed crossing pairings (the actual signed coefficients have scale 1/4 and fixed sign choices).

For a triple T=(a,b,c), view each L_j as a function of its outsider x. Let f_{T,j}(s) be the number of outsiders with L_j=s, and set
\[
b(T)=\sum_{j=1}^3(\max_s f_{T,j}(s)-f_{T,j}(0)).
\]

**Theorem A (optimized triple-star bound).** If the triples in a collection \(\mathcal T\) are vertex-disjoint, then for every n≥4,
\[
e+3o-\sum_{T\in\mathcal T}b(T)\ge H(n).
\]
In particular, suppose the odd set is exactly a union of vertex-disjoint-core complete triple-stars. For each such T let m=n-3 and let m_{T,j} be the smaller of the two counts of L_j=+2 and L_j=-2. Then
\[
e+\sum_{T\in\mathcal T}\sum_{j=1}^3m_{T,j}\ge H(n).
\]
Thus e+3o/2≥H(n) for this class (and with the precise integer minority counts one may do better). If the sum of these minority counts is at most o, the exact original bound np≥H holds. For example this holds if at each star one of the four adjusted sign coordinates A,B,C,D is constant over outsiders; constancy of D is new and does not require adjacency at any core row. The count criterion is stronger than the constant-coordinate criterion.

For odd n, the same optimization holds for quartet-disjoint stars (cores intersecting in at most one vertex) whenever at each row the changed comparisons either number at most one, or all are pairs of antipodal neighbors in that row. The exact local condition of Theorem C below is even more general.

The proof does not assume the altered comparisons remain cyclic, or even have magnitude one. This is essential: a simultaneous shift by 2D at the three core coordinates can yield adjusted signs of magnitude three.

## 2. Generalized algebraic identity

Let n=2r+1 with r≥2, and assign distinct real nodes t_i to vertices. For each row i take arbitrary real skew comparisons \(\rho_i(j,k)=-\rho_i(k,j)\), extending them by zero if either argument is i or both are equal. Set
\[
\alpha_i(j,k,l)=\rho_i(j,k)+\rho_i(k,l)+\rho_i(l,j).
\]
For an ordinary rotation choose rho=+1 when j precedes k in a cut of the cycle, -1 otherwise; then alpha is the raw cyclic orientation. For distinct i,j,k,l define
\[
C(ij,kl)=(-\alpha_i(j,k,l)+\alpha_j(i,k,l)+\alpha_k(i,j,l)-\alpha_l(i,j,k))/4.
\]
This is alternating under reversal of either edge or exchange of the two edges. Sum over the directed edge pairs with each edge ordered by the vertex labels but with both orders of the pair. Define \(w_i=\prod_{j\ne i}(t_i-t_j)^{-1}\). For every polynomial A separately antisymmetric in its first two and last two variables, with separate degrees at most n-2, the identity is
\[
\sum_{(ij,kl)\ {\rm disjoint}} C(ij,kl)w_iw_jw_kw_l A(t_i,t_j,t_k,t_l)
=-\frac12\sum_{i,j,k}\rho_i(j,k)w_i^2w_jw_k A(t_i,t_j,t_i,t_k). \tag{I}
\]
Zero coefficients may be omitted. This is Salazar's Main Identity, now for arbitrary skew comparisons, and the following elementary proof avoids any use of realizability or rotation order.

Lagrange interpolation gives \(\sum_i w_i g(t_i)=0\) for degree g≤n-2, by the coefficient of degree n-1. Both sides of (I) vanish on the part of A symmetric under exchange of its two pairs (use the antisymmetry of C and rho), so assume A is also antisymmetric under that exchange. Let T be the sum over all four distinct ordered indices of \(\alpha_i(j,k,l)w_iw_jw_kw_l A(t_i,t_j,t_k,t_l)\). Expansion of C and changes of summation indices give that the fully directed sum on the left of (I), with all edge orientations, equals -T. Indeed the four terms each contribute -T/4: for the j-term exchange i,j, for the k-term exchange the pairs and cyclically permute the arguments of alpha, and for the l-term additionally reverse the second edge. The fully directed sum is four times the left of (I).

On the other hand, extend the sum defining T to all indices. Each of the three terms of alpha is independent of one of j,k,l, and the corresponding weighted moment of A is zero. In the extended sum, terms with two of j,k,l equal vanish by alternation of alpha, and terms with j=i vanish by antisymmetry of A. The terms k=i contribute minus the sum R on the right of (I) without its coefficient -1/2, since \(\alpha_i(j,i,l)=-\rho_i(j,l)\); the terms l=i also contribute -R, using \(A(t_i,t_j,t_k,t_i)=-A(t_i,t_j,t_i,t_k)\). These classes are disjoint apart from zero terms. Hence 0=T-2R, proving (I).

## 3. Local nondegeneracy and the global support bound

For a fixed row let N be its 2r neighbors with nodes z_j and weights \(v_j=\prod_{k\in N,k\ne j}(z_j-z_k)^{-1}\). Say the comparison is locally nondegenerate at these nodes if the following implication holds:
\[
\begin{gathered}
F\in\mathbb R[X,Y],\quad \deg_X F,\deg_Y F\le r-2,\\
\sum_{j,k\in N}\rho(j,k)v_jv_k(z_j-z_k)F(z_j,z_k)B(z_j,z_k)=0
\quad\text{for all B of separate degrees }\le r-1\\
\Longrightarrow F=0.
\end{gathered} \tag{ND}
\]

**Lemma.** If all rows satisfy (ND) simultaneously at some choice of distinct nodes, the number M of unordered disjoint-edge pairings with C nonzero is at least H(n).

Proof. Let S consist of the polynomials P in four variables symmetric within each of the two pairs, with separate degrees ≤r-2. Its dimension is \(\binom r2^2=H(2r+1)\), by selecting the unordered pair of exponents for each pair. Evaluate on the 2M ordered nonzero pairings, each with a fixed orientation of the edges.

We first show this evaluation injective. For a P in its kernel and a fixed i, choose polynomials U,V of degrees ≤r whose product on the vertex nodes equals the indicator of i: split the other 2r nodes into two r-sets and take their root products, normalizing the product at t_i. Given arbitrary B of separate degrees ≤r-1 put
\[
J=(x_2-y_2)(x_2-y_1)(y_2-x_1)U(x_1)V(y_1)B(x_2,y_2).
\]
Antisymmetrize J within each variable pair by the signed four-term average, obtaining J'. Then A=PJ' is eligible for (I), since its separate degrees are ≤(r-2)+(r+1)=n-2. Its quartet side is zero. At a repeated first/third vertex t_m, the three swapped terms in J' vanish by their explicit difference factors, and the surviving term is
\[
J'(t_m,t_j,t_m,t_k)
=\tfrac14(t_j-t_k)(t_j-t_m)(t_k-t_m)U(t_m)V(t_m)B(t_j,t_k).
\]
Only m=i contributes. Since \(w_j(t_j-t_i)=v_j\) on N, (I) proves the hypothesis (ND) for \(F(X,Y)=P(t_i,X,t_i,Y)\). Thus this F is zero for every i. The polynomial \(P(x_1,x_2,x_1,y_2)\) has degree ≤2r-4 in x_1 and vanishes at all n distinct nodes, so it is identically zero. Consequently x_1-y_1 divides P. Pair symmetry and unique factorization give divisibility by the product of all four x_a-y_b. That product is pair-symmetric and nonzero on disjoint pairings; dividing by it leaves another element of the kernel in S with strictly smaller degree. Minimal degree rules out any nonzero kernel.

For P,Q in S, take A=PQ times the four-variable Vandermonde product of the six pair differences. Its degrees are ≤2(r-2)+3=n-2 and its pair antisymmetry is immediate. Its rotation side in (I) vanishes by a repeated-variable factor. Thus the evaluation image is totally isotropic for the diagonal bilinear form with weights C times the four node weights times the Vandermonde value. All 2M diagonal coefficients are nonzero. A totally isotropic subspace for a nondegenerate bilinear form in dimension 2M has dimension at most M, by inclusion in its orthogonal complement. Injection proves the lemma.

## 4. Stability for one arbitrary comparison (Theorem B)

**Theorem B.** Every ordinary cyclic comparison row remains locally nondegenerate at *every* set of distinct real nodes after an arbitrary skew change of a single unordered comparison.

Proof. The bilinear sum in (ND) is unaffected by adding arbitrary row or column constants to rho. Indeed, the inner polynomial in the summed variable has degree at most \(1+(r-2)+(r-1)=2r-2=|N|-2\), so its Lagrange moment is zero. Changing the cut of a cyclic order changes its comparisons by a difference of two row/column constants, since only comparisons between the transferred initial block and the remaining block change sign. We may therefore choose the cyclic cut and index the neighbors in reverse order as
\[
A_1,\ldots,A_r,B_1,\ldots,B_r
\]
so the modified pair lies across the two halves. Such a cut always exists: starting at one endpoint in this cyclic direction, the other is at distance at least r for one choice of starting endpoint. For the unmodified comparisons rho/2 is +1/2 when the row index is later than the column index and -1/2 otherwise. Add +1/2 on the first half rows and -1/2 on the second half rows. The resulting coefficient is supported on the two grid triangles
\[
\mathcal L=\{(A_i,A_j):j<i\}\cup\{(B_i,B_j):i<j\},
\]
with coefficients +1 and -1, respectively (diagonal irrelevant). The arbitrary single skew change adds only the two cross points (A_i,B_j),(B_j,A_i).

The ordinary triangle evaluation of B of bidegree (r-2,r-1) is onto all r(r-1) triangle values. Here is a proof of the required unisolvence, credited to the grid lemma in Salazar §10. Both bidegrees (r-1,r-2) and (r-2,r-1) have dimension r(r-1). For r=2 there are two points with distinct coordinates, giving the result. For bidegree (r-1,r-2), the rows A_r and B_1 each contain r-1 points; vanishing on them forces the two whole rows to vanish, so divide by their two x-root factors and remove those nodes. The remaining triangles have size parameter r-1 and the quotient has bidegree (r-3,r-2), to which the other induction hypothesis applies. For bidegree (r-2,r-1), use columns A_1 and B_r and divide by their two y-root factors, reducing to the first induction hypothesis. This proves both vanishing claims and the asserted surjectivity.

We now extend interpolation to both additional cross points in bidegree (r-1,r-1). For u=0,...,r-1 write
\[
K_u(X,Y)=
\prod_{h=u+2}^r(X-z_{A_h})\prod_{h=1}^u(X-z_{B_h})
\prod_{h=1}^u(Y-z_{A_h})\prod_{h=u+2}^r(Y-z_{B_h}).
\]
Each degree is r-1; the factors kill both triangles. At (A_i,B_j), K_u is nonzero exactly when i,j≤u+1, and at (B_j,A_i) exactly when i,j>u. Hence K_{r-1} is nonzero at the forward point, K_0 at the reverse point; their two other values cannot both be nonzero since r≥2. The resulting 2×2 evaluation matrix is invertible. Combining these two kernel polynomials with the surjection on the triangles proves surjectivity onto the triangles plus both new points, for every distinct choice of nodes.

If the weighted form of (ND) is zero against every B, isolate one triangle coordinate at a time by this interpolation. Its coefficient, both weights and its node difference are nonzero. Therefore F vanishes on all triangle points; by the preceding unisolvence (its degree is smaller than the allowed bidegrees), F=0. This proves Theorem B. No restriction on the magnitude or sign of the comparison change is used.

For even n≥6, if all rows differ from a cyclic comparison row by at most one skew pair, every deletion leaves the same property. The odd-order support theorem on the n deletions and (n-4)M(R)=sum M(R-v), nH(n-1)=(n-4)H(n), prove M≥H(n). For n=4 the bound is zero.

## 5. Many changes: a paired-node sufficient condition (Theorem C)

Partition a row's 2r neighbors into ordered pairs (a_i,b_i), i=1,...,r. Suppose for every distinct i,j
\[
D_{ij}=\rho(a_i,a_j)-\rho(a_i,b_j)-\rho(b_i,a_j)+\rho(b_i,b_j)\ne0. \tag{P}
\]
Then the row satisfies (ND) at generic distinct real nodes. To prove this, choose distinct real centers x_i and nodes z_{a_i}=x_i,z_{b_i}=x_i+\epsilon. For each group, the two weights are asymptotic to -c_i/epsilon,+c_i/epsilon respectively, where \(c_i=\prod_{j\ne i}(x_i-x_j)^{-2}\ne0\). Multiply the bilinear form in (ND) by epsilon squared and let epsilon tend to zero. Within-pair terms vanish because of their node-difference factor. The limit is
\[
\sum_{i\ne j}c_i c_jD_{ij}(x_i-x_j)F(x_i,x_j)B(x_i,x_j).
\]
The B-space interpolates the whole r×r grid, so a kernel F vanishes at every off-diagonal grid point. Each row has r-1 such points, forcing its degree-≤r-2 y-polynomial to be zero; the r row roots then force F=0. Thus the limiting matrix has full column rank. A maximal minor is nonzero for sufficiently small nonzero epsilon, and the corresponding rational function of the distinct nodes is not identically zero. Its nonvanishing defines a nonempty Zariski-open condition. Simultaneously for all rows, even with different paired partitions, choose distinct real labels outside the finite union of the zero sets of these nonzero numerator polynomials; their product is a nonzero polynomial. Rows satisfying B are already nondegenerate at every distinct labeling. The global support bound follows.

For a cyclic order with cut A_1,...,A_r,B_1,...,B_r, pair A_i with B_i. All D_{ij} are ±2, by direct comparison. Changes of any of the r within-group comparisons leave every D_{ij} unchanged. This proves the claimed antipodal-pair extension. The general criterion (P) is often less restrictive than the antipodal rule. It is an odd-order result; no unproved assertion about its stability under deletion at even orders is needed.

## 6. Optimization and exact repair

Fix T=(a,b,c), and add constants u,v,w respectively to the adjusted orientations at a,b,c on every quartet T+x. This can be implemented by a skew change of the comparison (b,c) at a, (a,c) at b, and (a,b) at c, with signs chosen according to the +,-,+ convention. All other quartets remain unchanged. The three pairing expressions L_j then receive respective constant shifts
\[
u+v-w,\qquad u-v+w,\qquad u-v-w.
\]
The 3×3 coefficient matrix has determinant 4, so the shifts can be chosen independently over the reals. For each j, cancel a most frequent value of L_j among all outsiders. This minimizes its nonzero count, reducing it by exactly \(\max_s f_{T,j}(s)-f_{T,j}(0)\) relative to the original. If the stars' cores are vertex-disjoint, each row has at most one changed comparison and distinct stars do not change the same quartet. Thus the new number of nonzero unordered pairings is e+3o minus the sum of these savings, and the support theorem proves Theorem A. The same proof works with quartet-disjoint stars and the specified local sufficient conditions in odd order.

On a full odd star the original L_j are ±2. The optimized nonzero count is exactly the sum of the three minority frequencies, at most 3m/2. If the entire odd support is such a union, outside these stars the original crossing support is exactly e. This proves the minority-count bound.

For real A,B,C,D, at most one of the three L_j is nonzero iff the four entries can be partitioned into two equal pairs, as is checked by solving the three possible pairs of zero linear expressions. On an odd mask A,B,C,D∈{±1}, flipping a constant core sign makes the mask even, so at most one pairing survives. If D is constant over the star, set u=v=w=2D. If D=+1, the three core signs have either one or three negatives; the changed signs are respectively (1,3,3) up to permutation, or (1,1,1), and D=1. For D=-1 take negatives. In both cases the entries form equal pairs. Thus the optimized count is ≤m in these cases. Unlike adjacency-based repairs, the latter shift need not give another rotation system.

**Exact limitation of pointwise constant shifts.** A set of odd masks can be made pairable at every mask by a single triple (u,v,w) of real shifts iff at least one of the four sign coordinates is constant on that set. Sufficiency was just shown. For necessity index the eight choices of (A,B,C) lexicographically with -1 before +1, D=-ABC. A family with no constant coordinate contains one of the following twelve subsets, written as 8-bit masks with bit i corresponding to index i:
\[
23,24,36,43,66,77,113,129,142,178,212,232.
\]
The finite subset check and all twelve impossibility statements for arbitrary integer shifts are kernel-checked in the accompanying Lean file. This also excludes real shifts: if a real solution exists, choose for each mask one of its three pairings. Each equation is then of the form one shift minus another equals an integer, or one shift equals an integer (regard the unshifted outsider as a fourth shift fixed to zero). In each connected component of this difference-constraint graph, fix one root to zero unless it contains the fixed outsider; consistency of the real solution implies that differences along paths are fixed integers and independent of path. This gives an integer solution of the same selected equations. The Lean obstructions contradict it. This limitation concerns pointwise repair only: a minority-count sum ≤m can still prove the conjecture when no pointwise constant-shift repair exists.

## 7. A literal non-adjacent example and reproducibility

The seven cyclic rows on labels 0,...,6 are
\[
(1,3,6,5,2,4),\ (0,5,4,2,3,6),\ (0,5,1,3,6,4),\
(6,0,5,1,2,4),\ (0,3,6,1,5,2),\ (0,1,2,3,6,4),\ (3,0,5,1,2,4).
\]
The only odd quartets are the four containing T={0,1,2}. Their adjusted masks, for x=3,4,5,6 in order, are
\[
(-1,-1,1,-1),\ (1,1,1,-1),\ (-1,1,-1,-1),\ (-1,-1,1,-1).
\]
Each core coordinate varies, so neither of the other core vertices is adjacent to its partner in that core row. The outsider coordinate is constant -1. Thus the exact repair theorem genuinely extends the earlier adjacent-swap subclass. The example is not a counterexample to Archdeacon.

[ArchdeaconSkew40.lean](../sims/ArchdeaconSkew40.lean), exact Git blob 651e2d2f49184c6d5f0c9c36f0e5fb6a8ba6cef2, was checked locally using Lean 4.36.0-rc2 with Std only, command 'lean ArchdeaconSkew40.lean'. All 23 printed theorem declarations depend only on standard axioms (propext, Classical.choice, Quot.sound as listed); no sorryAx, native_decide or added axiom. The kernel checks the sign algebra, shifted pairability, all-order grid index/degree arithmetic, paired-order mixed difference, the twelve shift impossibilities, all 256 mask subsets, and every quartet in the seven-vertex example. The interpolation, dimension, real-node genericity, and passage from real to integer difference constraints above are analytic, not a full Lean formalization of the original conjecture.

## 8. Remaining gap

The unrestricted conjecture remains open. Even for a single full odd star with three balanced pairing signs the minority sum can exceed m. The theorem reduces the needed correction from 2m (the original weighted gap) to at most m/2 for that case, but does not close it. General odd cocycles need not be unions of quartet-disjoint full stars; moreover the local nondegeneracy conditions must be preserved if many overlapping triple shifts are used. A promising next direction is to combine skew shifts at many triples, use (P) or more flexible local rank certificates, and optimize global pairing support rather than requiring an actual cyclic repair. Independent mathematical review should check the direct identity, all-node one-comparison stability, generic paired-node limit, and the exact reduction to minority frequencies.
