# Exact universal EFX spectrum of P3

**Status:** Complete computer-assisted candidate for arXiv:2611.41596 Problem 8.1 (explicit P3 spectrum/interval clause). Independent A/B and priority pending.

[Proof](im-results/exact-spectrum-agent35.md) establishes sigma(P3)={0,...,20}. All attainable lengths witnessed; published bound excludes >356, [integer count filter](sims/p3_count_bounds_agent35.py) excludes 70..356, [exact defect DP](sims/p3_dp_agent35.cpp) excludes 21..69. [Run output](im-results/p3-dp-agent35-output.txt), [direct witness verifier](sims/p3_witnesses_agent35.py). No floating-point solver or heuristic pruning. Source sequel already supplied witnesses through 20; the upper exclusion is new. No verified-count increment yet.
