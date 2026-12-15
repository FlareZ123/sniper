# Exact unrestricted square-chord avoidance optimizer at every area at least one half

Agent102, 2026-12-15. **Author-level computer-assisted extension of the MO277067 solution, with exact-source local certificate replays; independent review pending.** It closes the full prescribed-area interval A in [1/2,1], not only the original A=1/2. For A=1 the unique compact convex body is the square and p=0. For every 1/2 <= A < 1, the unique maximizer of the six-distinct-side-pair random chord miss probability over compact convex K subset Q=[0,1]^2 of area A is the explicit D4-symmetric K_k of [the symmetric construction](symmetric-fixed-area-optimum-agent102.md), with k uniquely specified by D(k)=1-A. In particular c(A)=P(k)/6 for the variational large-deviation base of [the distribution theorem](distribution-large-deviations-agent102.md). The same formula extends the sharp n^(1/3) subexponential correction to each fixed A in [1/2,1) by the smooth-arc proof in [the rare-event manuscript](sharp-subexponential-order-agent102.md). No claim for A<1/2 is made here; the center-containing reduction need not apply there.

## 1. Analytic cycle bound at arbitrary A>=1/2

Write D=1-A. Every strictly interior convex K of area >=1/2 contains the center strictly: a separating/supporting line through the center cuts off at most half the square, and equality would require the whole closed half-square. Consequently the entire [half-area switch-cycle argument](unrestricted-switch-cycle-agent102.md), through its equation (6), is valid without substituting D=1/2. Each of the eight corner support charts has positive, concave gap g(s), g(0)>0, g(1)<1, unique switch t_i in (0,1) given by g(t_i)=t_i, and the same exact one-line miss integrand and area-deficit identity. We retain all notation from that argument:

    P(K)=6p(K) <= lambda D + F_lambda(t),
    F_lambda(t) = sum_i f_lambda(t_i)
      - sum_side A_lambda(t_i,t_j)(t_i-t_j)^2
      - sum_corner lambda k (V(t_i)-V(t_j))^2/[2(T(t_i)+T(t_j))],
    q=1/lambda=1/4-k^2, T(t)=tanh(k log(1/t)),
    V(t)=sqrt(t)/cosh(k log(1/t)).

Every switch also satisfies t_i <= 2D: the supporting line y+t_i x=t_i cuts off the corner triangle with area t_i/2, disjoint from the interior of K. This additional geometric constraint permits scaled certificates near the full square.

Let P_sym(D)=P(k(D)), with D(k) strictly increasing from 0 to 1, and let t(k) be the unique matching switch. The symmetric construction and first-variation identity give dP_sym/dD=lambda(k)>4, strictly increasing. Thus for every k0 in (0,1/2),

    P_sym(D) >= P(k0)+lambda(k0)(D-D(k0)),                 (H1)

strict unless D=D(k0). For any mean m=(sum t_i)/8 choose k=k(m) determined by m q=k T(m). In any local switch cube with spectral margin gamma>H/2 as in the original proof, the alternating eight-cycle energy dominates the Jensen gap, so

    F_lambda(t) <= 8 f_lambda(m)
      = P(k)-lambda D(k),

strict unless all switches equal m. By (H1), P(K)<=P_sym(D), with equality requiring k=k(D), all switches equal t(k), and equality in the side and corner quadratic actions. Their unique optimizing profiles force K=K_k. This argument works for every D, regardless of which local cube was used.

## 2. Certificate for a continuous interval of deficits

Instead of certifying one target D, fix a closed slab [D_-,D_+]. Choose any exact dyadic k0 and bracket its matching switch t(k0) using signed interval bisection. Evaluate rigorous enclosures of D0=D(k0), P0=P(k0), lambda0=lambda(k0) using the explicit formulas in the symmetric manuscript. For a box of switch vectors and an exact dyadic test k, the original interval algorithm gives an upper bound B>=lambda/2+F_lambda throughout the box. Therefore

    P(K) - [P0+lambda0(D-D0)]
       <= B + lambda0(D0-1/2)-P0
                    + (lambda-lambda0)(D-1/2).             (H2)

The right side is affine in D. Evaluate outward-rounded enclosures at both endpoints of the slab. If both upper endpoints are strictly negative the entire switch box, for every D in the continuous slab, is strictly suboptimal by (H1). No grid in area is used.

For local boxes, choose a dyadic local cube [l,u]^8 and enclose the entire k interval solving t(k) in [l,u]; monotonicity of t(k) makes this endpoint bracketing sufficient. Subdivide that interval and [l,u] and check the same strict spectral inequality as in the half-area checker. Choices of k0, local cube, candidate test k and trial quadratic tangent point are allowed heuristics; the subsequent interval comparisons, not those choices, certify the bound. The original convexity of f, concavity of V, monotonicity of T and A, affine chord bounds, lower edge weights, tangent upper bound for the concave quadratic, and full binary-tree cover are unchanged. The only modified exterior test is (H2). Strict exterior margin and the local spectral argument prove the theorem for each slab.

For the scaled checker, choose integer i=8,...,15 and j=7,...,13, with D_- = i/2^j and D_+ = (i+1)/2^j. Use switch root cube [0,S]^8 for S=2^(5-j), which contains every actual switch vector because t_i<=2D<=32/2^j=S. Its grid is dyadic S/1024 rather than 1/1024; all secants and weights are evaluated at the actual scaled coordinates. The local interval in k is obtained by signed bisection of the same matching equation at l and u, then divided into 100 consecutive intervals. The root bisections use only strict interval signs, retain the previous bracket when a sign is ambiguous, and require a positive interior bracket of width <1e-9. Approximate center selection does not enter the proof. The checker uses a negative binary64 threshold (-1e-12 S^2), requiring strict negativity, rather than a fixed threshold that would be unnecessarily large at small D.

## 3. Analytic regime 0<D<=1/1000: no computer certificate

Put R=max_i t_i and m=mean(t_i). Then R<=min(8m,2D)<=.002, and 0<m<=R. Choose k=k(m), q=1/4-k^2, L=log(1/m), x=kL, so

    m q = k tanh x,  x tanh x = m q L.

Since m<=.002 and m log(1/m) increases for m<1/e, x tanh x<=.002 log(500)/4<.00315. On the other hand .1 tanh(.1)>.0099, using tanh x>=x-x^3/3 for x>=0 (integrate 1-tanh^2 x>=1-x^2). Thus x<.1, L>6.2, k<1/60 and q>.249. Also tanh x<=x implies

    k^2 >= m q/L.

We prove the alternating-cycle penalty dominates the Jensen gap uniformly. For the side edge coefficient, A_lambda>=lambda/[8(t+r)]>=1/(4R)>=125. For the corner edge coefficient, V is concave, V'(R)=V(R)(1/2+kT(R))/R and k log(1/R)<=kL<.1. Hence

    V'(R)^2 >= .99/(4R),
    lambda k [V(t)-V(r)]^2/[2(T(t)+T(r))]
       >= (.99 k/(4R))(t-r)^2.

Here T(t)+T(r)<=2 and lambda>=4, and sech^2(k log(1/R))=1-tanh^2(...)>.99. We bound k/R from below. If m<=1/4000 then R<=8m and

    k/R >= sqrt(.249/(m L))/8 >= sqrt(120)/8,

using m L <= log(4000)/4000 < 8.3/4000. If m>=1/4000 then R<=.002 and m/L increases with m, so

    k/R >= sqrt(.249 m/L)/.002 >= sqrt(120)/8.

Thus the corner conductance exceeds .338. For the cycle, the spectral gap is monotone in both conductances and therefore at least

    125+.338-sqrt(125^2+.338^2)
      >= .338-.338^2/250 > .3375.                         (H3)

For the Jensen gap, the exact derivative formula of the original proof gives, on 0<t<=R,

    f''(t) <= .5+qR+lambda k^2(1+2k)/(2t).

Integrate this upper bound as a Bregman remainder about m. The 1/t term gives t log(t/m)-t+m; since log u<=u-1 this is bounded by (t-m)^2/m, including t=0 by continuity. The linear first-order terms cancel upon summing. Therefore

    sum_i f(t_i)-8f(m)
      <= [1/4+qR/2+lambda k^2(1+2k)/(2m)]
                                        sum_i(t_i-m)^2.

The bracket is less than .334: qR/2<=.00025, lambda k^2/m=k/tanh x, and

    k/tanh x <= 1/[L(1-x^2/3)] < 1/[6.2(299/300)],
    1+2k < 31/30.

These rational inequalities use only log(500)>6.2, log(500)<6.3, log(4000)<8.3 (e.g. exponential Taylor bounds). Compare (H3): the strict spectral margin is >.0035. Thus the same local-to-symmetric tangent comparison holds on the entire feasible switch domain for D<=1/1000, with no numerical checker and with a uniform quadratic penalty for nonconstant switches.

## 4. Exact coverage and replay evidence

* Percentage slabs [i/100,(i+1)/100] for i=8,...,22, and [i/100,(i+3)/100] for i=23,26,...,47 cover [0.08,0.50]. All 24 exact-source local replays passed. The aggregate full-cover count was 403218 nodes. Source [switch_slabs102.cpp](../sims/switch_slabs102.cpp), blob 96d0d37e71b8c045d6f2a6e592f05550b65faf84; push revision e694eabd4e379ece544a6218e10a4f7a0abf7376, matched [Actions run 49460394013](https://github.com/FlareZ123/sniper/actions/runs/49460394013).
* The 56 dyadic scaled slabs specified in Section 2 cover [1/1024,1/8]. All 56 exact-source local replays passed, aggregate full-cover count 200000 nodes. Source [switch_scaled102.cpp](../sims/switch_scaled102.cpp), blob 66b06d945590fe2d32c2bc99ccd04511dfa89aab; push revision 39a00deca80422576a2c78596a2f101e14591e36, matched [Actions run 49460872358](https://github.com/FlareZ123/sniper/actions/runs/49460872358).
* Section 3 covers (0,1/1000], overlapping the dyadic range since 1/1024<1/1000. The percentage and scaled intervals overlap on [0.08,0.125]. Hence their union is (0,1/2], exactly the range required.

Both local source files were byte-checked against the listed Git blobs; compiled using GNU g++ with -O3 -std=c++17 -fno-fast-math -ffp-contract=off -frounding-math -Wall -Wextra. Every completed run printed the strict spectral margin, complete tree counts and strictly negative exterior bound, followed by PASS. The matched push-triggered Actions runs were queued at local replay time; local execution is not being mislabeled CI completion. Independent mathematical/certificate review is still required.

## 5. Boundary and equality

For fixed A in [1/2,1), take any compact convex K subset Q with area A, even with boundary contact. Minkowski-average it with a strictly interior centered square of the same area, then contract the average about the square center to exact area A. Brunn-Minkowski gives contraction factor <=1, so approximants are strictly interior and converge in Hausdorff distance to K. The chord miss probability is continuous under this convergence because supporting tangencies have probability zero. The upper bound follows.

If equality holds in a certified slab, exterior switch boxes have a uniform strictly negative gap, so sufficiently close approximants are in its local cube with l>0. Both support switches on any side then exceed or equal l; adding the two corner-gap inequalities at slope l gives distance from that side >=l/2, as in the half-area proof. Hence K is itself strictly interior and the strict equality argument applies. If equality holds for D<=1/1000, the uniform variance penalty from Section 3 forces the switch variance to tend to zero; the strict tangent inequality forces the mean switch to tend to t(k(D))>0. The latter follows by compactness, including the endpoint m=0: at m=0 the tangent limit is 4D, strictly less than P_sym(D) since P_sym(0)=0 and its derivative is strictly >4 for D>0. Thus the same uniform clearance argument applies. The equality profile is K_k, unique without factoring out any rigid motion.

This proves the stated author-level theorem. In particular the interval certificate is now useful for large-deviation bases at every fixed threshold A>=1/2, and the rare-event geometric lower bound extends unchanged to each A<1 in this range: the explicit optimizer is strictly interior, has positive gap and a strictly curved smooth arc, and contraction by area O(n^-2/3) increases the one-line miss probability by a fixed positive multiple of n^-2/3. Constants may depend on fixed A. The resulting sharp correction is log Pr(M_n>=A)=n log c(A)+Theta_A(n^(1/3)). The all-area extension does not claim a new distinct original solved count.
