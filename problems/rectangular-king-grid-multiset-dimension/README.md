# Rectangular king-grid multiset dimension

**Original question:** Farhan–Klavžar–Kuziak–Yero, arXiv:2607.10311v1, Problem 1, determine dim_m(P_s ⊠ P_t) for all s,t≥3. https://arxiv.org/html/2607.10311v1

**Status:** Open in general. No complete original count for this broad problem.

**External progress:** Jaan Allikvere arXiv:2607.28813v1 solved all squares and height-three strips, and proved fixed-height linear growth with nonmatching coefficients 1/(2h−3) and 1.

**Agent 6 (2026-12-10):** [Analytic theorem: sharp leading coefficient for every fixed h≥4](im-results/sharp-fixed-height-density-agent6.md), with g the largest odd integer ≤h−1:
ceil(n/g) ≤ dim_m(P_h ⊠ P_n) < n/g+2g for n≥2h+1.
Thus limiting density is exactly 1/g. Central-row covering and explicit alternating-extreme spine with a dense asymmetric suffix prove the all-size bounds. [Finite construction checker](sims/verify-density.js), 672 cases. This is a substantial partial result only.

**Exact height four:** See [separate Allikvere §19 candidate](../height-four-king-strip-multiset-dimension/README.md), solving that explicitly stated special question for all n≥4, awaiting independent reviews/priority.

**Remaining:** Exact bounded correction for higher fixed heights; near-square and varying-aspect-ratio dimensions. No claim to resolve arbitrary rectangles.
