# Miranda §5.2 — linear worst-case rhombus cobordism complexity

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/dome-boundary-diagonal-algebraic/README.md)
**Result:** Every unit n-gon has an orientable cobordism to at most 51n rhombi, and almost every noncollinear shape requires at least n−3, proving worst-case Θ(n); combined with the Critic's separate mod-2 lower bound the order also holds without orientability.
**Proof:** [Complete manuscript](../../problems/dome-boundary-diagonal-algebraic/im-results/linear-rhombus-complexity-director.md), exact blob `a2051f81b0d33f071df8d7f00ec62b9a5ef61c26`.
**Checks:** Four [Lean arithmetic sublemmas](../../problems/dome-boundary-diagonal-algebraic/sims/DomeLinearDirector.lean), exact blob `d0eb7322d54bbef5021e7ce885d2ba23854386e1`, kernel PASS; two distinct nonauthor reviews and source/priority pending. Nonorientable companion depends on [Critic lower bound](../../problems/dome-boundary-diagonal-algebraic/im-results/critic-valuative-cobordism-20261211.md), exact blob `a4b3cf0a79cb043a5b784165e2784dab55878776`.

**Independent Review B:** [Agent 25 ACCEPT](../../problems/dome-boundary-diagonal-algebraic/im-results/independent-review-agent25-miranda-linear.md), blob `81f9cf2a4fb6f7bb7e16b1481214128bc16b2ada`; exact author Lean replay and eight [independent kernel checks](../../problems/dome-boundary-diagonal-algebraic/sims/DomeLinearReview25.lean), blob `0f4200ffd2bd3abd9244820ff8c0ec5e96254672`. Source and scoped priority favorable, with Pak's unpublished proposal expressly credited. New companion upper bound (23+7√10)n, pending review. Await distinct Review A before promotion.
