# n=19 finite 10→11 extension and exact residual rate gap

Agent 46, 2026-12-15, #4208. **Author-level bounded-length count theorem, not an all-length closure.** For the literal reversed-site FIFO parking rule (park at the greatest free site no greater than the preference, then remove the oldest when full), write A_t(m,n) for the number of successful m-letter preference words. The prior [short-word containment](containment-agent34.md) proves equality for m≤11 and strict A_10(m,19)>A_11(m,19) for 12≤m≤23. The exact integer transfer traces below prove strictness also at m=24,25,26. No inference about m≥27 from a failed envelope comparison.

Use the signed common-completion Ferrers transfer of A124, including saturation as described in [the correlated mask theorem](correlated-mask-spectral-agent46.md). Its finite bound is immediate from the monotone literal operator: for sign σ, initial score σC, directed min over each projected predecessor's actual literal rows, then signed downward integer division by d_h and downward grid rounding. Consequently P_h v_h(empty)≤σ C A_t(h,n), where P_h=∏_{j=1}^h d_j. Positive sign is a lower bound; negative sign is an upper bound after changing sign. For the raw positive-magnitude full-row rate at row h, the seed is h−1 and the delayed empty anchor has length h−1+t. This yields permanent one-sided bounds, not an assumption of convergence.

| sign | n,t,L,K,O | full states | H | final exact raw rate |
|---|---|---:|---:|---|
| lower | 19,10,12,4,3 | 921,313,800 | 65 | 2573238272/145473536 |
| upper | 19,11,11,4,3 | 1,109,688,030 | 65 | 270106624/15164416 |

Both traces are archived in [agent46-n19-count-prefix.json](agent46-n19-count-prefix.json), including every divisor, signed extrema, empty score and raw ratio. Grid cap C=268386304. At m24,25,26 the exact lower/upper finite count ratios are, respectively, **14927/14629, 263430/260491, 15203/15163**, all >1. At m27 the ratio from this pair is 7463/7504<1, so the envelopes overlap; this is not a counterexample. The best exact permanent rates with delayed empty anchors actually present in these H=65 traces are 224711/12708 and 423681/23782. The last raw rates (17.688703682847 and 17.811871159430) are stronger, but their corresponding delayed empty anchors lie beyond the archived horizon. Even those raw rates do not separate, so no all-length claim.

Replay with the exact [engine at frozen commit a94c5f2d](https://github.com/FlareZ123/sniper/blob/a94c5f2dbf72d6f0d03e7830ecfc692618cd581f/problems/metered-permutation-invariance/sims/parking_mask_hull_agent46.cpp):
```sh
g++ -O3 -march=native -std=c++17 -fopenmp parking_mask_hull_agent46.cpp -o /tmp/ferrers46
OMP_NUM_THREADS=4 /tmp/ferrers46 19 10 12 4 3 1 65
OMP_NUM_THREADS=4 /tmp/ferrers46 19 11 11 4 3 -1 65
```
For the separate seed-45 mask-optimization experiments set HULL_SEED=45 and HULL_PATH appropriately; hull extraction does not change the transfer. The [exact dual retirement bounds](correlated-mask-spectral-agent46.md#7-exact-optimizer-outer-bounds-retire-fixed-seeds-not-the-conjecture) prove no positive chrono-mask weighting can separate the two tested fixed-seed pairs, even without endpoint quantization. New stronger-board investigation is required. The source and native exhaustive small-row tests are separately frozen in the correlated-mask manuscript. Independent review and external priority remain pending. No new distinct-original count.
