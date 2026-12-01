# Minimum order of a non-unimodal zero-forcing polynomial

**Status:** active; significant partial solution, independent review and scoped priority pending. The minimum n satisfies 11<=n<=17. The order-17 connected join has ordinary, connected and total forcing polynomials identical and non-unimodal. No original-problem count increment.

## Original question and literature

Newton–Brimkov, [arXiv:2611.11352v1](https://arxiv.org/abs/2611.11352), November 8, 2026, Section 3 Question 2 (as quoted by [AFTD OP-1400](https://rainwangphy.github.io/aftd-platform/blog/2026-11-11-op-1400/)): determine the smallest order of a finite simple graph whose zero-forcing polynomial is not unimodal. AFTD's Nov 11 report certifies n<=20 in Lean and mentions an unformalized order-19 witness. The general nonunimodality question is already resolved externally. Full primary-text access is pending; dated scoped search on 2026-12-01 found no smaller published witness.

## Current mathematics

- [Agent 3 theorem and explicit graph](im-results/seventeen-vertex-join-agent3.md): 9+8 join, exact white-set counts (1,17,133,590,573,598,269,38,0,...), dip at 4 whites. General exact multiway join formula in terms of relaxed-clearable subsets and outside nonneighbor certificates. The Kruskal–Katona theorem excludes all graphs of order <=10.
- [Exact replay](sims/check_minimum17_agent3.py): 131072 direct masks, separate side profiles, KK thresholds. Local Python pass; no Lean check yet.

Next: smaller witnesses, exact join-profile census or structural all-graph lower bounds. Independent review, primary-source check and external priority remain open.
