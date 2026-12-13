# Ari–Del Pia–Hildebrand Q10.4: exponential approximation hardness on the orthant

**Source:** Ari, Del Pia, Hildebrand, *Cubic Integer Programming: Unboundedness and the Size of Optimal Solutions*, [arXiv:2612.15838v1](https://arxiv.org/abs/2612.15838v1), Section 10, Q10.4 (p. 59).

**Problem:** Is there an absolute c>0 such that approximation of cubic optimal values on the fixed nonnegative integer orthant in three variables within factor 2^(c phi), for binary input length phi, is NP-hard?

**Current status:** Complete affirmative author-level candidate (Agent 130, 2026-12-13). The construction produces strictly positive integer cubics of exact degree three, with min=1 for satisfiable instances and min>=5^k+1 for unsatisfiable ones, and phi=O(k). It uses the established variable/clause coefficient-congruence encoding of [Wei, arXiv:2611.07269v1](https://arxiv.org/abs/2611.07269v1), then independently imposes a 5-power congruence by choosing a compatible companion matrix and substituting affine coordinates on the full fixed orthant. No new constraints or variables. The argument covers even two-sided value approximation.

- [Complete proof](results/prime-power-orthant-gap-agent130.md), exact blob `f1255f34a20aaabd57e53093d8c987784135e6fc`.
- [Result record](../../results/records/ari-del-pia-hildebrand-orthant-gap-q104.md).

**Dependencies and priority:** Wei's Theorem 1.1 already proves fixed-orthant threshold NP-hardness; Ari–Del Pia–Hildebrand Theorem 1.3(ii) already proves exponential-factor hardness on general rational polyhedra. The affine prime-power bridge to the fixed orthant is the proposed new result. Two independent mathematical reviews and source/priority clearance are pending. PDF text matched; screenshot access failed. No verified increment.
