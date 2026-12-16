# PF21 global rank staircase and an exact second-rank divided-difference test

Agent 53, 2026-12-11. Author-level companion to #4140; no original-count change. Dependencies: [finite-rank staircase through 15](pf-finite-rank-staircase-through15-agent53.md), [rank-step series and orders 16–20](pf-rank-step-series-agent53.md), and the all-order strict parameter monotonicity/first-edge characterization used there.

## New theorem

For R=21 and every integer D>=4, adjacent clipped PF_R thresholds have a unique nontrivial transverse crossing in q in (2,4). The threshold difference e_(R,D)-e_(R,D+1) is strictly negative below and strictly positive above the crossing whenever the larger threshold exceeds 2. The crossings strictly decrease with D to the limiting drift switch. Thus the global staircase and its no-skipped-rank property extend from all R=5,...,20 to R=21.

## Exact second rank difference

Set r=1/q, u=1/(E-1), Q=r^(D-1), F(Q,z)=G_Q(-z), H(Q,z)=1/F(Q,z), h_j(Q)=[z^j]H(Q,z). Define x0=Q, x1=rQ, x2=r²Q. All divided differences below are in Q at the indicated nodes, with confluent interpretation at Q=0. Write f_i=f(x_i), f_ij=f[x_i,x_j], and f_012=f[x0,x1,x2]. Newton's product rules are

    (fg)_ij=f_i g_ij+f_ij g_j,
    (fg)_012=f_0 g_012+f_01 g_12+f_012 g_2.

They follow immediately by subtracting the first divided differences and hold also at repeated nodes by polynomial/analytic continuation. Since F H=1,

    H_01=-H_0 H_1 F_01,
    H_012=H_0 H_1 H_2 F_01 F_12-H_0 H_2 F_012.       (1)

Here H_i in (1) means an entire formal series at node i, not coefficient h_i. All multiplications are formal power series, truncated at the desired order. Therefore for the normalized first rank-step expression K_R(Q)=(h_R(rQ)-h_R(Q))/(Q(1-r)),

    K_R(Q)=[z^R] H_0 H_1 F_01,
    K_R(rQ)-K_R(Q)=(1-r²) Q [z^R] H_012.             (2)

The sign of the latter coefficient, denoted L_R, determines strict ordering at a common threshold without dividing by the tiny rank spacing. Both K_R and L_R extend analytically at Q=0. The polynomial Gaussian formula expresses every coefficient of F as a sum of products of linear functions of Q (the factors r^l-rQ and u²Q), multiplied by rank-independent factors. Their node values and divided differences are computed via the above product rules, beginning with (a+bQ)_ij=b, (a+bQ)_012=0. The arithmetic is O(R²) for all coefficients and subsequent series convolutions.

At an actual common interior threshold h_R(Q)=K_R(Q)=0, write lambda=(D-1)r^(D-2). Total r derivative of the functions evaluated at Q_D is partial_r+lambda partial_Q. The certificate checks

    J=(d_r K_R) h_(R,u) - K_(R,u)(d_r h_R)>0,
    L_R>0,
    h_j(r²Q)>0 for 0<=j<R.

The first inequality proves a positive q-direction crossing of e_(R,D)-e_(R,D+1), since h_(R,u)<0 and at the common root the exact difference in h_R has the factor Q(1-r). More explicitly du/dr=-d_r h_R/h_(R,u) on the first boundary, so dK/dr along it is J/h_(R,u)<0; dq/dr<0 gives positive q derivative. The second inequality and (2) give K_R(rQ)>0 at the common root. Thus h_R(r²Q)>0 and all lower edges are positive. Rank D+2 is strictly inside PF_R there, proving strict ordering of successive switches by the already-established crossing orientation. This is a new alternative to checking K_Q on the entire rank segment. It is often slower due to interval wrapping but robust at coalescing ranks.

## Exact complete cover

We use the same clipping/monotone tube cover and endpoint sign tests as the orders 16–20 proof. All arithmetic except proposal of threshold brackets is directed dyadic (112 bits); each floating proposal is validated by exact signs, otherwise bisection. The cover is [1/16,1/2] in r. At each leaf either one rank is strictly clipped, the two u-threshold enclosures are disjoint, an edge/first DD excludes a common boundary, or the strict J and ordering tests hold. The previous certificate's strict K_Q or direct K(rQ)>0 ordering test may also be used. The rank tail D>=17 uses 0<=Q<=r^16 and 0<=lambda<=16 r^15 and its rigorous Taylor rank-tail model. No numerical rank cutoff is assumed.

Exact local run (column counts are visits, clipped, disjoint, exclusions, accepted crossing leaves, max depth):

| Rank class | visits | clipped | disjoint | exclusions | crossing | depth |
|---|---:|---:|---:|---:|---:|---:|
|4|2725|2|1146|89|126|17|
|5|7443|2|3035|223|462|18|
|6|15921|2|4586|1656|1717|18|
|7|23989|2|2997|7041|1955|18|
|8|30303|2|3707|9258|2185|18|
|9|3753|2|501|1363|11|13|
|10|4667|2|746|1575|11|13|
|11|4895|2|182|2253|11|13|
|12|5301|2|330|2308|11|14|
|13|5339|2|0|2657|11|14|
|14|5355|2|0|2665|11|14|
|15|5363|2|0|2669|11|14|
|16|5367|2|0|2671|11|14|
|>=17|5469|2|0|2722|11|14|

Each class completed both endpoint tests, and each binary cover satisfies clipped+disjoint+exclusions+crossing=(visits+1)/2. D4–8 used the second DD evaluator (the standalone development copy now factored into the shared-arithmetic wrapper); D9–16 and the tail used the previous exact first-rank-step algorithm in a local source-equivalent copy. Reproduction:

    cd problems/full-bipartite-dual-polar-multiplicities/sims
    PF_D=4,5,6,7,8 OPENBLAS_NUM_THREADS=1 python pf_rank_dd_agent53.py 21 17
    PF_D=9,10,11,12,13,14,15,16,0 OPENBLAS_NUM_THREADS=1 python pf_rank_interval53.py 21 17

This is an author-level proof plus interval certificate, not a fully Lean-formalized theorem. Independent review/priority pending. Remaining finite-order cases R>=22 and an explicit uniform high-order cutoff remain to be established.
