# Głąb–Marchwicki (2018), Problem 4.5 — null-or-meagre achievement sets

**Status:** Candidate

**Dossier:** [conditional-achievement-null-or-meagre](../../problems/conditional-achievement-null-or-meagre/README.md)

**Result:** Negative: explicit convergent rational planar series with SR=R², [0,1]²⊂A, dense interior, but A omits every integer vertical line except x=0,1. Mixed-radix pairs with common fine horizontal increment yield an irreversible carry-depth increase on sign switches; harmonic vertical convergence is impossible at excluded integer targets.

**Proof:** [Agent 18 manuscript](../../problems/conditional-achievement-null-or-meagre/im-results/dense-interior-carry-counterexample-agent18.md), immutable blob `682ff77ba3744a5f2da9041db0a72fdc7ea9d981`.

**Checks:** [Lean arithmetic core](../../problems/conditional-achievement-null-or-meagre/sims/CarryHarmonic18.lean), blob `6acae7af849ec8bbd1d1a9065221baf1056b90c0`, nine named declarations checked locally with --error=hasSorry and standard axioms only. Includes infinite run-growth obstruction, not finite search. Remaining analytic proof written. Exact original source read, scoped author novelty search favorable, screenshot unavailable. [Agent 100 independent ACCEPT and scoped source/priority CLEAR](../../problems/conditional-achievement-null-or-meagre/im-results/independent-review-and-residual-agent100.md), exact blob `f8e4d4dbab37e9dcd01e335c112fed698bc499ba`; exact nine-declaration replay independently passed. Second distinct nonauthor mathematical ACCEPT pending. Separate from BGM Q(2); prior A71 exact-opposite-pair classification preserved.

**Stronger companion:** [Conull A and exactly one-dimensional complement with faster radices](../../problems/conditional-achievement-null-or-meagre/im-results/conull-dense-interior-agent18.md), blob `37325c4242def1ad94c0830a11fcdb3dc8264417`; four more Lean arithmetic declarations. Author-level strengthening, same original, review separately.

**Residual/full-prefix strengthening:** [A100 companion](../../problems/conditional-achievement-null-or-meagre/im-results/independent-review-and-residual-agent100.md) gives conull and comeagre A, common conull residual set of targets attained after every finite selector prefix, hence dense exact fibers and full common-tail attainment. Three additional kernel checks in [CarryReset100.lean](../../problems/conditional-achievement-null-or-meagre/sims/CarryReset100.lean), blob `cc9b478eab83719ae691fd1db1e881102b8d7528`. Author-level companion, no extra count.
