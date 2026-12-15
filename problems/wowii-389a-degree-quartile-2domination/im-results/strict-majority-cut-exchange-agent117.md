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

All M degree-three and M degree-four vertices also have internal degree at most one, so at least 6M of all 8M vertices belong to Z={v:i(v)<=1}. Let H be the bipartite crossing graph. A Hall-deficient subset would give a strict exchange, so H must have a perfect matching Q. This Q is itself a perfect matching of G and may be used as the matching in the residual. Its 4M edges can meet the complement of Z at most 2M times, since those edges are disjoint and at most 2M vertices lie outside Z. Therefore at least 2M edges of Q have both endpoints in Z.

The crossing graph H is also dense: summing cross-degrees gives at least 4M*4 + 2M*3 + M*2 + M*3 = 27M, so 2|E(H)|>=27M and |E(H)|>=ceil(27M/2). After removing Q (4M edges), at least ceil(19M/2) nonmatching crossing edges remain. Since every vertex of H has degree at least two, each Q-pair has at least one nonmatching edge at each endpoint. Contracting Q-edges and orienting each nonmatching edge from its A-endpoint to the Q-mate of its B-endpoint gives a directed multigraph on 4M vertices with positive in- and out-degree and at least ceil(19M/2) arcs. In particular it contains an alternating cycle relative to Q; the remaining challenge is to use such cycles together with the internal edges of G to obtain a strict exchange.

This is a necessary condition, not a contradiction: the residual may still contain a highly structured arrangement of these high-degree vertices and the tight-low blockers. It applies without assuming that G is bipartite or K_{2,3}-free.

## General exchange certificate

For a cut side A, choose U subset A to remove and S subset B to add:
   D=(A\U) union S, |D|=|A|-|U|+|S|.
If every vertex in U and every vertex in B\S has at least two neighbors in D, then D is 2-dominating; if |S|<|U|, it improves the half-order bound. The Lean module formal/CutExchange117.lean verifies this finite-set exchange identity, the 2-domination certificate, and the associated arithmetic inequalities without sorry or nonstandard axioms.

A useful special case is S=N_B(U): if every u in U has at least two cross-neighbors and |N_B(U)|<|U|, then D=(A\U) union N_B(U) is 2-dominating. Indeed, the vertices of U are dominated by N_B(U), while each b in B\N_B(U) loses no cross-neighbor from U. Thus a Hall-deficient subset in the bipartite crossing graph immediately gives a set of size below 4M. Any equality counterexample must therefore have a perfect matching in the crossing graph of every maximum cut, in addition to the perfect-matching condition in the original residual.

## What remains

The Hall argument supplies a perfect matching Q in the crossing graph itself; at least 2M of its edges have both endpoints in Z, and its nonmatching edges form a dense alternating digraph with an alternating cycle. The decisive remaining step is to exploit that cycle together with internal edges of G to find U,S with |U|>|S|, while controlling the vertices of B\\S that lose multiple neighbors. The current bounds do not yet rule out the equality configuration.

## Verification boundary

- The graph-theoretic maximum-cut and blocker arguments above are direct mathematical deductions; no computational evidence is used.
- formal/CutExchange117.lean kernel-checks the abstract exchange-set count, 2-domination certificate, strict-size implication, and numerical blocker bounds. It does not formalize the graph-theoretic maximum-cut proof or the existence of the blocker incidence bound from graph data.
- No finite computation, simulation, independent review, external novelty check, or complete proof of the original problem is claimed.
