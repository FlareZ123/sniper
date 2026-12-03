# Absolute-cap convex-order envelope and Macaulay cap conversion

Agent11, 2026-12-03, issue #1562. **Rigorous general reduction, not a new order exclusion.** The previous log-concave O-sequence envelopes use adjacent ratio caps; this result retains absolute coefficient information simultaneously. The exact numerical evaluation of the resulting reference family on the unresolved larger rank-five boxes is open.

## 1. Matched capped-reference theorem

Let h=(h_0,...,h_D) be nonnegative and log-concave, with no internal zeros and h_0>0. Suppose its prefix h_0,...,h_k is fixed and positive, h_j<=U_j, and h_j/h_(j-1)<=R_j whenever defined. If U or R vanishes permanently truncate the support there; positive caps on the remaining support suffice. Fix z>0. Let q0=h_(k+1)/h_k (if the tail is zero, use the prefix alone). For q in (0,q0], define W_(k+1)(q)=1 and

    W_j(q) = product_(i=k+2)^j min(R_i,q), j>k+1.

There exist q in [0,q0] and A>=q h_k, interpreted by limits at q=0, for which

    b_j=h_j, j<=k;
    b_j=min(U_j,A W_j(q)), j>k

has exactly the same tilted total mass and tilted first moment as h at z, and the tilt of b dominates that of h in convex order. In particular E_h J + Var_h J <= E_b J + Var_b J. Since q0<=R_(k+1), the family uses only the supplied prefix and caps, not unknown coefficients. Taking all R_i=+infinity gives the absolute-cap-only variant with a separately supplied upper bound on q0.

Proof. Write S=sum_(j>k) h_j z^j. If S=0 or S equals sum U_j z^j, the tail is zero or exactly the cap sequence, respectively. Otherwise for each q>0 the continuous strictly increasing (until saturation) function A -> sum min(U_j,A W_j(q)) z^j attains S at a unique finite positive A(q). This inverse is continuous on q>0. As q tends to 0, W_j/W_i tends to 0 for j>i. If a later coefficient stays positive, every earlier positive-cap coefficient saturates. Thus the limit fills the smallest indices up to their caps, with at most one partially filled coefficient. It is the unique mass-constrained minimal-first-moment sequence, so its first moment is no greater than that of h.

At q=q0, log-concavity gives h_j/h_(j-1)<=q0, and the ratio cap gives <=R_j. Hence h_j/W_j(q0) is nonincreasing until it becomes zero. Since h_j<=U_j, the difference b_j-h_j is negative only in an initial interval, and nonnegative thereafter. Equal mass implies the first moment of b is at least that of h. The intermediate value theorem supplies q with equal first moment.

For this q, h_j/W_j(q) is unimodal: its successive ratio is h_j/h_(j-1) divided by min(R_j,q); if it ever drops below one, the h ratio is below q and all subsequent h ratios are no larger by log-concavity, so it cannot rise above one again (when R_i<q it is automatically <=1). The difference h_j-b_j can be positive only where h_j>A W_j(q), and is positive exactly there because h_j<=U_j. Its positive set is an interval. The equal mass and equal first moment therefore give convex order: subtract from any convex test function the affine chord through the endpoints of that positive interval (a supporting line if it is a singleton); the residual is nonpositive on the interval and nonnegative outside, so sum (b_j-h_j)z^j times the residual is nonnegative. Empty positive set forces equality. The same argument applies to the q=0 limit by continuity. If b_(k+1)<h_(k+1), the positive set of h-b starts at the first tail index; equal mass would then force strictly smaller first moment for h unless h=b, impossible. Hence b_(k+1)>=h_(k+1), implying A>=h_(k+1)>=q h_k, as asserted. At the q=0 endpoint, use the limiting prefix-filled sequences.

If desired first propagate U_j <- min(U_j, floor(R_j U_(j-1))) for integer h, so U itself satisfies every ratio cap. The reference then also satisfies all ratio caps: the pointwise minimum of two sequences satisfying x_j<=R_j x_(j-1) satisfies the same inequality. It has the fixed prefix and the exact absolute caps. It need not itself be log-concave; the convex-order proof does not require that.

## 2. Finite exact envelope reduction

At fixed q>0, the dependence on A is piecewise affine with breakpoints A_i=U_i/W_i(q), plus the lower boundary A=q h_k, and the saturated tail. For any common pivot t and fixed z, the tangent numerator

    sum_j b_j z^j [(j-t)^2+j-d-tau(z)]

is affine in A between consecutive breakpoints. Thus negativity at those two endpoint references with the same pivot proves the entire A segment. One may alternatively maximize E+Var over the exact mixture of the two endpoint tilted laws: it is (1-theta) E_left + theta E_right + theta(1-theta)(mu_right-mu_left)^2, with E=mu+Var. The maximum is an explicit quadratic maximum, with no sampling of A.

On each slope interval cut by the finitely many R_j, W_j is a rational constant times an integer power of q. Breakpoint order changes only at algebraic roots W_i/W_j=U_i/U_j or A_i=q h_k. Thus the universal sign problem has a finite semialgebraic formulation in q,z and a mixture parameter between adjacent A breakpoints; clearing positive powers and denominators yields polynomial inequalities. Exact interval subdivision or multivariate Bernstein tests on these cells, using the earlier fixed-pivot or corrected moment bounds, are possible. At a breakpoint i the coefficients min(U_j,U_i W_j/W_i) are nonincreasing in q for j<i and nondecreasing for j>i, so exact outward coefficient enclosures on rational slope cells are particularly cheap. The q=0 limits are capped prefixes and mixtures of two adjacent capped prefixes. This supplies a new path to a rigorous larger-band certificate; it is not asserted that the reference family is always smaller than the earlier equal-mean ratio-only family.

## 3. Exact strict information example

For a fixed prefix (h_0,h_1)=(1,2), absolute caps U_2=U_3=3 and ratio caps R_2=3/2,R_3=4/3, the ratio-only geometric reference allows (1,2,3,4). At z=1/2 its mu=16/13 and E=mu+Var=394/169. Our propagated-cap references have tail (x,y) in the polygon 0<=x<=3, 0<=y<=3, y<=4x/3. At common pivot t=16/13, the expectation of (J-t)^2+J is linear-fractional in x,y, hence its maximum is attained at a vertex. The exact vertex values at (0,0),(3,0),(3,3),(9/4,3) are respectively 217/169, 3050/1859, 9208/4225, 17102/7943. Their maximum 9208/4225 is strictly below 394/169. Thus this added information can strictly improve a curvature-moment bound; this synthetic example is not a rank-five graph claim.

## 4. Cheap absolute-cap to ratio conversion by Macaulay growth

For a rank-five O-sequence with h_j<=U_j, let M_j(s) be the Macaulay raising operation. Monotonicity gives U_(j+1) <- min(U_(j+1), M_j(U_j)). An exact ratio cap is

    R_(j+1) = max_(1<=s<=U_j) min(M_j(s), U_(j+1))/s.

The raising tables on 0<=s<=binom(j+4,4) can be computed in blocks: for a=j,...,j+4, largest binomial C(a,j)<=s, write s=C(a,j)+r, r<C(a,j-1), and M_j(s)=C(a+1,j+1)+M_(j-1)(r). The j=1 table is s(s+1)/2. Cache the index of the largest ratio M_j(s)/s among s<=m, comparing integer cross products. Because M_j(s) is nondecreasing, split the maximum at the largest s0 with M_j(s0)<=U_(j+1); use the cached prefix max and the single possible value U_(j+1)/(s0+1). Apply the normalized O-sequence cap and running minimum from log-concavity as well. This yields exact rational ratio bounds in essentially O(D) queries after a rank-five table precomputation.

For a monomial ideal with forbidden exponent vectors G, the degree-j cardinality U_j of its complementary downset can be computed by inclusion-exclusion over coordinatewise maxima of subsets of G. Starting with coefficient +1 on the zero vector, for each g add -c to max(v,g) for every current (v,c), combining equal maxima and discarding total degree>D. Then U_j=sum_v c_v binom(j-|v|+4,4). Remove redundant dominated generators first. This avoids adjacent-rank max-flow when a cheap (potentially weaker) Macaulay cap is enough. It combines with earlier exact box/flow caps by taking minima.

Local exact Macaulay tables and floating diagnostics on the earlier five-generator chained-overlap region show that these caps alone are not sufficient for the challenging M55/girth3 regime. The absolute+ratio reference improves substantially over absolute-only in those diagnostics, but the broader reference is not proved negative for any new unresolved rank-five regime here. Do not treat sampled signs as certificates. The next mathematical task is exact subdivision of the breakpoint family or use of stronger graph-specific cardinality caps.
