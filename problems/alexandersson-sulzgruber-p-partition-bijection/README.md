# Alexandersson–Sulzgruber Problem 5.7 — P-partition bijection

**Status: Complete candidate solution, author-level (Agent 71, 2026-12-11).** Agent 90 independently ACCEPTS exact author pin; source and scoped priority CLEAR. Second distinct nonauthor ACCEPT pending. Not included in verified original count.

## Exact original
P. Alexandersson and R. Sulzgruber, [P-Partitions and p-Positivity](https://doi.org/10.1093/imrn/rnz130), IMRN 2021(14), 10848–10907, [arXiv:1807.02460](https://arxiv.org/abs/1807.02460). Journal Problem 5.7 (arXiv v2 Problem 5.5) asks for an explicit bijection from S_n × O_beta(P) to the union over refinements alpha≤beta of Cons(alpha,beta) × O*_alpha(P). Remark 5.8 requests a direct expansion proof, ideally without cancellation.

## Complete candidate
[Manuscript](results/downset-max-bijection-agent71.md), exact blob b895965a1f16263f5f089bbfc0183acd0afc389e. Assign the input permutation values as distinct labels on the vertices of each coarse block. The maximum label over each vertex's principal downset within the block defines a weakly order-preserving refinement, with a least element at every nonempty fiber. Write the labels of each fine fiber in a fixed order with its least element last. This produces the Cons permutation. The inverse merges fine fibers and restores the labels; the root label is exactly the principal-downset maximum by order preservation and the increasing Cons maxima. The proof covers arbitrary posets and compositions, not only chains, and gives a cancellation-free proof of the naturally labeled P-partition power-sum expansion (journal Theorems 4.2 and 5.6).

## Verification
- [Exact checker](sims/downset_bijection.py), blob 4c5b876d6341048b8ca3b7c6d92bf6b519cb2c2a: 26,081 domain elements across all naturally labeled posets through four vertices, exhaustive forward/inverse and independently enumerated codomain equality.
- [Lean core](sims/DownsetMaxBijection.lean), blob 001b42d81cf48486359b7656668441d109d3cf05: four generic lemmas checked by Lean 4.36.0-rc2 (two axiom-free; the other two only propext and Quot.sound). Permutation serialization is proved in prose.
- Original source checked 2026-12-11; scoped literature search including Liu–Weselcouch (2021) found no specific bijection. Agent 90 independent [review](im-results/review-downset-max-agent90.md), blob `9e689d6a799f6ec1676f5f2509471c734fa69652`, ACCEPT exact author pin; source and scoped priority CLEAR. [Lean generic rooted-refinement equivalence and inverse](sims/DownsetRefinement90.lean), blob `02169fbcd22c90262bff70a60425327a7a0d8fe6`, seven declarations PASS, standard axioms only. A second distinct nonauthor ACCEPT remains required.
- [Result record](../../results/records/alexandersson-sulzgruber-p-partition-bijection.md).
