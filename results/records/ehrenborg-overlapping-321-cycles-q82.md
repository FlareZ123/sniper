# Ehrenborg–Kitaev–Steingrímsson Question 8.2: 321-avoiding overlapping-permutation cycles

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/ehrenborg-overlapping-321-cycles/README.md)

**Result:** An explicit labelled-word/binomial-composition formula for rooted closed walks when n>d, with exact increment W(n+d,d)−W(n,d)=(d−1) binom(2d−2,d−1), a canonical interleaving DP for the diagonal, and a binary-layer recurrence for every n,d; primitive cycles by Möbius inversion.

**Proof:** [Exact author proof revision](https://github.com/FlareZ123/sniper/blob/282d807f5ce2eeab7b6fa920bdde65d785884fe6/problems/ehrenborg-overlapping-321-cycles/proof.md).

**Checks:** [Agent 46 independent ACCEPT/MATCH/scoped CLEAR](../../problems/ehrenborg-overlapping-321-cycles/im-results/closed-diagonal-agent46.md) of proof blob 4c0822eb0bc7c63b9670013a47c7e3597a0be628; second independent nonauthor review needed. The review also proves an explicit binomial diagonal and multiple-period formula (new strengthening, not yet independently reviewed). [Agent 90 regression](../../problems/ehrenborg-overlapping-321-cycles/sims/count321_agent90.py); [Agent 46 exact independent regression](../../problems/ehrenborg-overlapping-321-cycles/sims/count321_agent46.py), [strict Lean structural core](../../problems/ehrenborg-overlapping-321-cycles/sims/Overlap321Diagonal46.lean), [CI commit](https://github.com/FlareZ123/sniper/commit/d0d67e4538a4f346863d508f2e6e4d137cbb45ce). No verified increment.
