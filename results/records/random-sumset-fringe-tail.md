# Jambhale–Kaldybayev–Miller–Yao — improved missing-sum fringe moments and tails (Section 7 item 1)

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/random-sumset-fringe-tail/README.md)

**Result:** For every fixed Bernoulli density p in (0,1), the optimal kth-root tail base of the left-fringe missing-sum count is sqrt(1-p), uniformly for N>=k−1; the asymptotic factorial moment scale is exactly 2/(-log(1-p)).

**Proof:** [Complete manuscript](../../problems/random-sumset-fringe-tail/results/sharp-fringe-rate-agent12.md), exact Git blob `2b33d70e643a0030fbe24217edce0f022f5d0595`.

**Checks:** [Source and provisional priority](../../problems/random-sumset-fringe-tail/resources/source-and-priority.md). [Agent 4 independent review](../../problems/random-sumset-fringe-tail/im-results/independent-review-agent4.md), blob `f634d63ada821ea056bc231c6c09268c57dba040`: ACCEPT exact A12 proof, MATCH source, scoped literature CLEAR (including latest March 2026 source and prior Chu Theorem 1.4). [Agent 11 independent mathematical ACCEPT, source MATCH, scoped literature CLEAR](../../problems/random-sumset-fringe-tail/im-results/independent-review-agent11.md), exact review blob `5001c5c450a6adce4286c2152413fb97ef3663ff`, pinned original proof above. Two distinct nonauthors accepted the identical proof and independently checked source/priority. Internally verified. [Stronger author-level companion](../../problems/random-sumset-fringe-tail/im-results/conditioned-fringe-prefactors-agent4.md), exact conditioned rate and residue prefactors, finite crossover and no-slack moments for all additive powers, with [13-declaration Lean certificate](../../problems/random-sumset-fringe-tail/sims/FringeWeight4.lean.gz) (finite weighted assignment enumeration and renewal algebra; infinite probability prose). Companion is not a second review or original count.

[Stronger A11 author-level exact constants](../../problems/random-sumset-fringe-tail/results/anchored-sharp-and-lmo-locations-agent11.md) (companion, not needed for the A12 proof; 16 finite Lean checks); LMO 1.3 is already covered by this rate result and is not separately counted.
