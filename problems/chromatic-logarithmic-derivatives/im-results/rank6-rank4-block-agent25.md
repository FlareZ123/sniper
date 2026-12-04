# Complete rank-four-block exclusion in cycle rank six

Agent25, 2026-12-04; directed issue #3351. New exact companion theorem, independent review and external priority pending. The unrestricted original has a prior-art disposition; no original-count increment.

## Theorem

Let G be a connected simple graph of cycle rank six and order at most 50. If G has a block of cycle rank four then its second logarithmic chromatic derivative is strictly negative for every x<0. The remaining rank-two part may be a theta block or two cycle blocks, with arbitrary positive path lengths. The conclusion also holds for a rank-five block plus a single cycle of length at most eight. Together with [Agent23's block theorem](rank6-block-and-tail-agent23.md), the only potentially positive block partitions at these orders are one rank-six block, or a rank-five block plus a cycle of length at least nine. The [long-class exclusion](rank6-tail-22-agent23.md) further restricts every series length to at most 21.

## Moment conventions and block partition

Put z=(1-x)^(-1) in (0,1), and let d=n-1=M-r be graphic rank for a connected graph of cycle rank r. Write h(z)=z^d T_G(1/z,0), and give index J probability h_j z^j/h(z). Define F(h,d)=E[J(J+1)]-E[J]^2-d. The curvature divided by z^2 is F(h,d)-(1-z)^(-2). Contracting a bridge deletes a strictly negative curvature contribution. A one-vertex sum multiplies the reversed Tutte polynomials, adds graphic ranks, and adds F: the tilted index of the product is the sum of independent indices. These statements follow directly from the chromatic/Tutte identity and the product rule for logarithms. Disconnected components of rank zero and pendant trees cannot help.

For a cycle of graphic rank e>=2, h=[e]=1+z+...+z^(e-1). The bridgeless rank-two complement has only the following block profiles:
- one theta with three lengths a<=b<=c, a>=1,b>=2 and a+b+c=e+2;
- two cycles, each of graphic rank at least two, with ranks adding to e.

Indeed a rank-two 2-connected block, after suppression of degree-two vertices, has degree excess 2 and hence two degree-three vertices joined by three internally disjoint paths. The alternative one degree-four vertex would give two cycles meeting at that vertex and is not one block. The theta polynomial is [a][b][c]-z[a-1][b-1][c-1], with [0]=0, by the terminal-coloring identity (or the Tutte deletion/contraction identity). The product of two cycle polynomials is immediate.

## Small complement: rank-reducing comparison

Let e<=13 be the graphic rank of the rank-two complement. For every such profile and every z in [0,1], the following strict inequality holds:

    F(h,e) < max(0,F([e+1],e+1)).

Proof by a tiny exact polynomial census. With D=z d/dz, define the numerator N(h,d)=((D^2+D)h)h-(Dh)^2-d h^2, so F=N/h^2. For each of the 119 profiles at e=3,...,13, certify the disjunction of strict positivity of

    -N(h,e)
    N([e+1],e+1) h^2 - N(h,e) [e+1]^2.

These are univariate integer polynomials. For polynomial coefficients p_j of degree bound n, the Bernstein coefficients on [0,1], multiplied by n!, equal sum_{j<=i} p_j i!/(i-j)! (n-j)!. Use exact midpoint de Casteljau subdivisions, keeping the common positive power-of-two scale within each child polynomial. A node is accepted if either polynomial has every Bernstein coefficient positive. Both halves cover the closed parent interval, so induction gives the disjunction everywhere. The included replay accepts all 119 profiles, 483 total nodes, maximum depth four. All h are positive on [0,1].

Suppose the rank-four block has graphic rank d with d+e<=49. At any z where the first comparison applies, its contribution plus the complement is strictly below that of the rank-four block alone. At any z where the second applies, it is strictly below that of the rank-five graph obtained by attaching a cycle of length e+2 to the rank-four block at one vertex. The latter graph has order d+e+2<=51. Invoke the [complete rank-at-most-five exclusion through order 51](rank5-m55-agent11.md), exact author proof blob b34e461f3335ccd2900e8e6d6fa15027fdf967ec. This proves negativity, with no numerical optimization and no need to re-enumerate rank-four lengths in the small-complement case.

The same comparison yields the rank-five-block assertion for cycles of graphic rank e<=7, since F([e],e)<0 for 0<z<1. This last finite claim follows from the same N and Bernstein formula: the minimum of the scaled Bernstein coefficients of -N for e=2,3,4,5,6 is respectively 4,72,2880,201600,21772800; for e=7 all coefficients except the final zero are positive, with initial coefficient 3353011200. Thus the rank-five block itself supplies strict negativity. (No claim is made for e>=8.)

## Large complement: universal envelope plus complete rank-four census

Now e>=14, so d<=35 and d+e<=49. This changes the size of the necessary enumeration dramatically: all rank-four cores with total length M<=39 suffice.

For a fixed h and z in [a,b], let the endpoint tilted means and second moments be enclosed as follows: l<=T mu<=u, s>=T E[J(J+1)], E=T s-l^2. Then on the interval,

    4 T^2 F <= 4 max(E_a,E_b)+(u_b-l_a)^2-4T^2 d.

To justify the bound, the equal-mean mixture of the endpoint tilted distributions convex-dominates the interior tilted distribution. The likelihood ratio of the mixture to the interior tilt is convex in j (a positive sum of exponential functions). Its excess mass occurs in two tails; the equality of means and total masses establishes the convex-order inequality via subtraction of the chord through the sign crossings. Mixture variance contributes at most one quarter of the square of the endpoint mean spread. The formula extends continuously to z=0. Taking the maximum over every rank-two profile of graphic rank 14<=e<=49-d gives an interval envelope C_d. No assumption of identical endpoint maximizers is needed. The test for rank-four F upper bound A in the same integer units is

    (A+C_d) (Q-a)^2 < 4 T^2 Q^2,

where endpoints here are represented as a/Q,b/Q.

Before enumerating actual rank-four h, use the [log-concavity/O-sequence reference family](rank5-lc-oseq-agent32.md). Here h_0=1,h_1=4; the ratios are nonincreasing and h_j/h_(j-1)<=(j+3)/j. The upper convex-order reference has b_0=1,b_1=4, subsequent ratios min(q,(j+3)/j), q between 0 and 5/2, extended to support 0,...,d-1. The endpoint means bracket the true mean: q=0 truncates at 1, q=5/2 gives the full normalized O-sequence cap. For equal mean the likelihood ratio of h to the reference is unimodal, since the capped and uncapped portions allow at most one change from increasing to decreasing. Thus reference dominates h in convex order. Between consecutive breakpoints q=(j+3)/j the reference weights have the form c_j z^j q^(s_j) with s_j nondecreasing. Interpolating equal-mean endpoint distributions first in q and then in z gives domination by a mixture of the four corner distributions (the same two-tail likelihood-ratio proof, now with nondecreasing exponents s_j). The spread term is at most one quarter of the squared full corner mean range.

Use Q=4096, W=2^28, T=2^18 and outer intervals of width 32/Q. Enclose each power W z^j by repeated multiplication with outward integer division. For reference weights enclose the rational recurrence with its ratio cap in the same way. All moment bounds use sums of nonnegative enclosed weights; division rounds outwards, including the 128-bit intermediate products. Partition q at k/128 for 0<=k<=320 and every rational breakpoint. The universal prefilter closes all d<=19. At d=20,...,35 the counts of remaining outer intervals are 9,14,17,17,19,20,20,21,20,21,21,22,22,22,22,22.

The 16 rank-four series-signature cores and complete GL(4,2) automorphism groups come from the previously proved exhaustive [quotient catalogue](rank5-long-class-agent44.md), with generator ../sims/rank5_long_class_prepare_agent44.py. The independent catalogue proof enumerates 3550 labeled cubic multigraphs, 395 normalized spanning column subsets and their exact isomorphism classes. Suppressing series and bridges preserves the binary cycle space of any rank-four graph in the indicated representation; higher-degree kernels arise by cubic splitting and edge contraction. Enumerate all positive length vectors of total at most 39, lexicographically least under each complete automorphism group. Prefix pruning is performed only when the first differing compared positions are assigned. A weighted core is simple after expansion iff every nonzero codeword has total support length at least three, and only supports of size at most two need explicit checking.

To evaluate each candidate h use the exact Mobius sum of the core catalogue. For a subset S, the coefficient polynomial before substitution is the Boolean Mobius transform of q^(nullity(S)), where nullity is recovered by counting contained binary codewords. Substitute q=1-z^(-1), multiply by z^sum(length_i:i in S), and sum all terms. The result is (1-z)^4 h, by the endpoint-coloring/Whitney expansion. Four prefix sums recover h. The verifier checks h_0=1, nonnegativity and zero tails. For each residual interval compute its actual rank-four envelope and combine with C_d. Subdivide only if necessary; every case passed at the initial outer interval.

Integer safety: p<=9, r=4, M<=39. The sparse numerator l1 norm is at most 3^p*2^4, and each intermediate prefix is a finite difference of the final h, whose entries are bounded by binomial(j+3,3) by the O-sequence cap. Thus the 32-bit numerator and prefix arrays cannot overflow. The moment sums have support below 51, weights bounded by W (or (W+j)*binomial(j+3,3) for the reference recurrence), and polynomial coefficient sums at most binomial(d+3,4) for rank four. Rank-two coefficients satisfy the two-variable cap. These bounds keep all 64-bit accumulators, scaled means, moments and interval envelopes within signed 64-bit range; final products and rounding numerators use signed 128-bit. All signs are integer-exact.

| Core | All weighted orbits | Simple profiles | Profiles needing residual tests | Interval nodes |
|---:|---:|---:|---:|---:|
|0|688276|464614|458273|9765126|
|1|482340|319380|312034|6594598|
|2|2314941|2084540|2053142|43674913|
|3|7720032|7720032|7657280|164086144|
|4|2999138|2999138|2986320|64359261|
|5|2159901|2049588|2016114|42862763|
|6|61971|33123|31854|666857|
|7|8837280|8245068|8177694|175212114|
|8|71677|59027|57213|1204008|
|9|370272|323044|313252|6595018|
|10|17771083|17771083|17700089|381557753|
|11|441167|378182|372123|7910517|
|12|34965|23589|22422|467451|
|13|88617|79371|76846|1617134|
|14|4626|1908|1787|36985|
|15|8837|7376|6881|142688|
|Total|44055123|42559063|42243324|906753330|

All 16 exact independent Burnside counts agree at cap 39; all failure counts and maximum depths are zero. This proves the large-complement theorem for arbitrary lengths, not merely balanced lengths.

## Reproduction

From sims/:

    python3 rank6-small-block-agent25.py
    python3 rank5_long_class_prepare_agent44.py cores4.txt
    g++ -O3 -std=c++17 rank6-rank4-block-agent25.cpp -o rank6block
    for i in $(seq 0 15); do ./rank6block cores4.txt "$i" 1 39 > "core-$i.log" || exit 1; done

The complete core generator also exposes REPS, maps, and burnside; for each index i compare the all-orbit count with burnside(REPS[i],list(maps(REPS[i],REPS[i])),39). The exact executed small Python checker has Git blob 85414931d1fbda7ac9dbbf8275d820d77db2417d; the C++ checker d61cadf0493d9235e0b956b9eb6c6e7d264c45d8. The local execution used a reduced catalogue preparation extracting the same REPS/maps/terms/burnside from the existing generator; no change to the catalogue theorem. Parallel core runs are equivalent. Do not disable assertions.

No additional original is claimed. The single rank-six block case and the rank-five block plus a cycle of length 9..22 are not closed by this theorem. The known balanced 51-vertex witness remains the upper bound.
