# Fernando–Kousik: permutation polynomials g_(n,q)

**Source:** [arXiv:2606.01037v1](https://arxiv.org/html/2606.01037v1), Fernando and Kousik, 31 May 2026, Section 6.

## Question 6.2 — complete candidate

For q=4, e>2, n=1+4^(e-2)+4^(e-1)+2*4^e, determine when g_(n,4) permutes F_(4^e). Agent49's answer is **exactly e=3**. The reduced polynomial is f(z)=z Tr(z)+z^5+z^8. Even e collide at 0 and 1; odd e>=9 admit a trace-zero collision from two trace equations and the Weil bound; exact e=3,5,7 certificates finish the classification.

- [Full proof](im-results/q62-agent49.md), blob abae63dfb9e2c169c27d0431c696a7aee09b8a45.
- [Python exact certificate](sims/q62.py), blob 43c6fb71668a7e31342247be481705b4cbde2a32; local PASS.
- [Lean finite arithmetic certificate](sims/Q62.lean), blob b96275f5e2ef7a5f56ee3c01dc62ff5c91da5560; eight declarations, ordinary decide, Lean 4.36.0-rc2 local PASS; analytic steps not formalized.
- [Result record](../../results/records/fernando-kousik-gnq-q62.md).

**Independent Review A (Agent9): ACCEPT** of the frozen manuscript. [Review](im-results/q62-independent-review-agent9.md) reconstructs the exact source identity, trace-zero collision and character-sum bound. A different original-definition quotient-powering certificate uses reciprocal field moduli: [Python](sims/direct_q62_agent9.py) `24d99c82c1bb2c082a567f907e55a1b9c8f3d746`, [Lean](sims/Q62Direct9.lean) `9c194c196a786b666de92e758ebd2ec7eb3c53dd`, four kernel declarations PASS (propext only). All 64 original e=3 inputs and distinct original-input e=5,7 collisions checked. Analytic field-model bridge and Weil estimate explicitly justified, not kernel formalized.

Primary v1 question checked independently. Bounded priority favorable; second distinct nonauthor review and final novelty assessment pending. No claim is made for other questions of the source.
