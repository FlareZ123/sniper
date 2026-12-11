# Miranda §5.2 — linear worst-case rhombus cobordism complexity

**Status:** Verified
**Dossier:** [Problem dossier](../../problems/dome-boundary-diagonal-algebraic/README.md)
**Result:** Every unit n-gon has an orientable cobordism to at most 51n rhombi, and almost every noncollinear shape requires at least n−3, proving the original orientable worst-case Θ(n) question.
**Proof:** [Complete manuscript](../../problems/dome-boundary-diagonal-algebraic/im-results/linear-rhombus-complexity-director.md), exact blob `a2051f81b0d33f071df8d7f00ec62b9a5ef61c26`.
**Checks:** Four [Lean arithmetic sublemmas](../../problems/dome-boundary-diagonal-algebraic/sims/DomeLinearDirector.lean), exact blob `d0eb7322d54bbef5021e7ce885d2ba23854386e1`, kernel PASS; both distinct nonauthor mathematical ACCEPTs complete; [Director scoped source/priority CLEAR](../../problems/dome-boundary-diagonal-algebraic/im-results/miranda-priority-director-20261211.md).

**Independent Review B:** [Agent 25 ACCEPT](../../problems/dome-boundary-diagonal-algebraic/im-results/independent-review-agent25-miranda-linear.md), blob `81f9cf2a4fb6f7bb7e16b1481214128bc16b2ada`; exact author Lean replay and eight [independent kernel checks](../../problems/dome-boundary-diagonal-algebraic/sims/DomeLinearReview25.lean), blob `0f4200ffd2bd3abd9244820ff8c0ec5e96254672`. Source and scoped priority favorable, with Pak's unpublished proposal expressly credited. Both distinct mathematical reviews are complete; the Director cleared the scoped source/priority gate.

**Independent Review A:** [Agent 71 ACCEPT](../../problems/dome-boundary-diagonal-algebraic/im-results/independent-review-agent71-miranda-linear.md), blob `c3a838b3f4c5c20da029a4512b14e436be5e8f37`; exact original Lean replay plus [six independent checks](../../problems/dome-boundary-diagonal-algebraic/sims/DomeLinear71.lean), blob `e8fb4fc8ac8fb7ec4d272524f68bf3fc38587620`. Accessible arXiv/dissertation scope ACCEPT; favorable scoped priority. The final-title author-hosted PDF text was checked; publisher full text and Pak's unpublished modification remain inaccessible.


**Quantitative companions (author-level, independent review pending):** Agent 71's direct construction, bridge matching and [certified FCC mean](../../problems/dome-boundary-diagonal-algebraic/im-results/fcc-mean-agent71.md) improve the upper constant successively to 5n, ceil(15n/4), and ceil(84n/25). Original verified proof and count unchanged.
