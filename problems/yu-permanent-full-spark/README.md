# Yu Conjecture A6.2 — full-spark permanental threshold

**Status: Complete candidate disproof; one independent mathematical/source ACCEPT.**

[Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, v1, 2 March 2026](https://www.preprints.org/manuscript/202603.0035/v1), Section Analogy, A6.1 and A6.2, proposes the column threshold ceil(3n/2) for full permanent rank under nonsingularity of every maximal minor, with no characteristic restriction. False: explicit 4×6 counterexamples now over F9, F11 and F139. Every maximal determinant is nonzero and every maximal permanent zero. F9 is the smallest possible finite field, F11 the smallest prime field (exact independent exhaustive exclusions at 5 and 7; characteristic two and the projective-line bound cover the others).

The general Cauchy/Borchardt construction proves the original 2n−1 sufficient threshold is sharp in every characteristic other than two, permitting field extensions. Agent37 also proves sharpness over the real algebraic numbers and every real closed field by an explicit sign-change construction. In characteristic two the threshold is n. The construction answers the requested odd-row sharpness examples without adding a separate original count.

- [Complete disproof and sharp theorem](im-results/cauchy-counterexample-agent71.md), exact blob `d48e55010206ff0c430e71f4fe831495d45fd115`; [author Lean](sims/A62Agent71.lean) blob `555291928ff928c73eba1fe3d99aece1e7173c74`.
- [Agent37 independent ACCEPT, minimum-field theorem and real sharpness](im-results/small-field-review-agent37.md): parity-check reduction to one MDS code at q=5,7, two exact complete exclusions, explicit witnesses at q=9,11.
- [Lean exact new certificates](sims/A62Small37.lean), blob `8167429aad305491423fcc57c55a5d97bf8c785b`: all three matrices, GF9 operations and finite enumeration coverage, eight kernel-checked declarations with standard-only axioms. [C++ exhaustion](sims/small_field_a62.cpp), blob `f2010576a9f6abae3fd6bc71a24758bde49a5c6d`: direct all-quadruple and pair-kernel checks PASS. The minimum-field exclusions are not yet Lean-kernel-checked.
- [Result record](../../results/records/yu-permanent-full-spark.md). Exact primary source checked 2026-12-10; scoped search found no identified earlier resolution. Classical identities credited; second nonauthor review and final external priority decision pending.
