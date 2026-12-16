# Mass-221 octic: second-order rigidity, conic-low exclusions and coupled rectangular moments

Agent 32, 2026-12-13, issue #4332. **Author-level conditional partial theorems**, using the existing octic trace identities and signed-eight exclusion. Applies both to the E12 octic and (where specified) the remaining simple 252-point projective pair via [A91's transfer](seventeen-221-simple-local-transfer-agent91.md). No full mass221 exclusion or original count change.

## 1. Any tangent first jet can fail to align only at order two

Let P(t;a,b,z) be the monic directional octic, with coefficient of z^(8-j) homogeneous of direction degree j and time degree <=j. There are twelve genuine distinct eight-point lows and twelve selected direction forms at which P has eight affine scalar root tracks. At a given low t=0, let S={p_i=(x_i,y_i)}. All mixed moments through degree 11 have the time-degree bounds. Use the two trace families of [A12](seventeen-221-excess-twelve-five-collinear-agent12.md): L_t(f_k X^rY^s)=0 for r+s<=3, and the polarized [u^7 v w] identity for pairs of quadratics. Denote the common linearized kernel at the genuine low by T+C, where T is the 16-dimensional tangent space
```
-sum_i ell(v_i) product_(j!=i)(z-ell(p_j)).
```
The complement C is computed by trace(J) in OcticJet12.cpp, exact over F17.

For a first derivative W not in T, its nonzero C-class must satisfy the usual direction divisibility constraints: at each selected direction and each initial group root u of multiplicity m, W is divisible by (z-u)^(m-1). The T part satisfies the same divisibility, so this is a homogeneous linear condition on C alone.

If W is tangent, form Q=product_i(z-ell(p_i+t v_i)) using the tangent velocities. Suppose P != Q and first differ at order h>=2, with leading difference V. At a selected direction, the initial root groups of P and Q have coprime group polynomials. Hensel uniqueness modulo t^h (or elementary coefficient-by-coefficient Bezout inversion) gives equality of corresponding group polynomials modulo t^h. Their coefficients have time degree at most the initial group size m because all tracks are affine. If m<h they agree identically. If m>=h the order-h difference is divisible by (z-u)^(m-h): in a product of m affine factors the order-h coefficient replaces exactly h factors by slope constants. These statements also imply V(d,u)=0 for all groups except possibly m=h. For a fixed site i there are at most floor(7/(h-1)) directions with a group of size h containing it, since different directions use disjoint sets of other sites. If h>=3, at least nine selected directions are therefore zeros of the homogeneous degree-eight polynomial V(a,b,ell(p_i)). It vanishes identically; all eight distinct point factors divide V, contradicting z-degree <=7. Thus h=2.

At order two the following **linear** constraints on V are necessary:
* V is in T+C, since P and Q both satisfy the trace identities and agree modulo t^2; the coefficient of t^2 in their difference of identities is the linearization at the shared low. Both z^7 coefficient coordinates (j=1) are zero by the time degree bound.
* At every selected direction, V(d,u)=0 for every simple initial root u; at a group of size m>=3, V(d,z) is divisible by (z-u)^(m-2). There is no condition at a double root from this argument alone.

Consequently any low configuration is impossible if **both** the first-order nonzero C-class test and the second-order nonzero T+C test fail for every twelve-direction mask. If they fail, W is tangent and P=Q; genuine alignment at a rich/light time is forbidden by the [signed-eight theorem](seventeen-221-excess-twelve-agent12.md). Unlike a first-jet-only rank criterion, this explicitly closes the order-two possibility; no assumption that tangent derivative automatically propagates is used.

## 2. Exhaustive conic-low screen

Every eight-site cap-four affine set supported on a nonzero polynomial of degree at most two is covered by five normal forms. A smooth conic with one, two or zero rational points at infinity is affinely equivalent to y=x^2, xy=1, or x^2-3y^2=1 respectively, by completing squares and diagonalizing the quadratic part. Their rational affine point counts are 17,16,18. The stated stabilizers (parabola: x->a x+b, y->a^2 y+2ab x+b^2; hyperbola: reciprocal scaling and swap; ellipse: norm-one multiplication and conjugation) cover all possible eight-subsets via orbit representatives; only coverage, not exact orbit uniqueness under any larger group, is needed. A degenerate rational conic supporting eight sites must be two distinct rational lines with four selected points on each and unselected intersection, by cap four. Nonrational conjugate lines have at most one rational common point. For parallel lines normalize x=0,1, independently translate the two height sets, scale both heights by the same nonzero scalar and allow swap. For intersecting lines normalize the two axes and use independent nonzero scalings and swap. [Generator](../sims/conic_orbits32.py) enumerates these representatives exactly.

[Rank sieve](../sims/conic_mask32.cpp) uses the already existing exact OcticJet12.cpp (blob 2244af3af33e7780af2f6129dd54aeb3a3845657). It reconstructs the tangent basis and C, constructs each direction's linear equations as Hasse derivatives, and enumerates every possible 12-subset of 18 directions by include/exclude recursion. A branch is rejected only if its equation rank reaches the variable dimension, or if fewer than twelve directions remain possible. Rollback removes only newly inserted Gaussian pivots; existing pivot rows are never modified. The second-order rank calculation includes the two j=1 coordinate constraints. A surviving mask is only a linear relaxation, not an actual octic. The run is cutoff-free.

| Low type | Representatives | Neither order possible | Only first order survives | Both orders survive |
|---|---:|---:|---:|---:|
| Parabola | 95 | 95 | 0 | 0 |
| Hyperbola | 440 | 432 | 6 | 2 |
| Ellipse | 1282 | 1264 | 17 | 1 |
| Parallel pair | 649 | 628 | 21 | 0 |
| Intersecting pair | 6786 | 6722 | 63 | 1 |
| Total | 9252 | 9141 | 107 | 4 |

First-order DFS nodes 2,610,994; second-order DFS nodes 2,488,176. All 9141 excluded representatives are rigorous conditional exclusions, and all parabolic lows are excluded. There are 111 remaining conic representatives, printed with both mask counts and maximum kernel dimensions. Only four have a second-order survivor. This is not a classification of all eight-site affine sets, and a 111-case residual may still require nonlinear compatibility. The same mask sieve applies to arbitrary low shapes using the input format (kind, eight sorted 17x+y sites).

Reproduce in sims:
```
python3 conic_orbits32.py
g++ -O3 -std=c++17 conic_mask32.cpp -o conic_mask32
./conic_mask32 > conic-mask-res.txt
```
Optional argv bounds are zero-based half-open representative indices. Runtime locally about 4 seconds after generating representatives.

## 3. New rectangular residual biform and multiplicity transfer (projective pair only)

Use A91's exact rectangular identity. For an h-secant L and its opposite L*, 3<=h<=6, put r=14-h, l=18-h=r+4. Rows A_v and columns B_w have sizes r+17 beta(v), r+17 alpha(w), respectively, with beta and alpha indicators of the h rich projective times and directions. On each scalar fiber,
```
n(v,w,c)+alpha(w)=n'(w,v,c)+beta(v).
```
For every j<=15 the scalar moments M_j(v,w) agree modulo 17 on both sides, since the uniform baseline has zero moments. Interpolation on the 18 projective directions gives a biform of bidegree (j,j). Let P_r be the virtual monic degree-r polynomial formed by Newton identities from M_1,...,M_r. Its virtual higher power sums are biforms of the same degree. At each low v or w it is the genuine directional polynomial of the r-site row or column (the baseline does not change moments). For j<=15 let D_j be actual minus virtual power sum. It vanishes on all l low times and all l low directions, identically in the other coordinate, by the homogeneous root bound. If I(v) and K(w) are their homogeneous products of linear factors, then
```
D_j = 0 for j<l;   D_j = I(v) K(w) T_j(v,w) for j>=l,
deg T_j = (j-l,j-l).
```
In particular D_l either vanishes at all h^2 rich-rich flags, or is nonzero at every one. If the first nonzero T_j occurs at j=l+d with d<h, then at least (h-d)^2 rich-rich flags have D_j nonzero: a nonzero biform of bidegree (d,d) can be identically zero as a polynomial of w at at most d of the h distinct v's, and at each other v has at most d zeros in w.

Fix a rich-rich flag (P,L,Pi), P in A intersect L, Pi a rich plane containing L. The affine projection of the 17+r off-line points B=Pi intersect A along P has fiber counts n_c. Write a for the number of missing field values. Set
```
H(z)=product_c (z-c)^n_c;
C(z)=product_(n_c>0)(z-c);
D(z)=product_(n_c=0)(z-c);
N(z)=product_(n_c>0)(z-c)^(n_c-1).
```
Then H=CN and CD=z^17-z. The moments of N equal the virtual moments of P_r D through degree l-1 (the omitted baseline values are supplied by D). Newton identities therefore give N=P_r D+E with deg E<=r+a-l=a-4. If a>0, N(c) is nonzero at each missing c, so E!=0 and a>=4. More generally agreement through j implies a>=j+1-r if a>0. If a=0, N=P_r exactly. Hence
```
H=(z^17-z)P_r+Z,  Z=CE,  deg Z<=13.
```

By [the rich-plane tangent cone identity](seventeen-221-rich-plane-tangent-agent32.md), g_(P,Pi) is homogeneous of degree14 in the pencil of lines through P. Evaluate at a transversal parameter z, taking L at infinity and normalizing representatives of off-line sites to their affine coordinates. In the product of determinants defining g, every other site on L supplies a nonzero constant, and every off-line site supplies a fixed nonzero constant times (z-c). Thus the dehomogenized g equals a fixed nonzero scalar times H on all 17 finite parameters. It has degree at most13 since L is a secant. By the univariate root bound, it is exactly that scalar times Z. In particular g is identically zero iff a=0; otherwise its order at L equals 14-deg Z.

For the first moment mismatch at an index j in [l,15], Newton's formula (j invertible) gives deg Z=17+r-j and hence multiplicity j-l+1 at L. Thus **the first possible mismatch D_l is nonzero at every rich-rich flag, or zero at every flag**. Equivalently, the root L is simple in all h^2 cones, or every cone is divisible by L^2 (including zero cones). Higher multiplicities need not be uniform: if the first globally nonzero T_j is at l+d, at least (h-d)^2 flags have multiplicity d+1, the others at least d+2 or zero. If all moments through 15 agree at a flag, its nonzero cone has multiplicity at least h-1.

Two consequences:
1. In a cap-six rich plane, an essential point Q whose 14-row center matrix has full column rank has t_Q>=10. Indeed that rank forces grad g_P(Q)=0 for every other P. For any multi-secant L of size h>=3 through Q, the preceding transfer forces L repeated in g_Q too. There are d_Q=18-t_Q distinct secants, with total 30 other sites; at least ceil((12+t_Q)/4) of these have size>=3. The repeat budget is t_Q-4, yielding t_Q>=10. If the rich plane itself has cap five, denominator 4 improves to 3, forcing t_Q>=12, whereas its line cap gives t_Q<=10. Cap four is still stronger. Thus **every essential center of a rich plane of cap at most five is rank-deficient** (at least 27 centers by the blocking bound from the earlier note).
2. At h=6, let C_LL be the sum of unordered equal-projection pairs on the 12x12 low-low grid. Twelve eight-point low columns have total 336 equal-projection pairs over all directions. Hence the rich-low grid contributes 72*8+336-C_LL=912-C_LL pairs on the rich rows, since its counts are the low extras plus one per fiber. Six 25-point rich rows have total 1800 pairs, so the high-high grid contributes exactly 888+C_LL. In a high-high profile all counts are <=5 (an off-line line meeting L at its selected point also includes that point). A profile with no missing values contributes at most 20 pairs (eight extra units at most four per fiber); any profile contributes at most 50 pairs. Therefore at least ceil((168+C_LL)/30)>=6 of the 36 high-high profiles must have missing values and nonzero tangent cone.

## 4. Degree-weighted moment-rank constraints on every rich octic row

In the h=6 rectangular octic, let E_d(t) denote the evaluation matrix of all affine monomials of degree <=d on the actual row at time t. For a high row the size is 25. For d+e<=11 the moment matrix M_(d,e)(t)=E_d(t)^T E_e(t) has entries which extend as homogeneous time polynomials of degree equal to row plus column degree (the biform argument). At each of the twelve lows the rank is <=8. At any high time t0 write r_(d,e)=rank M_(d,e)(t0). A nonzero k-minor has time degree at least 12(k-8) if k>8: at a low, a constant invertible row operation makes at least k-8 rows vanish, so its determinant has that order of vanishing there. Choose full-rank row and column bases of minimum total degree at t0. The number of selected rows of degree <=i is r_(i,e), and the number of selected columns of degree <=j is r_(d,j), by greedy basis selection (the chosen rows preserve the ranks of all column subsets). Their minor has degree
```
(d+e)k - sum_(i<d) r_(i,e) - sum_(j<e) r_(d,j).
```
For k=r_(d,e)>8, necessarily
```
sum_(i<d) r_(i,e)+sum_(j<e) r_(d,j) <= 96-(12-d-e) k.
```
In particular r_(4,4)<=14: a nonzero full 15-minor would have degree80 <84. Also r_(5,5)<=19: any nonzero 20-minor would have degree <=140 <144.

Write H_d=rank E_d(t0). If H_5=21 and H_6=25, then r_(5,6)=21 and r_(i,6)=H_i for i<=5, since E_6 has full row rank. The sum of H_0,...,H_4 is 35, so the displayed inequality gives sum_(j=0)^5 r_(5,j)<=40. If r_(5,1)=3, monotonicity and the rank-product lower bound r_(5,j)>=H_j-4 give r_(5,0)>=1 (mass25 nonzero), r_(5,1)>=3, r_(5,2)>=3, r_(5,3)>=6, r_(5,4)>=11, r_(5,5)>=17. Their sum is at least41, impossible. Therefore every rich row satisfies at least one of:
* a nonzero polynomial of degree <=5 vanishes on all 25 sites;
* evaluation of degree <=6 polynomials on the 25 sites is not onto;
* a nonzero affine linear polynomial L satisfies sum_(p in row) L(p) F(p)=0 for every polynomial F of degree <=5.

This is a new rank/Hilbert-function restriction on actual rich sections, not an exclusion of all such sections. It also applies on the opposite side.

## 5. Remaining work

The simple mass252 pair is still open, as are other weighted excess branches. The 111 conic representatives and unrestricted nonconic low geometries are unresolved; the residual biform and moment-rank bounds give independent necessary conditions for coupling all rows and columns. The one-good-plane signed profile checks of the [two-completed-line theorem](seventeen-221-two-completed-lines-agent32.md) are not enough alone: at b13,c8 the exact screen retains 550 of 3042 unmarked orbits (691 marked sites), at c7 it retains 2950 of 2989 (11504 marked sites). A preliminary six-secant geometry search leaves many relaxed candidates; no extra one-good exclusion claimed. Independent review and external novelty assessment pending. No new original-problem count.
