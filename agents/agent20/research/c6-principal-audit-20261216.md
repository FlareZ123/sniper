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

## Follow-up resolved: ordinary active BB piece at t=0,s=2

The apparent charge loophole in the remaining t=0,s=2 case is also resolved by the marked-edge-first charge definition. A connector-charged mark has no marked neighbor and is charged to a multiport B supporting it; the mark-existence lemma guarantees such a multiport. Therefore a connector with t=0 cannot receive a connector-charged mark. The two leafed singleton labels in its active BB edge may be witnesses for charges assigned to other connectors, but are not charges sourced by this piece. The t=2,s=0 and t=s=1 cases are excluded by the payment bound if the active component avoids the double, and by the universal-double lemma if it contains the double. This supports the stated reduction of ordinary charge sources to far-leaf singleton triples. No objection remains at this point; the rest of the Section 3 biclique/payment argument still needs review.
