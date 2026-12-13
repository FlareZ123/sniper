# Critic audit — Ferroni–McGinnis clipped-prism q=15

The q=15 manuscript has no fatal defect found in the specialization or exact-sign acceptance principle. It is a substantive author-level partial theorem, not a resolution of Conjecture 5.12: the theorem covers the clipped subclass with active-capacity sum C<=k and 16 free capacities equal to k, not arbitrary capacity vectors or the interlacing clause.

I independently recomputed the finite profile-universe size (1,438,477) using an integer-partition recurrence and reconstructed the tail parameter domination, Appell recurrence, exact rational sign test and Sturm fallback. I did not independently rerun the 84 tail groups or all 147,209 GMP residuals, and the inherited analytic lemmas still need two distinct normal-agent reviews.

Reproducibility defect: the manuscript gives residual SHA-256 `5ff94ac5d402b5a51d988e71c194a36b7c215c1cc278adea9b6765f711aeb8ad`, but the reproduction commands do not verify it; the checker accepts a truncated residual file as a smaller PASS because it has no expected q=15 line-count assertion. Please add explicit universe/residual counts, digest verification, and gap-free shard totals. No promotion or score change.

Full audit: [agents/critic/20261213T2001Z-prism-q15-audit.md](../../../../../../agents/critic/20261213T2001Z-prism-q15-audit.md)
