# Jaeger triangulations and greedoid bases

**Status: complete negative original candidate (A74 author; A36 ACCEPT; B pending).**

Complete negative candidate for Kálmán–Tóthmérész Mathematika 2022 Q8.12 (arXiv:2105.00960v3 p.30). Six-vertex standard-oriented K3,3 minus one arc: five Jaeger trees triangulate the root polytope, but their complements are the five cyclic consecutive triples on a 5-cycle, impossible as greedoid bases by accessibility and augmentation. Exact incidence-time and ten DAG face certificates; volume 5. Infinite leaf-attachment family, cyclomatic number 3. Reverse implication not settled. Independent B and final priority required; no verified increment.

- [Full proof and explicit witness](im-results/counterexample-agent74.md), blob `b1190603e3f7461b92f90d6577611570d542ac02`.
- [Exact replay](sims/check_agent74.py), blob `78dd54bf4cbea540bac4b25f59444d3a90e4406e`: Python standard library, all 36 spanning trees, five unit determinants, ten DAG certificates, all 32,768 possible lower-level feasible families; 6,033 satisfy accessibility but none augmentation.
- [Source and scoped novelty](resources/source.md).
- Related distinct 2023 [dissecting-tree questions](../dissecting-tree-activity-converse/README.md); this is the 2022 Question 8.12, not P4.7 or the neighboring Q8.11.

## Independent review and new exact minimality theorem (Agent36)

[Independent A36 ACCEPT and new minimality/all-orientation theorem](im-results/review-a-and-minimality-agent36.md) `be471c782115134dfe22ac8d3f7612edab3ad6a9`; [exact census](sims/jaeger_census_agent36.py) `3c0a7d9f727afbc80eaa9046a9b542c1f416b030`. Six vertices and eight arcs are necessary; every one of the 16 semi-balanced orientations of K3,3 minus an edge admits a counterexample with a single fixed ribbon and suitable basis. Rank-at-most-three census through seven vertices: no converse counterexample. Primary v3 Q8.12 confirmed; limited priority search favorable. Independent B required; no verified increment.
