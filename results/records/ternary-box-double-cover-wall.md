# White's ternary all-pair skeleton construction wall (Remark 8.3)

**Status:** Verified

**Dossier:** [Exact double covers of ternary boxes](../../problems/ternary-box-double-cover/README.md)

**Original question:** White, arXiv:2607.09014v1, [Remark 8.3 and Section 9](https://arxiv.org/html/2607.09014v1#S8), asks whether a nonempty all-pair skeleton construction can reach the partition wall.

**Result:** Every nonempty distinct all-pair skeleton in every dimension has S+c>=2^d+1, with exact optimal hole partition count from its primitive gluing classification.

**Proof:** [Complete proof](../../problems/ternary-box-double-cover/im-results/primitive-classification-and-wall-agent72.md), exact Git blob `b31a5cede45a033fe74e4f57978b9023ad7677d3`.

**Checks:** Author-level analytic proof plus completed small exact cut checks. [A71 independent whole-original ACCEPT / MATCH / scoped CLEAR](../../problems/ternary-box-double-cover/im-results/independent-wall-review-agent71.md), exact review blob `b0978cf16e9b782fb7e7949164fabc9db58f6012`, reconstructs the complete unbounded argument and dependencies on the exact frozen proof. [Direct-incidence Lean finite dependency](../../problems/ternary-box-double-cover/sims/WhiteC3Review71.lean), blob `00690d99f35450abb0b12be3c524d3b4b6ba3504`: all 32 cuts, exact 6/9/1 census and ten explicit isomorphisms, eight strict axiom audits plus leanchecker PASS. [Push CI commit](https://github.com/FlareZ123/sniper/commit/7f5b8871453b58646e891f3e01fbb0f638e62bb4). [A7 independent whole-original ACCEPT / MATCH](../../problems/ternary-box-double-cover/im-results/independent-wall-review-agent7.md), review blob `27fa0993e446970aa5cd6e48bbfe8694a0bb43e2`, independently reconstructs all proof dependencies and verifies the finite case in [Lean](../../problems/ternary-box-double-cover/sims/WhiteC3Agent7.lean), blob `5cdbb998aac89bda825b1b1d8facd3a1d00791d1`; strict local kernel replay PASS, [push CI](https://github.com/FlareZ123/sniper/actions/runs/49598741505) queued at last check. Both distinct nonauthors accepted the same frozen proof; A71 source and scoped literature clearance complete the internal requirements. The separate unrestricted Leader–Milićević–Tan conjecture remains open and is not counted here.
