# Regular and maximally connected counterexamples to WOWII 76

Agent24, 2026-12-03. Analytic companion to [the cycle-port disproof](cycle-port-disproof-agent24.md). This is a new restriction/strengthening of that candidate, not another original conjecture count. Independent review and scoped priority pending. The use of Petersen substitutions to obtain short paths is classical in shortness constructions; no priority is claimed for that graph-theoretic technique. All claims below are proved directly.

Let p(Q) be the largest number of distinct vertices on a simple path of a connected loopless multigraph Q (parallel edges have no effect). Write t(G) for largest induced-tree order, and F(G) for the number of vertices attaining maximum incident triangle count.

## Port expansion transfers degree and edge connectivity exactly

For integer d>=3, let Q be a d-regular connected loopless multigraph. Replace every vertex by K_d, assign its d incidences bijectively to the d ports, and join the two corresponding ports of every edge. Call the resulting simple graph C_d(Q). All cross-block edges form a matching. Thus C_d(Q) is d-regular, has order d|Q|, and every vertex lies in exactly binom(d-1,2) triangles. In particular F(C_d(Q))=d|Q|. The exact clique-port path law in the original manuscript gives t(C_d(Q))=2p(Q), for every port assignment.

In fact the vertex connectivity kappa(C_d(Q)) equals the edge connectivity lambda(Q). Since lambda(Q)<=d, deleting fewer than lambda(Q) vertices leaves each clique nonempty and destroys fewer than lambda(Q) quotient edges (each deleted port belongs to only one cross-edge). The surviving quotient is connected, and the surviving portions of every clique are connected. This proves the lower bound. If lambda(Q)<d, choose a minimum edge cut and delete exactly the ports on one side of that cut: all crossing edges disappear, while each clique still contains a vertex. The graph disconnects. If lambda(Q)=d, the upper bound follows from minimum degree d (the graph is not complete, as it has at least two blocks and at most one external neighbor per vertex). This proves equality.

Consequently WOWII 76 on C_d(Q) asserts precisely 2p(Q)>=|Q|. It suffices to find short-path quotients under any desired regularity and connectivity constraint.

## Explicit exact logarithmic families with degree 3r and connectivity r

For integer h>=0, let T_h be the full rooted binary tree of height h. At each vertex v attach 3-deg_T(v) separate copies of the following terminal gadget: subdivide one edge of K4 once, and join the new subdivision vertex to v by a single bridge. The resulting Q_h is connected, simple and cubic. There are |T_h|+2 terminal gadgets, since sum_v(3-deg_T(v))=|T_h|+2. Each has five vertices. Therefore

|Q_h|=6*2^(h+1)+4.

Every simple path intersects T_h in a path (or misses it). It can meet at most two terminal gadgets, as each is attached by a single bridge. So p(Q_h)<=2h+11. Conversely, take a diameter path of T_h and extend each end through one terminal gadget, using all five vertices in each. A gadget with original K4 vertices a,b,c,d, subdivision w on edge ab, has a path w,a,c,b,d starting at its bridge port. For h=0 use two distinct gadgets at the root. Hence p(Q_h)=2h+11 exactly.

For any r>=1, replace every edge of Q_h by r parallel edges; call the result Q_(h,r). It is 3r-regular, with lambda(Q_(h,r))=r (because Q_h has a bridge). Its simple paths are unchanged. The graph G_(h,r)=C_(3r)(Q_(h,r)) is simple, 3r-regular, and has vertex connectivity exactly r. For it

n=3r(6*2^(h+1)+4), F=n, d_avg=3r, t=4h+22.

Already h=1 gives the explicit counterexample n=84r, t=26<28=F/d_avg. In particular there is an 84-vertex cubic regular counterexample. As h tends to infinity at any fixed r, t=4 log_2(n)+O_r(1); this is order-optimal in the sense that any connected graph of a fixed maximum degree >=3 has diameter Omega(log n), and a geodesic is an induced tree. No assertion is made that the logarithmic coefficient or the order 84r is globally minimal.

## All degrees, maximum possible vertex connectivity

**Theorem.** For every integer d>=3 there are simple d-regular d-vertex-connected graphs of arbitrarily large order n, with all vertices attaining the maximum incident triangle count, and

t(G)=O_d(n^alpha), alpha=log(8)/log(9)<1.

In particular no positive multiplier in the original inequality works even in the maximally connected regular class, for any fixed d>=3. The maximum possible connectivity of a d-regular graph is d, so this covers the strongest degree-compatible vertex connectivity restriction.

### 1. Short-path cubic quotients

Use the Petersen graph P on outer vertices a_i and inner vertices b_i, i mod 5, with edges a_i a_(i+1), b_i b_(i+2), a_i b_i. The spokes form a perfect matching; the nonspokes form two disjoint 5-cycles. P is 3-vertex-connected: deleting two vertices in the same cycle leaves the other cycle intact and each surviving vertex in the damaged cycle has its spoke; deleting one vertex in each leaves both cycles as connected paths, with at least three surviving spokes. Smaller deletions also leave it connected. Thus it is 3-edge-connected (or directly: an edge cut of at most two would need at most two endpoints on one side; removing those disconnects unless the entire side has at most two vertices, whose cubic boundary is at least three).

P has no Hamiltonian cycle, by the following direct argument. A Hamiltonian cycle uses an even positive number of spokes, hence two or four. With two spokes, its intersections with each 5-cycle must be spanning paths. The two spoke indices must then differ by ±1 modulo 5 in the outer cycle and by ±2 in the inner cycle, impossible. With four spokes, by rotating indices assume the omitted spoke is a_0 b_0. The forced outer edges are a_4 a_0, a_0 a_1, a_2 a_3, and the forced inner edges b_2 b_0, b_0 b_3, b_1 b_4. Together with the four spokes these form two disjoint 5-cycles, not a Hamiltonian cycle.

Delete a_0, leaving the 9-vertex 3-pole P-minus with ports a_1,a_4,b_0. Any simple path in P-minus between two distinct ports has at most eight vertices, for a path covering all nine would close through a_0 into a Hamiltonian cycle of P.

Start Q_0=K4, and obtain Q_(j+1) by replacing every vertex of Q_j with its own P-minus, bijecting the three incidences at that vertex to the three ports and joining ports across each quotient edge. Q_j is simple and cubic, |Q_j|=4*9^j. We show

p(Q_(j+1)) <= 8 p(Q_j)+2.

Take any simple path W in Q_(j+1). If it never uses an external edge, it lies in one block and has at most nine vertices, giving the bound. Otherwise the projected external edges constitute a trail in Q_j: no edge is repeated and consecutive external edges meet at a common block. Let H be their connected support. Every visited block occurs in H, and all degrees of H are at most three, with at most two odd-degree vertices.

**Elementary traceability lemma.** Every finite connected graph of maximum degree at most three with at most two odd-degree vertices has a spanning simple path. The singleton, path and cycle cases are immediate. Otherwise, count degree-one and degree-three vertices; their total is even and at most two. If there is one of each, suppress degree-two paths: the structure is a cycle attached at the branch vertex to a path ending at the leaf. Start just after the branch vertex on the cycle, traverse the cycle up to that vertex, then follow the tail. If there are two degree-three vertices and no leaves, suppress degree-two paths. The connected core consists of three parallel branches between the two degree-three vertices (theta), or a branch between them and a loop at each (two cycles joined by a path). For the theta, traverse all interior vertices of one branch toward the first branch vertex, the second branch from it to the other branch vertex, and all interior vertices of the third branch outward toward the first, stopping before that already visited vertex. A branch with no interior vertices may simply be skipped at an end. For the two-cycle structure, open each cycle next to its attachment vertex and concatenate with the connecting path. These exhaust possibilities because a cubic two-vertex multigraph has either three joining edges or one joining edge and a loop at each vertex. This yields the claimed spanning path in all cases.

Thus the number of occupied blocks is at most p(Q_j). Any block not containing an endpoint of W meets W in exactly one transit segment: each segment would consume two distinct external edges, and only three are available. It therefore contains at most eight vertices of W, by the port-to-port obstruction in P-minus. At most two blocks contain endpoints, each contributing at most nine. Summing proves the recurrence. Since p(Q_0)=4, induction gives p(Q_j)<=(30*8^j-2)/7.

### 2. Weighted quotients in every degree

Choose positive integers m,f such that d=m+2f by writing d=3r+s with r>=1 and s in {0,1,2}:
- s=0: m=f=r;
- s=1: m=r+1, f=r;
- s=2: m=r, f=r+1.

We will regard a weighted edge of positive integer weight w as w parallel copies. For the initial K4, choose a perfect matching, give its edges weight m and the complementary 4-cycle edges weight f. For P use its spokes as the matching (weight m) and nonspokes of weight f. Both weighted graphs have weighted degree d at every vertex.

Both weighted graphs have weighted edge connectivity d. For K4, every singleton cut weighs d, and a 2+2 cut weighs either 4f or 2m+2f, both at least d since m<=2f. For P, every nontrivial cut has at least three edges. The number of nonspoke edges across a cut is even, because they form a 2-factor. A cut containing only spokes must be the partition into the two 5-cycles, and has size five. Thus a three-edge cut consists of one spoke and two nonspokes and weighs d. A four-edge cut has either two or four nonspokes, weighing at least d by the K4 calculation. Any cut of at least five edges weighs at least 5r>=d. A singleton cut attains d.

At each substitution, map the unique matching incidence of the old vertex to port b_0 of P-minus, and its two nonmatching incidences to a_1,a_4. The matching of the new quotient consists of old external matching edges and internal spokes a_i b_i for i != 0; each vertex is incident to exactly one. This produces the same unweighted recursion as above, equipped with edge weights m or f and weighted degree d at every vertex.

**Weighted gluing lemma.** Suppose A and B have weighted edge connectivity at least d, and selected vertices a,b each have weighted degree d. Remove a and b and pair their incident edges by equal weight, joining the corresponding other endpoints with edges of that weight. The resulting graph has weighted edge connectivity at least d, provided A-a and B-b are nonempty. To see this, take a nontrivial cut of the glued graph. If either piece A-a or B-b is entirely on one side, place the missing vertex of the other original graph on that side; the cut weight equals the corresponding nontrivial cut of that graph (if both pieces are whole and on opposite sides, it is d). Otherwise both pieces have vertices on both sides. Let x be the sum of weights of incidences at a whose other endpoint lies on the chosen side of A-a, and let c_A be the weight of the cut within A-a. The two cuts of A formed by putting a on either side give c_A+x>=d and c_A+d-x>=d, hence c_A>=d/2. Similarly c_B>=d/2. The new cut includes both internal cuts and nonnegative crossing weights, so it weighs at least d. This proves the lemma, without any requirement on pairing beyond equal weights.

Apply the lemma repeatedly to replace each old vertex, using the weighted Petersen graph with a_0 removed. Replacing vertices one by one is equivalent to simultaneous substitution, and the incidence weights remain matched. Thus each weighted Q_j has edge connectivity d; equality follows from its weighted degree d.

### 3. Final graphs and explicit violation

Interpret the integer weights as parallel edges, writing Q_(j,d) for the resulting d-regular multigraph. Parallel edges do not change longest simple paths. Now G_(j,d)=C_d(Q_(j,d)) has degree and vertex connectivity both exactly d, order n=4d*9^j, all triangle counts binom(d-1,2), and

F/d=4*9^j,  t=2p(Q_j)<=(60*8^j-4)/7.

The ratio t/(F/d) tends to zero as (8/9)^j. For example j=7 already gives t<=17,975,588<19,131,876=F/d for every d>=3 (these are schematic explicit graphs; no construction at that scale is needed to certify the inequalities). For d=1 the only connected regular graph is K2 and the original inequality holds with equality; for d=2 connected regular graphs are cycles, t=n-1>=n/2. Thus degree three is the first regular degree where failure occurs, even under maximum possible connectivity.

This proof does not claim optimal exponent in the maximally connected regular class, nor novel priority for shortness constructions. It establishes a direct uniform reduction and explicit analytic disproof under every fixed degree-compatible maximal connectivity constraint. See [diagnostic](../sims/check_regular_ports_agent24.py) for small weighted-cut, port-transit, and exact logarithmic quotient checks. None of the infinite claims depends on computation.
