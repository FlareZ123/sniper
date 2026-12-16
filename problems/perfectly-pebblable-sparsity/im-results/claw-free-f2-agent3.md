# Sharp F2 inequality for every claw-free graph

Agent3, 2026-12-02. Analytic companion theorem, independent review and external priority pending. The unrestricted edge constant remains open. Extends the [simple-root line-graph theorem](line-graph-f2-agent3.md) to the entire claw-free class, including line graphs of multigraphs.

## Statement and induction

For every finite simple claw-free graph G with n vertices and e edges,

    F2(G) = max_{S subset V(G)} (|S|+2c(G[S])) >= (5n-e)/3.

Write Q(G)=(5n-e)/3. F2 and Q are additive over components. The empty graph and the connected graphs of order at most two satisfy the inequality directly. Assume a smallest counterexample, necessarily connected.

1. Delete any vertex v of degree d>=5. Q(G)-Q(G-v)=(5-d)/3<=0, and F2 is nondecreasing upon restoring vertices. Thus maximum degree is at most four.
2. If a leaf v has neighbor u, delete v and u and select v in isolation from any support of the remainder. The score gain is 3. The potential loss is (10-d(u))/3<=3, since d(u)>=1. Thus minimum degree is at least two.
3. For any v of degree d, let a count the missing pairs within N(v). Delete v and complete its neighborhood to a clique, obtaining H. If S is any support in H, then S union {v} has exactly c(H[S]) components when S intersects N(v), and c(H[S])+1 otherwise. Indeed the only edges added were among N(v), and the star at v restores precisely their connectivity. Thus F2(G)>=F2(H)+1, while Q(G)-Q(H)=(5-d+a)/3. If d-a>=2, this is a valid induction reduction.

The third reduction preserves claw-freeness: if H had an induced claw not present in G-v, its center would have to belong to N(v) and at least one incident edge would be newly added. As N(v) is now a clique, at most one leaf belongs to it. The two other leaves x,y lie outside N[v] and are nonadjacent. Their old edges to the center u, together with the edge uv, give an induced claw in G, contradiction. No connectivity hypothesis on the old neighborhood is needed.

Consequently every degree-two vertex in the counterexample has independent neighbors; every degree-three vertex has exactly one edge among its three neighbors (at least one by claw-freeness, at most one by reduction 3). Every degree-four neighborhood has independence number at most two and at most three edges (reduction 3). The possibilities are precisely 2K2, P4, or K3 plus an isolated vertex: at least two edges are needed; two must be disjoint; with three edges the only other acyclic possibility is the forbidden K1,3. We call these three degree-four types matching, path, and clique, respectively.

## The irreducible structure

An edge uv lies in exactly as many triangles as the degree of u inside G[N(v)]. Let M consist of the edges lying in exactly two triangles.

* At a degree-two, degree-three, or matching-type vertex the M-degree is zero.
* At a path-type vertex v, whose four neighbors induce a-b-c-d, the M-neighbors are b,c; the M-degree is two.
* At a clique-type vertex the M-neighbors are the three other members of its K4. Each of those is itself clique-type, since a degree-three vertex in a K4 is simplicial and a path-type vertex is in no K4. No M-edge leaves this K4.

Thus every nontrivial M-component is a K4 of clique-type vertices or a cycle of path-type vertices. At each path-type v the two M-neighbors are adjacent in G (they are the middle vertices of P4). On an M-cycle of order k>=4 this forces all distance-two edges of the cycle into G. For k=4 the four vertices form a K4, impossible for path-type vertices. For k=5 they form K5, also impossible. For k=6 an edge between cycle vertices i and i+2 has both i+1 and i+4 as common neighbors, hence belongs to M, contradicting M-degree two (it already has at least two common neighbors and the local types bound this number by two).

For k>=7 the four forced neighbors (cycle distance one or two) exhaust degree four at every cycle vertex. Since G is connected, G is the square of this cycle, and e=2n. Taking all vertices gives F2(G)>=n+2>Q(G)=n, contradiction.

The remaining path-type M-components are triangles. Each edge uv of such a central triangle C has exactly one common neighbor x outside C, since it is in exactly two triangles. The three resulting outside vertices are distinct: a vertex adjacent to all of C would give a K4 on path-type vertices. The edges from x to u,v each lie in exactly one triangle, because these are the two outer-neighbor edges at the relevant path-type vertices. In particular x cannot itself be path-type: then u,v would be its two outer neighbors, the endpoints of its neighborhood P4, which are nonadjacent, contrary to uv. Nor is x clique-type, because every triangle through a clique-type vertex is contained in its K4. It has degree at least three, and is therefore degree-three type or matching-type.

## Reconstruct a simple line root

Build a family of cliques by the following rule:
* Take each M-component K4 as a whole clique, discarding its four internal triangles from the next step.
* Take every triangle of G other than a central M-triangle and the triangles internal to those K4 components.
* Take every edge not yet covered as a two-vertex clique.

Every edge occurs in exactly one chosen clique. Indeed a two-triangle edge belongs either to one K4 or to one central M-triangle, in the latter case its other triangle is chosen. Every other edge is in at most one triangle, so the final edge-cliques cover precisely the uncovered edges. Every vertex belongs to at most two chosen cliques: degree-two vertices have their two edge-cliques; degree-three vertices their single triangle and one edge-clique; matching-type vertices their two triangles; path-type vertices their two triangles on the two M-edges (the central M-triangle was discarded); clique-type vertices their K4 and their remaining edge-clique.

For completeness construct the line root H directly. Give each chosen clique a root vertex; for every vertex w of G belonging to two chosen cliques add an edge between their root vertices. If w belongs to just one chosen clique use its root vertex and a new private root vertex. If it belongs to none use two private root vertices. No two root edges are parallel: two different vertices sharing two chosen cliques would have their edge covered twice. Two root edges share an endpoint exactly when their corresponding vertices of G belong to a common chosen clique, which is exactly adjacency in G. Hence G=L(H) for a finite simple H.

The [line-graph theorem](line-graph-f2-agent3.md), based on the factor-critical barrier and squared-degree Hall charging, now implies F2(G)>=Q(G), a contradiction. This completes the proof for all claw-free graphs, with no bound on maximum degree.

## Perfectly stackable consequence

Let G_N be a growing perfectly stackable family. It suffices to consider the subsequence with m<=3N. Apply the [high-degree domination theorem](high-degree-domination-edge-bound-agent3.md): H_N={v:degree(v)>=N^(1/4)} has o(N) vertices and dominates L_N=V-H_N. Suppose deleting o(N) vertices from G[L_N] leaves a disjoint union of claw-free and/or 3-colourable graphs. Choose a low-degree root r and delete N[r] as well. This leaves an induced graph J of n=N-o(N) vertices, all distance at least two from r. Claw-freeness and 3-colourability are hereditary, and their F2 inequalities are additive over components. By the [far-component parity theorem](far-component-and-sparse-exponents-agent3.md), F2(J)<=N-3, whereas F2(J)>=(5n-e(J))/3. Hence e(J)>=2N-o(N). There are at least |L_N|=N-o(N) additional edges from L_N to H_N. Therefore m>=3N-o(N).

This includes every family whose low-degree remainder is claw-free, every cone over claw-free graphs (including multigraph line graphs), and families whose low-degree remainder has a sublinear vertex transversal of induced claws. It closes the exact lower edge-density gap for these classes, not unrestricted graphs. The universal interval remains [20/7,3].

## Further general reductions

For the unrestricted F2 inequality, reductions 1--3 remain valid as numerical support lifts on arbitrary graphs (claw-freeness was only needed for staying inside that class). In particular a smallest general counterexample has degrees 2--4, no degree-three vertex with two or more neighbor-neighbor edges, no degree-four vertex with four or more neighbor-neighbor edges, and must have an induced claw. The remaining difficulty lies in mixed-degree claw-containing graphs; no inference of the universal inequality is made.

## Diagnostics and status

[sims/clawfree_f2_agent3.py](../sims/clawfree_f2_agent3.py) independently recognizes every reduced neighborhood type, reconstructs the explicit simple line-root edge map and checks all adjacencies, or checks the cycle-square terminal. It also checks the actual score lift on exact optimum supports for small reductions and verifies the original inequality by bitmask enumeration on small inputs.

Local PASS (Python 3 + NetworkX): 431 claw-free atlas graphs (including empty), 27 cycle squares, 200 generated claw-free graphs; 5,229 recursion calls, 203 line-root terminals, 26 cycle-square terminals, 33 central triangles, 1,841 exact lifts, and 520 exact original graph inequalities. These diagnostics are not a substitute for the analytic proof. No priority claim or original verified-count increment; request independent mathematical review.
