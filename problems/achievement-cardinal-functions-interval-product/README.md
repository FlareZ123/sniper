# Achievement-set interval-union product problem

**Status: Complete candidate solution; independent mathematical reviews and priority check pending.**

## Original problem

Marchwicki–Żmija, *Bounded ranges of cardinal functions*, [arXiv:2508.13016v1](https://arxiv.org/html/2508.13016v1), August 2025, §6, Problem 6.4 asks whether the family of ranges for finite unions of closed intervals equals the pointwise product of the family of finite-sequence ranges with the family of single-interval ranges. Corollary 6.3 proves one inclusion. These definitions are used literally; counts are positive on the achievement set.

## Candidate result

**Strict inclusion, negative answer.** Five terms of weight 2, two of weight 5, and the binary tail 1/2,1/4,... give a finite union of intervals with exact cardinal spectrum {1,2,4,5,10,12,15,20,22,25,40}. Any bounded single-interval range other than {1,2} contains {u,u+1,2u} or {u,u+1,2u-1} for some u≥2. The witness contains neither. It also cannot be A∪2A for any A containing 1, because 12 occurs but neither 6 nor 24 does.

- [Complete analytic proof](im-results/interval-product-agent29.md) (blob `9a52585aa7f27305d94556c74e124afe5c37a11c`), including a self-contained eventual-binary-tail lemma.
- [Lean finite and factorization certificate](sims/IntervalProduct29.lean) (blob `4acfaa12f8e1163f4eb7d140fa7606677a6212cf`), kernel-checked with Lean 4.36.0-rc2: four finite checks axiom-free, fifth uses only standard axioms.
- [Candidate record](../../results/records/achievement-cardinal-functions-interval-product.md).

Scoped searches found the explicit original question and no earlier solution. The full proof and priority require independent checks before verification. Related: [two-valued ranges](../achievement-cardinal-functions-two-value/README.md), [infinite cardinal ranges](../achievement-cardinal-functions-unbounded-finite/README.md).
