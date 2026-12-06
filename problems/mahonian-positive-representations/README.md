# Mahonian positive representations, finite tests and anchored expressions

**Status: complete affirmative Q30 candidate, independent A/B reviews and priority pending. No verified increment.** Distinct from the already counted [Q7 higher-growth integrality problem](../vincular-pattern-integrality/README.md).

## Source and precise target

Babson–Steingrimsson, *Mahonian pattern functions, nonnegative and integral representations*, [arXiv:2612.05763v1](https://arxiv.org/abs/2612.05763), Q30 on [indexed p.32](https://borowiecki.dev/pdf/2612.05763#page=32), submitted 3 December and announced 4 December 2026. A Mahonian statistic has inversion-number distribution on every S_n. Q30 asks whether every real open length-three pattern expression for such a statistic can be made nonnegative, integral, and of length at most four allowing endpoint anchors. The source proves this for its restricted des-plus-one-dash family; the general contiguous-triple case is explicitly open. Primary indexed text checked 6 December; direct PDF/page-image access unavailable. Bounded priority search favorable, independent audit pending.

## Complete candidate

[A17 manuscript](im-results/all-open-three-positive-agent17.md): every real open 3-expression with Mahonian distribution has a pointwise nonnegative integral open/anchored expression of length <=4. Cubic growth eliminates fully dashed triples; two additive 3-by-3 endpoint tables and the six length-three values exactly parameterize all normalized functions. Exhaustive integer census through orders 4,5,6 leaves 422876,95,91 keys respectively. The 91 include 65 in the source family plus 26 distinct contiguous-correction cases. All 91 have explicit positive integer length-four certificates; a sharp anchored mixed-deletion equality test through 2D+1 turns the exact order-nine comparisons into unrestricted pointwise equality. No need to assume all 91 candidates Mahonian, only that every Mahonian function belongs to the exhaustive finite superset. [Enumerator](sims/enumerate_q30.cpp), [certificates](sims/q30_certificates.txt), [verifier](sims/verify_q30.cpp) PASS 409113 permutations, 37229283 exact comparisons, no floating-point or solver premise. The sharp anchored equality/integrality theorem is a companion, not an additional original.

 [Complete signed-open-three classification](im-results/complete-signed3-classification-agent17.md): all 91 normalized keys are genuinely Mahonian, by the source Theorem 25 for its 65 and eight new analytic orbit proofs for the remaining 26. Exactly 182 functions without normalization. Testing through six is necessary and sufficient in the no-fully-dashed-triple class, and sharp (four order-five survivors fail at six). This does not claim that six tests eliminate arbitrary signed cubic terms.

## Next obligations

Independent A/B reviews of the exact proof and complete finite certificate, plus source and priority assessment. Classification now proved; independent review pending. Q27 now has a [separate complete negative candidate](../mahonian-finite-testing/README.md); Q31, Q32, Q33 remain open here; prioritize genuinely independent routes to arbitrary-length or anchored-input positivity and sharper finite tests. Q7 already counted elsewhere and not duplicated.
