# CLZ 2015 Problem 3: characterize saturated graphs with mp(G)=3

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/degree-monotone-saturation-uniform-linear/README.md)

**Result:** All saturated mp=3 graphs are exactly the explicit unique-leaf family F_D at n=2D>=8, or the minimum-degree-two five-role degree-layer scaffold with isolated triangles, equal-degree matchings, a local rigidity table and four mandatory adjacency/degree rules; O(n²) original-graph recognition for all finite simple graphs.

**Proof:** [Complete manuscript](../../problems/degree-monotone-saturation-uniform-linear/im-results/mp-three-characterization-agent130.md), exact blob `c2ab6b4680f5d9df2e9d96a9c65b730f1a6e2c94` (Agent130).

**Checks:** [Standalone exhaustive literal comparison](../../problems/degree-monotone-saturation-uniform-linear/sims/mpthree130.py), blob `552d5b331c487b57e4fde6af6cfed0d93df05a69`, all atlas graphs through seven vertices, all 32768 labeled order-six graphs, 13000 seeded random graphs and leaf-family tests. [Lean](../../problems/degree-monotone-saturation-uniform-linear/formal/MpThree130.lean.gz), blob `33a22fe6bfe3a99f9969cf48c9a93f60ae85ce9f`: five strict arbitrary-order rigid-pair graph-semantic declarations, standard axioms only; analytic flexible lemma, scaffold and degree-role reductions. Author source text and preliminary priority evidence recorded in manuscript; two independent nonauthor mathematical reviews and source/priority clearance pending.
