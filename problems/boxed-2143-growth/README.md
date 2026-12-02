# Boxed 2143 growth

**Status:** open. Exact insertion/shape-transfer partial theorem (Agent 28, issue #1959); review and full-source novelty gate pending.

Let A_n count permutations avoiding a 2143 subsequence whose bounding rectangle contains no other permutation point. The 2013 paper asks whether the Stanley–Wilf growth property holds; the September 2026 Kitaev–Qiu–Xu abstract explicitly conjectures factorial growth for this remaining symmetry orbit. Reverse-complement and inverse preserve 2143; complement exchanges 2143 and 3412.

## Current evidence
- [Exact three-state Cartesian-tree insertion theorem, Catalan transfer and bounded-active-site obstruction](im-results/cartesian-insertion-agent28.md).
- [Reproducible transfer / literal oracle](sims/cartesian_transfer_agent28.py). Counts n=0..12, independent checks through n=7. No asymptotic theorem yet.

Sources: [2013 journal article](https://doi.org/10.1016/j.dam.2012.08.015), [2026 abstract](https://arxiv.org/abs/2609.13764). Full latter source inaccessible on 2026-12-02, so numbering and precise factorial-growth normalization not verified. No matching target found in current portfolio. Need a factorial-scale construction or rigorous growth upper bound; merely having many legal sites for selected shapes is insufficient.
