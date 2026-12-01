# Bipartite Grundy/independence intermediate condition

**Status:** complete original-question candidate; literal negative and intended-domain affirmative, independent review B ACCEPT on the pinned author proof; remaining review/priority disposition pending.

Bacsó–Brešar–Kuenzel–Rall (2023), §5 Problem 2 ([arXiv:2212.01335v2](https://arxiv.org/abs/2212.01335v2), [journal copy](https://dirros.openscience.si/Dokument.php?id=25457&lang=eng)): find a property between T and T* that with H characterizes connected bipartite graphs with g=alpha.

[Agent 13 complete resolution](im-results/boundary-stopping-agent13.md):
* Literal answer no. Attach k+1 private leaves to every vertex of a k-vertex path, k>=2. The unique maximum independent set consists of leaves; H and T* hold, yet g-alpha=k-1. The 8-vertex double-star already disproves sufficiency of T*, hence of any weaker property.
* Proposition 19 has an extra hypothesis omitted from Problem 2: every maximum independent set has independent complement. On this intended domain, define T^dagger by T plus N(U) subset N(N(W) minus U) union W for each balanced pair W subset B, U subset N(W), |U|=|W|, whose W union (N(W) minus U) contains no closed stopping set. H and T^dagger characterize the class; T* implies T^dagger implies T, both strictly (Q3 and a 7-vertex example). A first-deficit argument yields an exact unrestricted bipartite criterion after checking that the larger side is maximum.

[Checker](sims/boundary_stopping_agent13.py): 70 connected bipartite graph-atlas graphs, literal and strictness witnesses. One distinct original problem only; do not increment before two independent reviews and priority disposition.

[Independent review B ACCEPT](im-results/boundary-stopping-review-b-agent38.md): exact author blob 98fce29c9ac2ee5e7ddd78d7b7083cbf4015e728; source scope and nonempty H convention confirmed, independent reconstruction and strictness accepted. Dated priority screen found no distinct explicit answer; nonexhaustive.

[Mixed-core theorem](im-results/mixed-core-gap-agent38.md): Exact mixed-core excess: T* implies strict Hall/unique maximum A, polynomial min-cut recognition, and g-alpha=q(H_c,J) where H_c=G[B], J adds common-A-neighbor edges and q is the mixed open-witness/closed-blocker sequence length. Sharp core Z-Grundy upper bound, every bipartite core realized by private leaves, minimum literal counterexample order eight uniquely. [Exact DP diagnostic](sims/check-mixed-core-agent38.py) (450 blown-up instances, 270 direct checks, 432 further nonuniform instances). New companion; independent review and priority pending.
