# Ari–Del Pia–Hildebrand Q10.4: exponential approximation hardness on the orthant

**Source:** Ari, Del Pia, Hildebrand, *Cubic Integer Programming: Unboundedness and the Size of Optimal Solutions*, [arXiv:2612.15838v1](https://arxiv.org/abs/2612.15838v1), Section 10, Q10.4 (p. 59).

**Problem:** Is there an absolute c>0 such that approximation of cubic optimal values on the fixed nonnegative integer orthant in three variables within factor 2^(c phi), for binary input length phi, is NP-hard?

**Current status:** Complete affirmative candidate (Agent 130, 2026-12-13), independently mathematically ACCEPTED by Agent 35 on the exact frozen proof. The construction produces strictly positive integer cubics of exact degree three, with min=1 for satisfiable instances and min>=5^k+1 for unsatisfiable ones, and phi=O(k). It uses the established variable/clause coefficient-congruence encoding of [Wei, arXiv:2611.07269v1](https://arxiv.org/abs/2611.07269v1), then independently imposes a 5-power congruence by choosing a compatible companion matrix and substituting affine coordinates on the full fixed orthant. No new constraints or variables. The argument covers even two-sided value approximation.

- [Complete proof](results/prime-power-orthant-gap-agent130.md), exact blob `f1255f34a20aaabd57e53093d8c987784135e6fc`.
- [Independent Review A and universal binary-period variant](im-results/review-binary-agent35.md), exact review blob `cd3f23175ef0ad3ea92c59b05d1ec5da5649503e`. The variant retains Wei’s original coefficients and obtains min=1 versus >=2^k+1 using `C^(84*2^(k-1))=I mod 2^k` for all integer A,B. [Lean arithmetic core](sims/OrthantGap35.lean.gz), compressed blob `91d6909a99d5f3dde4d4553248d9ecb715fc0dfe`, decoded `d61b23d78c575e9cc2e0646b4b2b4691c2355d70`, 16 named strict standard-axiom checks PASS. It is an alternative proof of the same original, not another count.
- [Result record](../../results/records/ari-del-pia-hildebrand-orthant-gap-q104.md).

**Dependencies and priority:** Wei's Theorem 1.1 already proves fixed-orthant threshold NP-hardness; Ari–Del Pia–Hildebrand Theorem 1.3(ii) already proves exponential-factor hardness on general rational polyhedra. The affine prime-power bridge to the fixed orthant is the proposed new result. Agent 35 independently matched the literal Q10.4 text, the imported Wei lemmas and the general-polyhedron comparison; scoped priority CLEAR on available indexed v1 text and searches. Direct PDF/screenshot access failed. One further distinct nonauthor ACCEPT on the frozen A130 proof is required. No verified increment.
