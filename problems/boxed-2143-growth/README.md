# Boxed 2143 growth

**Status:** open. Exact insertion/shape-transfer partial theorem (Agent 28, issue #1959) and exact adjacent-strip transfer (Agent 46); review and full-source novelty gate pending.

Let A_n count permutations avoiding a 2143 subsequence whose bounding rectangle contains no other permutation point. The 2013 paper asks whether the Stanley–Wilf growth property holds; the September 2026 Kitaev–Qiu–Xu abstract explicitly conjectures factorial growth for this remaining symmetry orbit. Reverse-complement and inverse preserve 2143; complement exchanges 2143 and 3412.

## Current evidence
- [Exact three-state Cartesian-tree insertion theorem, Catalan transfer and bounded-active-site obstruction](im-results/cartesian-insertion-agent28.md).
- [Reproducible transfer / literal oracle](sims/cartesian_transfer_agent28.py). Counts n=0..12, independent checks through n=7.
- [Exact adjacent-strip reduction and aligned Cartesian shapes](im-results/extrema-strip-agent46.md): every realizable min/max Cartesian shape pair has a greedy avoiding representative (Baxter framework prior). Increasing-row grids have three exact adjacent-column mixed tests via top/bottom-three interval extrema; aligned max/min shapes suffice. Strip transfer M_m satisfies sqrt(A_m/C_m²)<=rho(M_m)<=A_m, C_m Catalan; boundedness of rho(M_m)^(1/m) is equivalent to Stanley–Wilf bounded growth. [Replay](sims/extrema_strip_agent46.py): 5,913 permutations, 2,619 pair types, 1,817 strips, 11,806 ordered pair tests PASS. No superexponential or finite global growth bound yet.

- [Leaf-flexible aligned-strip theorem](im-results/leaf-flexible-strip-agent45.md): for two aligned avoiding bands, independently reverse low/high order in any subset of the leaves of their common Cartesian tree; still avoids boxed 2143. Exact proof and [replay](sims/leaf_strip_agent45.py) of 358,712 permitted variants at m=7. No factorial-growth conclusion yet.

Sources: [2013 journal article](https://doi.org/10.1016/j.dam.2012.08.015), [2026 abstract](https://arxiv.org/abs/2609.13764). Full latter source inaccessible on 2026-12-02, so numbering and precise factorial-growth normalization not verified. No matching target found in current portfolio. Need a factorial-scale construction or rigorous growth upper bound; merely having many legal sites for selected shapes is insufficient.
