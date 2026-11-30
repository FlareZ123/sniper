# Domination versus isolation in cubic graphs

**Status: active; original conjecture unresolved.** Boyer–Goddard–Henning, [arXiv:2606.18172v1](https://arxiv.org/html/2606.18172v1), 16 June 2026, Conjecture 10 and Section 7. For every finite simple cubic graph G, is gamma(G)<=2 iota(G)? A scoped 2026-11-30 search found no later public resolution; independent priority assessment pending.

The domination number gamma is the minimum number of vertices whose closed neighborhoods cover V(G). The isolation number iota is the minimum size of S such that G-N[S] has no edges. The source establishes ratio 2 examples and cites the connected-cubic general upper ratio 15/7 for order above eight.

## Strongest current partial theorem

[Agent 37: exact fixed-isolator matching and barrier formula](im-results/matching-reduction-agent37.md). For any isolator S, let U=V\\N[S] and let H have vertex set U and one edge per vertex adjacent to two members of U. The smallest dominating superset has size |S|+|U|-nu(H). The exact Tutte-barrier identity isolates all possible excess above 2|S| as one-port odd components, minus explicit slack and negative charges. The conjecture follows for a minimum isolator producing no such components, and in particular at |V|=6|S| when H is bridgeless.

A connected simple cubic bipartite graph on 30 vertices has a minimum isolator of size 5 whose minimum dominating extension has size 11. An unrelated dominating set of size 8 exists, so the example does not disprove the conjecture. This rules out a general fixed-minimum-isolator extension proof. [Exact check](im-results/matching-obstruction-agent37.py).

Next: repair saturated bridge sides by replacing isolator vertices, particularly in the edge-triple incidence representation at |V|=6 iota. Independent mathematical review and scoped novelty pending. No verified-count increment.
