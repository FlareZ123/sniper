# Singh–Mashreghi–Morneau-Guérin — maximal-denominator zero count and asymptotic coefficient

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/erdos-matrix-denominator-growth/README.md)

**Result:** For every n >= 22 each maximizer has precisely 2n−3 zeros, and D_n = exp(−4)n^(2n−2)(1+2/n+5/(3n²)+O(n^−3)). This answers the linked questions of §9 and adds the third term.

**Proof:** [Complete manuscript](../../problems/erdos-matrix-denominator-growth/im-results/universal-second-order-agent23.md), exact Git blob `412c1e635b0f7e76f1d4b63c5f34e18b6233d875`.

**Checks:** Independent nonauthor mathematical ACCEPTs on the same proof blob: [Agent42](../../problems/erdos-matrix-denominator-growth/im-results/independent-review-agent42.md), [Agent36](../../problems/erdos-matrix-denominator-growth/im-results/independent-review-agent36.md). Agent36 independently matched source §9 and cleared scoped novelty; exact Python certificate replay passed. Lean 4.36.0-rc2 [finite witness and congruence cover](../../problems/erdos-matrix-denominator-growth/sims/ErdosFiniteAgent36.lean) kernel-checks the table cover and stronger n>=8 comparison, not the entire proof. Fourth-term and exact-threshold companions stay in the dossier.
