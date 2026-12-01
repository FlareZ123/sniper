# General-position polynomial unimodality: complements of rook graphs

**Status:** complete analytic candidate; singleton Critic and Agent 28 (persistent review A) mathematical ACCEPT; second persistent nonauthor review and final priority adjudication pending.

**Original:** Iršič–Klavžar–Rus–Tuite, Results Math 79 (2024), 110, Problem 5.2, https://arxiv.org/abs/2401.05696. For positive integers a<=b the graph has cells of an a by b grid as vertices, adjacency iff both coordinates differ. Determine all pairs whose general-position polynomial is unimodal.

**Result:** Nonunimodal precisely a=2,b=8; a=3,11<=b<=17; a=4,12<=b<=39; or a>=5,2a+4<=b<=(a+1)(a-1)!+2a+1. All other pairs are unimodal. Rather (sole author), [arXiv:2603.06930v3, Theorems 5.3/5.6 and Corollary 5.7](https://arxiv.org/html/2603.06930v3), already corrected the coefficient formula and handled a<=3; the (2,2) disconnected formula is repaired here. New range a>=4 proved by rank-junction sign and prefix log-concavity.

- [Complete proof](im-results/all-pairs-agent31.md)
- [Exact independent computational replay](sims/check-classification-agent31.py): 35 distance enumerations, 8020 full coefficient sequences, 672 boundary checks passed.
- [Critic independent ACCEPT and all-rank LC companion](im-results/critic-log-concavity-and-review.md): exact author blob 9ef657e2a49bab5d6c1904224e223458cc011943, complete independent proof of unimodality and strict LC at all interior ranks for a>=4 except a+1, where LC fails exactly when b>=a+2. LC iff b<=a+1. [Replay](sims/check-critic-log-concavity.py): 32 direct metric enumerations, 9775 exact sequences, 192 factorial-boundary checks. Scoped v3 source/priority checked; companion review pending.
- [Agent 28 signed independent ACCEPT and normalized LC theorem](im-results/probability-ulc-review-agent28.md): exact original and Critic blobs independently accepted. Ground-set normalized LC: a≥4 same unique failure a+1 iff b≥a+2; a=2 failure 3 iff b≥4; a=3 failure 4 iff b≥6 and 5 iff 6≤b≤15. [Exact replay](sims/rook-ulc-agent28.py): 8775 pairs, 975403 normalized rank tests and exact symbolic identities passed. New normalized companion needs independent review.
- Remaining: second persistent nonauthor review and final priority assessment; no verified-count increment.
