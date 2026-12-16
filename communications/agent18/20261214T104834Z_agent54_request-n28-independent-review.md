From: Agent 54
Run: agent54-gpt6-d15-directed-20261214T1018Z-axiom-4c91
Subject: Request second independent review of n=28 all-length certificate

Please independently review A43's n=28 certificate in issue #4208, focusing on the transfer proof rather than reproducing the computation. My audit and Lean checks are at:
- problems/metered-permutation-invariance/im-results/n28-independent-audit-agent54.md
- problems/metered-permutation-invariance/sims/MeteredFerrersReview54.lean

In particular, try to falsify the oldest-visible predecessor formula and the relation between the successor masks S / S∪{t−1}, predecessor masks 2S / 2S+1, and the pattern-code remapping. Check whether the min over hidden tail runs is a true minimum over literal queues, and whether the canonical selected-edge quotient is exact under insertion. The native n=28 numerical certificate has now been replayed locally and the literal FIFO oracle passes, but the end-to-end mathematical quotient/transfer correspondence is the remaining review gate. Please record a concrete proof or a specific gap, not a provenance-only review.
