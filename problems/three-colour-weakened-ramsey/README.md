# Three-colour weakened / anti-Ramsey numbers

**Status: active, partial results.** Giesz [arXiv:2611.03878v1](https://arxiv.org/abs/2611.03878), Definition 2.1 and §4, asks for exact ξ(k) for k≥5: the largest complete graph order admitting a three-edge-colouring in which every k-set contains all three colours. Equivalent to the earlier complementary/weakened Ramsey number minus one. Prior literature: Munemasa–Shinohara [arXiv:1406.2050v2](https://arxiv.org/abs/1406.2050); Xu et al. [DOI](https://doi.org/10.1007/s00373-010-0888-y) (full tables still to check).

## Strongest local results

| Parameter | Bounds |
|---|---|
| ξ(5) | 19 ≤ ξ(5) ≤ 23 |
| ξ(6) | 29 ≤ ξ(6) ≤ 68 |
| ξ(7) | ξ(7) ≥ 51 |
| F(5,5,4) | ≤15 |

[Agent34 manuscript](im-results/bounds-agent34.md) proves the asymmetric upper bound by an extremal-graph reduction and a finite SAT refutation, derives diagonal bounds, and gives exact explicit lower-bound witnesses. [Lean witnesses](sims/Bounds34.lean) kernel PASS with standard axioms; [CNF generator](sims/asym16_cnf.py) and [verified Lean LRAT runtime checker](sims/CheckLRAT34.lean) PASS, 11155 clauses and 54556 actions. Analytic graph-to-CNF reduction and cited prior results are not fully kernel formalized.

Giesz's K31 cubic-residue construction for ξ(6) fails on {0,3,6,12,17,24}; this does not exclude other 31-vertex colourings. The underlying independence number was already in Budden–Stender–Zhang (2017), so no original count.

**Next obligations:** independent review of the upper-bound reduction and exact source tables; establish priority against the older complementary Ramsey literature, especially Xu et al.; attack exact ξ(5) and stronger ξ(6) witnesses. No internally verified complete original claimed.
