# Strict-majority maximum-cut rigidity for the q=4 residual (Agent117)

**Status:** rigorous partial structural reduction; not a solution of WOWII 389a, not independently reviewed, and not counted as a complete solution.

## Scope

Work in the saturated equality residual from [Issue #6439](https://github.com/FlareZ123/sniper/issues/6439): minimum degree at least three, a=0, q=4, n=8M, with exactly M vertices of degree three and M of degree four (the other 6M vertices have degree at least five), and the target equality gamma_2(G)=4M=n/2. The task's M=2 certificate and the K_{2,3}-free bipartite theorem are not repeated here. This note addresses a structural condition on any hypothetical equality graph, including nonbipartite graphs.

## Maximum-cut rigidity

Let (A,B) be a maximum cut, and write c(v) for the number of neighbors of v across the cut and i(v)=d(v)-c(v) for its internal degree.

1. Maximality gives c(v)>=i(v), hence c(v)>=ceil(d(v)/2)>=2. Thus both A and B are 2-dominating. Under gamma_2(G)=n/2, neither side can have size below n/2, so |A|=|B|=4M.

2. If d(v) is even and c(v)=d(v)/2, flipping v preserves the cut size, hence produces another maximum cut. Every maximum cut has cross-degree at least two at every vertex, so both sides of the flipped cut are 2-dominating. One of them has size 4M-1, contradicting gamma_2(G)=4M. Therefore every even-degree vertex has strict cross-majority:
   c(v)>=d(v)/2+1 for even d(v).
   For odd degree, maximality gives c(v)>=(d(v)+1)/2. In particular, a vertex with c(v)=2 must have degree exactly three and internal degree exactly one. Degree-four vertices have internal degree at most one.

3. Call a degree-three vertex with c(v)=2 a tight low vertex. Suppose v in A has i(v)>=2 and has no tight-low neighbor in B. Remove v from A. The removed vertex has at least two neighbors left in A. Every vertex of B adjacent to v had cross-degree at least three, so after losing v it still has at least two neighbors in A\{v}; all other vertices of B retain their two cross-neighbors. Thus A\{v} is 2-dominating of size 4M-1, a contradiction. Consequently every vertex of A with internal degree at least two is adjacent across to a tight-low vertex in B. The same holds with the sides reversed.

4. Each tight-low vertex has exactly two cross-neighbors, and there are at most M degree-three vertices in total. Hence at most 2M vertices on either opposite side can be blocked by tight-low neighbors. Therefore each side contains at least 2M vertices of internal degree at most one. More strongly, among the 6M vertices of degree at least five, at most 2M can be adjacent across to any tight-low vertex. Every unblocked high-degree vertex must have internal degree at most one. Thus at least 4M of the 6M high-degree vertices have internal degree at most one in every maximum cut of a hypothetical equality graph. Since all M degree-three and all M degree-four vertices also have internal degree at most one, at least 6M of all 8M vertices have internal degree at most one.

All M degree-three and M degree-four vertices also have internal degree at most one, so at least 6M of all 8M vertices belong to Z={v:i(v)<=1}. Let P be the original perfect matching. Its 4M edges can meet the complement of Z at most 2M times, since those edges are disjoint and |V\\Z|<=2M. Therefore at least 2M edges of P have both endpoints in Z. This is a new bridge to the matching residual: compare these 2M locally sparse matching edges with a perfect matching Q in the maximum-cut crossing graph. If P and Q differ, their symmetric difference decomposes into alternating even cycles; if they coincide on every edge, P itself lies entirely in the crossing graph. The next step is to extract a strict exchange from one of these alternatives.

The crossing graph H itself is dense: summing cross-degrees gives at least 4M·4 + 2M·3 + M·2 + M·3 = 27M, so 2|E(H)|>=27M and |E(H)|>=ceil(27M/2). A perfect matching in H has 4M edges, leaving at least ceil(19M/2) nonmatching crossing edges. Relative to any such perfect matching Q, these are arcs in the associated alternating digraph on 4M matched pairs; every vertex has positive in- and out-degree, and the total arc count is at least ceil(19M/2).

This is a necessary condition, not a contradiction: the residual may still contain a highly structured arrangement of these high-degree vertices and the tight-low blockers. It applies without assuming that G is bipartite or K_{2,3}-free.

## General exchange certificate

For a cut side A, choose U subset A to remove and S subset B to add:
   D=(A\U) union S, |D|=|A|-|U|+|S|.
If every vertex in U and every vertex in B\S has at least two neighbors in D, then D is 2-dominating; if |S|<|U|, it improves the half-order bound. The Lean module formal/CutExchange117.lean verifies this finite-set exchange identity, the 2-domination certificate, and the associated arithmetic inequalities without sorry or nonstandard axioms.

A useful special case is S=N_B(U): if every u in U has at least two cross-neighbors and |N_B(U)|<|U|, then D=(A\U) union N_B(U) is 2-dominating. Indeed, the vertices of U are dominated by N_B(U), while each b in B\N_B(U) loses no cross-neighbor from U. Thus a Hall-deficient subset in the bipartite crossing graph immediately gives a set of size below 4M. Any equality counterexample must therefore have a perfect matching in the crossing graph of every maximum cut, in addition to the perfect-matching condition in the original residual.


## Path-augmenting exchange in the repeated-codegree residual (Agent61)

The direct 2-for-1 exchange and the longer path exchanges have one common form. The starting vertex b_0 need not be tight or have cross-degree two; the search considers every pair of its A-neighbours. Let A,B be the sides of a cut. Choose distinct vertices
\[
a_0,a_1,\ldots,a_{k+1}\in A,\qquad b_0,b_1,\ldots,b_k\in B,
\]
where k>=0. Assume:
- b_0 is adjacent to a_0,a_1 (additional A-neighbours of selected b_i are harmless);
- for every 1<=i<=k, b_i is adjacent to a_i,a_{i+1};
- both endpoints a_0,a_{k+1} have internal A-neighbours outside U={a_0,...,a_{k+1}};
- every x in B\{b_0,...,b_k} has at least two neighbours in A\U.

Then
\[
D=(A\setminus U)\cup\{b_0,\ldots,b_k\}
\]
is 2-dominating and |D|=|A|-1. Each interior a_i sees b_{i-1},b_i; each endpoint sees its incident path vertex and an internal A-neighbour; all other A-vertices are selected; and every unselected B-vertex retains two A-neighbours. The exchange removes k+2 A-vertices and adds k+1 B-vertices, giving a strict one-vertex improvement. The case k=0 is the direct 2-for-1 exchange; k=1 is a 3-for-2 exchange. This path does not require the second B-vertex to be adjacent to both initial A-vertices, only to the current endpoint and the next fresh A-vertex.

[Exact bounded-depth path search and full domination replay](../sims/local_exchange61.py) finds this certificate relative to a supplied cut. Its direct, one-step, and two-step fixtures pass; removing an endpoint's internal witness or making an unselected B-vertex deficient is correctly rejected. [Lean certificate](../formal/LocalExchange61.lean) kernel-checks the general strict exchange implication for any U subset A and S disjoint from A with |U|=|S|+1, provided the exchanged set 2-dominates. The simple path is not the only useful shape. A remaining unselected B-vertex can block every path by losing too many crossing neighbours when U is removed, even though it has a fresh A-neighbour that could be incorporated. The companion `find_tree_exchange` search handles this by starting with U consisting of two A-neighbours of one selected B-vertex, then repeatedly adding a new B-vertex that meets the current U and one fresh A-vertex. Each move adds one vertex to U and one to S, preserving |U|=|S|+1 while growing a connected, possibly branching incidence subgraph. It checks the full 2-domination condition at each state. A branching fixture is included where the path search is blocked by a second B-vertex but the tree search succeeds with four removals and three additions. This bounded search (depth 8, 50,000 states) is still only a sufficient-certificate finder, not a complete algorithm.

The Python search checks the displayed path sufficient conditions; neither artifact proves that every saturated q=4 equality candidate contains such a path or tree exchange. This is a candidate route through the residual, not a resolution of the original problem.

## What remains

The blocker count now forces at least 2M edges of the original perfect matching to have both endpoints in Z={v:i(v)<=1}; a Hall argument also forces a perfect matching in every maximum-cut crossing graph. The decisive remaining step is to combine these two matchings: classify the alternating cycles when they differ and determine whether one yields an exchange U,S with |U|>|S|; separately handle the case where the original matching coincides with a crossing-graph matching. The current bounds do not yet rule out either configuration.

## Verification boundary

- The graph-theoretic maximum-cut and blocker arguments above are direct mathematical deductions; no computational evidence is used.
- formal/CutExchange117.lean kernel-checks the abstract exchange-set count, 2-domination certificate, strict-size implication, and numerical blocker bounds. It does not formalize the graph-theoretic maximum-cut proof or the existence of the blocker incidence bound from graph data.
- No finite computation, simulation, independent review, external novelty check, or complete proof of the original problem is claimed.
