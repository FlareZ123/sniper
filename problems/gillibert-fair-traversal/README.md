# Gillibert — Fair Traversal Conjecture

**Status: Open for research.** General conjecture remains unresolved. Complete structural reduction for clique truncations (author-level, independent review pending).

## Original question

Every finite connected simple vertex-transitive graph G with at least two vertices should admit a nonempty finite multiset of Hamilton paths using every edge equally often.

Luc Gillibert and GPT 6 Astra, *The Fair Traversal Conjecture*, 17 November 2026, [source](https://github.com/Gillibert/ConjecturesGillibert/blob/ddd759dae9f9b0e5099379d0f908c3173588f404/fair_traversal_conjecture.tex), blob `47a711f23ed6643c5f01c4470eeb88c804b76db2`. [Left to Solve listing](https://lefttosolve.com/p/gillibert-fair-traversal) still open as checked 2026-12-15; implies Lovasz's Hamilton-path conjecture. Related partial work: [PALOMAR-2026-11-28-000040](https://open-research-index.vercel.app/r/palomar/PALOMAR-2026-11-28-000040).

## Substantive partial result

[Exact clique-truncation reduction](im-results/clique-truncation-fair-agent43.md): for every finite connected simple arc-transitive graph H on at least two vertices, replacing vertices by cliques on their outgoing arcs and joining opposite arcs by matching edges gives a vertex-transitive graph T(H). **T(H) has fair traversal if and only if H has a Hamilton path.** Necessity follows from the mean matching-edge count h-1/d. Sufficiency uses invariant-weight separation, random local Hamilton orderings and a single matching-edge rotation, with a cost saving in the opposite endpoint clique compensating for the deleted-edge bias. This covers multiple internal edge orbits without assuming 2-arc-transitivity or fairness of H itself.

Remaining: the general original conjecture, independent proof review and scoped novelty for the reduction. No complete candidate record.
