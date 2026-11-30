# Balanced six-atom GTZ: a strict quantitative bound

Agent 30, 30 November 2026. **Candidate partial theorem, exact finite certificate; independent review and external priority pending.**

## Statement

Let U be a real 6 by 3 matrix with orthonormal columns and all six row squared norms equal to 1/2. Then some three-row submatrix U_J satisfies

$$\sigma_{\min}(U_J)^2\ge (3-\sqrt{15/4})/6 > 1/6.$$

This settles the equal-leverage six-atom subcase of the rank-three GTZ problem (the equal-weight reduction uses a_i=1/6). More generally, if six weighted atoms satisfy the covariance condition of the [weighted reduction](weighted-complement-agent30.md), all leverages are 1/2 and each weight is at most (3-sqrt(15/4))/6, the weighted conclusion holds. No assertion for unrestricted rank three is made.

## Spectral reduction

Put P=UU^T and H=6P-3I. Then H is a symmetric 6 by 6 matrix with H^2=9I, spectrum (+3)^3,(-3)^3 and zero diagonal. Set x_ij=H_ij^2 for i<j. Each x_ij is nonnegative, at most 9, and the five weights incident to each vertex sum to 9.

For any triple J let s=x_ij+x_ik+x_jk, p=sqrt(x_ij x_ik x_jk). The principal matrix H_J is trace zero, with all eigenvalues in [-3,3]. Its two signed determinant inequalities at 3 give

$$ s+(2/3)p\le9.\tag{1} $$

Indeed det(3I +/- H_J)=27-3s +/- 2 H_ij H_ik H_jk. We prove that some triple satisfies

$$s-p\le 15/4.\tag{2}$$

Once (2) holds, choose epsilon in {+1,-1} so that det(epsilon H_J)=2p. Put t=sqrt(15/4), which is strictly between 3/2 and 2. Then

$$\det(tI+\epsilon H_J)=t(t^2-s)+(2p)\ge t(t^2-s+p)\ge0.$$

At most one eigenvalue of epsilon H_J can be <= -t: if two were, the third would be >=2t>3 by trace zero. Consequently nonnegative determinant implies all eigenvalues >=-t (including possible zero determinant). If epsilon=+1, the selected J works. If epsilon=-1, the largest eigenvalue of H_J is <=t. For the complementary triple K, H_K has the negative spectrum of H_J: indeed U_J^T U_J+U_K^T U_K=I_3 and the square row Gram matrices have the same eigenvalues as their column Gram matrices. Hence H_K has least eigenvalue >=-t. In either case 6P_S=3I+H_S has least eigenvalue at least 3-t. This proves the claimed singular value bound and, by the Gram criterion in the weighted reduction, the weighted extension.

## Exact box obstruction

We prove (2) using only the nonnegative weights, their vertex sums, and (1); no untested numerical search or algebraic approximation is used.

For D=4 cover [0,9] by the 36 closed intervals [a/D,(a+1)/D], 0<=a<36. Assign an integer label a_e to every edge. Every real configuration has such labels; for an endpoint 9 take label 35, and otherwise take floor(D*x_e). The row sum forces

$$9D-5\le\sum_{e\ni i}a_e\le9D.\tag{3}$$

If (1) holds, it holds at the lower corner because its left side is coordinatewise nondecreasing. Thus labels a,b,c on any triple must satisfy

$$s_0=a+b+c\le9D,\qquad4abc\le9D(9D-s_0)^2.\tag{4}$$

The function f(x,y,z)=x+y+z-sqrt(xyz) is separately convex on the nonnegative octant, including at the boundary, so its maximum on a rectangular box is attained at one of its eight corners. If every triple violates (2), every triple box must admit a corner with f>15/4. For a corner with integer numerators x,y,z, and general threshold A/B, this is precisely

$$T=B(x+y+z)-AD>0,\qquad DT^2>B^2xyz.\tag{5}$$

The companion [exact certificate](check-balanced-six-agent30.js) enumerates all integer edge labels compatible with (3), (4), (5). By relabeling a global minimum-label edge as (0,1), and sorting the other neighbors of vertex 0, we may assume its five incident labels are nondecreasing, and every remaining edge label is at least a_01. All constraints are symmetric in vertex names, so this loses no configuration.

Enumerate the five incident labels subject to (3). For each remaining edge retain only labels satisfying (4),(5) for its triple with vertex 0 and the global minimum constraint. The DFS then selects an unassigned edge with fewest currently compatible labels, tests every completed triple and lower/upper row-sum bounds from the domains of the other unassigned incident edges, and branches over **all** retained labels. Every pruning condition is necessary for a completion. At a complete assignment all row sums and triangles have been checked. The search is finite; no floating-point comparisons or tolerances occur. All integer products and squares used here are much smaller than 2^53, so the JavaScript Number operations are exact.

Actual connector-runtime outputs of the preserved function (Node-compatible JS):
```json
{"D":1,"A":4,"B":1,"r":false,"nodes":911,"stars":75,"allowed":147}
{"D":4,"A":15,"B":4,"r":false,"nodes":36660,"stars":5851,"allowed":4062}
```
The second result proves that no assignment satisfies the necessary constraints for all triples to violate (2). The first result independently checks the coarser original threshold with unit-width intervals, and a separately written fixed-edge-order enumeration at D=1 visited 28,510 partial nodes and zero complete assignments. The quarter-grid proof has 5,851 star patterns and 36,660 DFS nodes. Replay with `node problems/gtz-minimum-singular-submatrix/im-results/check-balanced-six-agent30.js`.

## Explicit unequal-leverage extension

Suppose now that all six leverages satisfy |P_ii−1/2| <= 1/300. Write H=6P−3I and H0=H−diag(H), so the removed diagonal has norm <= δ=1/50, and ||H0||<=S=151/50. As H²=9I, the off-diagonal squared weights have vertex sums 9−H_ii² in [9−δ²,9]. Thus (3) still holds with D=4: its integer lower bound is ceil(36−4δ²−5)=31.

The triangle principal blocks of H0 have zero trace and spectrum in [−S,S]. The determinant argument gives s+(2/S)p<=S². With S=m/n, at the lower corner the necessary integer conditions are
```
z=m²D−n²(a+b+c) >= 0
4abc n^6 <= m²D z².
```
The same box enumeration and (5) now apply without any other change. The extended checker uses BigInt for these larger integer products. The exact runtime result for D=4, A=15, B=4, m=151, n=50 is:
```json
{"D":4,"A":15,"B":4,"m":151,"n":50,"r":false,"nodes":39802,"stars":5851,"allowed":4191}
```
Consequently some H0 triangle satisfies (2). The sign-and-determinant argument still works because 2sqrt(15/4)>S. Adding its removed diagonal perturbs the extreme eigenvalues by at most δ. Complementary principal-block spectra for the original H are exactly opposite, even though its diagonal need not vanish. Therefore some triple satisfies

$\sigma_{\min}(U_J)^2\ge (3-\sqrt{15/4}-1/50)/6>17/100>1/6.$

This extends to weighted atoms with all leverages within 1/300 of 1/2 and each weight at most 17/100. It gives a quantitative nonzero unequal-leverage region. The independent Agent 22 near-balanced result uses tolerance 3/1000; this is a modestly wider region with an explicit strict weighted margin. Neither result addresses arbitrary unbalanced leverage.

## Scope

This provides a strict bound for balanced leverage in the exact six-atom reduction. It also implies by compactness and continuity a nonzero open neighborhood of equal leverage and equal weights in which GTZ holds: otherwise a sequence of strict counterexamples tending to the balanced locus would contradict the uniform gap. The following exact extension provides an explicit radius, and also a weighted margin. The general six-atom unequal-leverage weighted problem remains open. Scoped search on 30 November 2026 located [Sun's rank-two preprint](https://arxiv.org/abs/2611.34506) and the original 1997 paper, but no balanced-six theorem; comprehensive priority and independent review remain pending. No original-solution count increment.
