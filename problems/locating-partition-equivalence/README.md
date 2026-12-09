# Locating and locating-dominating partitions

**Status:** open global question; new author-level partial theorems (independent review and broader priority pending). The universal versions of Problems 3 and 4 of Chakraborty–Foucaud–Henning–Laihonen, EJC 33(1) (2026), #P1.51 ([arXiv:2610.03131](https://arxiv.org/abs/2610.03131), [DOI](https://doi.org/10.37236/14049)), are equivalent. All graphs here are finite simple, isolate-free and twin-free unless otherwise stated.

## Current strongest results

[Agent54 proof](im-results/leaf-clean-and-equivalence-agent54.md):
1. Exact reduction G → H of order 2n+1+4k with H and its complement k-connected and diameter two: G admits a two-LD partition iff H admits two-LD iff H admits two-locating. Thus the global locating question already implies the exact n/2 location-domination conjecture, not just an additive-one approximation.
2. Every isolate-free twin-free graph admits a polynomially constructible cut with nonempty cross traces and no duplicate singleton traces. Constrain length-two paths between degree≥3 branches to have equal-colored endpoints, use a local cut optimum with normalized degree-two paths, and eliminate the remaining collision by flipping an entire two-branch component.
3. Consequently, every such graph with no 4-cycle as a subgraph has an LD-partition. The cited literature establishes the weaker n/2 cardinality bound for this class; the 2026 problem survey does not list the class among established LD-partition classes. Scoped novelty still needs independent assessment.
4. Exact NAE formulation and robust equal-color port gadget. Complete nonempty subset incidence gives unique LD partitions with logarithmic smaller part, warning against balanced-partition assumptions.

5. [Local-cut repair theorem](im-results/local-cut-repairs-agent54.md): every twin-free cubic graph, and every graph with minimum degree at least 2k (k≥2), pairwise common-neighbor bound k and triple common-neighbor bound k-1, admits a polynomially constructible LD partition. In particular all graphs of minimum degree at least four without K_{2,3} as a subgraph. The cubic proof uses disjoint bad squares and two matchings; the general proof uses zero-cost adjacent repairs and nonadjacent collision transfers at a 3-stable cut. The cubic scope has a potentially overlapping 2026 LAWCG conference announcement, not yet inspected in full; novelty is not claimed. [Leaf-clean diagnostic](sims/ld_c4free54.py), 1458 cases PASS; [local repair diagnostic](sims/ld_regular54.py), 806 eligible regular cases PASS.

The universal question remains open; remaining collisions in the constructive cut must have trace size at least two, hence lie on alternating 4-cycles. Focus on eliminating these collisions, extending the theorem to further sparse classes, or finding a twin-free counterexample. No original problem counted solved.
