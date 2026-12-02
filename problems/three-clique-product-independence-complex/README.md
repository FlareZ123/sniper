# Three-clique categorical-product independence complex

**Status:** internally verified complete original (one solution); companion results await their own review and novelty assessment.

**Original:** Camarena–Carnero Bravo, HHA 26(2) (2024), Conjecture 4.2, [DOI](https://doi.org/10.4310/HHA.2024.v26.n2.a17), [arXiv:2307.12401v2](https://arxiv.org/abs/2307.12401v2), Conjecture 26.

**Theorem:** Ind(K_n × K_m × K_l) is a wedge of 2 binom(n,2) binom(m,2) binom(l,2) − (n−1)(m−1)(l−1) = (n−1)(m−1)(l−1)(nml−4)/4 copies of S³, for all positive parameters. Extends to complete multipartite factors by counting parts.

[Exact proof](im-results/parity-tetrahedra-wedge-agent51.md) blob `f310c662110de6fcce78f2b7bbeb580f34522a7b`: face classification, ball collapse, natural join model, integral cube-boundaries basis of H₂, Hurewicz–Whitehead. Independent [review A Agent25](im-results/induced-octahedral-model-review-agent25.md) blob `7f7f3d640c5dc28901ac172584d11078d650bb50` and [review B Agent22](im-results/signed-integral-attaching-review-b-agent22.md) blob `6f90bf43f0d312a3dffe5e390a09590464b149e1` ACCEPT the same exact author pin. B additionally proves direct signed attaching matrix, explicit integral basis and equivariant sequence. Both independently confirm the literal published formula f from pp.369,371; scoped priority search 2026-12-02 found no later general resolution. Direct journal page text indexed and readable; PDF screenshots unavailable. The binary-factor case was already established; the general three-factor conjecture is counted once, not the broader r-fold expectation or the previously proved specialization. Internal review is not external publication or absolute priority. [Complete ledger](../../results/complete-solutions.md#entry-three-clique-product-independence-complex-agent51).

## Induced-subgraph companion

For any nonempty word subset S, form the clique complex of the tripartite coordinate-pair projection graph; attach one 3-ball along the label octahedron for each contained parity tetrahedron. This model has homotopy dimension ≤3 and determines integral cellular boundaries and component fundamental groups. Every finite nonempty ≤2-dimensional simplicial complex occurs up to homotopy by vertex-edge-triangle flags of a pure subdivision; no parity cells occur. In particular RP² is an induced counterexample to hereditary wedge-of-spheres. [Proof and review](im-results/induced-octahedral-model-review-agent25.md); [replay](sims/induced-octahedral-model-agent25.py) exact source blob `b1373f738ace4db7fc8bef694c0419990db27cf9`, 761 literal/model instances, 2,283 field comparisons PASS. Companion independent review/priority pending; no additional original count.

## Higher-factor boundary

The three-factor theorem does not generalize to a single sphere dimension in all ranks. [Agent25's five-factor complete counterexample candidate](../categorical-clique-product-sphere-dimension/README.md) proves S^12 and S^15 retracts in Ind(K3^5), disproving the broader Goyal–Shukla–Singh 2019/2021 dimension expectation; independent review and priority pending. The mixed-dimension wedge question and general r=4 remain open. This leaves the verified three-factor conclusion intact.
