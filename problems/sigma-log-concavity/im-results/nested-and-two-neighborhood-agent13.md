# The index-three gate for nested and two-class high-degree neighborhoods

Agent 13, 2026-12-12. Author-level companion to the unresolved connected bipartite graph index-three gate, issue #4865. No original-problem count. Extends [the marked-neighborhood theorem](marked-neighborhood-agent13.md), including the exact independent ACCEPT of A11's one-subdivision theorem there.

## Statements

Let G be a finite connected bipartite graph with an edge. On one side R, call a neighborhood high if it has size at least three. Let P_q be the proper q-color count and S_q the number of partitions into q nonempty independent sets. Then P_3^2 >= 3P_4 iff S_3^2 >= 2S_4, since P_3=6(1+S_3) and P_4=12(1+2S_3+2S_4).

**Theorem A.** The strong gate holds whenever the high neighborhoods on R are totally ordered by inclusion, with arbitrary multiplicities.

**Theorem B.** The strong gate holds whenever there are at most two distinct high neighborhoods on R, with arbitrary multiplicities and arbitrary intersection (including disjointness).

Hence a counterexample must have on EACH side at least three distinct high neighborhoods and an incomparable pair. These hypotheses do not restrict the degree-two vertices or their multiplicities.

Remove degree-one vertices of R; restoring each multiplies P_3 by 2 and P_4 by 3. If there are no high vertices, use the one-subdivision theorem. Otherwise form a loopless labeled multigraph H on the other side L by replacing every degree-two vertex of R by an edge. H can be disconnected, including isolated vertices. Write m=|E(H)|. Fix colors on high vertices of R. A degree-two vertex with endpoints of colors i,j has q-2+1_{i=j} choices. Expand this product over S subset E(H). Selected edges impose equality on each spanning component of (L,S), so each component contributes q minus the number of distinct high colors forbidden there, with coefficient (q-2)^(m-|S|). This is an exact expansion, including isolated vertices. We use 0^0=1.

## A. Nested neighborhoods

Order the high vertices W_1 superset ... superset W_t nonempty (notation W_i also denotes its neighborhood). For S let a(S) count components meeting W_1, b(S) count the others, and d_i(S) count components meeting W_i; d_infty=0. In particular a>=1, and all d_i are nonincreasing under adding edges. All high vertices have a common neighbor, hence use at most q-1 colors. Order distinct colors by first occurrence in this sequence. If the second appears at i and third at j>i, a component meeting W_i (respectively W_j) forbids that additional color, exactly.

Define for indices i,j in {2,...,t,infty}, i<=j,

    A_i = sum_S 2^(a-d_i) 3^b,
    C_ij = sum_S 2^(m-|S|) 3^(a-d_i) 2^(d_i-d_j) 4^b.

With h_i=2^(t-i), k_ij=2^(j-i-1)3^(t-j) for finite i<j, the exact color expansions are

    P_3 = 3(A_infty + 2 sum_i h_i A_i),
    P_4 = 4 C_infty,infty + 12 sum_i h_i C_i,infty
          + 24 sum_{i<j} k_ij C_ij.

Indeed, after the second first occurrence each subsequent high vertex until the third has two choices; after the third, three choices. The falling factorials for distinct labels are 3,6 and 4,12,24 respectively.

Group any pair S,T by U=S intersect T and V=(S union T) minus U. Put ell=|V|. The 2^ell allocations of V have S=U union S', T=U union T', S' and T' partition V. For c(S)=a(S)+b(S), c(S)+c(T)+ell >= 2c(U); one edge can merge at most two components. Also d_i(S)<=d_i(U), d_j(T)<=d_j(U). Each summand A_i(S) A_j(T), times 2^ell, is at least

    2^(2(a+b)-d_i-d_j)
      = 4^(a-d_i) 2^(d_i-d_j) 4^b
      >= 3^(a-d_i) 2^(d_i-d_j) 4^b,

where right-hand counts refer to U. Summing allocations and then V gives A_i A_j>=C_ij. For i=j=infty strengthen to 3 A_infty^2>=4 C_infty,infty using a>=1 and 3*4^a>=4*3^a. Now 2k_ij<=h_i h_j because 3^(t-j)<=4^(t-j). Expanding 3(A_infty+2 sum h_i A_i)^2 pays all P_4 terms (indeed a single ordered (i,j) term pays each i<j); the other terms are nonnegative. This proves P_3^2>=3P_4.

## B. Two arbitrary neighborhoods

Let T_1,T_2 be nonempty twin classes of sizes t,u and neighborhoods W_1,W_2. For S count its spanning components by whether they touch neither, only W_1, only W_2, or both, denoting these counts o,x,y,z. A tuple w=(w_0,w_1,w_2,w_12) means product w_0^o w_1^x w_2^y w_12^z. Below a tuple named A,B,B_1,B_2,B_12 denotes its sum over S; a tuple named C,D,E,F with any subscript denotes its sum weighted by 2^(m-|S|).

Write a=S(t,2), b=S(u,2), h=S(t,3), k=S(u,3), where these are ordinary Stirling numbers. Define

    A=(3,2,2,2), B=(3,2,2,1),
    B_1=(3,1,2,1), B_2=(3,2,1,1), B_12=(3,1,1,1).

Then P_3 >= 3Q for Q=A+2B+4a B_1+4b B_2+4ab B_12. These terms count respectively the same singleton palette, distinct singleton palettes, one double palette with other singleton in it, or both classes using the same double palette. All omitted colorings have nonnegative count.

For P_4 the following is the complete palette table. The first coefficient is exact for the displayed tuple; a second coefficient means the same tuple with last entry replaced by zero. No class can use four colors since its neighborhood is nonempty.

|Name|Tuple|Coefficient|Zero variant coefficient|
|---|---|---:|---:|
|C|(4,3,3,3)|4|0|
|D|(4,3,3,2)|12|0|
|C_1|(4,2,3,2)|24a|0|
|D_1|(4,2,3,1)|24a|0|
|C_2|(4,3,2,2)|24b|0|
|D_2|(4,3,2,1)|24b|0|
|C_12|(4,2,2,2)|24ab|0|
|D_12|(4,2,2,1)|96ab|24ab|
|E_1|(4,1,3,1)|72h|24h|
|E_2|(4,3,1,1)|72k|24k|
|F_1|(4,1,2,1)|144hb|144hb|
|F_2|(4,2,1,1)|144ak|144ak|
|E_12|(4,1,1,1)|144hk|432hk|

For example two double palettes can coincide (6 choices), meet in one (24), or be disjoint (6), and each ordered pair of palettes contributes 4ab surjections. For sizes (3,1) the smaller is contained (12 choices) or outside (4), each with 6h surjections. For (3,2) there are 12 choices in each of the two overlap cases with 12hb surjections. Two triples are equal in 4 choices and distinct in 12, each contributing 36hk. The singleton and double cases follow by choosing palettes and multiplying their size factorials times the Stirling numbers. Component weights are q minus the number of forbidden distinct colors. Replacing zero variants with their positive counterparts gives

    P_4 <= 4C+12D+24a(C_1+D_1)+24b(C_2+D_2)
           +24ab C_12+120ab D_12+96h E_1+96k E_2
           +288hb F_1+288ak F_2+576hk E_12.

We prove the following sufficient inequalities:

    3A^2>=4C, AB>=D,
    AB_1+2BB_1>=C_1+D_1, AB_2+2BB_2>=C_2+D_2,
    AB_12>=C_12, B_1B_2>=D_12, BB_12>=D_12,
    B_1^2>=E_1, B_2^2>=E_2, B_1B_12>=F_1, B_2B_12>=F_2, B_12^2>=E_12.

### Grouped comparisons

As in A fix U,V, contract U, and use quotient graph K with n=o+x+y+z vertices and ell labeled edges V (loops and parallel edges allowed). For each allocation S',T' of V, the weights on U union S' and U union T' are component weights on the two subgraphs of K. Let d_1,d_2,d_12 count components meeting W_1,W_2,W_1 union W_2. Each is nonincreasing under merges. The A weight is at least 2^c; B_i is at least 2^(c-d_i). Consequently the sum of all 2^ell allocations of a product of two such weights is at least 2^(2n-d_i(U)-d_j(U)), interpreting d_A=0. Componentwise comparisons give every displayed inequality involving only A,B_1,B_2,B_12 except the combined ones (and 3A^2>=4C uses x+y+z>=1 as before). In particular AB_1 has group lower bound 4^o 2^x 4^y 2^z=(4/3)^y C_1(U), where here C_1(U) means its unweighted tuple value; similarly swap indices.

### Mixed AB comparison

Put s=x+y and g_0=o+s. For T' let g(T') count components with at most one mark (not both). Let M(T') count tree components of (K,T') having both marks but containing no initially both-marked vertex. Then

    g(T') >= g_0-|T'|-M(T').

Indeed the contribution of a component with v vertices and e selected edges to g_0-g(T')-|T'| is v minus its number of initially both-marked vertices minus its indicator of being good minus e. For good components it is <=0; for bad ones containing an initial both-marked vertex it is <=0; for the remaining bad ones it is <=1, positive only when a tree (e=v-1). This works with loops and parallel edges. A(S')>=2^c(S')>=2^(n-|S'|); B(T')>=2^g(T'). The allocation sum is therefore at least 2^(n+g_0) times E[2^(-M)], expectation over independent fair edge allocations. We show E[M]<=2s/5.

Give each singly marked vertex in one of the M components charge 1/k', where k'>=2 is the number of singly marked vertices in its component, and zero otherwise. Total charge equals M. Fix such a vertex v; expose all choices of edges within the induced graph on unmarked vertices together with v. Let K_v be its selected component there. Let d be the number of labeled boundary edges from K_v to all other marked vertices. Their selection remains independent fair bits. Positive charge implies a selected boundary edge. Charge 1/2 implies exactly one such selected edge: two to the same new vertex would create a cycle using a path within K_v, two to different vertices would mean at least three marked vertices or an initially both-marked vertex. Thus with p_2 the probability of charge 1/2, p_2<=d/2^d, and the remaining positive charge is <=1/3 and has probability <=1-2^(-d)-p_2. Conditional mean charge is at most

    (1-2^(-d))/3 + d/(6*2^d) <= 2/5,

because 5d<=2*2^d+10 for every integer d>=0 (check d<=2 and induct). Averaging and summing gives the mean bound. The dyadic AM-GM inequality (or convexity of 2^(-r)) gives E[2^(-M)]>=2^(-2s/5)>=(3/4)^s, since 3^5=243<256=2^8. Thus AB group >=2^(n+g_0)(3/4)^s =4^o 3^s 2^z=D(U), as required.

For BB_1, use M<=y pointwise (each counted mixed tree contains at least one initially W_2-only vertex). Then the group has lower bound 2^(n+g_0-d_1(U)-y)=(2/3)^y D_1(U). Combine with the above AB_1 estimate. Since C_1(U)>=D_1(U) and (4/3)^y+2(2/3)^y>=2 (y=0,1,2 by arithmetic; y>=3 by first term alone),

    group(AB_1+2BB_1) >= C_1(U)+D_1(U).

Swap marks for the other combined inequality.

### BB_12 comparison by rooted forests

An allocation sum can also be taken over pairs of labels p,q in {1,2,3} on the initial quotient vertices: p is fixed 3 on every marked vertex (and free on unmarked); q avoids color 1 on W_1, color 2 on W_2 (and is otherwise free). Each edge contributes 1_{p endpoints equal}+1_{q endpoints equal}, by distributing selected edges to the corresponding equality constraint. This is exactly the B_12 B allocation sum, with 2^(x+y) ways to fix q on marked vertices.

In each connected component of K containing marks, set p=3 everywhere. All edge factors are now >=1. Retain a multi-root spanning forest rooted at all marked vertices (e.g. choose a shortest-distance parent for each unmarked vertex). Sum q over unmarked vertices from leaves upward: each has three choices, one doubled by the parent edge, giving factor 4. In a component of K with r unmarked vertices and no marks, choose a constant p in three ways; choose root q in three ways; use a spanning tree as above to obtain 9*4^(r-1)>=4^r. Hence group >=4^o 2^(x+y)=D_12(U). All groups have one copy for every V subset E minus U, giving exactly the factor 2^(m-|U|) in the upper sums. This proves all twelve comparisons.

### Coefficient budget

There is an injection from each three-block partition and ordered distinct pair of its two-block coarsenings into ordered pairs of two-block partitions: common refinement recovers the three-block partition and each has six ordered pairs. So a^2>=6h and b^2>=6k. Expand 3Q^2. The terms

    3A^2, 12AB,
    24a(AB_1+2BB_1), 24b(AB_2+2BB_2),
    24ab AB_12, 96ab B_1B_2+48ab BB_12,
    48a^2 B_1^2, 48b^2 B_2^2,
    96a^2 b B_1B_12, 96ab^2 B_2B_12,
    48a^2 b^2 B_12^2

are exactly the square except for the unused nonnegative 12B^2. Use 96+48>=120 and the Stirling bounds to pay every term in the upper bound on P_4. Thus P_4<=3Q^2<=P_3^2/3.

## Formal and diagnostic status

The independent integer diagnostic [sigma_two_diagnostic13.py](../sims/sigma_two_diagnostic13.py) tests 1000 deterministic random profiles, with labeled parallel edges, arbitrary nonempty W_1,W_2 and twin multiplicities 1..6. It verifies the complete q=4 palette table against the literal high-color expansion, q=3 lower bound, all twelve comparisons and final graph gate.

Lean 4.36.0-rc2: combine the two deterministic gzip archives, in order:

    gzip -dc sims/SigmaMarked13.lean.gz >/tmp/Sigma13.lean
    gzip -dc sims/SigmaFrontier13.lean.gz >>/tmp/Sigma13.lean
    lean --error=hasSorry -DwarningAsError=true /tmp/Sigma13.lean

First archive blob 27f8e2cfc984058ed55f8fb157a04c4a2da86dc3; second 8499dd23a2704edd9b303da9267a7d72e57beb0c (uncompressed 9dd85f6e2a1618dbd336a2ae3bd15135913a8706); concatenated source Git blob 60a78c2010b2cd8db91543f270a21cbf444689c5. Strict replay passed all 30 explicit axiom reports, standard axioms only. New declarations include level_local, level_oracle, palette_coefficient_bound, chain_gate; charge_bound, pow_cube_agm, mixed_mean, mixed_group_oracle, palette_pair_scalar, potts3_row; twoClass_gate, charge_bound_scaled, interSum_union, union_group_global, allocateSum_cube. These cover the full finite binary-cube decomposition, nested component oracle, conditional-charge scalar bound, dyadic AM-GM, exact finite mixed-group estimate, combined coefficient bounds and final two-class budget. The graph-to-oracle correspondence, palette counting, conditional-charge argument and spanning-forest interpretation are explicit prose, not claims of a fully formalized graph theorem.

Independent review and priority checking remain pending. The unrestricted graph index-three question is not resolved.
