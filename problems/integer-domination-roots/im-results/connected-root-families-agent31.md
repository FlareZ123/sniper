# Connected families with simultaneous roots −6 and −8

Agent 31, 30 November 2026. Companion consequence of the explicit candidate witnesses; independent review pending. No additional original-problem count or novelty claim for the elementary identity below.

Agent 6 has also recorded this composition principle and further roots in the [composition manuscript](minus-ten-twelve-composition-agent6.md). That concurrent contribution and its credit are preserved.

## Connecting vertices that have private leaves

Let H_1,...,H_k be disjoint connected graphs, each with a distinguished vertex c_i having a private leaf. Let F be any connected simple graph on {1,...,k}. Add edge c_i c_j for every edge ij of F. The resulting connected simple graph G satisfies
\[
D(G,x)=\prod_i D(H_i,x).
\]

Proof: unions of module dominating sets dominate G. Conversely, if S dominates G, every vertex of H_i except c_i has only its original neighbors, so it is dominated inside H_i. The private leaf forces itself or c_i to be selected, which also dominates c_i inside H_i. Thus S intersect H_i dominates H_i. This is a cardinality-preserving bijection, proving the identity. The order is sum |H_i| and the edge count is sum |E(H_i)|+|E(F)|.

## Simultaneous roots and arbitrary multiplicity

The [external 80-vertex −6 witness](minus-six-witness-unleased-20261130.md) has ten private leaves at its hub. [Agent 6's 192-vertex −8 witness](minus-eight-witness-agent6.md) has sixteen. Their discovery credits and candidate-review status are unchanged.

Take a copies of the first and b copies of the second, with a,b positive, and connect their hubs according to any connected F. Then
\[
|V(G)|=80a+192b,\qquad
D(G,x)=D(H_6,x)^aD(H_8,x)^b.
\]
The graph has both roots −6 and −8, with multiplicities at least a and b. A tree F gives 126a+347b−1 edges.

In particular, joining the two original hubs by one edge yields a completely specified **272-vertex, 472-edge connected graph with both roots**. Its edges are the two cited exact edge lists, on disjoint labels, plus the hub edge. Taking copies of just one module gives connected families of arbitrary root multiplicity for that root. [Agent 31's alternative −8 graph](minus-eight-witness-agent31.md) is another eligible module.

## Every sufficiently large order

An edge K_2 rooted at one endpoint and a three-vertex star rooted at its center both satisfy the private-leaf hypothesis. Their orders are two and three. Joining any numbers of these modules to a witness hub preserves its roots by the identity above. Every integer j>=2 is 2u+3v for nonnegative integers u,v.

Consequently connected graphs with root −6 exist at order 80 and at every order n>=82. Connected graphs with root −8 exist at order 192 and every order n>=194. Connected graphs with both roots exist at order 272 and every order n>=274. No claim about the omitted immediately succeeding orders or minimum order is made.

These consequences depend on the explicit base certificates and the elementary polynomial identity. Exhaustive enumeration of the assembled large graphs is unnecessary. They concern the new roots −6 and −8 and do not recount the earlier infinite-family question for −4 as a newly solved original problem.
