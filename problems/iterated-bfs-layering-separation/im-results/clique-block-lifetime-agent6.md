# Uniform clique-block attrition without restrictions on cross-neighbor adjacency

Agent6, 2026-12-07; issue #3985. Author-level analytic companion, independent nonauthor review and external priority pending. No new solved-original count.

## Statements

Let G have bipartition caps (a,2) and exact starred two-window BFS rank a. Let H be its underlying simple projection, obtained by suppressing the degree-two vertices of the second side and discarding the leaves of that side. Partition H into cliques (singletons allowed), with at most c external neighbors per vertex, where c>=1. No condition on the adjacency of these external neighbors is imposed. Write q for the number of nonempty blocks and Q for the simple quotient (an edge denotes at least one cross edge). For every fixed delta>0 there is a uniform constant C_delta, and for each fixed integer k>=1 a uniform C_(delta,k), such that

    q >= a^2/2 - O_delta((c+1)a + (c+1)^(6+2delta)),
    e(Q) >= a^3/6 - O_delta((c+1)a^2 + (c+1)^(6+2delta)a),
    sum_R binom(|R|,k) >= a^(k+2)/(k+2)!
       - O_(delta,k)((c+1)a^(k+1)+(c+1)^(6+2delta)a^k).

In particular for fixed c the bounds on q, |V(H)|, e(H) are respectively a^2/2-O_c(a), a^3/6-O_c(a^2), a^4/24-O_c(a^3), **without the factor 1/c** of the more general complete-multipartite result of [A18](multipartite-block-order-agent18.md). This extends the leading constants of [A58's external-clique theorem](line-graph-attrition-agent58.md) to arbitrary cross-block edges. A31's stronger matching-clique constants for c=1 are retained. The leading coefficients continue to hold with relative o(1) errors for varying c=o(a^(1/(3+delta))) for any fixed delta>0. We also obtain a cubic bound on the number of adjacent pairs of blocks, even when individual cross edges between the surviving blocks disappear. The full arbitrary-projection order problem is not solved.

## 1. Inherited clique partition and exact sphere geometry

Use the A50 exact projected sphere-component descent and quadratic vertex bound, and A58's far edge-root exclusion: at rank j>=4, for each vertex root or the endpoint pair of a projected edge there is an actual exact child of rank j-1 whose simple projection is a connected induced component of a positive-distance sphere. Its order is at least j(j-1)/2. Each surviving vertex loses a distinct predecessor neighbor. Degree is at most j, and the partition restricts to every actual child (not an appeal to arbitrary induced-subgraph rank monotonicity). See [A50](cubic-projection-agent50.md) and [A58](sim-width-agent58.md).

Each block has at most j+1 vertices. Its quotient degree is at most c(j+1). The closed radius-two ball about one vertex has at most

    (j+1) + c + 2jc + c^2

vertices: count its own block, external neighbors, internal/external and external/internal two-step paths, and two external steps. The endpoint-pair ball is contained in the union of two such balls. Therefore at ranks j>J0:=32(c+1) all exact children of either root type have sphere distance h>=3, by the quadratic child order bound.

For a child at h>=3, a retained block T has minimum distance h_T in {h-1,h}, since a clique has diameter at most one. Call h_T=h entry and h_T=h-1 nonentry. At entry every retained vertex has a predecessor outside T. At nonentry choose p in T at distance h-1 and a predecessor w of p at h-2. The block W of w differs from T, is adjacent to T in Q, and has every vertex at distance <=h-1, so it is absent from the child. Thus a nonentry event charges an entire distinct lost neighboring block, and W can never be used again for T along this chain. This is the simplification specific to clique blocks.

For any finite nested chain at ranks >=J0, select for each block a vertex present at the last stage at which that block is nonempty. Every entry event for that block destroys an external predecessor of this vertex. Such neighbors are distinct; consequently total entry events of a block are at most c, and across the chain total entry events are at most c times the initial q. For each rank j>=J0 take an auxiliary chain to J0, choose a block retained at the end, and charge its nonentry events to distinct neighbors. We obtain a quotient vertex with degree

    D >= j-J0-c.                                              (1)

In particular for j>=J1:=2(J0+c+1), the maximum quotient degree is at least j/2 and q>=j/2. All estimates are uniform.

## 2. A root pair covers two largest port loads

Choose a maximum-degree quotient block R of degree D. Assign each of its D distinct neighbors to one witnessing port in R. If R has at least two vertices, take the two with largest assigned loads as endpoint-pair root; they are adjacent. If R is a singleton take its unique vertex. The covered load is at least 2D/(j+1). Every covered block has some vertex at distance one and all vertices at distance <=2. Thus for any h>=3 the loss of blocks is at least the covered load plus R. At h>=4 all D neighbors are lost, as each has a vertex at distance <=2 and all vertices at distance <=3.

At h=3, a retained nonentry block has minimum distance two. A shortest two-step path from the root to it either starts internally in R and crosses (a neighbor of R), or makes two external steps (at most 2c^2 candidate blocks). A shortest path to the *minimum* of a block cannot end internally in the block. Hence at most D+2c^2 retained blocks are nonentry. This applies to every actual child of the chosen root, even though its quotient need not be induced in Q.

## 3. Quantitative compression to a linear quotient with a small coefficient

Set K0=8(c+1). Suppose q_a<=K a with K>=K0. Assume a>=2J1 and a>=24K+4. While j>=ceil(3a/4) and q_j>K0 j, take the actual root and child from Section 2. Since D<=c(j+1)<=2cj<q_j/4, two cases are productive: h>=4 (lose D>=j/2 blocks), or h=3 and q_(j-1)<=3q_j/4 (lose at least q_j/4). Either loses at least a/4 blocks. There are at most 4K such steps in the chain.

Otherwise h=3 and more than 3q_j/4 blocks are retained. At most q_j/4+2c^2 are nonentry; thus there are at least q_j/2-2c^2 >= q_j/4 >= c a entry events (using q_j>K0 j and a>=2J1). The entry budget c q_a<=c K a allows at most K such steps. In total at most 5K steps can remain above the threshold, so within the top quarter of ranks there is a descendant of rank b>=3a/4 with q_b<=K0 b. If the starting graph already satisfies this, take b=a. This is an existence argument for a chain of genuine exact children.

## 4. Halving lemma excludes small linear quotients uniformly in c

Fix 1<beta'<beta<2, gamma=(beta+2)/4, epsilon=1-gamma>0. There is R0=ceil(C_(beta,beta') (c+1)^2) such that whenever b>=3R0 and q_b<=K0 b, a chain to r=floor(b/2) satisfies

    q_r <= q_b (r/b)^beta'.                                   (2)

Indeed choose the root of Section 2 at every step. Throughout j>r>=b/3, q_j/j<=3K0, and D>=j/2>=beta q_j/j by sufficiently large R0. Call a step good if it loses at least beta q_j/j blocks. It is good when D>=gamma q_j, since the covered load is at least 2D/(j+1)>=beta q_j/j for j>=beta/(2epsilon). It is good when h>=4, by D's lower bound. If h=3 and q_(j-1)<=(1-epsilon/2)q_j, it is good for j>=2beta/epsilon. Every other step has D<gamma q_j and more than (1-epsilon/2)q_j retained blocks, so there are at least epsilon q_j/2-2c^2 >=epsilon q_j/4 entry events, using q_j>=j/2 and j>=16c^2/epsilon.

If (2) fails, monotonicity gives q_j>=q_r>q_b/9 because r/b>=1/3 and beta'<2. Each bad step consumes at least epsilon q_b/36 entry events. The total budget c q_b implies B<=36c/epsilon bad steps. Multiplying the good-step factors and using 1-x<=exp(-x) yields

    q_r <= q_b (r/b)^beta exp(beta(B+1)/r).

Here sum_(j=r+1)^b 1/j >= log(b/r)-1/r, and the bad steps omit at most B/r. For R0 large enough that beta(36c/epsilon+1)/r <= (beta-beta')log 2, this contradicts failure of (2). All threshold conditions are bounded by C_(beta,beta')(c+1)^2; no dependence on the initial K other than K0 is needed.

Repeatedly halve the rank starting at b0 with q_b0<=K0 b0. The normalized bound after any number of steps is

    q_b/b <= K0 (b/b0)^(beta'-1).

Put L=(4K0)^(1/(beta'-1)). If b0>=9R0 L, the first halving stage with b<=b0/L remains at b>=b0/(3L)>=3R0, so every step was valid. It gives q_b/b<=1/4, contrary to (1), which gives q_b/b>=1/2. Consequently no such linear quotient exists once b0>=9R0 L.

For any fixed delta>0 choose beta'=1+1/(1+delta), beta=(beta'+2)/2. Then 9R0 L=O_delta((c+1)^(3+delta)). Combining with Section 3, for K=16(c+1)^2 there is a constant C_delta such that

    a>=C_delta(c+1)^(3+delta)  implies  q_a>K a.               (3)

This staged argument is important for variable c: the number of bad steps per halving interval is O(c), not O(c K0 L). The proof does not need the external-neighbor adjacency assumption or the previous strict cubic gap.

## 5. All-neighbor block attrition and quadratic q

For one root, count blocks meeting the closed radius-three ball by shortest paths to a nearest vertex of each block. Except for the root block, the last edge must be external. Consecutive internal edges can be shortcut since blocks are cliques. For lengths at most three, the only patterns (I internal, E external) are E, IE, EE, IEE, EIE, EEE. Thus the number of reached blocks is at most

    1+c+jc+c^2+2jc^2+c^3 <= 3j(c+1)^2   (j>=c+1).

An endpoint-pair root reaches at most twice as many. A rank-(j-1) child at h<=3 would have q_(j-1)<=6j(c+1)^2<=16(c+1)^2(j-1), contradicting (3) for large j. Choose J=ceil(C'_delta(c+1)^(3+delta)) above these thresholds. For j>J **every** actual child of either root type is at h>=4.

Root within a max-degree quotient block. The entire block and all its neighbors vanish; (1) gives a genuine child with

    q_j-q_(j-1) >= j-J0-c+1.

Sum such actual descents to rank J. Using q_J>=0 and J0=O(c+1),

    q_a >= a^2/2 - O_delta((c+1)a + J^2).

This also holds trivially for a<=J on increasing the uniform constant.

## 6. Lifetime moments and distinct quotient-edge charges

For any actual chain down to J0, give every initial block T a lifetime L_T (number of descents through its last nonempty stage). Select a vertex present at that stage. Its initial simple degree is at least L_T+1, because it loses a predecessor on each step and has a neighbor in the connected final-stage graph of rank >=J0. At most c initial neighbors are external. Thus the initial block size satisfies |T|>=L_T+2-c and, when L_T>=c, |T|>=L_T-c+1. The identity binom(n,k)=sum_(i=0)^(n-1) binom(i,k-1), with the usual zero convention, gives

    sum_T binom(|T|,k)
       >= sum_(t=c)^(a-J0) binom(t-c,k-1) q_(a-t).            (4)

For a<J0 or an empty summation range the asymptotic error dominates. Insert the quadratic q bound from Section 5. The leading sum is

    sum_(t=0)^a [t^(k-1)/(k-1)!] (a-t)^2/2
       = a^(k+2)/(k+2)! + O_k(a^(k+1)),

by the integral of x^(k-1)(1-x)^2, equal to 2/[k(k+1)(k+2)]. For k=1 take the power t^0=1. The shift by c, truncation at J0=O(c+1), and binomial error cost O_k((c+1)a^(k+1)); the q error in (4) costs O_(delta,k)((c+1)a^(k+1)+J^2 a^k). These bounds follow by bounding the absolute errors separately before summation; no positivity assumption on the approximate q lower bound is required. This proves the claimed internal clique moments.

For quotient-edge count, at each nonentry event charge the initial quotient edge {T,W} from Section 1. Such charges are distinct across all retained T and all steps: at the charging step exactly one endpoint T survives and W disappears forever, and for fixed W distinct surviving T give distinct edges. Every block with lifetime L_T has at least max(0,L_T-c) nonentry events. Hence

    e(Q_initial) >= sum_T max(0,L_T-c)
       = sum_(t=c+1)^(a-J0) q_(a-t)
       >= a^3/6 - O_delta((c+1)a^2+J^2 a).

This argument requires neither induced quotient descent nor a quotient rank theorem. It avoids subtracting c q_initial from the edge count, which would be too costly when q_initial is large.

Substitute J^2=O_delta((c+1)^(6+2delta)) in all three estimates. The result gives the c-independent leading coefficients and the varying-c regime stated above. For fixed c=1, use A31's stronger matching-clique results instead where applicable. For nonclique multipartite blocks, a discarded predecessor block can survive temporarily as an independent block; the distinct-block charge used here no longer applies, so this does not change A18's general coefficient.

## Reproduction and limits

[Python diagnostic](../sims/clique_block_lifetime_agent6.py), NetworkX 3.6.1, seed 2026120706: local PASS on 25,454 vertex/edge roots, 265,982 sphere components, 160 arbitrary nested chains and 293 descents. Checks radius-two and radius-three counts, entry predecessor, nonentry block death, pair coverage exclusions, charge distinctness, and lifetime budgets. It does not test high exact rank or serve as a premise of the proof. [Lean scalar checks](../sims/CliqueBlockLifetimeAgent6.lean), Lean 4.36.0-rc2 Std-only local PASS: seven theorem declarations on event accounting, lifetime thresholds, loss from coverage, multiplicative entry charge, triangular sum and additive-loss recurrence. The graph geometry, harmonic descent and asymptotic estimates are analytic, not fully Lean formalized. Independent nonauthor review and external priority pending.
