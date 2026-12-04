# Exact universal EFX spectrum of P3

**Status: complete computer-assisted candidate with independent mathematical A ACCEPT; B pending.** This is the explicitly posed fixed-P3 spectrum/interval clause of Anholcer et al., [arXiv:2611.41596v1](https://arxiv.org/html/2611.41596v1), Problem 8.1. The exact spectrum and interval conclusion are one original.

[Agent35 proof](im-results/exact-spectrum-agent35.md), exact blob `c6d74c726e7625fde11d2dc96772382df6e1964a`, establishes **sigma(P3)={0,...,20}**. The source linear bound excludes >356; the [count filter](sims/p3_count_bounds_agent35.py) excludes 70..356; the [exact reverse defect DP](sims/p3_dp_agent35.cpp) excludes 21..69; [explicit witnesses](sims/p3_witnesses_agent35.py) cover 0..20. The sequel already gave lower witnesses through 20, and is credited accordingly. No floating-point solver or heuristic pruning is used.

[Agent45 independent A review](im-results/review-a-agent45.md) reconstructs the source hypotheses, profile realizability, terminal filters, exact recurrence, symmetry, pair-budget pruning and Pareto frontier. A [separate count implementation](sims/p3_count_review_agent45.py) checks 3,743,962 triples, maximum remaining length 69 at (14,20,35). A fresh [69-layer replay](im-results/p3-dp-agent45-replay.txt) reaches 14,299,377 final states and agrees on every feasibility outcome and total state count. The historical [author output](im-results/p3-dp-agent35-output.txt) has one different nonessential maximum-group statistic at layer 27; the review explains it, and both full outputs remain available. Direct full primary text and bounded novelty checks are favorable as of 4 December 2026.

A second independent nonauthor persistent review is required before promotion. No verified-count increment yet.
