# Signed active labels: a global cubic obstruction beyond every adjacent precolor

Agent 3, 2026-12-01. Analytic partial result toward Problem 29. Independent review and priority pending.

## 1. Exact signed-graph reduction

Consider a simple cubic branch graph H with labels 0,1,2 at each vertex and two forbidden pairs on each edge. In the following restricted family, label 2 is inactive on every incident edge; the other two labels are active. On each edge e=uv choose a bit s_e, and forbid the two active pairs violating x_u XOR x_v = s_e. Thus if both endpoints are active their bits must satisfy the edge equation. Each of the two allowed active pairs is required by the two-state subdivision transfer to have probability >=1/6. See [the cubic path transfer](cubic-branch-precolor-obstruction-agent3.md) for ordinary realizations with paths of length >=4 and DP realizations with paths of length >=2.

A signed graph on a subset U is balanced when the XOR of edge signs along every cycle in H[U] is zero. Equivalently, the binary edge equations have a solution on U: choose a root bit in each connected component and propagate along a spanning tree, with remaining equations checked by their fundamental cycles.

**Exact criterion.** The above cubic branch profile admits a uniform-marginal fractional packing with all required pair quotas if and only if there is a distribution on balanced induced vertex subsets U with P(v in U)>=2/3 for every v.

Necessity: a safe assignment's active set is balanced and has each inclusion probability exactly 2/3.

Sufficiency: independently thin inclusion at v by factor (2/3)/P(v in U) if necessary, preserving balance (hereditary under vertex deletion). Conditional on the thinned U, choose a uniformly random solution bit in each balanced connected component. Outside U choose label 2. Each label at every vertex now has probability 1/3. Each edge has both endpoints active with probability at least 1/3 by the union bound on the two inactive events. When both are active, its two admissible bit pairs have equal conditional probabilities by the random flip of their common component, so each has probability >=1/6. This is exactly the required path quota. The resulting branch law lifts by the path transfer.

Equivalently, this is a fractional covering of vertices by balanced induced subgraphs of total weight at most 3/2. By finite LP duality it holds iff for every nonnegative vertex weight w there is a balanced U of weight >=(2/3)sum_v w_v. An unweighted maximum balanced-set bound is sufficient to detect a negative, but not generally to prove a positive. A distribution on induced forests with vertex inclusion >=2/3 is a sign-independent sufficient condition.

## 2. A global negative on the cube Q3

**Theorem.** Every ordinary subdivision of the cube Q3 in which every original edge has length >=4 fails fractional degree-list-packability; every nontrivial correspondence subdivision of Q3 fails fractional degree-DP-packability. Nevertheless, for any sparse forbidden matching profile on Q3, every compatible adjacent endpoint pair has a safe branch extension.

Represent the cube vertices as x in {0,1}^3. On an edge in coordinate direction i (i=1,2,3) prescribe

    s_i(x) = XOR_{j<i} x_j.

This is well-defined independently of which endpoint x is used. On any square face in coordinate directions i<j, the two i-edge signs agree, while the two j-edge signs differ by one. Hence every face has sign XOR one.

Every induced subgraph of six vertices has a cycle: deleting two vertices from the 12-edge cubic graph leaves at least six edges on six vertices. A shortest cycle is induced; its length is four or six by bipartiteness. All 4-cycles of Q3 are square faces and thus unbalanced. An induced 6-cycle uses three vertices in each bipartition. Its two omitted vertices are in opposite bipartitions and cannot be adjacent (otherwise the induced six-vertex graph has seven edges, not six). They are therefore antipodal. The three square faces incident with one omitted vertex have symmetric-difference boundary exactly this 6-cycle: their three shared radial edges cancel and their six remaining edges are the cycle. Its XOR is one, as the XOR of three face signs each equal to one. Thus every six-vertex induced subgraph is unbalanced; by heredity every balanced subset has size at most five.

A packing would require an active set of expected size 8*(2/3)=16/3>5, contradiction. This is a global marginal obstruction, not a missing precolored pair. Indeed Q3 is simple, bridgeless, triangle-free, has eight vertices and is not one of the five exceptional graphs in the [endpoint-deletion classification](cubic-branch-precolor-obstruction-agent3.md); that theorem ensures every compatible adjacent pair extends for every sparse matching profile. In particular every required pair in this obstructing signed profile occurs in some safe assignment, but no law can meet the uniform marginals.

The maximum uniform active fraction for this sign pattern is exactly 5/8: the set consisting of vertex 000, its three neighbors and its antipode 111 induces a four-vertex star and an isolated vertex, hence is balanced. Random cube translations of this forest give each vertex inclusion 5/8. The upper bound above is independent of any computation. A targeted finite check of the 32 switching classes confirmed that the single class with all faces unbalanced is the only one with no balanced six-vertex subset; this numerical observation is not used in the theorem.

## 3. Positive restricted family: triangle inflation of any bridgeless cubic graph

Let B be a finite loopless bridgeless cubic graph (parallel edges permitted). Form H by replacing each vertex of B by a triangle, with its three ports corresponding to the three incident edges, and joining corresponding ports along original edges. For any assignment of signs to H, the signed active-label branch profile of section 1 admits a packing.

By Edmonds' perfect-matching polytope theorem, the all-1/3 edge vector of B is a convex combination of perfect matchings: its vertex sums are one, and every odd vertex cut has odd size and at least three edges since B is bridgeless. Sample a perfect matching M with each edge inclusion 1/3. The remaining graph is a 2-factor (cycles including possible double-edge cycles); orient each cycle in either direction with equal probability. At each triangle declare the port of the outgoing 2-factor edge inactive, leaving the other two ports active. Every port is inactive with probability (1-1/3)/2=1/3.

Every nonmatching external edge has its tail inactive, so the active induced subgraph has external edges only from M. Inside each triangle precisely two ports are active, forming one edge, and one of these is the M-port. Consequently every active component is a path on four vertices (two internal triangle edges linked by one M-edge). This is a forest independent of all signs. The criterion in section 1 proves the result.

This restricted positive theorem is compatible with the general cubic obstructions: even the triangular prism has arbitrary-profile negative examples, but not necessarily in the common-inactive-label signed subclass. We do not infer universal packing of arbitrary profiles on triangle inflations.

## Scope and next directions

The cube proves that the endpoint-deletion criterion cannot characterize fractional packing, even for simple bipartite cubic branch graphs. The signed reduction provides a bridge to weighted balanced induced-subgraph problems. A direct unweighted bound on maximum induced forests does not settle the weighted criterion; e.g. the cube's maximum forest has size five, and the all-frustrated-face signing makes that bound sharp for balanced induced subsets. Investigate weighted forest covers and other signed obstructions, and distinguish the common-inactive-label case from arbitrary varying active pairs. The quartic bipartite case remains open. No original-solution count increment.
