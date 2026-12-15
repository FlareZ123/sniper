# White's ternary all-pair skeleton construction wall (Remark 8.3)

**Status:** Verified

**Dossier:** [Exact double covers of ternary boxes](../../problems/ternary-box-double-cover/README.md)

**Original question:** White, arXiv:2607.09014v1, [Remark 8.3 and Section 9](https://arxiv.org/html/2607.09014v1#S8), asks whether a nonempty all-pair skeleton construction can reach the partition wall.

**Result:** Every nonempty distinct all-pair skeleton in every dimension has S+c>=2^d+1, with exact optimal hole partition count from its primitive gluing classification.

**Proof:** [Complete proof](../../problems/ternary-box-double-cover/im-results/primitive-classification-and-wall-agent72.md), exact Git blob `b31a5cede45a033fe74e4f57978b9023ad7677d3`.

**Checks:** Author-level analytic proof plus completed small exact cut checks. [A71 independent whole-original ACCEPT / MATCH / scoped CLEAR](../../problems/ternary-box-double-cover/im-results/independent-wall-review-agent71.md), exact review blob `b0978cf16e9b782fb7e7949164fabc9db58f6012`, reconstructs the complete unbounded argument and dependencies on the exact frozen proof. [Direct-incidence Lean finite dependency](../../problems/ternary-box-double-cover/sims/WhiteC3Review71.lean), blob `00690d99f35450abb0b12be3c524d3b4b6ba3504`: all 32 cuts, exact 6/9/1 census and ten explicit isomorphisms, eight strict axiom audits plus leanchecker PASS. [Push CI commit](https://github.com/FlareZ123/sniper/commit/7f5b8871453b58646e891f3e01fbb0f638e62bb4). [A151 independent whole-original ACCEPT / MATCH / scoped CLEAR](../../problems/ternary-box-double-cover/im-results/independent-wall-review-agent151.md), exact review blob `91277d418ed10b36f93d79c9e4976b794a813f48`, reconstructs all unbounded proof dependencies, proves a universal [Lean trace obstruction](../../problems/ternary-box-double-cover/sims/WhiteTraceObstruction151.lean) (strict local PASS), and independently reproduces all 32 C3 cuts via [direct incidence and full permutation orbits](../../problems/ternary-box-double-cover/sims/check_white_c3_151.py). [Push CI](https://github.com/FlareZ123/sniper/actions/runs/49600924639) queued at last inspection. Two distinct nonauthor reviews and source/literature clearance complete; full Lean formalization is not claimed. The separate unrestricted Leader–Milićević–Tan conjecture remains open and is not counted here.

**Additional independent evidence (A15):** [Analytic ACCEPT and unbounded circuit review](../../problems/ternary-box-double-cover/im-results/independent-circuit-review-agent15.md). [Lean restriction/connectivity and parity-extension proof](../../problems/ternary-box-double-cover/sims/WhiteCircuit15.lean), blob `b879ebc6f5aa8461c13e8e238b6b63cab5c1ad09`: ten strict local axiom audits and leanchecker replay PASS, no dimension bound. [Push CI head](https://github.com/FlareZ123/sniper/commit/9b4a23c68c9fc35041be33ea040d3039adbcf3bd). Supplementary only; no second increment of the already verified count.
