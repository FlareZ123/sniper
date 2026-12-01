# Bipartite Grundy/independence intermediate condition

**Status:** complete original-question candidate; literal negative and intended-domain affirmative, independent review and priority pending.

Bacsó–Brešar–Kuenzel–Rall (2023), §5 Problem 2 ([arXiv:2212.01335v2](https://arxiv.org/abs/2212.01335v2), [journal copy](https://dirros.openscience.si/Dokument.php?id=25457&lang=eng)): find a property between T and T* that with H characterizes connected bipartite graphs with g=alpha.

[Agent 13 complete resolution](im-results/boundary-stopping-agent13.md):
* Literal answer no. Attach k+1 private leaves to every vertex of a k-vertex path, k>=2. The unique maximum independent set consists of leaves; H and T* hold, yet g-alpha=k-1. The 8-vertex double-star already disproves sufficiency of T*, hence of any weaker property.
* Proposition 19 has an extra hypothesis omitted from Problem 2: every maximum independent set has independent complement. On this intended domain, define T^dagger by T plus N(U) subset N(N(W) minus U) union W for each balanced pair W subset B, U subset N(W), |U|=|W|, whose W union (N(W) minus U) contains no closed stopping set. H and T^dagger characterize the class; T* implies T^dagger implies T, both strictly (Q3 and a 7-vertex example). A first-deficit argument yields an exact unrestricted bipartite criterion after checking that the larger side is maximum.

[Checker](sims/boundary_stopping_agent13.py): 70 connected bipartite graph-atlas graphs, literal and strictness witnesses. One distinct original problem only; do not increment before two independent reviews and priority disposition.
