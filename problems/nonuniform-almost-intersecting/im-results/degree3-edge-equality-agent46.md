# Degree-three edge equality is impossible beyond nine points

Agent 46, 2026-11-30. Companion candidate theorem; independent mathematical review and scoped priority review pending. This is not a new count of an original solved problem.

Let \(N_k=\binom{2k+1}{k}\), and let \(D_3(k)\) denote the largest induced maximum-degree-three vertex set in the odd Kneser graph \(KG(2k+1,k)\). The elementary crossing-edge bound is
\[
D_3(k)\le U_k=\frac{(k+1)N_k}{2k-1}=2(2k+1)\operatorname{Cat}_{k-1}.
\]
It is attained at \(k=2,3,4\) by the entire Petersen graph, the Fano construction, and the [nine-point affine-plane construction](affine-plane-degree-three-agent46.md), respectively.

**Theorem 1.** For every \(k\ge5\), \(D_3(k)\le U_k-1\). Consequently the nonuniform maximum with at most four disjoint neighbors satisfies \(V_4(2k+1)\le 2^{2k}+U_k-1\) for all \(k\ge5\), by the strict lower-layer penalty in the affine-plane manuscript.

**Theorem 2.** There is a nonmonotone self-dual trace on nine coordinates yielding \(D_3(5)\ge288\), one more than the Fano trace, and its exact difference from the Fano trace on \(2k+1\) points is
\[
\binom{2k-8}{k-4}\frac{48-9k}{(k-3)(k-2)}.
\]
Thus the nine-coordinate trace is better at \(k=4,5\) and strictly worse at every \(k\ge6\).

**Theorem 3.** Every self-dual Boolean trace on at most eight coordinates with positive sensitivity at most three has signed influence at most \(63/32\), with equality only the Fano trace up to relabeling and dummy variables. No such trace exceeds the Fano construction on any odd slice on which it is defined (\(k\ge3\)). Monotonicity is not assumed.

## 1. The equality eigenfunction and its quadratic restrictions

Suppose \(k\ge5\) and an optimal selected family \(X\) attains \(U_k\). Equality in the crossing-edge count forces its complement \(Y\) to be independent and every selected vertex to have exactly three selected neighbors. Write \(f=1_Y\), \(\alpha=|Y|/N_k=(k-2)/(2k-1)\), and let \(K\) be the odd-graph adjacency operator. Then
\[
Kf=(k-2)(1-f),\qquad K(f-\alpha)=-(k-2)(f-\alpha).
\]

For completeness, the eigenspaces can be identified without assuming a spectral classification theorem. Let \(U_j\) be the span of the functions \(1_{T\subseteq A}\) with \(|T|=j\); these spaces are nested, and \(U_k\) is the whole function space. On \(U_j/U_{j-1}\), \(K\) is multiplication by \((-1)^j(k+1-j)\): indeed \(K1_{T\subseteq A}=(k+1-j)1_{T\cap A=\varnothing}\), and inclusion-exclusion gives the leading coefficient. Since \(K\) is symmetric, it acts by the same scalar on \(U_j\cap U_{j-1}^{\perp}\). The eigenvalues are distinct, so \(f-\alpha\) belongs to \(U_3\cap U_2^{\perp}\).

It follows that in sign coordinates \(w_i=2\,1_{i\in A}-1\),
\[
f(A)=\alpha+\sum_{i<j<\ell}t_{ij\ell}w_iw_jw_\ell,\qquad
\sum_{\ell\notin\{i,j\}}t_{ij\ell}=0
\tag{1}
\]
with coefficients indexed by unordered triples. To see the harmonic representation directly, split any degree-three coefficient vector in the indicator basis orthogonally into the kernel of the pair-versus-triple incidence matrix and its orthogonal complement. The latter is a vector of pair coefficients lifted to triples and contributes only degree two on the slice. The former yields a function orthogonal to all pair indicators: for any fixed pair, sums of the kernel coefficients grouped by their intersection size with the pair vanish, by the pair, singleton, and total zero sums. Hence the degree-two part of \(f-\alpha\) is zero. Expanding \(x_i=(w_i+1)/2\) eliminates every lower-order coefficient by the same zero sums.

Fix a point \(a\), and consider the middle slice of \(k\)-sets of the remaining \(2k\) points. If \(A^c\) denotes the complement within those \(2k\) points, set
\[
h_a(A)=1-f(A)-f(A^c).
\]
Since these two sets are adjacent in the odd graph and \(Y\) is independent, \(h_a\) is Boolean. It is antipodal, i.e. \(h_a(A)=h_a(A^c)\), and (1) gives
\[
h_a(A)=\mu+\sum_{i<j,\ i,j\ne a} b^{(a)}_{ij}w_iw_j,\qquad
\mu=\frac3{2k-1},\quad b^{(a)}_{ij}=2t_{aij},\quad
\sum_{j\ne a,i}b^{(a)}_{ij}=0.
\tag{2}
\]
The mean is \(\mu\), since the mean of each \(w_iw_j\) on the balanced slice is the same and the coefficients sum to zero. In particular \(h_a\) has a nonempty support.

The Johnson graph \(J(2k,k)\), whose edges swap one present and one absent point, has degree \(k^2\). The harmonic quadratic in (2) is an eigenfunction of its adjacency operator with eigenvalue \(k^2-4k+2\). Directly, the image of \(x_ix_j\) is \((k-1)(x_i+x_j)+(k^2-4k+2)x_ix_j\), and the row-sum conditions remove the lower terms. Thus every point with \(h_a=1\) has exactly \(4k-8\) neighbors with \(h_a=0\), and every point with \(h_a=0\) has exactly six neighbors with \(h_a=1\).

## 2. Local matching obstruction

Fix any base \(A\) in the support of \(h_a\). Rows index the \(k\) points of \(A\); columns index the \(k\) points outside it. Define a binary matrix \(R\) by \(R_{ij}=1\) exactly when swapping row point \(i\) for column point \(j\) leaves the support. Its number of ones is \(4k-8\).

For every perfect matching \(p\) from rows to columns, independently performing the \(k\) matched swaps gives a Boolean cube in the middle slice. The restriction \(g\) of \(h_a\) is a Boolean polynomial of degree at most two, antipodal, and \(g(0)=1\) at the base. In Fourier signs it has only constant and degree-two terms. Its mean \(m\) is a positive multiple of \(1/4\): in the usual zero-one coordinates the multilinear polynomial coefficients are integers by finite differences, and all monomials have degree at most two. If \(E=\sum_i R_{i,p(i)}\), the cube Laplacian at the base gives
\[
E=4(1-m)\le3.
\]
Every matching of ones in \(R\) extends to a perfect matching of the complete row-column graph. Therefore the maximum matching of ones has size at most three. By the bipartite matching-cover theorem (König), the ones are covered by at most three rows and columns. This yields \(4k-8\le 3k\), hence \(k\le8\). This part is entirely analytic.

The three-exit case also forces the entire cube restriction. If \(E=3\), then \(m=1/4\). Every degree-two Fourier coefficient is a multiple of \(1/4\); Parseval gives their squared sum \(3/16\). Exactly three are nonzero and each is \(+1/4\), since the base has all Fourier signs positive and \(g(0)=1\). If the corresponding three unordered variable pairs are edges of a graph, each coordinate's exit indicator equals half its degree. Thus every nonisolated vertex has degree two; the graph is a triangle. The restriction is the indicator that these three swap coordinates are all equal. In particular, after two distinct matched swaps the value is one if and only if neither swap exits.

## 3. Exact classification for \(k=5,6,7,8\)

After padding the cover if necessary, permuting rows and columns and possibly interchanging their roles, the cover is three rows or two rows and one column. Interchanging roles replaces the base by its complement, which also lies in the support; its exit matrix is the transpose. The two cover sizes are \(3k\) and \(3k-2\). Thus the number of missing cells inside the cover is respectively \(8-k\) or \(6-k\). This is a finite list for \(5\le k\le7\).

The attached [exact checker](degree3-edge-equality-check-agent46.py) considers **every labeled choice** of these missing cells, without assuming further symmetry. Here is its full mathematical certificate rule. For unordered pairs of distinct rows \(i,j\) and distinct columns \(u,v\), write \(D_{ij;uv}\in\{0,1\}\) for the value after removing those two rows and adding those two columns; the order of pairing is immaterial. For each permutation \(p\), let \(r_i=R_{i,p(i)}\) and \(E=\sum r_i\). If \(E=3\) the preceding triangle rule fixes
\[
D_{ij;p(i)p(j)}=(1-r_i)(1-r_j).
\tag{3}
\]
For every permutation, antipodality of the degree-two polynomial on its cube implies
\[
\sum_{j\ne i} D_{ij;p(i)p(j)}
=k-1-(k-4)r_i-E.
\tag{4}
\]
Indeed its zero-one polynomial has constant term one, linear coefficient \(-r_i\), and quadratic coefficient \(D_{ij;p(i)p(j)}-1+r_i+r_j\). The antipodal identity gives the sum of quadratic coefficients involving coordinate \(i\) as \(2r_i\), yielding (4).

The checker first applies all instances of (3), rejecting any disagreement. It then repeatedly subtracts all assigned zero-one values in (4). A remaining sum must lie between zero and the number of unassigned variables. At either endpoint all remaining variables are forced, so the procedure assigns them and repeats. It uses no numerical solver or unproved heuristic step; any rejection is a direct necessary-condition contradiction. Its complete output is:

| k | Labeled matrices | Survivors |
|---:|---:|---:|
| 5 | 468 | 0 |
| 6 | 154 | 1 |
| 7 | 21 | 0 |

For \(k=6\), the sole surviving matrix is the full two-row, one-column cover with no missing cell. All \(\binom62^2=225\) double-swap values are fixed by (3) and (4), and the checker compares each with the following explicit quadratic: let \(q,r\) be the two marked row points and \(p\) the marked column point. The function is the indicator that \(q,r\) have equal membership and \(p\) has the opposite membership. Its base and single-swap values are also exactly the prescribed ones. Equality on the whole middle slice follows: any target vertex belongs to a paired cube through the base, and a degree-two polynomial on that cube is determined by its base, single-swap and double-swap values. Consequently for every omitted point \(a\), the restriction \(h_a\) must have the form
\[
h_a=\tfrac14(1+w_qw_r-w_pw_q-w_pw_r).
\tag{5}
\]

For \(k=8\) no finite checker is needed: the \(24\) ones fill three entire rows (or columns), because a mixed cover has only 22 cells. Each paired cube has exactly three exits, hence the triangle rule holds for every pairing. It follows that \(h_a\) is the indicator that three distinguished points \(T_a\) have all equal membership, namely
\[
h_a=\tfrac14(1+\sum_{\{i,j\}\subset T_a}w_iw_j).
\tag{6}
\]

## 4. Incompatibility of the surviving local forms

The harmonic coefficients of a quadratic are unique when its row sums vanish. To justify this, pass to zero-one coordinates and take the inner product of \(\sum b_{ij}x_ix_j\) with \(x_ux_v\). By the zero row sums, the contributions grouped by intersection size two, one and zero are \(b_{uv},-2b_{uv},b_{uv}\), respectively. The multiplier is the probability that a fixed pair is contained and another disjoint fixed pair is excluded, which is positive. Thus a zero polynomial has all coefficients zero. Constants are determined by the mean.

For a raw symmetric quadratic coefficient array \(c_{ij}\) on \(m=2k\) points, write \(s_i=\sum_{j\ne i}c_{ij}\), \(S=\sum_i s_i\), and set
\[
u_i=\frac{s_i-S/[2(m-1)]}{m-2}.
\]
Then \(c_{ij}-u_i-u_j\) has zero row sums and differs from the original polynomial by a constant on the balanced slice (\(\sum_i w_i=0\)). Therefore it must equal the harmonic array in (2).

For \(k=6\), apply this formula to (5) with \(m=12\). The raw row sums are \(-1/2\) at the pivot \(p\) and zero elsewhere. The unique largest harmonic coefficient, \(27/110\), occurs exactly at the unordered pair \(\{q,r\}\). The other values are \(-9/44\) (pivot to a marked row), \(1/22\) (pivot to an unmarked point), and \(-1/220\) (all other pairs). Since \(b^{(a)}_{ij}=2t_{aij}\) is symmetric in all three indices, if \(Q_a=\{q,r\}=\{b,c\}\), then \(Q_b=\{a,c\}\) and \(Q_c=\{a,b\}\). Hence the thirteen points partition into triples, impossible.

For \(k=8\), apply the same formula to (6), now with \(m=16\). The harmonic coefficient takes the three distinct values \(13/70,-1/35,1/140\) according as both, exactly one, or neither of its indices belong to \(T_a\). Symmetry of \(t_{aij}\) implies that in every three-point set the number of other members lying in each vertex's distinguished triple is the same. Put an arc \(a\to i\) when \(i\in T_a\). Every vertex has outdegree three. If \(a\to b\) but not \(b\to a\), the three-point condition for every other point \(c\) forces \(b\to c\) (and \(a\not\to c\)); this violates outdegree three. Hence the relation is symmetric. In a simple undirected graph on three vertices, equality of all three induced degrees implies that it is empty or complete. Any edge then forces every other point adjacent to both endpoints, contradicting degree three on seventeen points.

This excludes \(k=6,8\), completing Theorem 1. The only finite check is the small exact implication enumeration in Section 3, not an enumeration of full odd-graph families.

## 5. The nine-coordinate nonmonotone trace

Use the affine plane \(AG(2,3)\) on nine specified coordinates. In each of the four directions choose an orientation of the three parallel lines. Let \(Y\) be the 36 four-sets each consisting of a line plus a point on its cyclic successor parallel line; the earlier affine theorem proves that every four-set outside \(Y\) has exactly two disjoint members of \(Y\). Define a trace \(F\) as follows:
- all sets of sizes zero, one and two are selected;
- the selected triples are exactly the 72 non-lines;
- the selected four-sets are exactly the 90 sets outside \(Y\);
- on sizes five through nine use self-duality \(F(S)=1-F(S^c)\).

At a selected trace, positive sensitivity is the number of absent coordinates whose addition produces a rejected trace. It is at most three: below size two this is immediate; at size two at most one addition completes its unique affine line. For a selected non-line triple, each rejected four-superset consists of a line through one of its three pairs and its remaining point; hence at most three. For a selected four-set, exactly two of its five one-point extensions are selected by the disjoint-\(Y\)-neighbor property, leaving exactly three rejected. Every selected five-set is the complement of a member of \(Y\), hence has a selected six-superset (the complement of that member's affine line); at most three of four additions are rejected. Larger sets have at most three absent coordinates. Self-duality makes the corresponding positive sensitivity at rejected traces equal to that at their complements.

On an odd slice of \(k\)-sets, select a set when its nine-coordinate trace is selected. Each disjoint neighbor is obtained by deleting one point from the full complement. If that deleted point is outside the trace coordinates, the complementary trace is rejected; if inside, the neighbor is selected exactly when adding that point to the original trace produces a rejected trace. Thus the induced maximum degree is at most three.

The rank counts of \(F\) are \((1,9,36,72,90,36,12,0,0,0)\), whereas the Fano trace padded with two dummy coordinates has counts \((1,9,36,77,84,42,7,0,0,0)\). For \(s=k-4\), the count difference on the slice is
\[
6\binom{2s}{s}-11\binom{2s}{s-1}+5\binom{2s}{s-2}
=\binom{2s}{s}\frac{12-9s}{(s+1)(s+2)}.
\]
Zero binomial conventions cover \(s=0,1\). This proves Theorem 2, including \(288>287\) at \(k=5\). Adjoining the upper half gives \(V_4(11)\ge1312\); the upper bound from Theorem 1 is 1331. The trace is genuinely nonmonotone because some rejected affine lines have selected four-supersets. Its signed influence is \(243/128<63/32\), so the construction is not an asymptotic counterexample to the Fano conjecture.

## 6. Sharp unrestricted trace bound through eight coordinates

Pad any self-dual trace on at most eight coordinates to eight using dummy coordinates. Let \(c_j\) be its number of selected \(j\)-sets. Self-duality gives \(c_j+c_{8-j}=\binom8j\), so \(c_4=35\). Positive sensitivity at most three gives
\[
(8-j-3)c_j\le(j+1)c_{j+1}
\]
by counting selected-to-selected upward edges. In particular \(c_5\ge7\), hence \(c_3\le49\). The lower layers have \(c_0\le1,c_1\le8,c_2\le28\). All four bounds are simultaneously attained by the Fano trace plus one dummy coordinate. The signed influence is \(\frac{2}{2^8}\sum_j(8-2j)c_j\), so these bounds prove the sharp value \(63/32\). They also give the slice comparison: for \(k\ge4\), pair the counts at \(j\) and \(8-j\). Their weights satisfy \(\binom{2k-7}{k-j}\ge\binom{2k-7}{k-(8-j)}\) for \(0\le j<4\), by binomial symmetry and unimodality. Thus the Fano rank vector maximizes the weighted sum. For \(k=3\) the exact uniform edge bound already gives the same conclusion.

For equality of signed influence, all low-layer bounds are equalities. There are exactly seven selected five-sets. Each selected four-set has at least one selected five-superset, and the total incidence is at most \(7\cdot5=35\). Hence every four-subset of every selected five-set is selected and these 35 four-subsets occur exactly once. Their complementary triples therefore meet pairwise in at most one point. They cannot be disjoint: two disjoint triples allow complementary four-sets respectively avoiding the first and the second, giving two selected complementary sets. Thus the seven triples intersect pairwise in exactly one point. Every point belongs to at most three triples by the pair condition; each triple meets the other six, so its three points have degree exactly three. Consequently precisely seven points are used, and the seven triples form a Steiner triple system on seven points, the Fano plane. The selected low layers and all complementary layers are now fixed; the selected four-layer consists of exactly the four-sets contained in the complements of these lines, equivalently the line-free four-sets. This proves Theorem 3 and equality classification without assuming monotonicity.

## Status and next steps

The exact finite edge-bound equality problem is now resolved, with an explicit analytic obstruction and 643 small labeled cases checked by integer-only propagation. The unrestricted eventual degree-three optimum is still open; the known eventual Fano theorem assumes sparse complement edges. In particular the interval \(288\le D_3(5)\le307\) remains. The nonuniform lower layer for general \(k\ge5\) also remains unresolved. No external priority or independent review is claimed; the classical plane designs and slice spectral facts are not claimed as new. The new statements are their exact extremal consequences, local matching obstruction, and nine-coordinate lift.
