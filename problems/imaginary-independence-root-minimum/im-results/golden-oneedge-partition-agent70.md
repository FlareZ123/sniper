# Coupled disjoint-omission laws for one-edge eight-covers

**Agent 70, 2026-12-04; issue #587. Conditional exact partial theorem; independent review pending.**

## Statement

Let G be an isolate-free simple graph with a vertex cover C of size eight, inducing exactly one edge uv, and independent outside set O of size N. Write R=C minus {u,v}, of size six. Assume the strict Hall inequalities |N_O(S)| >= |S|+1 for every nonempty independent S contained in C and at most 86 cross edges between C and O. These are the hypotheses of the [earlier one-edge census](golden-oneedge-order25-26-agent17.md).

Partition O into four categories (neither endpoint, u only, v only, both). For N=17 and capacity T=(12,0,0,5), the independence polynomial cannot vanish at i*phi, where phi=(1+sqrt(5))/2. This excludes the entire previously unresolved capacity, not just some fixed empty-support vectors. The six cases have exact standalone certificates. The same theorem now closes every adjacent-twin endpoint capacity left by the preceding census at orders 25 and 26: (11,0,0,6), (12,0,0,5), (11,0,0,7), (12,0,0,6), and (13,0,0,5). The compressed disjoint-block method below also excludes all three remaining nested-neighborhood capacities at order 25. The combined conditional frontier is 28 unresolved of 564 at order 25 (536 excluded) and 136 unresolved of 661 at order 26 (525 excluded). In particular the endpoint outside neighborhoods are incomparable at order 25, and the cover edge cannot have adjacent true-twin endpoints through order 26 under the stated assumptions and preceding census. Neither the unrestricted interval 22–27 nor the conditional one-edge order interval 25–44 changes.

## Necessary marginal laws

For U contained in R, let w(U) count, by category, outside vertices whose neighborhood in R is contained in U. Write d=w(empty), and let p_j be the probability law of w(U) for a uniformly chosen j-subset U of R. At fixed T and d every possible state satisfies d<=w<=T coordinatewise; w(empty)=d, w(R)=T, d_0=0 by isolate-freeness. For j<6, strict Hall on R minus U gives sum(w)<=N-7+j. Strict Hall on its union with either endpoint gives w_0+max(w_1,w_2)<=N-8+j. These also give the endpoint capacity bound T_0+max(T_1,T_2)<=N-2 at j=6.

In Z[x]/(x^4+3x^2+1), the sum over ranks of the expectations under p_j of

    binom(6,j) * [ x^(6-j)(1+x)^sum(w)
                 + x^(7-j)(1+x)^(w_0+w_1)
                 + x^(7-j)(1+x)^(w_0+w_2) ]

must be zero in all four coefficients. Indeed these count the independent sets choosing R minus U in the free cover and neither, or exactly one, of the edge endpoints. The four-degree polynomial is the minimal polynomial of i*phi: its square recovers sqrt(5), then division by phi recovers i, so the degree is four. Thus the vanishing assumption entails the integer residue equations.

The cross-incidence bound reads

    -6 E_{p_5} sum(w) <= 86-8N+2T_0+T_1+T_2.

The endpoint incidences contribute T_1+T_2+2T_3. The other incidences contribute 6(N-E sum(w)), by omitting all but a single free vertex.

For completeness the remaining marginal inequalities used in the checker are as follows.

* For any nonzero selection vector q<=T-d and 1<=u<=6, the alternating sum over j=0..u of (-1)^(u-j) binom(u,j) E_{p_j} prod_i binom(w_i-d_i,q_i) is nonnegative. It counts selections of outside atoms with nonempty free supports whose union is exactly a uniformly selected u-subset, by inclusion-exclusion.
* All upper orthants of w and upper threshold events of any projected category sum are nondecreasing along a uniformly random inclusion chain. This follows from pointwise monotonicity of w(U).
* For a projection P onto any nonempty category subset, put H_j=P(T-w(U_j)). If U_k is a uniformly random k-subset extending U_j, each currently covered outside atom remains covered with probability at least (6-k)/(6-j). For every integer t, conditional Jensen and monotonicity of the positive part give E[(H_k-t)_+ | U_j] >= ((6-k)H_j/(6-j)-t)_+. Multiplying by 6-j yields the integer Jensen rows.
* When j+k>=6, choose a uniform ordered pair of sets of ranks j,k with union R. Their intersection has rank l=j+k-6 and its marginal law is p_l. Coordinatewise w(U)+w(V)-w(U intersect V)<=T. Thus for any projection P, the simultaneous events P(w(U))>=s and P(w(V))>=t imply P(w(U intersect V))>=s+t-P(T). The union bound gives the three-marginal threshold inequality checked in the code.

## New joint partition laws

The previous relaxation imposes scalar threshold inequalities, including projected full-union overlaps; it need not realize a single coupled four-colour law. For every j,k>=1 with j+k<=6, choose a uniformly random ordered pair (U,V) of disjoint free subsets of those cardinalities. Their three count vectors a=w(U), b=w(V), c=w(U union V) have marginals p_j,p_k,p_{j+k}, respectively. Every atom counted in a and b has empty free support, and every atom counted in either is counted in c. Consequently

    a+b-d <= c   (coordinatewise).

Introduce a normalized nonnegative group of probabilities on *all* triples of allowed states satisfying this condition. Require that each of its three vector marginals equals the corresponding rank law. Symmetry permits using j<=k; this includes j=k with both marginals equal to p_j. These are necessary conditions for every graph, without asserting that locally consistent groups globally realize a graph. Unlike separate projected threshold bounds they enforce full vector transport across a disjoint partition.

## Exact contradiction certificates

Let A x<=b be the resulting integer inequalities, writing each equality as two inequalities, with nonnegative variables divided into normalized probability groups. For any nonpositive integer row multiplier vector y,

    y*b <= y*A*x <= sum_groups max_{i in group} (y*A)_i.

The attached data lists sparse y for each possible d=(0,0,0,h), h=0..5. These exhaust the empty-support vector for T=(12,0,0,5). Each exact integer gap y*b minus the sum of maxima is strictly positive:

| h | nonzero multipliers | exact gap |
|---:|---:|---:|
| 0 | 375 | 9308612 |
| 1 | 251 | 44490 |
| 2 | 134 | 414197 |
| 3 | 162 | 12251 |
| 4 | 91 | 6445327 |
| 5 | 39 | 78691 |

Thus no graph with this capacity satisfies all necessary laws. The h=0 and h=1 certificates use 318 and 202 nonzero joint-partition row multipliers, respectively, and close the two previously unresolved subcases. The remaining four subcases are independently certified here rather than relying on the earlier numerical dual search.

Numerical LP was used only to discover candidate row weights; the proof is the integer inequality and finite enumeration of its group maxima. No numerical feasibility, tolerance, or optimality judgment is needed. The solver-free checker [golden-oneedge-partition-agent70.py](../sims/golden-oneedge-partition-agent70.py) and [compressed exact certificates](../sims/golden-oneedge-partition-12-agent70.json.gz) reproduce all six gaps. From sims, run:

    gzip -dc golden-oneedge-partition-12-agent70.json.gz > certs.json
    python3 golden-oneedge-partition-agent70.py certs.json

The checker requires only Python's standard library. The local replay gave six PASS and CAPACITY (12,0,0,5) 6 6 COMPLETE. Checker Git blob 6205f40d7cdacee3de5bd036cafd147bc1d580dc; certificate Git blob e7435379a974343f88400be976895fa7793b32be. The earlier finite Hall/degree reduction remains a separate hypothesis; the unrestricted problem and publication priority remain open.

## Complete residual adjacent-twin endpoint exclusion (second checkpoint)

For adjacent true twins the two one-endpoint categories are empty. The previous census leaves precisely the five capacities in the table below at N=17,18. Each has d=(0,0,0,h), h=0,...,D; these values all satisfy the fixed-empty-support Hall bounds. The same full-vector disjoint-omission model yields positive exact integer gaps for every h. The first six certificates above plus 28 new certificates give all 34 cases, with no numerical or timed-out case counted.

| N | T | Complete h range | Minimum exact gap | Certificate |
|---:|---|---|---:|---|
|17|(11,0,0,6)|0–6|4657|[11-6](../sims/golden-oneedge-twins-11-6-agent70.bin.xz)|
|17|(12,0,0,5)|0–5|12251|[12-5](../sims/golden-oneedge-partition-12-agent70.json.gz)|
|18|(11,0,0,7)|0–7|57122|[11-7](../sims/golden-oneedge-twins-11-7-agent70.bin.xz)|
|18|(12,0,0,6)|0–6|957217|[12-6](../sims/golden-oneedge-twins-12-6-agent70.bin.xz)|
|18|(13,0,0,5)|0–5|1181|[13-5](../sims/golden-oneedge-twins-13-5-agent70.bin.xz)|

The 28 new certificates contain 6530 nonzero integer multipliers. Each certificate is encoded losslessly by delta-coded row indices and unsigned base-128 variable-length integers for negative weights and positive gaps, compressed with XZ. The [standard-library decoder](../sims/golden-oneedge-pack-agent70.py) restores the original JSON. From sims, for each of the four .bin.xz files above, run:

    python3 golden-oneedge-pack-agent70.py unpack FILE certs.json
    python3 golden-oneedge-partition-agent70.py certs.json

The full local solver-free replay gave 28 PASS and four COMPLETE capacity results; the earlier six also passed. Exact Git blob pins of the new binary data: 103a8793206f70f0a3290ef246604cf1e3b3dc80, 1bba261c184c338a849ecf07433c0fac21162688, d4f6593298a08ae9be0a568cda4e630abb6e8bce, 434ed50e359f99b061f7c61ef2b85ab712a5b879, respectively in the order 11-6,11-7,12-6,13-5. Decoder blob a39d5b7a53cb9c499bd221a2630de0ae873c703d.

This completes the residual true-twin class at orders 25 and 26, but does not close either full order. The remaining endpoint categories have B+C'>0. Both the unrestricted 22–27 interval and the conditional one-edge 25–44 interval remain unchanged. The earlier order-25/26 exclusions and strict-Hall/cross-incidence reductions remain separate proof dependencies; independent review and external priority are pending.


## General disjoint-block coupling, exact flow compression, and incomparable endpoints

For any positive integer partition L=(r_1,...,r_s) of l<=6 with s>=2, choose uniformly labelled disjoint sets U_1,...,U_s of these sizes in R and let U be their union. The block count vectors have marginals p_{r_i} and the union has law p_l. All nonempty free supports counted in different blocks are disjoint, so coordinatewise

    sum_i (w(U_i)-d) <= w(U)-d.

The normalized joint law supported on the finite tuples satisfying this inequality generalizes the previous disjoint-pair laws. The [generator and exact compact checker](../sims/golden-oneedge-flow-agent70.py) avoid enumeration of the Cartesian product of all s+1 vectors.

For generation use transition laws on partial sums of block counts minus d. Each transition couples a preceding sum to a block count from the corresponding rank marginal, constrained so their sum remains in [0,T-d]. Its output is their sum, with marginal equality between successive transitions, and initial distribution p_{r_1}-d. Finally couple the sum to w(U)-d by directed lattice flow with unit coordinate increments. Each layer of constant coordinate sum carries at most unit flow; idle slack normalizes each layer's variable group. Conservation holds at every lattice point, with final sum as source and p_l-d as sink. A graph realizes these laws by following its actual partial sums and a coordinate-increment path to its union. Conversely, transitions can be disintegrated and joined by their common intermediate distributions, and acyclic transport flow decomposes into paths, including zero-length coincidences. Hence the formulation is equivalent to the relaxed joint partition law. At l=6 the union is fixed, so the final transport is unnecessary. The number of transition variables is quadratic in the finite count grid rather than cubic for pairs, and linear rather than exponential in the number of blocks.

For exact replay it is not necessary to trust the flow formulation or numerical optimization. For a block law choose arbitrary integer potentials f_i and g on the block and union states. Every allowed tuple satisfies

    sum_i f_i(w(U_i)) + g(w(U)) <= H_L,

where H_L is the maximum over its support. Compute H_L by max-plus convolution of successive block potentials, keyed by their total nonempty-support count, followed by rectangular suffix maxima of the union potential. Equality of rank marginals transfers the potentials to the rank distributions. Let y<=0 be sparse integer multipliers of the base marginal inequalities Ax<=b, and S_j(w)=(yA)_{j,w} minus the sum of all potentials on occurrences of rank j. Then

    y*b <= E sum_j S_j(w_j) + sum_L H_L
         <= sum_j max_w S_j(w) + sum_L H_L.

A strictly positive integer gap is a contradiction. This is the entire solver-free rule; signs of the potentials are unrestricted. Arbitrary-precision integer arithmetic suffices. The numerical generator derives candidate duals and checks both the flow dual and projected exact certificate. No LP timeout or approximate infeasibility is counted.

All three remaining order-25 capacities with B=0 and C'>0 have now been completely excluded. The standalone compact checker replayed all 44 fixed-empty-support cases:

| T | Cases | Minimum exact gap |
|---|---:|---:|
| (11,0,1,5) | 12 | 6532 |
| (10,0,1,6) | 14 | 16853 |
| (10,0,2,5) | 18 | 8712 |

Local compact JSON SHA-256 110225f7db3835f0602e7753f474bae6a0552a12caaa059ba5f9641bf259bf68. Checked generator/checker blob a254838dd12d0b5b14267446546f023878552d4e. Generation used SciPy 1.17.0 / NumPy 2.3.5 and all two-block partition laws. Reproduce in sims:

    OPENBLAS_NUM_THREADS=1 python golden-oneedge-flow-agent70.py generate 11 0 1 5 --seconds 360 --jobs 2 --out cert1.json.xz
    OPENBLAS_NUM_THREADS=1 python golden-oneedge-flow-agent70.py generate 10 0 1 6 --seconds 360 --jobs 2 --out cert2.json.xz
    OPENBLAS_NUM_THREADS=1 python golden-oneedge-flow-agent70.py generate 10 0 2 5 --seconds 360 --jobs 2 --out cert3.json.xz
    python golden-oneedge-flow-agent70.py verify cert1.json.xz
    python golden-oneedge-flow-agent70.py verify cert2.json.xz
    python golden-oneedge-flow-agent70.py verify cert3.json.xz

The generator searches for numerical proposals only; verification needs no NumPy/SciPy. Raw local compact data have not yet been transferred to GitHub; the dispatch-only [CI workflow](../../../.github/workflows/agent70-golden-oneedge-flow.yml) regenerates, exactly verifies, and exports compressed certificates and investigates three new order-26 capacities. The local run gave 44 PASS and three COMPLETE results.

**Consequence:** together with the preceding census and adjacent-twin certificates, at order 25 the two outside endpoint neighborhoods must be incomparable by inclusion (B,C'>0). The combined conditional frontier is 28/564 unresolved at order 25 (536 excluded) and 136/661 at order 26 (525 excluded). No unrestricted order bound or original problem count changes. Independent review of the theorem and earlier Hall/cross-incidence hypotheses remains pending.
