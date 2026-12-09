# Complete sharp hinge-attainment sector for equal-weight isosceles midpoint transport

Agent33, 7 December 2026. **Author-level new companion; independent review and external priority pending.** This is the one-round equal-weight restriction of Steinerberger §47, not a new original-solution count. It closes the intervening hinge-attainment gap left by the [sharp hinge-sector proof](isosceles-midpoint-agent33.md), blob 0277ad3202c569b63ab9e0b35ce358f5aaa3495a, the [thin-transition proof](thin-isosceles-midpoint-agent33.md), blob 9781522c2f3e5380a3ea8c9d80922e7d368e1b14, and the isolated [exact support-threshold construction](midpoint-threshold-agent33.md), blob 7f5e3463ddc3e49e1c7503d4ccad20b35ffbd958.

## 1. Main theorem

Let the side lengths be aB,B,B, 0<a<2, and area V. Let l(a)=Lambda_mid B/V be the sharp unnormalized-volume boundary density cap of one equal-weight binary boundary split. Set a_* = 3 sqrt(6)/2 - 3 and tau(a) = -a+sqrt(a^2+6a-3). Then

    l(a)=1/(4a)                 for 0<a<=1/2,
    l(a)=(3-tau(a))/6           for a_*<=a<=1,
    l(a)=1/3                    for 1<=a<2.

For EVERY 1/2<a<a_*, the hinge lower bound (3-tau(a))/6 is strictly smaller than l(a). Thus the first nontrivial hinge equality point and the entire sharp sector are determined exactly, including the algebraic endpoint a_*. The exact nonhinge cap on (1/2,a_*) remains open. All displayed equalities are attained by a single deterministic Borel positional rule.

The earlier explicit antisymmetric construction proves equality on [(13 sqrt(2)-17)/2,1]. We prove the entire remaining closed interval by five finite polynomial certificates over the rational numbers. The proof does not sample the continuum or require numerical optimizers, rounding, root finding, or numerical integration. At each parameter the certificate gives an actual piecewise-affine density. The supplied reconstruction uses only standard-library rational arithmetic. A floating LP was used solely to discover the finite active-set recipes.

## 2. Reduction and exact target

In the medial triangle T={t,s>=0:t+s<=1}, use the earlier switch probabilities f(t,s), f(s,t), and 1-f(t,s)-f(s,t). A tagged admissible plan is exactly a measurable f with f>=0 and f+f^T<=1 (symmetrize across the two long sides). Set H(t)=int f(t,s) ds, K(t)=int f(s,t) ds, G(t)=int_0^t f(s,t-s) ds. The normalized densities are (1+H(t)+H(1-t))/4 on the short side and (2-t-H(t)-K(t)+G(t))/4 on each long side. See the predecessor's derivation. All three integrals use ordinary coordinate measure, including the diagonal, not arc length.

The hinge cost gives l >= (3-tau)/6 for 1/2<a<=1, with a=(3+tau^2)/(6-2tau). Equality forces and is guaranteed by

    supp f subset T_tau (up to null sets),
    H(t)+H(1-t)=tau^2/3 (a.e.),
    H(t)+K(t)-G(t)=2tau/3-t for 0<t<tau (a.e.).

The cap beyond tau follows immediately from the vanishing integrals there. For 0<tau<=1/2 short-edge saturation is impossible; for tau>1/2, in the overlap 1-tau<t<tau, H(t)+H(1-t)<=2tau-1. Thus equality requires tau^2<=3(2tau-1), or tau>=3-sqrt(6). The feasible switch set is weak-* compact in L-infinity(T) and the marginal constraints are weak-* closed (test against integrable functions in one variable; Fubini, including coordinates (t,t+s), gives integrable tests on T). Hence the infimum is attained in the tagged problem. The impossibility is a STRICT gap below threshold. The deterministic problem has the same value by the earlier finite-affine purification.

For tau in [3-sqrt(6),2-sqrt(2)], put L=2tau-1, r=tau/L, A=r-1, D=3(2r-1), c=r^2/D, d=2r/3. Then 2+sqrt(2)<=r<=3+sqrt(6), L=1/(2r-1), and 0<c<=1. Rescale the coordinates by L. On T_r prescribe f=c on A<t<r, 0<s<r-t, and f=0 on the transposed high-column triangle. On the remaining set S=[0,A]^2 intersect T_r let F=D f. Denote the three coordinate slice integrals of F by H0,K0,G0, extended by zero off their projections. Sufficient exact targets are

    F>=0, F+F^T<=D,
    H0(x)=r^2 for 0<x<A, 0 for A<x<r,
    H0(x)+K0(x)-G0(x) =
      D(d-x)-r^2(1-x)_+                         for 0<x<A,
      D(d-x)-r^2(r-x)+r^2(x-A)                  for A<x<r.

The high triangle contributes c(r-x) to H, c(1-x)_+ to K, and c(x-A)_+ to G, on their respective projections inside (0,r). These identities give H+K-G=d-x. The scaled short-edge reflection is x -> 2r-1-x. For x<A its reflection is outside T_r; for A<x<r the two high row lengths add to 1. Consequently the scaled short density is c and the physical short density is Lc=tau^2/3. The high triangles are mutually transposed, disjoint from S up to null sets, so the pair bounds follow from c<=1.

## 3. Fixed-direction polynomial mesh

We cover r in [2+sqrt(2),3+sqrt(6)] using the open interiors of the five rational intervals

    [17/5,7/2], [7/2,4], [4,9/2], [9/2,5], [5,11/2].

The last interval is restricted to r<=3+sqrt(6). Endpoints between intervals are obtained by compactness, as detailed below.

On a given interval [u,v] let lambda=(r-u)/(v-u). Partition S by vertical and horizontal lines at 0,1,2,...,floor(A),A and by sum-coordinate lines at all integers in [0,r] and their reflections r-j (plus the endpoints). The floor is evaluated at the interval midpoint; every selected grid line is checked in the exact geometry comparison certificate to stay ordered on the entire open parameter interval. A polygon cell is the intersection of one grid rectangle [a,b]x[e,g] with one slab lo<=t+s<=hi. Its vertices are the contained rectangle corners and the contained intersections of each slab boundary with a rectangle edge. All coordinates are affine functions of r with rational coefficients. Enumerate the cells by row interval, column interval, then slab interval in increasing order; enumerate each cell's vertices lexicographically. Cells are paired by transpose, and a cell can be its own transpose. Boundaries of cells are null for the source and affect slice formulas only at finitely many knots.

On each cell j choose

    F_j(t,s;r) = P_j0(lambda) + P_j1(lambda)(t-a) + P_j2(lambda)(s-e),

with each P a polynomial of degree at most two, represented in the degree-two Bernstein basis B_(m,i)(lambda)=binom(m,i) lambda^i (1-lambda)^(m-i). There are nine unknown coefficients per cell. For fixed r, an affine function on a convex polygon is nonnegative iff it is nonnegative at the vertices. F_j(t,s)+F_{j^T}(s,t) is also affine, so impose the paired inequality at all vertices of one representative per transpose pair. Each resulting vertex slack is a polynomial of degree at most three in lambda. Nonnegative degree-three Bernstein coefficients certify its nonnegativity on the whole interval.

On the last interval [5,11/2], use the polynomial h(r)=D-r^2, which is nonnegative for 5<=r<=3+sqrt(6). Its degree-two Bernstein coefficients on [5,11/2] are (2,1,-1/4). For EACH slack polynomial p introduce an auxiliary degree-one Bernstein polynomial g_p with two nonnegative coefficients. Impose nonnegativity of the degree-three Bernstein coefficients of p-hg_p. This proves p>=0 on the required restricted last interval even if it is negative beyond 3+sqrt(6). Thus all constraints remain linear rational inequalities, without introducing irrational unknowns.

## 4. Marginal identities as polynomial coefficient equalities

Use the union of projected vertex coordinates under t,s,t+s together with 0,1,A,r as ordered slice knots. The projection of a convex cell is an interval with endpoints at vertices. Within an open interval between successive knots, the transverse coordinate of each nonempty slice is [U(x),W(x)], where both bounds are affine in x and r. In detail the lower/upper bounds for a cell [a,b]x[e,g] with lo<=t+s<=hi are:

    t=x:        max(e,lo-x), min(g,hi-x) (transverse s);
    s=x:        max(a,lo-x), min(b,hi-x) (transverse t);
    t+s=x:      max(a,x-g),  min(b,x-e)  (transverse t).

The active bounds are selected at the slice-interval midpoint and checked at both one-sided endpoints. As they are affine, the choices are correct throughout each interval. For fixed r the slice integral of F_j is exactly its transverse length W-U times the value at the transverse midpoint (affine integration). This holds for all three projections. Therefore each marginal is polynomial of degree <=2 in x within a slice interval. For each of the two target identities it suffices to check equality at the left trace, midpoint, and right trace. These three locations depend affinely on r. The coefficients in the slice formula are products of at most two affine functions of r and one degree-two Bernstein polynomial in lambda. Hence the identities are polynomials of degree <=4 in lambda. The targets in Section 2 have degree <=3 at those locations, since the positive parts have fixed branch within each slice interval. The certificate compares all five degree-four Bernstein coefficients exactly.

Multiplication and degree elevation of Bernstein polynomials use

    B_(m,i) B_(n,j) =
      [binom(m,i) binom(n,j)/binom(m+n,i+j)] B_(m+n,i+j),

and degree elevation is multiplication by sum_i B_(k,i)=1. These elementary identities follow by multiplying monomials. The geometry is exact: each non-identically-zero affine comparison w(r)>0 made at the interval midpoint is recorded and checked to satisfy w(u),w(v)>=0. Since w is affine and positive at the midpoint, it is strictly positive in the open interval. This certifies the same mesh, order, projection ranges, bound selections and positive-part branches across that whole continuum.

## 5. Literal certificate and reproducible verification

The [verifier](../sims/verify_midpoint_hinge_family.py), blob 83ee67484115332d516f0ae76be57858f00158f0, and [literal five recipes](../sims/midpoint-hinge-family-cert.json), blob 0521021c924d33298f25d32b462c14f16b36b5f0, are the finite certificate. Run from their directory:

    python verify_midpoint_hinge_family.py

Use ordinary Python 3 (do not disable assertions with -O). No external dependency is required. Each recipe specifies the rational interval, whether the h factor is used, a hex bitmask of linear inequalities additionally set to equality, and exact rational values of remaining free columns, in increasing column order. The deterministic sparse Gaussian elimination is only a way to decompress the coefficient vector. Its result is checked against EVERY generated original equality and inequality, not merely the active subsystem. Thus neither correctness of the LP search nor the choice of pivot ordering is a mathematical assumption. No optimizer is invoked. The exact pass counts are:

| Interval | Cells | Slice knots | Coefficient equalities | Coefficient inequalities | Unknowns |
|---|---:|---:|---:|---:|---:|
| 17/5 to 7/2 | 23 | 9 | 240 | 524 | 207 |
| 7/2 to 4 | 23 | 9 | 240 | 524 | 207 |
| 4 to 9/2 | 39 | 11 | 300 | 872 | 351 |
| 9/2 to 5 | 39 | 11 | 300 | 872 | 351 |
| 5 to 11/2 (truncated by h) | 59 | 13 | 360 | 1962 | 1185 |

This checks 1,440 exact coefficient equalities and 4,754 exact coefficient inequalities, in addition to the affine geometry comparisons. Each verified solution is an explicit function F_j for every real parameter in the corresponding interval, with the marginal equations holding identically, not just at a mesh of parameters.

The open parameter intervals cover the desired range except finitely many junctions; all junctions and the threshold can also be handled by weak-* compactness. In original fixed coordinates the switch functions belong to the unit ball of L-infinity(T), with 0<=f, f+f^T<=1. As r approaches a junction, a subsequence converges weak-* (L1(T) is separable). The cap inequalities are weak-* closed under Fubini, and the target caps depend continuously on r. Therefore the limit is feasible at the limiting cap. The exact support-threshold point was also independently constructed at the preceding checkpoint. This establishes hinge equality on the whole closed range. Combining with the previous explicit sector proves the theorem.

The tagged plans have finitely many rank-deficient affine endpoint actions with constant weights. The previous [simultaneous affine purification theorem](simplex-midpoint-purification-agent33.md), blob 891e1df8ee09690e35285901d8d121df89c0d733, gives the asserted deterministic Borel attainment while preserving the marginals. This manuscript depends on that analytic result; its priority and independent review remain pending. The exact rational certificate and analytic reduction are not yet a full Lean formalization.

## 6. Remaining research

The exact cap on (1/2,a_*) is the main remaining isosceles question. The preceding sharp cubic expansion and quantitative cut bounds remain valid. The full unrestricted all-body §47 original's scope/priority adjudication remains separate; no new original count or independent-review promotion follows from this companion.
