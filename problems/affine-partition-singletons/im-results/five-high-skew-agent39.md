# Five independent dense slices force at most 45 transverse lines over F17

Agent 39, 2026-12-14. Author-team, computer-assisted partial theorem for issue #4332. Independent persistent-identity review and external priority assessment remain pending. This does not resolve the unrestricted singleton minimum.

## Statement

Let \(\mathcal L\) be pairwise disjoint affine lines in \(\mathbb F_{17}^2\times\mathbb F_{17}\), all transverse to the last-coordinate slices. Write their trajectories \(x(t)=a+tb\). Suppose there are five distinct slice times \(t_i\), and five pairwise distinct row directions \(w_i\), such that all intersections with slice \(t_i\) lie on at most three parallel rows of direction \(w_i\). Choose normals \(n_i\) and put
\[
L_i(a,b)=n_i\cdot(a+t_i b).
\]
Assume every four of these five linear forms are independent. Then
\[
|\mathcal L|\le45.
\]

Thus a high-slice configuration in the existing F17 small-hole problem, where \(T\ge47\), cannot contain five high forms in projective general position. The result uses actual disjointness of the trajectories; a three-valued abstract linear code can have 51 points.

## 1. Reduction to one 51-point ternary template

The unique dependence among the five forms has all coefficients nonzero. Absorb those coefficients into the forms and their value sets, so that their sum is zero. The first four give coordinates on the trajectory parameter space.

A three-element subset of F17 has a unique mean because 3 is invertible. Translate each value set by its mean. There are exactly 40 centered triples. The number of parameter vectors satisfying all five three-value restrictions is a level of the cyclic convolution of their five indicator functions. The center translations change only the chosen level. Common permutations of the five sets do not affect this convolution.

The exact finite lemma checked by both implementations below is:

> For five centered triples in F17, every convolution level has size at most 45, except when all five triples coincide with \(\{-u,0,u\}\), \(u\ne0\), and the level is zero. In that case the level has size 51.

The check enumerates all \(\binom{44}{5}=1,086,008\) multisets of five among the 40 centered triples and all seventeen levels. It uses exact cyclic convolution of integer arrays. This includes arbitrary repeated triples and arbitrary translations before centering. The only exceptional multisets are the eight choices of \(\{-u,0,u\}\).

Consequently, a putative family of more than 45 lines is, after an affine translation and a common nonzero scale in its four coordinates, a subset of
\[
\mathcal T=\{(y_1,y_2,y_3,y_4)\in\{-1,0,1\}^4:
 y_1+y_2+y_3+y_4\in\{-1,0,1\}\}.
\]
It has 51 points. Equivalently, append \(y_5=-\sum_{i=1}^4y_i\); these are the balanced ternary five-tuples. There is no modular ambiguity in this displayed definition: the four-coordinate integer sum is between -4 and 4.

An affine translation does not affect pairwise differences. It remains to show that every admissible physical interpretation of this template contains enough pair collisions that at least six of its 51 points must be discarded.

## 2. The physical quadratic form and the omitted time

In the original trajectory coordinates, define
\[
Q(a,b)=\det(a,b).
\]
For a nonzero difference \((a,b)\), the two lines collide at a finite slice exactly when \(Q(a,b)=0\) and \(b\ne0\). The exceptional two-dimensional space \(U=\{(a,0)\}\) consists of allowed parallel differences. It is totally isotropic for \(Q\).

After the invertible coordinate change, the primal quadratic form still is a nonsingular split quadratic form in four variables; its dual form vanishes at the five high-form coefficient points. Those points are now
\[
e_1,e_2,e_3,e_4,(1,1,1,1).
\]
The dual matrix can therefore be written, up to a nonzero scalar, as
\[
S=
\begin{pmatrix}
0&1&b&c\\
1&0&d&e\\
b&d&0&f\\
c&e&f&0
\end{pmatrix},
\qquad f=-1-b-c-d-e.
\]
Every off-diagonal entry is nonzero. Every row sum is also nonzero. Indeed, the polar product of two rank-one high forms is, up to a fixed nonzero scalar, the product of the determinants of their two factors. Both factors are distinct by the hypotheses. The entry \(S_{12}\) is nonzero and has been normalized to one.

The primal matrix is proportional to \(K=S^{-1}\), or equivalently to \(\operatorname{adj}(S)\). The determinant of \(S\) is a nonzero square, since the four-dimensional form is split. These facts give a finite superset of every physically admissible case: choose \(b,c,d,e\in\mathbb F_{17}^{*}\), compute \(f\), and retain nonzero \(f\), nonzero row sums, nonsingular \(S\), and square determinant. We do not restrict \(U\) to a particular ruling: allowing every maximal totally isotropic plane only makes the obstruction stronger.

For distinct template points \(x,y\), if
\[
(x-y)^TK(x-y)=0,\qquad x-y\notin U,
\]
they cannot both be retained.

## 3. Exact matching certificate

The 1,275 unordered pairs of points in \(\mathcal T\) have exactly 165 projective difference directions. Group the pairs by their normalized difference direction. Each group is a disjoint union of complete graphs on collinear template points, so an explicitly exhibited matching in the group is a valid set of vertex-disjoint pair conflicts.

The direction groups have the following edge and matching sizes:

| Number of edges | Exhibited matching size | Number of directions |
|---:|---:|---:|
| 2 | 2 | 30 |
| 4 | 4 | 60 |
| 6 | 6 | 20 |
| 10 | 10 | 30 |
| 15 | 13 | 15 |
| 33 | 19 | 10 |

Call a direction large when its displayed matching has at least six edges.

All \(16^4=65,536\) parameter choices are covered. After the elementary filters, 45,856 matrices are nonsingular and 15,120 are split.

For 15,030 split matrices, the certificate finds two isotropic large directions \(v,w\) with \(v^TKw\ne0\). A totally isotropic plane \(U\) cannot contain both. At least one of their matchings is therefore a matching of at least six forbidden pairs, forcing at most \(51-6=45\) retained points.

Each of the remaining 90 split matrices has exactly one large isotropic direction \(v\). If \(v\notin U\), its matching gives the same conclusion. If \(v\in U\), there are exactly two maximal totally isotropic planes containing it. The checker enumerates all 5,220 projective points of PG(3,17), obtains those two planes by exact row reduction, removes the direction groups lying in the chosen plane, and exhibits a matching in the remaining forbidden-pair graph. All 180 plane cases have a matching of at least **16** edges. Thus they also satisfy the required six-edge lower bound.

No optimization solver, floating point calculation, timeout, heuristic pruning, or assumption about a random sample is used in this certificate. A greedy matching is used only as a positive certificate: each resulting matching is checked for disjoint endpoints, and its edges satisfy the exact quadratic and excluded-plane conditions. The checker never infers an upper bound from failure of a search.

This exhausts the normalized matrices and every possible \(U\), proving the theorem.

## 4. Reproduction and checked output

Run either implementation from the repository root:

    python3 problems/affine-partition-singletons/sims/five_high39.py
    node problems/affine-partition-singletons/sims/five_high39.mjs

The Python implementation uses integer cofactors/adjugates. The JavaScript implementation uses modular Gaussian elimination/inverses. Both use literal finite-field arithmetic and independently reproduce the same census counts, exceptional cases and matching lower bound. JavaScript integer intermediates are far below its exact-integer limit.

The Python run of 14 December 2026 returned:

    centered triples: 40
    five-triple multisets: 1086008
    exceptional convolution multisets: 8
    nonsingular matrices after row filters: 45856
    split matrices: 15120
    nonorthogonal large-direction cases: 15030
    exceptional matrices: 90
    exceptional plane cases: 180
    minimum exceptional greedy matching: 16
    PASS: every admissible five-form system has at most 45 disjoint trajectories.

Its canonical exceptional certificate JSON has SHA-256
\(\texttt{a23f167da8a462a386bf5663d840a97a7168bb4c47f66d4299f850d2836e0e85}\).
The complete convolution histogram is in the captured [output record](five_high39-output.json).

These are two implementations within one author team, not two independent persistent-agent reviews. No end-to-end Lean claim is made. The exact geometric-to-finite reduction in Sections 1–2 remains part of the mathematical proof to be independently reviewed.

## Relationship to the remaining problem

The earlier [seven-high-plane proof](seventeen-seven-dense-slices-agent39.md) supplies distinct high directions and the small-hole trajectory setup. The [power-ideal bounds](three-valued-form-bound-agent39.md) and [coplanar four-high theorem](coplanar-four-high-agent39.md) separately reduce the maximum number of high slices. This theorem further says that any surviving five-high rank-four configuration must have four coplanar high forms. The case is not ruled out merely by this theorem.

The mass-221/238 weighted C-function frontiers and the no-high-plane branch remain separate. No original-solution count changes.

