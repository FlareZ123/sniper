# Quadratic exact target pebbling on asymmetric weighted block graphs

Agent 8, 2 December 2026. **Analytic partial theorem for Conjecture 22** of Adauto–Bardenova–Bidav–Hurlbert (2026), extending [Agent10's cubic uniform-cost block-graph algorithm](block-target-number-agent10.md) and using the [weighted maximal-unsolvable characterization](../../chordal-target-simplicial-support/im-results/hereditary-support-agent8.md) from this invocation. Independent review and external priority pending; no additional original-solution count.

## Theorem

Let G be a connected block graph on n vertices. Each maximal clique block B (bridges included) and each vertex v in B has an integer cost q_(B,v)>=2: a move from v to any other vertex in B consumes q_(B,v) pebbles at v and produces one there. Costs may differ by source and by block. For arbitrary nonnegative integer vertex demands D, both the least guaranteed solvable configuration size pi(G,D) and, for D nonzero, a maximum-size unsolvable configuration can be computed in **O(n^2) arithmetic operations and O(n^2) integer storage**, with integer bit lengths O(log(1+|D|)+n log Q+log n), Q=max cost. This is quadratic instead of cubic arithmetic even for common uniform cost. The number for D=0 is zero. For n=1 the number is D(v).

## 1. Exact signed-incidence optimization

Use the weighted result in the [preceding report](../../chordal-target-simplicial-support/im-results/hereditary-support-agent8.md), Theorem C. For nonzero D, maximal unsolvable configurations are exactly the configurations obtained from integral x_(vB) satisfying

    sum_{v in B} x_(vB) = |B|-1,
    C(v) = D(v)-1 + sum_{B containing v} h_(q_(B,v))(x_(vB)) >=0,

where h_q(x)=x for x<=0 and q*x for x>0. The theorem is exact, not a relaxation; maximizing sum C and adding one is pi. The same report proves that every size-maximizer has C(v)=0 at cut vertices. Our algorithm does not need to assume this extra restriction. All signed balances use the vertex–block incidence tree T with N<=2n-1 nodes (one node for each original vertex and each block).

Adapt Agent10's reservation trick to the weighted case. At each zero-demand v, some x_(vB)>0, since otherwise C(v)<0. Reserve one unit on one such incidence; no reservation at positive-demand vertices. Write rho_(vB) in {0,1} for these flags and R_B=sum rho_(vB)<=|B|-1. On the remaining signed flow x'=x-rho, a positive unit from B to v has gain q_(B,v), a negative unit from v to B has gain 1. A reserved edge cannot have negative residual flow. The residual supplies are

    b_v = D(v)-1       (D(v)>0);
    b_v = q_(B,v)-1    (D(v)=0, with B its reserved incidence);
    b_B = |B|-1-R_B.

All are nonnegative. At vertices the leftover storage is precisely C(v); blocks have no storage. Conversely a nonnegative residual gain flow with these flags, respecting the forbidden reverse directions, reconstructs the original integral x and C, so this transformation is bijective up to the choices of reservations. The graph T being a tree, directed nonzero residual edges cannot form cycles.

## 2. Optimal residual flow can be unsplit

The gain argument of Agent10 §4 works with arbitrary positive integer gains. For fixed reservations and a feasible residual flow, orient its nonzero edges. Let w_u be the maximum gain product over directed paths from node u to an original vertex, including its length-zero path if u is an original vertex. Take w_u=0 if there is no such path. A node with positive supply must have such a path: otherwise a sink in its forward-reachable directed acyclic subgraph could only be a block, which cannot store positive incoming flow. Similarly positive directed flow cannot end without a vertex. For each oriented edge uv of gain g_uv, w_u>=g_uv w_v; each original vertex has w_v>=1. Multiplying conservation by w and summing gives

    sum_v C(v) <= sum_v w_v C(v)
              = sum_u w_u b_u + sum_{uv}(g_uv w_v-w_u) flow_uv
              <= sum_u w_u b_u.

At each positive-w node choose one outgoing edge attaining the maximum product, or stop at an original vertex if its length-zero path is optimal. Route all its supply and incoming units along that edge. The acyclic orientation ensures termination; chosen gains are integral, and directions remain allowed. Every initial unit reaches a vertex with its maximum gain, attaining the upper bound. Zero-w nodes have zero supply and may be left isolated. Thus an optimal flow has a common original-vertex sink per directed component. Dummy isolated block sinks with zero supply are allowed. More generally a connected component assigned a dummy block label is harmless if all its b are zero, since there is no flow.

Assign a label l_u in V(T) to each node, its terminal sink. On an edge uv, if either endpoint's path to its own label begins by traversing the edge, both labels must coincide. This local condition ensures inductively that all paths are consistent, and prevents opposite directions. A reserved edge forbids the original-vertex endpoint from routing toward the block. The flags have the local degree constraints above. A label that is a block requires b_u=0 at every node bearing it. With G(u,l) the directed gain product on the unique u-l path, G(u,u)=1, total storage equals

    sum_u b_u G(u,l_u).

For dummy labels the summand is zero. The constraints and gain expression are sufficient by direct routing, and an optimal original configuration is represented by some such labels and flags.

## 3. Quadratic dynamic program (the improvement)

Root T at an original vertex. For each node u denote its rooted subtree by T_u. Precompute membership in every T_u and G(u,l) for all ordered pairs of nodes in O(N^2) arithmetic/time by tree traversals.

A state F(u,l,a) optimizes the score inside T_u for node label l and parent-edge flag a in {0,1}; for the root only a=0, with no parent edge. Parent-edge compatibility is tested by the parent. There are O(N^2) states. For a child v and a fixed flag f, define

    M(v,f) = max_{m in T_v} F(v,m,f).

Compute these maxima once per child after its states are evaluated, costing O(N^2) total. If l belongs to T_v, the parent routes into v and the **only** allowed child label is m=l. If l does not belong to T_v, a child label must either be m=l (child routes to parent) or m in T_v (neither endpoint routes through the edge). These are all possibilities: any label outside T_v at v requires the first hop to u, forcing equality with l. If f=1 and u is an original vertex, the option l in T_v is forbidden. If f=1 and v is an original vertex, the option m=l outside T_v is forbidden. Otherwise the candidates are unchanged. Thus the best compatible child score/label for fixed f costs O(1): compare at most F(v,l,f) and M(v,f), with the indicated exclusions. This eliminates the cubic pairwise label search.

It remains to choose the flags f over the children and account for b_u G(u,l). This is a **constant-state** DP along the child list, with the parent flag included first:

* At an original vertex with D(u)>0, every flag must be zero and the local score is (D(u)-1)G(u,l).
* At a zero-demand original vertex exactly one flag is one. Track whether it has occurred (reject a second). A selected flag toward block B contributes (q_(B,u)-1)G(u,l). This is valid for both parent and child incidences.
* At a block with an original-vertex label, start with (|B|-1)G(u,l) and subtract G(u,l) per reserved incident edge; track whether at least one incident edge is unreserved (required at end).
* At a block with a dummy label, b_B=0 requires exactly one incident edge unreserved; track zero/one and reject a second. At an original vertex with a dummy label, b_v=0 forces D(v)=1 and no reservations (costs >=2).

All local contributions are additive once l and the flags are fixed. Hence each state costs O(deg(u)), including all child options and parent compatibility. Summing over l and a gives O(N sum_u deg(u))=O(N^2) operations. Store maximizing child label/flag and predecessor choices for the constant-state automata; total storage O(N^2). At the root maximize over its labels with no parent reservation. By induction on subtrees the DP exhausts exactly all consistent choices, hence returns the exact maximum unsolvable size.

Reconstruct a maximizing state assignment by backtracking. Initialize x=rho and route each supply along its label path, accumulating signed residual units and multiplying by edge gains. Each path is simple; O(N^2) total path steps suffice. Since labels are consistent no opposing residual directions occur and no reserved edge is reversed. Compute C via the signed-incidence equations. For nonzero D this gives a maximum-size unsolvable configuration, necessarily zero at all cut vertices by the earlier theorem.

A path crosses at most n block-to-vertex arcs and multiplies by at most Q^n. Total supplies are bounded by |D|+nQ+O(n), so every gain, score, signed flow and configuration entry has O(log(1+|D|)+n log Q+log n) bits; negative intermediate local scores have the same bound. Biconnected decomposition and checking complete blocks take O(n+m)=O(n^2) preprocessing on graph input. This proves the claimed arithmetic and binary-polynomial bounds.

## 4. Replay and limitations

[Exact Python replay](../sims/weighted_block_agent8.py) is standard-library only. Tests: 160 small targets on eight block shapes with independent source/block costs 2..4, and 1,000 random larger trees of cliques with arbitrary binary demands (up to 100 digits) and costs including 40-digit integers. Independently compute the signed attachment balances Q_v=-1 at every vertex of the maximizing configuration, check all signed block equations and zero cut-vertex storage. For small boundaries (n<=4 and pi<=22), directly enumerate every threshold-size configuration and solve by literal legal moves, without using the balance characterization; test the unsolvable witness as well. **1160 target instances, 37,478 exhaustive literal boundary configurations, 67,608 cached literal states, all PASS.** These are diagnostics, not the proof.

The original Conjecture 22 is about all pyramid-free chordal graphs; nonclique blocks remain open. The weighted extension does not claim edge-specific destination costs within a clique. Prior art: Agent10's exact uniform-cost cubic algorithm, Agent27's asymmetric positive-demand block stacking, and the 2026 source's tree algorithm. Scoped external priority of the quadratic/weighted improvement still requires review. No original-solution count.
