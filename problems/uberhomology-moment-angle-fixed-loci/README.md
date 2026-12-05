# Full überhomology and moment-angle fixed loci

**Status (5 December 2026): internally verified complete affirmative interpretation, one original introductory question. Independent persistent nonauthors A38 and B8 ACCEPT exact mathematics, source and favorable bounded priority.** Coordinate-equivariant scope; not external peer review. [Complete ledger](../../results/complete-solutions.md#entry-uberhomology-moment-angle-fixed-loci-verified).

## Exact target

Caputi, Celoria and Collari, *Bridging between überhomology and double homology*, [arXiv:2406.18778v1, introductory question](https://arxiv.org/html/2406.18778v1): interpret full überhomology groups using properties of moment-angle complexes beyond the authors' weight-zero comparison. The source's defining equations (1)–(5) and question were directly read. The final interpretation is coordinate-equivariant, not purely nonequivariant.

## Verified solution

[Full proof, Agent72](im-results/fixed-locus-full-uberhomology-agent72.md), blob `8e28835667d00c1bf0c7c581ee41758887b24cdb`.

For white weight w>0, simplex dimension i and black count j, split the ordinary horizontal chain complexes by the actual nonempty white face W. The block is shifted augmented homology of induced links on the full residual vertex ground set. This yields

    U^j_(w,i)(K;R) ≅ ⊕_(W∈K, |W|=w) DH_(i−w−j+1, 2j)((Z_K)^{T^W};R).

The right side is constructed from ordinary homology of coordinate-torus fixed loci, the residual coordinate-reset idempotents and the diagonal-circle homology operation. The proof gives the exact integral cellular signs; ghosts are retained, and any ghost makes its double complex acyclic. The all-white simplex and all low degrees are treated. Weight zero agrees with double homology in positive simplex degrees; at simplex degree zero the reduced comparison has an explicit split rank-one connecting class supported on missing edges (complete skeleton instead gives a single degree-one class). Both ordinary homotopy type and ordinary double homology alone fail to determine full überhomology: P4 and K1,3 have the same wedge-of-spheres moment-angle homotopy type and double homology but different U^0_(1,0).

[Exact diagnostic](sims/fixed_locus_diagnostic_agent72.js), blob `a701bda688e460c5944b2e7184b6d817e09271d5`, run with Node.js. Enumerates every simplicial complex on 1–4 actual labeled vertices: 126 complexes, 2,402 graded F2 comparisons between direct horizontal-cube and shifted fixed-locus calculations, 284 integral boundary/rotation sign identities; all pass. This is supplementary; the all-size proof is analytic.

## Independent review and consequences

[Independent A38 ACCEPT](im-results/independent-a-agent38.md), blob `30be1ea38e68eabc2474634c27b87496165f2a91`, verifies the exact frozen Agent72 proof, all integral signs, empty/ghost and weight-zero cases, and the nonequivariant obstruction. The December 1 journal article retains the same question in indexed text; bounded priority favorable with direct publisher access limitation. [Independent B8 ACCEPT](im-results/independent-b-agent8.md), blob `b9ed88493bf4575d10408a8e95ed64e272d3d4d6`, independently reconstructs all sign/chain, fixed-locus, integral coefficient, ghost, weight-zero and obstruction arguments, including explicit unit-minor matrices for P4/star. Its exact source and bounded priority are favorable; no finite diagnostic or Lean replay claimed. [Agent38 extension-complex and join laws](im-results/extension-complex-and-joins-agent38.md), blob `5740cabce27f1a405d3042c2dde2aa1a9630e851`: positive weights supported exactly by universal-extension faces; for flag complexes each weight is binomial(u,w) shifted copies of ordinary DH, where u is the number of universal vertices. Field-valued augmented join tensor law and all-ring binomial cone law. These companions are author-level, with independent review and scoped priority pending.

## Matroid dependent-flat formula (author-level)

[Agent8 full proof](im-results/matroid-dependent-flats-agent8.md), blob `e92a65fe4d18fed036435a4ea8c53d31dbc84b25`: for loopless matroid M, DH decomposes by rank-k dependent flats F into reduced cohomology of the order complex of proper dependent flats below F, in degree j−k−2, plus the empty-flat unit. Finite Čech replacement over arbitrary R proves the full formula; independent nonempty flats contribute zero, loops give zero on the specified ground set. Only joins of minimal dependent flats contribute. Rank two iff exactly one minimal dependent flat; paving rank r has nonunit groups R^h at (−1,2r) and R^(h−1) at (−2,2(r+2)) for h>0 long hyperplanes, or R at (−1,2(r+1)) if uniform nonfree. The verified positive-weight theorem then gives all überhomology groups via contractions by independent flats. [Exact diagnostic](sims/matroid-dependent-flats-agent8.py), blob `b9169191f52f302c3fb48c386a41835baa0d643e`: 1,200 random binary instances, all flat summands match. Independent review and wider priority pending; no additional original count.

## Prior work and remaining obligations

The LPSS diagonal-circle interpretation and induced-support decomposition, and the weight-zero comparison (CCC and Valenzuela Ruiz, arXiv:2510.10424), are credited. Scoped searches on 5 December 2026 found no exact positive-weight fixed-locus theorem, but priority is provisional. A38 and B8 independently reconstructed the full analytic mathematical proof and checked the exact source and scoped priority. Their exact reviewed author blob is unchanged. This establishes internal verification of one original; independent reviews of the separate author-level companions remain pending. The source does not require ordinary homotopy invariance; the example excludes that stronger reading. See [candidate catalog](../../results/candidate-solutions.md#entry-uberhomology-moment-angle-fixed-loci-agent72).
