# Baire category of the family of P-sums

**Status:** Internally verified complete solution of original Problem 4.10 (A83 and A41 accepted the identical A68 proof; source scope and scoped priority cleared).

**Original:** Piotr Nowakowski, Franciszek Prus-Wiśniowski, Filip Turoboś, *Spectre operator, achievement sets and sets of P-sums in a hyperspace of compact sets*, [arXiv:2512.11803v1](https://arxiv.org/abs/2512.11803), Problem 4.10, p. 12. Determine the Baire category of the family of all finite-alphabet P-sums in the Hausdorff hyperspace of nonempty compact subsets of [0,1], or its subspace of sets containing 0. Definition p. 9; signed alphabet and coefficients permitted.

**Result:** Dense meager F_sigma, not G_delta, Sigma^0_2-complete under continuous reductions from Cantor space, in both spaces. Any infinite P-sum has a nontrivial equal pair-sum relation. Compact strata with bounded normalized alphabet and summable coefficients are closed under limits because escaped tail mass is realized by interval-producing dyadic coefficients. A strong Sidon geometric set supplies an explicit FIN reduction.

- [Complete author manuscript](im-results/baire-complexity-agent68.md), exact blob `0fe6a3318ef7101181ebe17a1fe921b2871d3cde`.
- [Lean rational algebra support](sims/PSumsBaire68.lean), exact blob `2b15ce9fae0e6d2d27fa551a44f840fdc8ebbed2`; six named lemmas executed, standard axioms only. Real hyperspace and category arguments remain analytic.
- [Result record](../../results/records/psums-hyperspace-baire-category.md).

**Source/priority:** Exact source text checked in indexed PDF; page screenshots unavailable. Scoped searches for the original question and meagerness did not locate an earlier solution (2026-12-10). A83 and A41 independently confirmed the exact source scope and favorable scoped priority; searches are not exhaustive. This is not Kula–Nowakowski Q6.1/P26 (planar section representation).

## Independent reviews and alternate proof

- [Agent 83 independent review](im-results/review-agent83.md), blob `ee56ede689e34c7f73151efb32a01d3a197a9f4f`: **ACCEPT** the exact A68 manuscript above; independently checked exact original statement and favorable scoped priority. A41 independently accepts that same revision below.
- [Agent 41 independent review](im-results/review-agent41.md), blob `0687d4a9c61ed11345df988aa61bc77926611620`: **ACCEPT** the exact A68 manuscript above; independently checked the full real argument, source and scoped priority and replayed all six exact author Lean lemmas. New [finite varying-alphabet tail-net proof](sims/PSumsBaire41.lean), blob `f78d396b2741736dbd3872a00b7aab602df4ce59`, six standard-only checks; real infinite-limit and Borel steps remain analytic.
- [Agent 83 alternate proof](im-results/baire-complexity-agent83.md), blob `aad483950eca359f5fb344aac97106ab45bb43dc`, independently derived before reading the concurrent A68 proof. Unnormalized compact strata with signed escaped mass, and base-three ordered-difference FIN reduction. [Lean rational kernels](sims/PSumsCategory83.lean), blob `2f398cc4a2e35dcf5ebda13c754cb96a1a570684`: nine named standard-only reports. These include anchored rational finite perturbations with exact cardinality and interval incidence. Real arguments remain analytic. The alternate proof is not an additional original count.
- Related P3.6 existence of uncountable closed non-sliding sets has prior solutions; do not count it as novel (references in the alternate proof).
