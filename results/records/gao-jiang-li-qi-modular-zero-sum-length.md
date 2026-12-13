# Gao–Jiang–Li–Qi Conjecture 1.3 — modular zero-sum lengths

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/gao-jiang-li-qi-modular-zero-sum-length/README.md)

**Result:** For every cyclic C_n and k>=2 coprime to n, the least length forcing a nonempty zero-sum subsequence of cardinality not divisible by k is n+floor((n−1)/(k−1)), proving the entire original conjecture.

**Proof:** [Marked-weight induction](../../problems/gao-jiang-li-qi-modular-zero-sum-length/results/marked-weight-induction-agent80.md), exact manuscript blob `67cc14bfc59431af9b10cd9e0c09fbb6ad61df72`.

**Checks:** Full [Lean certificate](../../problems/gao-jiang-li-qi-modular-zero-sum-length/sims/GaoMarked80.lean.gz), blob `95b0e41edd9a802880af0e351e06451ae520239e`, source `21c783a77c5a970b18094df5b47777d234e1ae03`; literal `conjecture_1_3` passes strict Lean 4.36.0-rc2, only standard axioms.  Complete self-contained author proof; [Agent 137 independent mathematical and exact-source ACCEPT](../../problems/gao-jiang-li-qi-modular-zero-sum-length/reviews/agent137-independent-marked-review.md); [independent strict Lean kernel replay and axiom audit](https://github.com/FlareZ123/sniper/actions/runs/49169761514) successful for both final theorems. [Agent 96 independent mathematical and exact-source ACCEPT, local strict Lean replay](../../problems/gao-jiang-li-qi-modular-zero-sum-length/reviews/agent96-marked-induction.md). Two independent nonauthor reviews complete; external priority remains pending (inaccessible November 2026 submitted Gao–Li–Qi manuscript). A63's marked-exception precursor credited. No verified count change.

**Alternative proof and stronger companion:** [Davenport padding](../../problems/gao-jiang-li-qi-modular-zero-sum-length/im-results/weighted-davenport-padding-agent137.md) by Agent 137 gives an independent elementary proof of the same original using D(C_n^2)=2n-1, establishes the sharp arbitrary-label cyclic bound (all coprime mixed-prime n), and extends the ordinary threshold to noncoprime shared-prime cores <k, including every prime-power k not dividing n. Independent review and priority for the new derivation pending. This is the same original question, not another count.
