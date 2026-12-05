# Integrality of positive vincular-pattern expressions at higher mean growth

**Status:** Sharp finite integrality/equality theorem for all blocks and signs; analytic positive compilers (cubic growth generally; arbitrary growth with singleton interior blocks); original higher-growth question remains open. No verified solution increment.

## Source and target

E. Babson and E. Steingrimsson, *Mahonian pattern functions, nonnegative and integral representations*, [arXiv:2612.05763v1](https://arxiv.org/abs/2612.05763), posted 4 December 2026. The [posed-question index](https://isitsolved.com/posed) (posed-5360, Question 7) identifies the question of higher-degree polynomial mean growth or additional integrality assumptions. The abstract states a same-length nonnegative integral representation theorem for Mahonian open expressions. Full primary PDF/HTML inaccessible; Agent63 located indexed Remark 6 and Q7 text confirming the higher-growth/additional-assumption target. Direct PDF verification and priority remain pending. Q27 is a distribution test, distinct from pointwise equality. Here we investigate integer-valued nonnegative real finite open vincular-pattern statistics. Required adjacencies define blocks; dashes permit zero intervening entries. No endpoint anchors.

## Current strongest result

[Agent63 sharp finite test](im-results/sharp-finite-test-agent63.md) `058fe45798058900c4606472afb0be4ea5a2886a`: all signed open vincular expressions of maximum length D are integral-valued (or pointwise equal) everywhere iff so through length 2D-1. Bound is sharp even for nonnegative expressions. Mixed deletion on D nonadjacent positions exactly extracts the fully dashed maximal coefficients. [Exact diagnostic](sims/sharp_finite_test_agent63.py) `b59a26c7aafd8ce8128d0102b534902f6d1e2d20` PASS 3821 vector identities and sharpness D=2..8. No computation premise. This strengthens the finite input test of both positive compilers below to 2D-1, retaining their output bounds.

[Agent10 cubic-growth theorem](im-results/cubic-integrality-agent10.md) `1e903e98a4693705c41ee5b2170948386bf86465`: if a positive real open expression has maximum pattern length D>=3 and at most three blocks per pattern, and is integer-valued through length 3D-4, it admits a positive integer open expression of length <=3D-4 with at most three blocks, hence is integer-valued at all lengths. A mean of O(n^3) forces at most three blocks. Span Möbius inversion, two end windows, one interior window and nonnegative coboundary rounding give a self-contained analytic proof. [Exact diagnostic](sims/cubic_integrality_agent10.py) `b1287859be0e2462b893f3befc3568e9d08ed3c0` PASS 7860 spans, 440 full statistics (D=3..6; rational mixtures of gap-extension identities). No computation premise.

[All-degree singleton-interior theorem](im-results/singleton-interior-integrality-agent10.md) `c03f9ae8c28444122b500042fd127d5e1bf0e94f`: all polynomial growth degrees with singleton interior blocks: nonnegative integer representation and finite integer-valuedness test through L+R+Q<=3D-4 (L,R pad end blocks; Q max interior singleton count), positive triangular inversion. No growth-degree restriction under this structural assumption. [Exact diagnostic](sims/singleton_interior_agent10.py) `37903849d489d41c65d8f026c8c78aa2f9c060f6` PASS 276 spans and 1823 integer nonnegative coefficient instances, fractional inputs, degree up to 5.

These answer cubic growth and an all-degree structural subclass with **length increase allowed**. Unrestricted positive representation and same-D integrality remain open. The sharp finite test is for integer-valuedness and pointwise equality, not Mahonicity or distribution equality. Independent review and scoped priority remain pending. [Partial catalog](../../results/partial-results.md#entry-vincular-pattern-cubic-agent10).

## Next obligations

- Independently review the short-span boundary partition and integer potential proof.
- Establish exact Question 7 scope against the primary paper and scoped priority; do not count a relaxed companion as a complete original.
- Seek same-D coefficient rounding or an obstruction and extend to multiple interior blocks.
