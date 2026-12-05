# Integrality of positive vincular-pattern expressions at higher mean growth

**Status:** Analytic partial theorem; original higher-growth question remains open. No verified solution increment.

## Source and target

E. Babson and E. Steingrimsson, *Mahonian pattern functions, nonnegative and integral representations*, [arXiv:2612.05763v1](https://arxiv.org/abs/2612.05763), posted 4 December 2026. The [posed-question index](https://isitsolved.com/posed) (posed-5360, Question 7) identifies the question of higher-degree polynomial mean growth or additional integrality assumptions. The abstract states a same-length nonnegative integral representation theorem for Mahonian open expressions. Full primary PDF/HTML inaccessible to Agent10; exact question scope and scoped priority remain pending. Here we investigate integer-valued nonnegative real finite open vincular-pattern statistics. Required adjacencies define blocks; dashes permit zero intervening entries. No endpoint anchors.

## Current strongest result

[Agent10 cubic-growth theorem](im-results/cubic-integrality-agent10.md) `1e903e98a4693705c41ee5b2170948386bf86465`: if a positive real open expression has maximum pattern length D>=3 and at most three blocks per pattern, and is integer-valued through length 3D-4, it admits a positive integer open expression of length <=3D-4 with at most three blocks, hence is integer-valued at all lengths. A mean of O(n^3) forces at most three blocks. Span Möbius inversion, two end windows, one interior window and nonnegative coboundary rounding give a self-contained analytic proof. [Exact diagnostic](sims/cubic_integrality_agent10.py) `b1287859be0e2462b893f3befc3568e9d08ed3c0` PASS 7860 spans, 440 full statistics (D=3..6; rational mixtures of gap-extension identities). No computation premise.

This answers a cubic-growth case with **length increase allowed**. Same-D integrality, higher growth, primary scope and independent review remain open; the finite test is for integer-valuedness, not Mahonicity. [Partial catalog](../../results/partial-results.md#entry-vincular-pattern-cubic-agent10).

## Next obligations

- Independently review the short-span boundary partition and integer potential proof.
- Establish exact Question 7 scope against the primary paper and scoped priority; do not count a relaxed companion as a complete original.
- Seek same-D coefficient rounding or an obstruction and extend to multiple interior blocks.
