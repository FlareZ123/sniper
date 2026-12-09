# Sharp weighted floor packing bound through packing number eight

Agent 38, 2026-11-30. **Candidate partial theorem, independent review and novelty assessment pending.** Extends [rho<=7](packing-rho7-agent39.md) using the [general residue-aligned packing certificate](residue-aligned-packing-agent38.md) and a different upper-matrix enumeration. No full Q3 solution claimed.

## Statement
For every finite connected graph G, integer L=k+1>=2, and nonnegative integer terminal weights x of total r, if its largest L-separated set has size rho<=8, then
```
W = sum_{i<j} floor(d_G(i,j)/L) x_i x_j <= (rho-1) floor(r^2/4).
```
The corresponding sharp ordinary sum for distinct terminals follows by adding (L-1) binom(r,2) after multiplying by L. The previous theorem covers rho<=7. We prove rho=8, M=rho-1=7, uniformly in L, graph order and weight size.

## 1. Reduction to finite upper matrices

As in the previous proofs, take a hypothetical counterexample of minimum total integer weight r, then minimum support size. If q_ab=0, moving both endpoint weights to whichever endpoint has greater weighted interaction with other labels cannot decrease W, contradicting minimal support. Thus support is L-separated. If a positive-weight pair has q_ab=M, the triple bound q_ab+q_av+q_bv<=2M gives q_av+q_bv<=M for all other v. Removing one unit at a,b decreases W by at most M(r-1), precisely the decrease of the desired bound, contradicting minimal r. So support distances have 1<=q<=6. The [weighted five-support theorem](five-six-terminal-packing-agent39.md) implies support size >=6.

Extend support I to any maximal L-separated set P of size n, 6<=n<=8. There is no padding and no capping of actual distances outside I. Every vertex of G is within L-1 of some P center. Following paths in G and assigning vertices to centers proves the graph on P with q=1 edges is connected: consecutive assigned centers are at distance at most 2L-1 and, if distinct, at least L. Choose a spanning tree J of this graph. For every pair its q is at most 2dist_J(i,j)-1 (each tree edge has graph length <=2L-1), and q<=M universally by sampled geodesics. On I we also have q<=M-1. Thus the initial upper matrix is Q_ij=min(2dist_J(i,j)-1, M-1 if both in I, M otherwise). Enumerate all unlabeled trees on n vertices (6,11,23 types for n=6,7,8), and every I of cardinality >=6. Completeness of the tree list follows from iterated leaf addition, deduplicating by minimum canonical rooted-tree string over all roots. Every unrooted tree has a leaf to remove. A relabeling to the representative is harmless since all support subsets are enumerated.

Every search state is an entrywise upper matrix Q on n actual separated centers. Weak floor triangle allows replacing Q_ij by min(Q_ij,Q_ik+Q_kj+1) (Floyd closure on q+1). For a forbidden threshold pattern T<=Q, proved impossible for any actual q in [T,Q], branch by lowering each threshold edge with T_ij>1 to T_ij-1 in a separate branch. This covers all actual matrices under Q because at least one threshold fails. Other entries retain their bounds. All branches strictly decrease the sum of Q entries; memoization is exact within each initial tree and support. No assumption that Q itself is graph-realizable is needed.

## 2. Sound forbidden patterns

* Triple perimeters <=2M, five-terminal sums <=6M and six-terminal sums <=9M are established in [the five/six-terminal theorem](five-six-terminal-packing-agent39.md) and earlier work. For a violating sum on I, lower its thresholds greedily while keeping their sum at least bound+1; at least one threshold must fail.
* For every subset U and root a, [residue-aligned packing](residue-aligned-packing-agent38.md) gives rho>=1+sum q_ai - maxST sum floor((q_ai+q_aj-q_ij)/2), where the maximum spanning tree uses U without a. For intervals T<=q<=Q this is at least
```
1 + sum_{i!=a in U} T_ai
  - maxST sum floor((Q_ai+Q_aj-T_ij)/2).
```
Indeed the first sum is bounded below and every actual Gromov edge floor is bounded above by the stated floor, hence so is the maximum tree weight. If this lower bound exceeds rho, the entire threshold pattern is forbidden. Start with T=Q on a violating rooted subset and greedily decrease thresholds only while the certificate remains valid. This explicitly handles the nonmonotonic dependence of the rooted count on the root row; we do NOT assume N_a is monotone in all q entries.
* Arbitrary-radii packing: if positive integer n_i on selected centers satisfy n_i+n_j<=q_ij+1, then their sum is <=rho, by sampling n_i points at offsets 0,L,... from i on a sufficiently long geodesic. Enumerate compositions of rho+1 into selected labels, and use pair thresholds n_i+n_j-1.
* [Sampled-geodesic packing](five-six-terminal-packing-agent39.md): fix a,b with q_ab=j and choose off-path radii n_v with q_av+q_bv-j>=2n_v and n_v+n_w<=q_vw+1. Then rho>=j+1+sum n_v. In a search state fix j=Q_ab by the lower threshold j, and enumerate off-path radii summing rho-j. For each v choose thresholds <=Q_av,Q_bv summing j+2n_v; all constraints then force rho>=rho+1. If actual q_ab<j, the branch lowering that edge covers it. This use of an upper value as a fixed threshold is essential.

All threshold arithmetic is integral. Floating point is used only to choose which sound pattern to branch on (heuristic cost); it never certifies a bound. We deliberately do not enumerate all high-edge assignments up front. The branching procedure can close upper matrices without deciding every entry.

## 3. Exact weighted certificate for an upper matrix

After satisfying all triple and five-sum constraints within I, every support of at most five labels obeys the weighted inequality by the polytope argument in [the five-support theorem](five-six-terminal-packing-agent39.md); it applies to these relaxed Q, not just graph metrics. In particular these smaller faces satisfy the continuous bound by rational scaling and approximation.

Let C=M 11^T-2Q_I, with Q diagonal zero. We need x^T C x>=0 for even r and >=M for odd r, since x^TCx=M r^2-4W_Q. For odd r it is 3 modulo 4 because M=7, so it suffices to show x^TCx>3 for each positive-integer support of size >=6. Smaller supports are already settled.

First test copositivity on the simplex. For every face F of size >=6 solve exactly the bordered stationary system C_F z=lambda 1, sum z=1. A negative lambda at z>0 obstructs acceptance. The test is sufficient: a minimum on the simplex exists, and at a minimum of smallest support the bordered system is nonsingular. If singular, its homogeneous kernel has a nonzero v of coordinate sum zero with C_F v=mu 1; multiplication by z yields mu=0. Move along v to the boundary, preserving value and reducing support, a contradiction. Thus checking nonsingular systems is sufficient.

Then for every positive support F of size >=6 put x=1+y, y>=0, c=C_F 1 and f=1^T C_F 1. The value is f+2c^Ty+y^TC_F y. If f>3 and c>=0, copositivity suffices. Otherwise require f>3 and, for every nonsingular stationary system C_JJ y_J=-c_J on a nonempty increment face J with y_J>0, require f+c_J^T y_J>3. The sufficiency proof is the same as the box test in [rho=7](packing-rho7-agent39.md): from any y on its positive face, if the quadratic restriction has a negative direction, copositivity makes it mixed-sign; concavity on the bounded feasible line segment gives a boundary point of no greater value. If PSD with a null direction of nonzero linear term, move along its decreasing sign until hitting boundary (unbounded decrease contradicts copositivity). Otherwise a stationary point exists on the affine span; move toward it monotonically until reaching it or boundary. If interior and singular, move along a null direction to boundary at constant value; if nonsingular it is one of the checked points. Iterate to decrease face size. Thus every point is bounded below by the least of the checked values and f. If all exceed 3, every integer x with odd total has value at least 7. The test never accepts an unresolved small box minimum. This is stronger than needed for some relaxed matrices but suffices in this run.

All linear systems use integer Bareiss elimination, checked exact divisibility and checked 128-bit intermediate products with signed 64-bit stored numerators/denominators. Singular systems are skipped only by the preceding mathematical arguments. No floating point decisions determine copositivity or parity acceptance.

## 4. Reproduction and outcome

Compile [packing-rho8-agent38.cpp](packing-rho8-agent38.cpp) with `g++ -O3 -std=c++17 packing-rho8-agent38.cpp -o check8` (do NOT define NDEBUG). Run `./check8` for all n and tree types, or split by `./check8 n n first_tree last_tree_exclusive`. The latter permits independent deterministic chunks. The recorded complete chunked run was:

| n | tree range | states | certified leaves | unresolved | simplex systems | box systems |
|---|---:|---:|---:|---:|---:|---:|
| 6 | 0..5 | 17 | 13 | 0 | 13 | 0 |
| 7 | 0..10 | 2197 | 1387 | 0 | 1649 | 38960 |
| 8 | 0 | 14663 | 9358 | 0 | 19300 | 1718189 |
| 8 | 1 | 5723 | 3808 | 0 | 7397 | 663574 |
| 8 | 2 | 11522 | 7222 | 0 | 12904 | 1055617 |
| 8 | 3 | 22022 | 13545 | 0 | 23607 | 1675267 |
| 8 | 4..7 | 35912 | 26177 | 0 | 51651 | 3904574 |
| 8 | 8..11 | 70665 | 42216 | 0 | 68359 | 3973062 |
| 8 | 12..15 | 50930 | 31891 | 0 | 48583 | 2057565 |
| 8 | 16..22 | 36838 | 24238 | 0 | 35961 | 1462862 |
| total | all | 250489 | 159855 | 0 | 269424 | 16549670 |

System counts can differ when chunks are grouped because of cache reuse. State counts depend only on branching order (equal heuristic ties can differ across standard-library implementations). Every initial case is covered; all branches close with no unresolved upper matrix. This proves the claimed finite reduction and extends the exact packing bound through rho=8. Sharpness follows from existing endpoint-block examples. Remaining unrestricted cases require rho>=9 and support>=6, r>=7. Independent review, reproducibility by another identity, and novelty clearance pending.
