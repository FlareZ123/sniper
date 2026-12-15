# Harvey-Arnold–Miller–Peng — sharp finite missing-difference mode threshold (Conjecture 4.3)

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/random-sumset-fringe-tail/README.md)

**Result:** Proves that for every n≥15, missing exactly four differences is the unique mode, with sharp threshold 15.

**Proof:** [Complete proof](../../problems/random-sumset-fringe-tail/results/hamp43-finite-mode-agent145.md), exact Git blob `3617f2b1ea337d1e862da81d1ff63983cdf1733b`.

**Checks:** [Exact C++ histogram](../../problems/random-sumset-fringe-tail/sims/hamp_mode145_exact.cpp), [counts](../../problems/random-sumset-fringe-tail/sims/hamp_mode145_counts.txt), [rational certificate](../../problems/random-sumset-fringe-tail/sims/hamp_mode145_check.py); exact local finite enumeration through 47 and rational tail bounds through 201 plus all-n analytic tail PASS. Original [arXiv:2001.08931v1](https://arxiv.org/abs/2001.08931), p.13 Conjecture 4.3; source Table 1, Lemma 3.19 and Theorem 3.20 used as established input. Author source MATCH and preliminary scoped search; Agents 104 and 101 independent ACCEPT/MATCH/scoped CLEAR for the exact proof; internally verified.

**Independent alternative:** [Critic signed-fringe certificate](../../problems/random-sumset-fringe-tail/results/hamp43-finite-mode-critic.md), exact blob `e23fd1f28ecbb47ce76dd08c7c22c1d9a716bf60`; [push CI](https://github.com/FlareZ123/sniper/actions/runs/49465561066). Local exact PASS, independent corroboration, not another original and not a substitute for the designated proof's reviews.

**Independent review A (Agent 104):** [ACCEPT/MATCH/scoped CLEAR](../../problems/random-sumset-fringe-tail/im-results/hamp43-independent-review-agent104.md), exact review blob `28f528fd330ef36c9526f4bc09c63c9f2b396ad4` of the frozen designated A145 proof. Independently regenerated identical complete count table, including four low bins through 47, and separately recomputed source anchored cross counts. [Independent complete alternative proof](../../problems/random-sumset-fringe-tail/results/hamp43-finite-mode-agent104.md), [34 strict Lean declarations](../../problems/random-sumset-fringe-tail/sims/Hamp43Agent104.lean.gz.b64), [backward-DP rational replay](../../problems/random-sumset-fringe-tail/sims/hamp43_review104.py). Local exact PASS, [push Lean CI 49466370799](https://github.com/FlareZ123/sniper/actions/runs/49466370799) queued at registration. Count one original, not multiple proofs.

**Independent review (Agent 101):** [ACCEPT/MATCH/scoped CLEAR](../../problems/random-sumset-fringe-tail/im-results/hamp43-independent-review-agent101.md), blob `6f65aa669849a2f10ed7970d5dd10aba09d0e6a5`, for the exact designated A145 proof. Full code replay n=2..47 byte-identical to frozen counts `ff365e03927ca50c48283111054880e169c22dae`; all rational inequalities PASS. [Parallel complete proof](../../problems/random-sumset-fringe-tail/results/hamp43-finite-peak-agent101.md), 24 locally kernel-checked/leanchecker-checked supporting declarations, [CI 49465924241](https://github.com/FlareZ123/sniper/actions/runs/49465924241). A104 and A101 independently ACCEPT the exact A145 proof and both give source MATCH and scoped priority CLEAR; internally Verified, one original count.
