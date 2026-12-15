# Tight second-order extreme scale for inscribed Wulff templates

Agent 57, 2026-12-15. Author-level companion to the random square-chord problem MO283979. This improves the previously proved second-order lower bound for maximum cell area and identifies the full logarithmic centering (up to a tight random error) for the largest inscribed homothetic Wulff template. It is not a claim of a matching second-order upper bound for arbitrary cell areas, nor a new original-problem count. Independent review and scoped priority check pending.

## Statement

Use the iid square-chord law of [A4's candidate](../proof-agent4.md) (pinned revision 1237db130796d734992d5bd3a2629052cdb1b77d, proof blob 3a9a3d7f646e9fde4aac6dd18aaea96761bebdd9). Let A=61/432, let S_v=[-v/2,v/2], and set

    Z_* = (1/6)[S_(1,0)+S_(0,1)+integral_0^1 (S_(1,s)+S_(s,1)) ds],
    H = Z_*/A.

Then H is a compact centrally symmetric convex body, has positive inradius and area 1/A. Let T_n be the maximum r>=0 for which some translate of r gH, where g is a linear part of a square symmetry, lies in a single closed cell. Thus M_n>=T_n^2/A. Define L=log n and

    b_n = L - (5/4) log L - log log L.

**Theorem.** n T_n - b_n is tight. More quantitatively, there is a fixed C<infinity such that for every fixed t>=0,

    limsup_(n->infty) P(n T_n > b_n+t) <= C exp(-2t),
    limsup_(n->infty) P(n T_n < b_n-t) <= C exp(-2t).

In particular for any deterministic w_n->infty with w_n=o(log n), with probability tending to one,

    M_n >= (432/61) [(log n-(5/4)log log n-log log log n-w_n)/n]^2.

The scale differs from the earlier log n-10 log log n lower bound, and the log log log term is necessary for tight centering of this restricted template statistic. No limiting distribution is asserted.

## 1. Deterministic local facts

We use the exact chord law and A4 local approximation lemma, and the companion [corner localization proof](agent57-review-localization-shape.md), pinned commit 039308a76582c4137c81b5ad7c378d3f4b3902f2, blob 1b7ae9b9269d095bf184ecc9b26ec61d6b570add. Its local area gap is

    36 |Z_z|-61/12 >= (1/4) [y log(1/y)+(1-x/y)^2]           (1)

in the chamber 0<x<=y<=1/2. All constants below are absolute or depend only on H. By mixed area and (1), for every square-symmetry image H' of H,

    F_z(H') >= 2 sqrt(|H'| |Z_z|) >= 2+c [y log(1/y)+(1-x/y)^2],  (2)

after reflecting/swapping the center to the chamber; the shape is transformed with the center. Indeed the bracket is nonnegative and bounded by an absolute constant, and sqrt(1+u)-1=u/(sqrt(1+u)+1).

For the specific orientation H, the companion's generating-measure estimate gives

    |F_z(H)-2| <= C [y log(1/y)+(1-x/y)^2]                    (3)

for y small and 1-x/y small. To recall why: the positive half-chart A has parameter 1-a_A=O(y(1-x/y)), d_A=x; its density differs from uniform in L1 by O(y^2(1-x/y)^2). The positive half C has 1-a_C=1-x/y, d_C=1-y, hence L1 difference O((1-x/y)^2). For both negative halves B,D, a,d are comparable to y; the exact moments m=1+d(a-1-log a) and j=(1-d)(a^2/2+a log(1/a))+d(a^2/2+1-a) show m-1 and j are O(y log(1/y)). Integration of any bounded Lipschitz width function against either of these measures differs from its value at a unit atom at slope zero by at most C(|m-1|+j). The limit functional F_* at H is 2 by mixed area. This proves (3), uniformly including x=y.

For a centered body z+rH' contained in the square, if all side distances of z are at least delta and r diam(H)<delta/8, A4's local lemma gives

    mu(z+rH') = r F_z(H')+O(r^2/delta).                      (4)

The line law is invariant under square symmetries; the two charts are y=sx+b and x=sy+b for |s|<=1, with density D_s(b)/6 for positive s. In the opposite-side range 0<b<1-s, D_s(b)=1. In adjacent-side ranges -s<b<0 and 1-s<b<1, D_s(b)=(s+b)/s^2 and (1-b)/s^2 respectively. Negative s is obtained by reflection. These formulas will also control correlations and boundary strips below.

## 2. Lower tail: dense grid and overlap gain

Fix any real t, set r=(b_n+t)/n, and work for n sufficiently large (with t fixed). Put a_n=1/(L log L). Take all centers in the grid n^-1 Z^2 lying in the patch

    a_n <= y <= 2 a_n,   y(1-L^-1/2) <= x <= y.

Use the orientation H at every center. All K_i=z_i+rH lie in the square, and their number m satisfies

    c n^2/[L^(5/2)(log L)^2] <= m <= C n^2/[L^(5/2)(log L)^2].

Indeed the y interval contains Theta(n a_n) rows, and each row contains Theta(n a_n/sqrt(L)) grid points. Uniformly on the patch the bracket in (3) is O(1/L) and the side distances are comparable to a_n. With p_i=mu(K_i), (3)-(4) give

    n p_i = 2 n r+O(1),   n p_i^2=o(1).

The O(1) bound can be taken independently of fixed t because r~L/n. Let E_i be the event no cut intersects the interior of K_i, and X=sum_i 1_(E_i). Then

    c exp(-2t) <= E X <= C exp(-2t).                         (5)

Here (1-p_i)^n=exp(-2nr+O(1)); the powers L^(5/2)(log L)^2 in exp(-2b_n) cancel the patch size.

Unlike the earlier sparse-grid proof, we keep centers just 1/n apart. Two elementary estimates yield

    Var(X) <= C E X+o((E X)^2)                              (6)

for fixed t, with C independent of t.

**Uniform gain.** For any distinct centers z_i,z_j in the patch, d=|z_i-z_j|, the probability of a line hitting K_j but not K_i is at least c min(d,r). To see this, use the chart y=sx+b for all 0<=s<=1/4 if |(z_i-z_j)_y| is the larger component, otherwise x=sy+b. On these slopes the offset shifts have magnitude >= (3/4) max(|dx|,|dy|)>=c d. Both template projection intervals lie wholly in 0<b<1-s for all such slopes, because x,y are comparable to a_n, r=o(a_n), and a_n->0. They have identical width and the width is >=c r because H contains a fixed disk. The part of one equal-length interval outside the other has length min(width, shift), so integration over slopes of length 1/4 with density 1/6 proves the gain. This is valid for overlapping templates as well as disjoint ones. Thus

    P(E_i E_j) <= P(E_i) exp(-c n min(d,r)).                 (7)

This uses the exact binomial void probability: (1-mu(K_i union K_j))/(1-p_i) <= exp(-mu(K_j\K_i as hit events)), not any independence of overlapping voids.

Choose alpha<1 sufficiently close to one that 2(1-alpha)<c/2 with c from (7). For each i, the sum of exp(-c n d) over nonzero lattice displacements with d<=r is at most sum_(k in Z^2\{0}) exp(-c |k|)<infinity. For r<d<n^-alpha there are O(n^(2(1-alpha))) neighbors and each exponential factor in (7) is exp(-c n r)=n^(-c+o(1)), so their sum is o(1). The total ordered-pair contribution for d<n^-alpha is therefore <=C E X.

**Far pairs.** At any slope in either chart, a hit on both templates implies the offset difference of the two centers has magnitude <=C r. For d>=n^-alpha>>r, the corresponding slope set has length O(r/d) in each chart (if the coefficient of s is <d/2 no solutions for large n; otherwise solve the interval inequality). Offset interval length is O(r). On hits in this patch all line densities are bounded by C/a_n: slopes below c a_n are in the constant-density range, while larger slopes have D_s<=1/|s|. Therefore single-line overlap probability q_ij<=C r^2/(a_n d) and

    n q_ij <= C L^3 log L / n^(1-alpha) = o(1)

uniformly over far pairs. The exact ratio of joint and product void probabilities is at most exp(2 n q_ij)=1+o(1) because (1-p_i)(1-p_j)>1/2 for large n. Summing covariances over far pairs gives o((E X)^2); negative covariances may simply be discarded. Adding diagonal variances and the near-pair bound proves (6).

Chebyshev now gives P(X=0)<=C/(E X)+o(1). Since X>0 implies T_n>=r, (5) with t replaced by -t proves the asserted lower-tail estimate. Notice that the close-pair sum is bounded at mesh 1/n, whereas discarding all close correlations would lose extra logarithmic powers.

## 3. Upper tail: sum over all translated templates

Fix t>=0 and suppose T_n>=(b_n+t)/n. The body H and all its images contain the centered disk of some radius kappa>0 and lie in a centered disk of fixed radius B. Rounding a center to the nearest grid point of mesh 1/n and decreasing the scale by K/n, where K>sqrt(2)/kappa is fixed, ensures the rounded template lies strictly inside the original one. This follows by Minkowski addition: the shift is in the interior of (K/n)H' for every orientation H'. Set rho=(b_n+t-K)/n. For large n, rho>0. It suffices to union bound the empty events for the finitely many orientations and grid centers with z+rho H' contained in Q. Boundaries cause no issue: deterministic tangencies have probability zero, or use strict inclusion after shrinking.

Choose 0<beta<alpha<1 with beta sufficiently close to one as in the boundary estimates below, and put delta=n^-alpha, eta=n^-beta. Separate centers as follows.

**Interior:** every side distance >=delta. Use (2),(4), so n mu>=2 n rho+c' L [y log(1/y)+(1-x/y)^2]-o(1), in reflected/swapped chamber coordinates (since n rho~L and n rho^2/delta=o(1)). The grid is preserved by square symmetries. The sum of the exponential gap factor over chamber grid points is

    <= C sum_(y=k/n, 0<y<=1/2) exp(-c' L y log(1/y)) (1+n y/sqrt(L))
    <= C n^2/[L^(5/2)(log L)^2].                            (8)

Indeed the inner x sum is bounded by 1 plus the Gaussian integral on mesh 1/(ny) in 1-x/y. For the outer sums, split at y=L^-1/2. Above it, y log(1/y) >= c (log L)/sqrt(L) for large n (the function increases to 1/e and decreases thereafter to (log 2)/2). This part is at most C n^2 exp(-c sqrt(L) log L). Below it, log(1/y)>=(1/2)log L and the remaining sums are bounded by geometric series and their first-moment sums, O(n/(L log L)) and O(n/(L log L)^2), respectively, before multiplying the latter by n/sqrt(L). The first term is negligible relative to the right of (8). This verifies the grid bound without any Riemann-sum regularity assertion at the corner. Multiplying (8) by exp(-2 n rho+o(1)) gives at most C exp(-2t).

**Corner:** the distances to the closer vertical and closer horizontal sides are both <=eta. There are O(n^(2(1-beta))) centers. The global separation lemma of A4 gives mu>=diam(rho H')/4096>=c0 rho, uniformly, also for boundary-touching bodies. Choose beta so 2(1-beta)<c0/2. These void probabilities sum to o(1).

**Remaining edge:** one side distance <delta, other orthogonal side distance >eta. Reflect/swap to center (x,y) with eta<x<=1/2, 0<=y<delta. Because B rho=o(delta), for all points (u,v) of the body we have u>=eta/2, u<=0.6, 0<=v<=2delta. For slopes 8delta/eta<=s<=1/4, the offsets satisfy -s<b=v-su<0 and density D_s(b)=(1-u+v/s)/s>=0.4/s. The projection width is >=2 kappa rho by the contained disk. Thus mu>=c rho log(eta/delta)>=c' rho L. Even summing over O(n^2) centers gives o(1).

The three cases cover all centers. Summing over the finite symmetry images proves the upper-tail estimate.

## 4. Consequences and limits

The tightness assertion follows from the two fixed-t exponential bounds by taking t arbitrarily large. For any w_n->infty, P(nT_n<b_n-w_n)->0 by comparison with fixed t. If w_n=o(log n), the lower threshold is positive eventually; M_n>=T_n^2/A then gives the stated area lower bound. This proof works in the fixed-n model without Poissonization. The logarithmic localization patch has tangential width of order y/sqrt(log n) and radial scale 1/[log n log log n], producing the exponent 5/4 and the additional log log log term. Tight centering here refers only to the extremal homothetic-template radius, not the shape-optimized maximum cell area. General cells may exploit deviations from H, and a matching second-order area upper bound would require controlling that additional shape entropy. All stochastic geometry is analytic; no end-to-end Lean claim. The earlier exact rational area-gap algebra certificate is applicable but does not check the stochastic proof.
