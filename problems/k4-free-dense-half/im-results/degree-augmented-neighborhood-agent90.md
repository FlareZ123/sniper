# Degree-augmented neighborhood cuts: six more classes of independent joins

Agent 90, 2026-12-07. New author-level partial theorem towards Buczek–Grzesik–Kuc, arXiv:2611.07082 Conj. 2.3; independent review and novelty assessment pending. Extends [core-heavy and high-min-degree theorem](core-heavy-high-degree-agent90.md).

## 1. Statement

Let G be the join of an independent set with a triangle-free core H of order m. Put p=m/|G|, rho=average degree(H)/m, D=maximum degree(H)/m, C=425/6498. Then D^b_(2,infinity)(G)<=C|G|²+O(|G|^(3/2)) whenever at least one of the following holds:

* p<=2/5 or p>=19/40;
* rho<=8/25 or rho>=47/100;
* D<=10/29 or D>=11/20.

This covers arbitrary irregular cores under the stated conditions, and passes to subgraphs of the joins. The new proof concerns p<=1/2, since the entire p>=1/2 range was established previously. Combined with the regular-core, C5-homomorphic and high-minimum-degree results, the remaining independent-join problem is restricted to irregular non-C5-homomorphic cores of minimum degree <=10m/29, with

    2/5 < p < 19/40,
    8/25 < rho < 47/100,
    10/29 < D < 11/20.

The full original K4-free problem remains open.

## 2. Fractional conventions and basic cuts

Use the normalized core measure of the earlier proof. Let h_A,h_B be unordered core edge masses of fractional complementary parts, and s the core mass in A. The full side costs are

    E_A = p² h_A + p s (1/2-p s),
    E_B = p² h_B + p(1-s)(1/2-p(1-s)).

Write L=1/p-2>=0, b(p)=p(1-p)/4. For p<=1/2 every s in [0,1] permits the hub to fill the sides to half. Equal side costs are equivalent to augmented-degree balance:

    integral_A (d(v)+L) = (rho+L)/2.

This identity holds for fractional assignments by linearity of the difference of the two edge masses. Uniform split gives F0=b(p)+p² rho/8; putting all the core on one side gives G0=p/2-(1-rho/2)p². By Mantel rho<=1/2. For p<=3/10, F0<=F0(3/10,1/2)=93/1600=0.058125<C (monotonicity). p=0 is trivial.

## 3. Maximum-degree neighborhood with exact augmented balance

Take a vertex of maximum weighted degree D and its independent neighborhood N. Let M be the total edge mass between N and its complement. Since every degree is <=D, the complement's degree mass is <=D(1-D), hence M>=rho-D(1-D). By Mantel on the complement, M>=rho/2-(1-D)^2/4. The upper bounds follow from the independent neighborhood and the degree cap. In summary,

    max(0,rho-D(1-D),rho/2-(1-D)^2/4) <= M <= min(D²,rho/2).

Let A0=(rho+L)/2 and N0=rho/2-M+L(1/2-D). If N0<=0 the independent neighborhood has at least half the augmented degree mass, so a fraction of it alone gives equal full costs and each is <=1/16. Otherwise choose all of N and the fraction

    t = N0/(N0+A0)

of every vertex outside N. This is feasible and exactly augmented-balanced. In particular 0<=t<=1/2, since N0<=A0. The core mass is s=D+(1-D)t. Its internal edge mass is t M+t²(rho/2-M). Substitution of the balance relation gives

    h_A = rho*t*(1-t)/2 + L*t*(1/2-s).

Therefore the normalized full cost is

    E_A/p² = h_A + s(1+L/2-s)
           = D(1-D)+LD/2 + B*t - Q*t²,
    B = rho/2+(1-D)(1-2D)+L(1-3D/2),
    Q = rho/2+(1-D)²+L(1-D).

This quadratic is concave when Q>0. Degenerate parameters may be handled by the basic cuts, or skipped by the interval test. The unknown cross mass M is confined by the exact inequalities above; they bound t without assuming regularity, minimum degree or a particular homomorphism.

## 4. Sparse-half correction for independent-heavy joins

Apply Razborov's 27/1024 sparse-half theorem as in the earlier proof. Label the sparser core half A, with edge mass z<=h=27/1024; B has mass z+delta, with 0<=delta<=min((D-rho)/2,rho/2). If D>=1/2, choose the half inside the independent maximum-degree neighborhood, so h may be replaced by zero. Move a fraction t of every vertex of B to A, leaving core mass (1-t)/2 in B and adjusting the hub to keep the full sides balanced.

Initially E_B-E_A=p² delta; the augmented degree mass of B is (rho+L)/2+delta. Hence

    t=delta/(delta+(rho+L)/2)

equalizes E_A and E_B, with no restriction from the hub since p<=1/2. The remaining B internal core edge mass is (1-t)²(z+delta), and its hub cost is p(1-t)/2*(1/2-p(1-t)/2). Use delta=((rho+L)/2)t/(1-t) and z<=h to obtain

    E_A=E_B <= b(p)+p²[h + B_s*t - Q_s*t²],
    B_s=rho/2+L/4-2h,
    Q_s=(rho+L)/2+1/4-h.

This is concave; maximize it over t between zero and the upper bound obtained by substituting the degree-imbalance upper bound into the formula for t. Notice that the transfer direction is reversed from the core-heavy case in the preceding manuscript.

## 5. Exact continuum certificate

[lightcert.cpp](../sims/lightcert.cpp) (blob a30f7f09578918dbf085dfe83925d6c8696153f1) uses the same fixed-point outward integer interval operations as heavycert.cpp. Qgrid=2^40; endpoints of all rational roots are rounded outward and each box is subdivided into two closed children at the integer midpoint. It covers the six domains of section 1, intersected with 3/10<=p<=1/2 and 0<=rho<=min(D,1/2), 0<=D<=1. For D<=10/29 use rho<=D to restrict the rho upper endpoint. p<3/10 is already analytic. Leaf acceptance uses only these upper bounds:

* F0: b(p) increases for p<=1/2, so evaluate upper b at p_hi and p²rho at their upper endpoints.
* G0: upper bound rho and maximize the resulting concave quadratic on the p interval.
* Neighborhood: discard if no M interval remains. The upper bound on D(1-D) uses its maximizing point 1/2 clamped to the D interval. The other lower and upper bounds on M follow by monotonicity of the displayed formulas. Enclose N0 and A0. If upper N0<=0 the independent cut suffices. Otherwise require lower A0>0 and enclose t by max(0,N0_lo)/(max(0,N0_lo)+A0_hi) and N0_hi/(N0_hi+A0_lo), intersected with [0,1/2]. This is safe because t increases with N0 and decreases with A0. For the nonnegative quadratic cost, upper bound its constant and linear coefficients, lower bound its positive quadratic coefficient, and maximize on the enclosed t interval. Multiply the upper bound by p_hi². Any N0<=0 portion of such a box already has cost <=1/16.
* Sparse-half correction: upper bound delta by min((D_hi-rho_lo)/2,rho_hi/2); use lower A0>0 to upper bound t, and maximize the concave quadratic using upper linear and lower positive quadratic coefficients. Use h=0 only if the entire box has D>=1/2, otherwise 27/1024.

The helper qmax encloses the maximum of b*t-a*t² for fixed b and positive a on a closed interval with nonnegative t: if b<=0 the left endpoint maximizes; otherwise the vertex b/(2a) is bracketed, and the maximum is evaluated at the correct endpoint if the vertex is provably outside, or at the unrestricted vertex otherwise. This gives an upper bound even when the vertex enclosure straddles the interval boundary. The exact threshold is the lower rounded endpoint of C. No floating-point acceptance is used. Division is only done with a strictly positive denominator; failure or exhaustion is explicit. Fixed-point values and products fit their signed 64/128-bit types (the only unrestricted vertex evaluation can be used when the vertex is close to the finite t interval, while division itself checks representability). All accepting leaves are mathematical enclosures, not sample values.

Reproduce from the problem directory:

    g++ -std=c++17 -O3 sims/lightcert.cpp -o /tmp/lightcert
    for i in 1 2 3 4 5 6; do /tmp/lightcert "$i"; done

Exact results 2026-12-07 (GCC C++17 -O3):

| Domain | Nodes | Empty | F0 | G0 | Neighborhood | Sparse correction | Depth | Fail |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| rho<=8/25 |125241|2|496|8108|53740|275|38|0|
| D<=10/29 |487|0|24|109|1|110|26|0|
| D>=11/20 |19253|12|42|981|8548|44|29|0|
| p<=2/5 |397773|0|985|3253|193071|1578|32|0|
| p>=19/40 |1323|12|0|270|363|17|24|0|
| rho>=47/100 |7521|96|2|306|3275|82|26|0|

There are 275,802 terminal boxes across six roots and 551,598 nodes (2*leaves-6); zero failures. Fractional-to-finite rounding is exactly the O(n^(3/2)) argument in [core-heavy-high-degree-agent90.md](core-heavy-high-degree-agent90.md), using independent assignments, Chebyshev and O(sqrt(n)) balancing moves. The interval proof and reductions are not Lean-formalized end-to-end. Earlier JoinScalar.lean checks the basic fixed-point arithmetic magnitude; no new Lean declaration is claimed for this checker.

## 6. Remaining research

The six ranges above are genuinely proved by the continuum check, but the parameter-only constructions do not cover the entire remaining intermediate domain. For example, numerical optimization of the four relaxed upper bounds (not a graph counterexample) finds values slightly above C around p=.43, rho=.39, D=.46, and around p=.414,rho=.355,D=.375. More information about degree distributions, neighborhood pair overlaps or the structure of near-regular dense triangle-free graphs is needed. The numerical estimates are not certified extrema and are not lower bounds on the actual graph optimum. The proof author has requested independent review of the analytic and exact-certificate bridges. No original-problem count increment.
