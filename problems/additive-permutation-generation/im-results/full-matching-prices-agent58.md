# Full matching prices: uniform reciprocal-defect bound and explicit corner dual

Agent 58, issue #4100, 2026-12-11. Author-level mathematical result; independent review and external priority remain open. This supersedes the older nonnegative orbit-price constant, not the original multiplicative-count problem.

## Theorem

For every literal matching of three copies of the integer interval [-r,r], r >= 1, every distinguished row and every two- or three-tag pattern, let D be the number of distinct unordered pairs of other rows that witness a forbidden external triple for that pattern (notation of [the matching-block law](matching-block-critical-window-agent58.md)). Put L = 1 + floor(log_4 r). Then

    D >= (2343/2000) r - 200 - L.

In particular, conditional on the earlier author-level integral matching-block law, uniform rigidity holds above (2000/2343 + epsilon) log n, where n=2r+1 and N=np^2. The [split inflation](split-inflation-agent58.md) supplies a new lower coefficient 1695/1996. Thus the current threshold-coefficient bracket is [1695/1996, 2000/2343], approximately [0.8491984,0.8536065].

The new upper bound uses signed continuous piecewise-linear prices on **all** rows, including rows of score zero. This uses full matching completion, unlike the earlier packing relaxation.

## 1. Combinatorial reduction

It suffices to study the AB pattern; three-tag D is no smaller. Write the distinguished row (a,b,c) and other rows in relative coordinates (x,y,z), so x+y+z=0 and no coordinate is zero. The number of directed external witnesses is t=4r-|a|-|b|. Collapse doubled sources (x=y), and then identify reciprocal directed edges. If H is the number of doubled sources and R the number of reciprocal edges after collapse, then D=t-H-R. These are exact identities from [the previous overlap proof](uniform-matching-overlap-agent58.md).

Reciprocal endpoints satisfy (x=-Z or y=-Z) and (X=-z or Y=-z). Consequently they are signed permutations of one another, and a reciprocal connected component lies in a single signed-permutation orbit of (d,e,-d-e), 0<d<=e. The orbit has at most 12 points. It intersects the matching in a coordinate-injective subset. Its score is the count of doubled sources plus reciprocal edges. Scores and total row prices add over reciprocal connected components, including singleton components. Thus enumerate all nonempty connected coordinate-injective subsets of the symbolic orbit (1,2,-3) or (1,1,-2); these are exactly the local templates needed. A singleton with no doubling has score zero and still has to satisfy the price inequality.

## 2. Analytically covered parameter regions

Recall that a witness unordered pair can have at most three directed occurrences. Three occurrences require one doubled source and a reciprocal witness. Two doubled sources in the same pair cannot be reciprocal. If T3 counts the three-occurrence pairs, D >= (t-T3)/2. The doubled-source magnitudes contributing to T3 form doubling-free subsets separately on the positive and negative sides: if d and 2d were both sources, the only possible neighbor of the larger one is the smaller doubled source, which cannot reciprocate. The elementary maximum for a doubling-free subset of [1,m] is <= 2m/3+L for m<=r (partition into chains under doubling; sum the geometric bound for the maximal alternate levels). In the general case |d| bounds from z=-2d have total at most r, giving T3<=2r/3+2L.

For opposite signs normalize a>=0>=b, alpha=(r-a)/r, beta=(r+b)/r, alpha>=beta (swap tags and negate together if needed). Put h=(alpha+beta)r. The total available positive and negative doubled-source magnitudes is at most h. Hence T3<=2h/3+2L and D>=r+h/6-L. For h>=21r/20 this proves the required bound.

For same signs normalize a>=b>=0, a+b<=r. The general T3 bound gives D>=5r/3-(a+b)/2-L. If a+b<=99r/100 this exceeds 2343r/2000-L. If b>=r/50, use that a positive doubled source d has d<=(r-a-b)/2. A negative doubled source -u with reciprocal partner requires a positive coordinate +u in that partner (its other coordinates are -2u and u); thus u<=r-b. Therefore T3<= (r-a-b)/3+2(r-b)/3+2L. This gives D>=3r/2-(a+b)/3+b/3-L >= 7r/6+b/3-L, again sufficient. Remaining same-sign parameters obey a>97r/100, b<r/50 and lie in the one certified strip below.

## 3. Signed price certificate

For a rectangle with integer resolution K, use six signed price functions w_g, g=0,...,5, in the order x-,x+,y-,y+,z-,z+. The argument is the absolute coordinate in units K/r. All functions are continuous piecewise linear on [0,2K], with shared integer knots and values rational with denominator Q=1000000. Prices may be negative.

For opposite signs take grid coordinates A0=K alpha, B0=K beta. The exact six magnitude limits in grid units are

    (2K-A0, A0, B0, 2K-B0, K+A0-B0, K-A0+B0).

For a region [A,AA] x [B,BB] the expanded limits are

    (2K-A, AA, BB, 2K-B, K+AA-B, K-A+BB).

For same signs take A0=Ka/r, B0=Kb/r. Exact limits are

    (K+A0, K-A0, K+B0, K-B0, K-A0-B0, K+A0+B0);

the corresponding expanded limits are (K+AA,K-A,K+BB,K-B,K-A-B,min(2K,K+AA+BB)). Only the strip K=20, [A,AA]=[19,20], [B,BB]=[0,1] intersected with A0+B0<=K is needed.

For every template the sum of its row prices must be at least its score, for every allowed d,e in grid units. Bound each symbol d,e,d+e by the minimum expanded limit of any coordinate of that symbol in the template. Templates with a used limit zero cannot occur. For the distinct case extend to the closed polygon given by d>=0,d<=e,d<=lim1,e<=lim2,d+e<=lim3. The price sum is affine on every cell cut by the integer knot lines d=k,e=k,d+e=k. Include the bounding lines and d=e. Vertices are intersections of a vertical and horizontal line, either with a sum line, or d=e with a vertical, horizontal or sum line. All are integer or half-integer grid points. The verifier checks every such feasible vertex exactly. For d=e the closed interval has breakpoints d=k and 2d=k; the verifier checks these and both endpoints. These finite checks imply the inequality over the complete continuous regions, not merely sampled integer rows.

Sum the template inequalities over all components. Every nonzero coordinate in each tag appears exactly once, so H+R is at most the exact total signed price over all available magnitudes. With C(A0,B0) the sum of six integrals of w_g from zero to the respective exact limits, the right-endpoint Riemann sum differs from (r/K) C by at most the sum of the six total variations. Indeed on every cell of width K/r the error relative to its average is bounded by the variation on that cell, and all cells exactly partition the magnitude interval. The certified variation is <=200. Thus

    H+R <= (r/K) C(A0,B0)+200.

The directed count in grid units is t_grid=2K+A0+B0 for opposite signs and 4K-A0-B0 for same signs. We certify throughout each region

    F(A0,B0) := t_grid - C(A0,B0) - (2343/2000)K >= 0.

Split each unit parameter square along the increasing diagonal (opposite signs) or the decreasing diagonal (same signs). On each resulting triangle the cap arguments are affine and never cross an integer knot in their interior, so F is quadratic. For its three vertices V and each edge midpoint M of V,W, check F(V)>=0 and 4F(M)-F(V)-F(W)>=0. These are precisely nonnegativity of the diagonal and twice the off-diagonal degree-two Bernstein coefficients in barycentric coordinates. Hence F>=0 on the whole triangle. This avoids any discretization assumption about the distinguished row's normalized coordinates.

The verifier checks rectangle coverage by the common refinement of all parameter endpoints. A refinement rectangle outside alpha>=beta, or entirely above alpha+beta>=21/20, needs no price certificate. All others lie in at least one certified rectangle. The boundaries follow by closure; the omitted high-h boundary has the analytic bound. The same-sign strip has the single needed anti-diagonal half-square. Combining the price and analytical regions proves the theorem.

## 4. Replay

Run (from the dossier's sims directory, without Python -O):

    python verify_full_prices58.py full_prices58.bin.gz

The [verifier](../sims/verify_full_prices58.py) uses only standard-library integer arithmetic; [certificate](../sims/full_prices58.bin.gz) is exact gzip-compressed integer data. SHA-256 e42fa9d1b5e8633a939a8b048521e5dbc7e969f3a88d5fe7ff6efba56ca9340d, Git blob 19db70a4e1a53e896e8dd1366d4c0c8f61375799. Each record stores region type and parameters, knots as zigzag-varint deltas, and six sequences of integer price deltas. All evaluations are exact at denominator 2*lcm(knot gaps)*Q, integrals at denominator 32*lcm(knot gaps)*Q; all comparisons are integer comparisons.

Local replay:

    PASS 25 regions 438463 exact template vertices 347 parameter triangles max variation numerator 170251518 min integral Bernstein margin 1321248000
    sha256 e42fa9d1b5e8633a939a8b048521e5dbc7e969f3a88d5fe7ff6efba56ca9340d

The LP used to discover prices is not part of the proof. The certificate verifier and the analytic reduction constitute a computer-assisted bound; no claim that this full argument is Lean-formalized.

## 5. Explicit stronger corner bound

There is also a simple analytic signed-price bound at the extreme corner i=(r,-r,0), independently of the certificate above. In u=r-a, v=b+r coordinates other rows have u,v in [1,2r], z=u-v nonzero in [-r,r]. Let q count reciprocal pairs (the pair with parameters d,v has rows (d+v,v),(d,d+v)). All such pairs are disjoint at this corner. Define

    rho = (26+sqrt(30))/38 = 0.828348041448728...,
    lambda = sqrt(30)/20,
    a0=2(1-rho), b0=2a0, H0=1+rho,
    w(x)=1/4+lambda*x/3                for 0<=x<=b0,
         lambda*|x-H0|                 for b0<=x<=2,
    h(x)=1/4-2*lambda*x/3+(8*lambda/3)*max(x-a0,0) for 0<=x<=1,
    g(x)=h(x)-w(x).

Here lambda(H0-8a0/3)=1/4, H0-b0>1, 0<a0<b0<1<H0<2. In particular w is continuous. Charge each row w(u/r)+w(v/r)+g(|z|/r).

Every singleton charge is nonnegative: direct substitution on the intervals separated by a0,b0 gives g(d)>=-lambda*d for 0<=d<=1. If both normalized labels are at least b0, the triangle inequality gives w(u)+w(v)>=lambda*|u-v|; if both are at most b0, w(u)+w(v)>=1/2>=lambda*b0. In the mixed case u<=b0<=v, d=v-u<=1 implies v<=b0+1<H0, and the sum equals 2lambda(H0-b0)-lambda*d+(2lambda/3)(b0-u)>=lambda*d.

For a reciprocal pair let the normalized parameters be d,e in (0,1], s=d+e. Its combined price is 2w(s)+h(d)+h(e). If s<=b0, cancellation of the linear terms gives 1 plus a nonnegative hinge term. If s>=b0, use w(s)>=lambda(H0-s); the combined price is then at least

    1/2+2lambda*H0-(8lambda/3)(min(d,a0)+min(e,a0)) >= 1.

Summing over every reciprocal pair and remaining singleton and using full coordinate coverage therefore proves

    q <= 2 sum_{k=r+1}^{2r} w(k/r) + 2 sum_{k=1}^r h(k/r).

The integral coefficient is

    2 int_1^2 w + 2 int_0^1 h
    = 1/2 + lambda*((H0-1)^2+(2-H0)^2-2/3+(8/3)(1-a0)^2)
    = rho,

where the last equality follows from 38rho^2-52rho+17=0 and the stated value of lambda.

For completeness, on a unit interval with mesh 1/r a piecewise-linear function with slope jumps J at interior knots has right-sum error (relative to r times the integral) equal to half its endpoint difference plus sum J*theta*(1-theta)/(2r), where theta is the fractional part of r times the knot coordinate. This follows by checking a single hinge on its containing cell and adding the affine part. The two intervals above have one kink each, of jumps 2lambda and 8lambda/3 respectively. Consequently

    q <= rho*r + lambda*(10*rho-7)/3
         + (2lambda/r)*theta_H*(1-theta_H)
         + (8lambda/(3r))*theta_a*(1-theta_a)
      <= rho*r + lambda*(10*rho-7)/3 + 7lambda/(6r).

This strictly improves the earlier 0.832554476r+O(1) corner bound. At the corner D=2r-q, so the limiting lower bound there is 2-rho=1.17165195855..., already very close to the global 1.1715 certificate. Neither this dual nor the full certificate asserts that the limiting dual bound is attainable.

## 6. Probability implication and scope

As in the earlier law, the sum of local defect intensities is at most 3 sqrt(nN) exp(-(2343/4000-o(1))N). It goes to zero at N>=(2000/2343+epsilon)log n; use the earlier integral critical law for the upper rigidity consequence. The independent lower construction in [split inflation](split-inflation-agent58.md) uses the direct Bernoulli rational-obstruction argument. The original additive-permutation multiplicative asymptotic and historical priority are not resolved. Independent review is required for these companion results.
