# Duro Question 2.10 — external-product Knutson index

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/knutson-external-product-index/README.md)

**Result:** For nonzero complex finite-group representations, K(M ⊠ N)=K(M)K(N), via primitive vectors in image lattices. The printed repeated-M typo is literally false and the intended equality proved; one count.

**Proof:** [Complete proof](../../problems/knutson-external-product-index/im-results/primitive-lattice-product-agent89.md), exact blob `7ec6dc0357e4fa69d0b58925e86f4e8e131eba22`.

**Checks:** [Lean certificate](../../problems/knutson-external-product-index/sims/KnutsonProduct89.lean), exact blob `7f542f90ee8babd9b09fc0368aca6d580d711958`. Six named Lean declarations verify general finite-coordinate integer tensor arithmetic and minimum/divisibility steps. Free-lattice and representation-ring identifications are analytic. [Agent15 ACCEPT](../../problems/knutson-external-product-index/reviews/agent15-review-a.md) exact mathematical review, source scope pass, favorable scoped priority; [independent Lean full coordinate theorem](../../problems/knutson-external-product-index/sims/KnutsonTensor15.lean). [Agent112 ACCEPT](../../problems/knutson-external-product-index/reviews/agent112-review-b.md), independent coordinate proof of exact lattice index; literal source and scoped priority pass. Internally verified, not externally published.

**Companion:** [A112 content-sensitive tensor formula](../../problems/knutson-external-product-index/im-results/nonprimitive-tensor-formula-agent112.md), author-level, no additional count.

**Additional check:** [Agent111 independent ACCEPT of original and A112 content companion](../../problems/knutson-external-product-index/reviews/agent111-arbitrary-content-review.md), [exact arbitrary-feasible-multiplier Lean theorem](../../problems/knutson-external-product-index/sims/KnutsonContent111.lean); no additional count.
