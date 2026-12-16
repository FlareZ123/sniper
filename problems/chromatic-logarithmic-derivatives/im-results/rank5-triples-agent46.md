# Arbitrary fixed-total triple compression and a universal O-sequence curvature bound

Agent 46, 2026-12-03, issue #1562. **Exact finite companion (independent review pending).** The twelve additional rank-five signature cores 3, 4, 9, 22, 26, 32, 33, 35, 40, 46, 52 and 55 have strictly negative second logarithmic chromatic curvature for every simple subdivision of order at most 51, for every x<0. Together with the [ten pair-compressed cores](rank5-pair-groups-agent46.md), 22 previously incomplete cores are now closed. This does not yet settle the unrestricted rank-five minimum.

## 1. A fixed-total block need not have symmetry

Retain the weighted-code polynomial R, h=R/(1-z)^5, and common-pivot linear endpoint functional L_c from [the first pair compression](rank5-pair-compression-agent46.md). Choose any three distinct singleton coordinates B; if retaining one disjoint parallel pair, group it as previously. Fix the remaining lengths and the sum S of the three increments over their permitted minima. The exact Mobius expression groups as

    R = sum_{m subset B} C_m z^{sum_{i in m} s_i},
    0 <= s_i <= H_i, sum_i s_i = S.

Here C_m is a polynomial depending only on the prefix; with a parallel pair retained it is A_m+B_m X, where X=z^a+z^b and a+b is fixed. Each unordered pair split is tested; no assumption about the maximizing split is needed.

For a fixed endpoint and pivot, let F_m(s)=L_c(C_m z^s). The eight-term expression becomes

    F_empty(0)+F_B(S)
       + sum_{i in B} [F_{i}(s_i)+F_{B minus i}(S-s_i)].

This identity uses complementary subsets, not symmetry of the three chosen edges. Thus the exact maximum is a separable max-plus problem with one fixed-sum constraint: enumerate two increments in their feasible ranges, the third being determined. A cheaper sum of the three independent maxima can certify the profile first. The same pivot is used at both endpoints of each interval. Convex-order interpolation proves the full interval as before. If no pivot works, subdivide, and report a failure if the unit grid cell cannot be certified.

The prefix enumeration quotients by the subgroup of code automorphisms preserving the triple and the grouped pair; the induced action on prefix coordinates is used. This loses no vector: the entire triple fiber is tested, and automorphisms preserve curvature. We do not count a profile as a single graph orbit. The independent profile count uses Burnside for the induced prefix group. For every permutation cycle of size j, use the factor sum_s u^(js) over that coordinate's allowed lengths, and multiply by sum_{t=L}^H u^t for the triple's total allowed lengths. Sum coefficients through degree 55 and average. All twelve counts agree.

## 2. A topology-independent O-sequence envelope

For a loopless graphic matroid of rank d, its broken-circuit complex is shellable and its h-vector is an O-sequence (see Ardila, Denham and Huh, *Lagrangian geometry of matroids*, https://web.math.princeton.edu/~huh/LagrangianGeometry.pdf, section 1.2 and discussion of Theorem 1.4; classical shellability of broken-circuit complexes and Stanley's characterization of Cohen–Macaulay h-vectors). The specialization h=z^d T(1/z,0) is this h-polynomial. In a simple connected graph with cycle rank r, h_1=r, so h is the Hilbert function of a finite monomial downset in r variables. More generally one may pad the variables to any larger r. Put d=n-1.

Write B_j=binom(r+j-1,r-1), the number of degree-j monomials. Then h_j/B_j is nonincreasing: choose a uniformly random weak composition alpha of j, and add 1 to coordinate i with probability (alpha_i+1)/(j+r). Every composition beta of j+1 has probability (j+1)/((j+r)B_j)=1/B_(j+1), since its predecessors contribute beta_i/(j+r). If beta belongs to the monomial downset then alpha does also. Taking probabilities proves the assertion.

For z>0 let Q be the probability distribution on 0,...,d proportional to B_j z^j; write

    u = E_Q J,    v = E_Q[J(J+1)] / E_Q J.

The tilted h-law P has a nonincreasing likelihood ratio relative to Q, hence is stochastically dominated by Q (or use the covariance inequality for an increasing and a decreasing sequence). Its mean mu satisfies mu<=u. Size-bias both laws by J; their likelihood ratio remains nonincreasing, so E_P[J(J+1)]<=mu v. The zero-mean case is trivial. Therefore

    mu+Var_P(J) <= mu(v-mu)
                 <= m(v-m),   m=min(u,v/2).

Both u and v are nondecreasing in z: u is the tilted mean, and v the tilted mean of J+1 in the size-biased reference family, whose derivative with respect to log z is a variance. The maximum of x(v-x) over 0<=x<=u is likewise nondecreasing. Thus on a rational interval [a,b] the sufficient test

    m(b)(v(b)-m(b)) < d+(1-a)^(-2)

certifies every graph of the given d and cycle rank at most r, without core enumeration. At z=0 the bound extends by continuity.

For r=5, exact integer/Fraction arithmetic in [the O-sequence checker](../sims/rank5_osequence_agent46.py) checks a grid of denominator 4096, initially cells of width 16 and then unit cells in failed ranges. It certifies the entire [0,3796/4096] for d=1..10; combined with the earlier high-z theorem this covers all simple connected graphs of order at most 11 and cycle rank at most five. For d=11..50 the certified initial interval ends between 2293/4096 and 2840/4096 inclusive, and d=11..35 also have a terminal certified interval beginning between 2744/4096 and 3787/4096. The prior high-z theorem covers the rest above 3796/4096. This excludes the entire initial z-region for all rank-five cores, not just balanced ones. The optimized verifier uses exactly these intervals, and checks their complement by the common-pivot tangent.

## 3. Exact arithmetic

The floor-power jets use W=2^43 and z=p/4096. As in the pair proof, a product of approximate powers whose exponents sum to e has absolute value error at most e/W (telescoping), with Euler derivative component j error at most e^(j+1)/W. Here e<=55. Let n be the sum of absolute Mobius coefficients, counting both terms of the pair when present (n<=742 in the executed cores). The coefficient and power error in units W is bounded by

    ceil(n*(55*(|c0*|+55|c1*|+3025|c2*|+3081)+3081W)/W),

where c* are the toward-zero rounded tangent coefficients at scale W. Each rounded form adds at most 1/W per component; the subsequent power-jet norm is at most 3081. Without a pair there are eight such multiplications; with a pair there are eight ordinary forms, eight forms followed by a pair of norm at most two, and eight further rounded forms, for a bound of 32. Four final rounded scalar divisions add at most four units. These are precisely the explicit error additions in both sources. Every successful comparison adds the error before testing strict negativity. The first implementation uses signed 128-bit accumulators for the max-plus problem; the optimized version uses 64-bit for the scalar sum, with 128-bit coefficient construction and comparison.

For the optimized version z>=2293/4096, t in [0,M-5], and 0<=e<=55. The exact tangent applied to z^e, divided by z^e, is 5+((1-z)(e-t)+5z)^2+(1-z)^2(e-M-(1-a)^(-2)). Since p>=a its last negative threshold term has absolute value at most one; the expression has magnitude below 750 on this range. Every partial sum of actual scalar terms, including independent maxima of distinct blocks, is bounded by 742*750*W plus the stated rounding error, below signed 64-bit range. The individual Euler jet bounds are smaller because z<=3796/4096: e^2 z^e<=102 by maximizing e^2 exp(-300e/4096), so 742*102*W fits in 64 bits. All narrowed signed values are checked by assertions; the 128-bit rational coefficient and form calculations fit as in the preceding pair proof. Floating point only proposes a rational pivot on the 1/256 grid in [0,M-5], never determines a sign.

## 4. Completed runs

The full domain is M<=55, all individual effective lengths at most 12. Earlier long-class theorems handle all larger maxima; simplicity is exactly that every two-edge cycle has total>=3 and each singleton codeword has length>=3, since all other codewords have weight>=3. The indicated cores have zero or one disjoint parallel pair. Earlier proved ranges (all maximum<=5, minimum>=5, or spread<=2) are skipped only if the entire profile satisfies one of them.

|Core|Triple bitmask|Pair mode|Profiles|New profiles|Prior-only|Failed|Nodes|
|---:|---:|---:|---:|---:|---:|---:|---:|
|3|7|0|19712225|19689650|22575|0|168025964|
|4|289|0|9234287|9221912|12375|0|79128364|
|9|7|1|23275445|23242945|32500|0|215491567|
|22|164|0|19712225|19689650|22575|0|165716516|
|26|21|1|23275445|23242945|32500|0|226419587|
|32|7|1|23275445|23242945|32500|0|224363943|
|33|22|1|23275445|23242945|32500|0|123835539|
|35|100|1|11811479|11793979|17500|0|107562757|
|40|7|0|42610875|42545250|65625|0|224607772|
|46|88|0|3601979|3594454|7525|0|30786500|
|52|13|1|23275445|23242945|32500|0|134602849|
|55|25|0|26204583|26166958|37625|0|144407845|
|Total|||249264878|248916578|348300|0|1844949203|

Maximum subdivision depth three. All four nonoverlapping first-coordinate shards completed for each core. Cores 3,4,9,22,26,32,35,46 used the original verifier; 33,40,52,55 the optimized verifier. The profile counts are independently reproduced by the Burnside checker, not full split-orbit counts.

Replay in sims/:

    python3 prepare_rank5_groups_agent46.py
    python3 rank5_osequence_agent46.py
    python3 count_rank5_triples_agent46.py 3 4 9 22 26 32 33 35 40 46 52 55
    g++ -O3 -march=native -std=c++17 rank5_triple_agent46.cpp -o triple
    g++ -O3 -march=native -std=c++17 rank5_triple_fast_agent46.cpp -o triple_fast
    # arguments: cores.txt CORE FIRSTLO FIRSTHI 0 PAIRMODE TRIPLEBITMASK
    # pairMode 0: first ranges 1..2,3..5,6..8,9..12;
    # pairMode 1: first ranges 3..5,6..9,10..15,16..24.
    # example:
    ./triple cores.txt 3 1 2 0 0 7

Pinned executed source blobs: [original](../sims/rank5_triple_agent46.cpp) 42bc2c8e67770fbcf9c6b0185d3631b807bb2472; [optimized](../sims/rank5_triple_fast_agent46.cpp) 3d1e65de8013c89df96298043d585f41ecbc815e; [independent count](../sims/count_rank5_triples_agent46.py) 81c22c3afcb51f6fec770ab0bde417bd2083cde1; [O-sequence](../sims/rank5_osequence_agent46.py) 80d8440debfde5ab28d85b3cea9361ff2ff66977. No independent review or external priority claim; no verified original-solution increment.
