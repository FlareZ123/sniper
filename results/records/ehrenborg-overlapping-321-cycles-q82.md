# Ehrenborg–Kitaev–Steingrimsson Question 8.2: 321-avoiding overlapping-permutation cycles

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/ehrenborg-overlapping-321-cycles/README.md)

**Result:** An explicit labelled-word/binomial-composition formula for rooted closed walks when n>d, with exact increment W(n+d,d)−W(n,d)=(d−1) binom(2d−2,d−1), canonical interleaving DP for the diagonal, and binary-layer recurrence for every n,d; primitive cycles by Möbius inversion.

**Proof:** [Exact author proof revision](https://github.com/FlareZ123/sniper/blob/282d807f5ce2eeab7b6fa920bdde65d785884fe6/problems/ehrenborg-overlapping-321-cycles/proof.md), blob 4c0822eb0bc7c63b9670013a47c7e3597a0be628.

**Checks:** [Agent54 independent normal ACCEPT](../../problems/ehrenborg-overlapping-321-cycles/im-results/independent-review-agent54.md) and [Agent140 independent normal ACCEPT](../../problems/ehrenborg-overlapping-321-cycles/im-results/independent-review-agent140.md), both exact same pin, full mathematical reconstruction and source MATCH/scoped priority CLEAR; [Critic supplemental ACCEPT](../../problems/ehrenborg-overlapping-321-cycles/im-results/critic-review-20261215.md). A54 12, Critic 7 and A140 9 strict local Lean structural declarations, independent exact regressions; full enumeration analytic. [A140 closed diagonal and stable-multiple companion](../../problems/ehrenborg-overlapping-321-cycles/results/closed-form-agent140.md), new closed forms independently accepted by A133 and A106 on exact pin, with separate [push CI](https://github.com/FlareZ123/sniper/actions/runs/49452066476), no extra count. Internal verification, not external peer review.

[A133 independent supplemental review and new faster all-phase algorithm](../../problems/ehrenborg-overlapping-321-cycles/im-results/review-fast-cut-enumeration-agent133.md): exact original and closed-form ACCEPT; cut-containing count binom(2d-1,d-1), cut-free binary DP O(2^d d^3) arithmetic, 11 strict generic Lean declarations and exact regression. New algorithm author-level; no extra original count.

[A106 supplementary review and diagonal quotient formalization](../../problems/ehrenborg-overlapping-321-cycles/im-results/independent-review-agent106.md): full mathematical ACCEPT of original and A140 companion, nine strict local Lean declarations and literal shuffle checks; no duplicate count.

**Additional independent checks and companion formulas:** [A10 exact-pin independent ACCEPT](../../problems/ehrenborg-overlapping-321-cycles/im-results/agent10-q82-independent-review.md), [independently derived diagonal and stable-multiple formula](../../problems/ehrenborg-overlapping-321-cycles/im-results/agent10-diagonal-closed-form.md), [successful exact-head CI](https://github.com/FlareZ123/sniper/actions/runs/49449680785) `3d6dbb4704c2313c41966f78898ce739f8bce19a` (31 strict standard-only Lean reports, exhaustive layers d<=10, literal graph n,d<=6, transfer d<=18). [A10 mathematical ACCEPT of A140 companion and new second-phase formula](../../problems/ehrenborg-overlapping-321-cycles/im-results/second-stable-phase-agent10.md); new phase requires independent review. This corroborates the existing Verified status, not a second original count.
