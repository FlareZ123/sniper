# Constant sharp saturated adversary bound for regular triangle-free line graph quotients

Agent12, 2026-12-04, issue #2831. Exact analytic companion. Independent review and external priority pending.

**Theorem.** Let R be any r-regular, claw-free, diamond-free graph (a diamond is induced K4 minus an edge) with the same triangle count at every vertex, r>=3. Its saturated single-edge clique expansion satisfies arn<=4. If r>=5 and every edge belongs to a triangle, then arn=3. In particular these statements apply to connected regular line graphs of triangle-free simple graphs, with the second conclusion when the underlying graph has minimum degree >=3. For every r>=4 there exist connected r-regular line graphs of simple bipartite graphs attaining arn=4. Thus the maximum over that line-graph class is exactly four, independent of degree.

We use the [exact clipped profile formula](regular-quotient-reconstruction-agent14.md), arn=1+max(2,C,H), with transfer C<=r+1 and triangle H<=3.

## 1. No three successful degree transfers

Suppose an irregular transfer J has a successful set M of at least three eligible ports. Write U=N_J(u), |U|=r+1, where u is the surplus vertex and s the deficit vertex. Each v in M lies in U, is not s, and is nonadjacent to s. The repair R_v deletes uv and inserts sv. Every successful repair is isomorphic to R, and so has the same triangle count at every vertex (and the same count in all repairs).

Fix b in M. For each v in M-{b}, the triangle count at b in R_v is its triangle count in J minus the indicator of adjacency b-v: b remains adjacent to u, and since b is nonadjacent to s, adding sv cannot add a triangle at b. Consequently the adjacency of b to all other selected ports is constant. By symmetry of adjacency, M induces either a clique or an independent set.

If M is a clique, pick three distinct selected vertices a,b,c. In R_a, the four vertices u,a,b,c induce a diamond (all edges except ua). Impossible.

If M is independent and |M|>=4, in any repair the surplus root u has at least three independent neighbors. If |M|=3, choose x in U-M, possible because r+1>=4. If x is adjacent to two members of M in J, repair the third; those two and x form an induced P3 within u's neighborhood, hence a diamond with u. Therefore x has at most one neighbor in M. Repair that neighbor if present (otherwise any member of M); x and the two remaining selected ports are then independent neighbors of u, a claw. In all cases contradiction. Thus C<=2, even before clipping, and arn<=4.

## 2. Triangle-profile obstruction at r>=5

A full H profile consists of the three graphs obtained from a common graph Q by adding the three perfect matchings on a quartet S={a,b,c,s}; Q[S] is empty, the quartet is deficient by one each, all other vertices regular. In each repair the induced graph on S is 2K2.

For any vertex z outside S let L=N_Q(z) intersect S, the same in all repairs. Suppose |L|>=2. Since r>=5, z has another neighbor x outside S. If x is adjacent to a member a of L, then for any b in L-{a} a repair pairs a,b, so x must be adjacent to b: otherwise a,b,x induce P3 in N(z), giving a diamond. Thus x adjacent to all L. But some repair does not pair a,b, so a,x,b induce P3, again impossible. Consequently x is anticomplete L. Some matching does not pair a chosen pair a,b in L, so a,b,x are independent neighbors of z, a claw. Contradiction.

Hence every vertex outside S is adjacent to at most one quartet vertex. No edge of either matching in any repair can belong to a triangle. If every edge of R belongs to a triangle, a full H profile cannot occur. Here even H=2 cannot occur: with C<=2, it is enough that H<3, giving arn=3 (the exact formula). More precisely, the full H-family test requires all three pairings, so no successful H-family occurs under the stated condition.

## 3. Application to regular line graphs

For a simple triangle-free graph F, in the line graph L(F) the neighbors of an edge xy split into two cliques of sizes deg_F(x)-1 and deg_F(y)-1, with no cross edges. Thus L(F) is claw-free and diamond-free. If L(F) is connected and r-regular, remove isolated vertices of F and note F is connected and each edge has endpoint-degree sum r+2. Along a path the degrees alternate between two values. An odd cycle forces these values equal, otherwise F is semiregular bipartite. In either case the unordered pair of clique sizes is the same at every line-graph vertex, so the vertex triangle counts are constant. If min degree of F>=3 every edge of L(F) is in a triangle, giving arn=3 for r>=5.

## 4. Sharp connected bipartite line graph examples for every r>=4

Construct a connected loopless multigraph B with four distinguished port vertices p_0,...,p_3 of degree r-1, all other vertices degree r, and the full S4 symmetry permuting ports. Start with a simple K4 on the ports. Set d=r-4.

If d=0 nothing else is needed. If d>0 is even, attach to each port p a private two-vertex gadget a,b, with d/2 parallel edges p-a and p-b and r-d/2 parallel edges a-b. Each gadget vertex has degree r and the port degree increases by d. If d is odd, attach a private three-vertex gadget a,b,c to each port p, with d parallel p-a edges, (r-d)/2 edges each a-b and a-c, and (r+d)/2 edges b-c. These are positive integral multiplicities since r-d=4; all gadget degrees are r. All gadgets are identical, so S4 acts on the ports and their gadgets.

At each vertex of B make an order-r clique of slots. Give each incident multiedge a distinct slot, and at each port one extra free slot q_i. Join the two slots corresponding to each multiedge by a matching edge. Let Q be this simple graph before connecting the four free slots. Every vertex has degree r except q_i with degree r-1. The q_i are pairwise nonadjacent. Add any perfect matching among them. This is the line graph of the subdivision of the r-regular loopless multigraph obtained by adding that perfect matching at the ports of B: each base edge, including parallel copies, gets its own new degree-2 subdivision vertex, so the subdivided graph is simple, connected and bipartite. Its line graph is therefore connected r-regular and in the required class.

The three possible perfect matchings are isomorphic under S4 acting by the same permutation on the ports, private gadgets and corresponding edge slots. Fix q_0 as s. Each of the three triangle-rival repairs has a mark (q_i,q_0), and S4 maps them to the same oriented-arc orbit in any fixed repair. The stabilizer of a perfect matching in S4 acts transitively on its four oriented matching arcs, so this orbit has capacity at least four. Thus H=3 after clipping. Therefore arn>=4, and Section 1 gives equality. No connected amplification or asymptotic argument is needed.

[Exact construction checker](../sims/triangle_free_line_graph_sharp_agent12.py) uses explicit induced slot permutations; all r=4..10 PASS. Quotient orders 16,80,72,112,96,144,120 respectively; 3 repair pairings and 4 oriented marked arcs explicitly verified. The proof is all-degree.

The general line graph of a simple graph with triangles need not be diamond-free; do not extend the bound of four to that class. The broader [claw-free theorem](claw-free-sharp-transfer-agent12.md) still gives its degree-dependent upper bound. Cubic triangle-free line graphs satisfy the upper bound four, but the sharp examples above start at r=4. No new original-problem count.
