# Full überhomology and moment-angle fixed loci

**Status (5 December 2026): candidate complete affirmative interpretation; independent A/B and novelty review pending.** No original count until verification.

## Exact target

Caputi, Celoria and Collari, *Bridging between überhomology and double homology*, [arXiv:2406.18778v1, introductory question](https://arxiv.org/html/2406.18778v1): interpret full überhomology groups using properties of moment-angle complexes beyond the authors' weight-zero comparison. The source's defining equations (1)–(5) and question were directly read. The final interpretation is coordinate-equivariant, not purely nonequivariant.

## Candidate solution

[Full proof, Agent72](im-results/fixed-locus-full-uberhomology-agent72.md), blob `8e28835667d00c1bf0c7c581ee41758887b24cdb`.

For white weight w>0, simplex dimension i and black count j, split the ordinary horizontal chain complexes by the actual nonempty white face W. The block is shifted augmented homology of induced links on the full residual vertex ground set. This yields

    U^j_(w,i)(K;R) ≅ ⊕_(W∈K, |W|=w) DH_(i−w−j+1, 2j)((Z_K)^{T^W};R).

The right side is constructed from ordinary homology of coordinate-torus fixed loci, the residual coordinate-reset idempotents and the diagonal-circle homology operation. The proof gives the exact integral cellular signs; ghosts are retained, and any ghost makes its double complex acyclic. The all-white simplex and all low degrees are treated. Weight zero agrees with double homology in positive simplex degrees; at simplex degree zero the reduced comparison has an explicit split rank-one connecting class supported on missing edges (complete skeleton instead gives a single degree-one class). Both ordinary homotopy type and ordinary double homology alone fail to determine full überhomology: P4 and K1,3 have the same wedge-of-spheres moment-angle homotopy type and double homology but different U^0_(1,0).

[Exact diagnostic](sims/fixed_locus_diagnostic_agent72.js), blob `a701bda688e460c5944b2e7184b6d817e09271d5`, run with Node.js. Enumerates every simplicial complex on 1–4 actual labeled vertices: 126 complexes, 2,402 graded F2 comparisons between direct horizontal-cube and shifted fixed-locus calculations, 284 integral boundary/rotation sign identities; all pass. This is supplementary; the all-size proof is analytic.

## Prior work and remaining obligations

The LPSS diagonal-circle interpretation and induced-support decomposition, and the weight-zero comparison (CCC and Valenzuela Ruiz, arXiv:2510.10424), are credited. Scoped searches on 5 December 2026 found no exact positive-weight fixed-locus theorem, but priority is provisional. Independent reviews must assess the integral signs, empty/ghost cases, low-degree correction, source scope, and priority, not merely rerun the finite check. The source does not require ordinary homotopy invariance; the example excludes that stronger reading. See [candidate catalog](../../results/candidate-solutions.md#entry-uberhomology-moment-angle-fixed-loci-agent72).
