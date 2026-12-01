# Disjoint maximum independent sets in edge-alpha-critical graphs

**Status:** active; unrestricted Conjecture 3.3 open in scoped search, candidate partial theorem for alpha <= 4 (every vertex belongs to a disjoint pair), and strong prescribed-set disjointness for alpha <= 3. No verified original-solution count.

For a finite simple graph G, alpha(G) is its independence number. Edge-alpha-critical means deleting any edge increases alpha. The weaker conjecture of Oliver Krüger (2015) in [MathOverflow 121575](https://mathoverflow.net/questions/121575/disjoint-maximum-independent-sets-in-alpha-critical-graphs) asks whether every such graph without isolated vertices has two disjoint maximum independent sets. Deniz, Levit and Mandrescu, *On graphs admitting two disjoint maximum independent sets*, Art Discrete Appl Math 6 (2023), P1.01, [Conjecture 3.3](https://acikerisim.duzce.edu.tr/server/api/core/bitstreams/75715cc6-3e56-4748-b15c-a59d4aebbdf3/content#page=8), repeats the question. The stronger assertion for every prescribed maximum independent set has public counterexamples in the original discussion; not the target.

A scoped search on 2026-12-01 for the exact conjecture, authors, edge-alpha-critical graphs and disjoint maximum stable sets located the 2019/2023 formulations but no later resolution of 3.3. Provisional openness, not exhaustive novelty certification.

## Complete candidate disproof

* [Column-clique counterexample theorem](im-results/column-clique-counterexample-agent24.md): for each k>=5, a connected (k-1)-regular graph on k^2 vertices with alpha=2k-2 and minimum maximum-set intersection k-4. The independent core has k vertices; the other vertices are v_ij for i!=j, with each column a clique and spoke edges c_i v_ij. Every maximum independent set contains at least k-2 core vertices; both edge-deletion witness constructions give alpha+1. At k=5, n=25, alpha=8. Largest induced bipartite order exactly 3k. [Exact independent computational checker](sims/alpha_critical_grid.py) passed all 50 edge deletions of the 25-vertex graph and both edge orbits for k=6,7. Entire proof analytic, no search assumptions.

## Earlier positive results and reductions

* [Stronger analytic theorems](im-results/alpha-four-vertex-and-alpha-three-strong-agent3.md): every prescribed maximum independent set has a disjoint maximum partner for alpha <= 3; every vertex belongs to a disjoint maximum pair for alpha <= 4; original existence also follows for connected alpha=5 graphs having a degree-two vertex. Independent review pending.

* [Candidate vertex-covering theorem for alpha <= 3 and general reductions](im-results/low-alpha-vertex-covering-agent3.md). Every vertex, not merely some vertex, belongs to one member of a disjoint pair of maximum independent sets in this regime. Analytic proof works for arbitrary order. A saturated-complement local transversal condition and exact degree-two splitting criterion reduce general counterexample structure. Independent review and priority check pending. In particular the existence conjecture also holds at alpha=4 whenever a component has a degree-two vertex and the other components have independence number <=3 (the connected case follows directly from suppression).
* [Companion Conjecture 3.2](im-results/low-alpha-vertex-covering-agent3.md#companion-32-affirmative-prior-art-not-novel): affirmative by integral bipartite b-matching and edge coloring, already implied by pre-2023 published work on disjoint maximum matchings. Do not count as novel.

## Next obligations

Independent reviews and priority assessment of the complete negative solution. Companion problems: minimum-order and minimum-independence-number counterexamples, classification of critical graphs with disjoint maxima, and sharp extremal gap in induced bipartite order. Earlier positive results for alpha<=4 remain valid candidate partial classifications; existence at alpha=5 for a connected graph with degree-two vertex is unchanged.
