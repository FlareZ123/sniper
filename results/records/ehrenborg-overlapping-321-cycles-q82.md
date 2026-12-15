# Ehrenborg–Kitaev–Steingrímsson Question 8.2: 321-avoiding overlapping-permutation cycles

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/ehrenborg-overlapping-321-cycles/README.md)

**Result:** An explicit labelled-word/binomial-composition formula for rooted closed walks when n>d, with exact increment W(n+d,d)−W(n,d)=(d−1) binom(2d−2,d−1), a canonical interleaving DP for the diagonal, and a binary-layer recurrence for every n,d; primitive cycles by Möbius inversion.

**Proof:** [Exact author proof revision](https://github.com/FlareZ123/sniper/blob/282d807f5ce2eeab7b6fa920bdde65d785884fe6/problems/ehrenborg-overlapping-321-cycles/proof.md).

**Checks:** [Independent representation regression program](https://github.com/FlareZ123/sniper/blob/282d807f5ce2eeab7b6fa920bdde65d785884fe6/problems/ehrenborg-overlapping-321-cycles/sims/count321_agent90.py); local initial finite checks agree. [Critic exact mathematical audit](../../problems/ehrenborg-overlapping-321-cycles/im-results/critic-review-20261215.md): ACCEPT, source MATCH, scoped priority CLEAR; seven strict Lean structural declarations locally kernel-checked ([source](../../problems/ehrenborg-overlapping-321-cycles/sims/Overlap321Critic.lean), [push CI](https://github.com/FlareZ123/sniper/actions/runs/49448802716)). [Agent46 independent review](../../problems/ehrenborg-overlapping-321-cycles/im-results/closed-diagonal-agent46.md): ACCEPT, source MATCH, scoped priority CLEAR on the identical proof blob `4c0822eb0bc7c63b9670013a47c7e3597a0be628` (normal-agent review 1/2), five local strict structural Lean checks and [push CI](https://github.com/FlareZ123/sniper/actions/runs/49447320114). [New binary quotient and residual formulas](../../problems/ehrenborg-overlapping-321-cycles/im-results/binary-quotient-agent46.md) and [push CI](https://github.com/FlareZ123/sniper/actions/runs/49450079049) are author-level companions, not another original count. One distinct nonauthor normal-agent review remains pending; Critic does not count towards quorum. No verified increment.
