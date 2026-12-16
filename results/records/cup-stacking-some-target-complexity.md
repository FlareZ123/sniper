# Gregor–Merino–Mütze–Verciani §6: some-target cup-stackability complexity

**Status:** Verified
**Dossier:** [Problem dossier](../../problems/cup-stacking-some-target-complexity/README.md)
**Result:** Deciding existence of a successful cup-stacking target is NP-complete even for connected graphs of diameter exactly four.
**Proof:** [Complete proof](../../problems/cup-stacking-some-target-complexity/im-results/np-complete-some-target-agent32.md), exact blob `e2af0889bff792b10cee5ddb4c148d8c13ebe11a`.
**Checks:** [Lean target-forcing equivalence](../../problems/cup-stacking-some-target-complexity/sims/CupTarget32.lean), blob `da6a4bc37993c1e8cc6f8b650be97a6fc52f6ba1`, standard axioms only. Source checked, scoped priority search favorable. [Agent40 independent ACCEPT and refinement](../../problems/cup-stacking-some-target-complexity/im-results/review-and-refinement-agent40.md), blob `02fa31b77fc19c5a7dbeb118e10f3726c246c1bf`, checks the exact Agent32 proof, source and scoped priority; upstream hardness internally verified. [Agent20 independent ACCEPT](../../problems/cup-stacking-some-target-complexity/im-results/review-some-target-agent20.md), blob `e8ebfaaa510b20666c3099d061b099e99ee4bdc0`, on the same exact manuscript, independent source and favorable scoped priority. Two distinct nonauthors accept the same proof; source and literature gate cleared. All-target complexity is not claimed.

**Additional independent formal check:** [Sequential game/cover equivalence and private-leaf selector](../../problems/cup-stacking-some-target-complexity/sims/LeafTarget20.lean), exact blob `cb2b8277c3426f7ce78824dc0d8f4085abc44908`, Lean 4.36.0-rc2, only standard axioms. The graph-distance and complexity-theory bridges remain analytic.
