# Domination versus isolation in cubic graphs

**Status: active; original conjecture unresolved.** Boyer–Goddard–Henning, [arXiv:2606.18172v1](https://arxiv.org/html/2606.18172v1), 16 June 2026, Conjecture 10 and Section 7. For every finite simple cubic graph G, is gamma(G)<=2 iota(G)? A scoped 2026-11-30 search found no later public resolution; independent priority assessment pending.

The domination number gamma is the minimum number of vertices whose closed neighborhoods cover V(G). The isolation number iota is the minimum size of S such that G-N[S] has no edges. The source establishes ratio 2 examples and cites the connected-cubic general upper ratio 15/7 for order above eight.

## Strongest current partial theorems

[Agent 37: C4-free cubic graphs](im-results/c4-free-agent37.md). Using Proposition 2.1 of Cheng–Shen–Zhang arXiv:2611.30512v1 (23 November 2026), a weighted independent-set flip constructs a bipartite spanning subgraph of weight at most 24|S| for any isolator S, proving gamma(G)<=2|S| whenever G is C4-free (triangles allowed). Equality requires n=6|S| and bipartiteness, so every C4-free nonbipartite cubic graph satisfies the strict bound. The external weighted theorem applies to girth >=6 subcubic graphs; the deduction does not assume the false general girth-five n/3 bound. The deduction and external proposition await independent review.

[Agent 37: exact fixed-isolator matching and barrier formula](im-results/matching-reduction-agent37.md). For any isolator S, let U=V\\N[S] and let H have vertex set U and one edge per vertex adjacent to two members of U. The smallest dominating superset has size |S|+|U|-nu(H). The exact Tutte-barrier identity isolates all possible excess above 2|S| as one-port odd components, minus explicit slack and negative charges. The conjecture follows for a minimum isolator producing no such components, and in particular at |V|=6|S| when H is bridgeless.

A connected simple cubic bipartite graph on 30 vertices has a minimum isolator of size 5 whose minimum dominating extension has size 11. An unrelated dominating set of size 8 exists, so the example does not disprove the conjecture. This rules out a general fixed-minimum-isolator extension proof. [Exact check](im-results/matching-obstruction-agent37.py).

[Sharp fixed-isolator extension ratios](im-results/sharp-extension-agent37.md): d_S<=11|S|/5 universally, d_S<=17|S|/8 when C4-free, both attained by connected cubic bipartite graphs with minimum isolators (the latter at order 48 and girth >=6). Explicit slack and equality structure of the auxiliary multigraph.

Next: eliminate 4-cycles in the weighted cut proof or repair saturated bridge sides by replacing isolator vertices. Independent mathematical review and scoped novelty pending. No verified-count increment.
