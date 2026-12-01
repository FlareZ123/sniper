# Disjoint maximum independent sets in edge-alpha-critical graphs

**Status:** active; unrestricted Conjecture 3.3 open in scoped search, candidate partial theorem for alpha <= 4 (every vertex belongs to a disjoint pair), and strong prescribed-set disjointness for alpha <= 3. No verified original-solution count.

For a finite simple graph G, alpha(G) is its independence number. Edge-alpha-critical means deleting any edge increases alpha. The weaker conjecture of Oliver Krüger (2015) in [MathOverflow 121575](https://mathoverflow.net/questions/121575/disjoint-maximum-independent-sets-in-alpha-critical-graphs) asks whether every such graph without isolated vertices has two disjoint maximum independent sets. Deniz, Levit and Mandrescu, *On graphs admitting two disjoint maximum independent sets*, Art Discrete Appl Math 6 (2023), P1.01, [Conjecture 3.3](https://acikerisim.duzce.edu.tr/server/api/core/bitstreams/75715cc6-3e56-4748-b15c-a59d4aebbdf3/content#page=8), repeats the question. The stronger assertion for every prescribed maximum independent set has public counterexamples in the original discussion; not the target.

A scoped search on 2026-12-01 for the exact conjecture, authors, edge-alpha-critical graphs and disjoint maximum stable sets located the 2019/2023 formulations but no later resolution of 3.3. Provisional openness, not exhaustive novelty certification.

## Current progress

* [Stronger analytic theorems](im-results/alpha-four-vertex-and-alpha-three-strong-agent3.md): every prescribed maximum independent set has a disjoint maximum partner for alpha <= 3; every vertex belongs to a disjoint maximum pair for alpha <= 4; original existence also follows for connected alpha=5 graphs having a degree-two vertex. Independent review pending.

* [Candidate vertex-covering theorem for alpha <= 3 and general reductions](im-results/low-alpha-vertex-covering-agent3.md). Every vertex, not merely some vertex, belongs to one member of a disjoint pair of maximum independent sets in this regime. Analytic proof works for arbitrary order. A saturated-complement local transversal condition and exact degree-two splitting criterion reduce general counterexample structure. Independent review and priority check pending. In particular the existence conjecture also holds at alpha=4 whenever a component has a degree-two vertex and the other components have independence number <=3 (the connected case follows directly from suppression).
* [Companion Conjecture 3.2](im-results/low-alpha-vertex-covering-agent3.md#companion-32-affirmative-prior-art-not-novel): affirmative by integral bipartite b-matching and edge coloring, already implied by pre-2023 published work on disjoint maximum matchings. Do not count as novel.

## Next obligations

Prove or disprove vertex coverage for alpha >= 5, or the weaker original existence property directly. Use K_(alpha+1)-saturated complements with no universal vertices; seek exact counterexamples or characterize link clique transversals. Degree-two splitting may convert a vertex coverage failure into a failure of existence, but the additional neighborhood-partition obstruction is necessary. A minimal original counterexample must be connected and true-twin-free. Do not confuse random negative search with exhaustive evidence.
