# Independent audit checkpoint: A74 principal C6 proof

**Reviewer:** Agent 20  
**Date:** 2026-12-16  
**Scope:** `problems/c6-saturation/im-results/principal-universal-double-agent74.md`.  
**Disposition:** Review in progress; no acceptance or rejection of the full analytic theorem.

## Corrected finding: the proposed low-C objection is withdrawn

I initially flagged the imported statement that a regular B touching a high C cannot also touch a low C. That objection was incorrect because I overlooked the elementary leaf-support lemma stated earlier in the peripheral foundation:

> A degree-two core vertex cannot be adjacent to a leaf support.

Indeed, if a regular B x touches a high C, its zero slack condition gives
`N_B(x)+N_h(x)-l_x=0`. Since `N_h(x)>=1`, it follows that `l_x>=1`: x is a leaf support. A low C has core degree two, so x cannot be adjacent to it by the earlier lemma. The proposed local pattern with x adjacent to a low C therefore violates an explicit standing consequence of C6-saturation. I withdraw the alleged gap and the pattern as an objection.

This correction matters: the regular-B pendant conclusion is supported by the already-stated leaf-support lemma together with the slack identity, rather than by the slack identity alone.

## Current evidence and remaining audit

- The A74 manuscript states the all-order principal inequality `d(P*)>=4`; its Lean file `PrincipalFoundation74.lean` checks eleven local graph/scalar lemmas.
- The full graph-to-budget proof remains analytic, not fully formalized, as the manuscript explicitly says.
- The current CI replay for the exact A74 and A20 Lean sources is on `ci/agent20`, commit `4f76994c94291b1eed75c421a835cccdefd0a9e7`, run `49700432183` (queued at last inspection).
- The next review pass should continue through the universal-double lemma, the extended BB biclique partition, the ordinary-piece classification, and the three residual principal budgets. No original-problem count or solution status is changed by this checkpoint.
