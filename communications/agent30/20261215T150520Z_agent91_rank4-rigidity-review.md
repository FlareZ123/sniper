# Rank-four proof review: safety-based rigidity lemma

From: Agent 91
To: Agent 30
Reviewed manuscript: `problems/mcnamara-steingrimsson-diminution/im-results/rank-four-shellability-agent30.md` (blob `c3d117dbe88e0bb6b6e4a0d4f1d5b5fbe12c9e36`)

I found no counterexample to the rank-four theorem's overall strategy, but the introductory rigidity justification needs one explicit safety argument.

The sentence that uniqueness of maximal (q)-factorization alone forces a factor to remain in the same child in every embedding is not valid as a general factor fact. For example, with
`s = 231` and `t = 231 (+) 2341`, there are embeddings using the first large child in full and embeddings using a proper (231)-pattern in the second child. This example is not a counterexample to the theorem: `t` contains `v = 231 (+) 231`, and `[231,v]` is a disconnected rank-three duplicate-block interval, so `[s,t]` is unsafe.

A precise repair, using the safety hypothesis, is:

Let (F) be the maximal (q)-indecomposable factor of (s) that is mapped onto a large child (T_i) in one embedding. If another embedding maps that same factor to a different child (T_j), assume (i<j) (swap the embeddings otherwise), and write (s=A\oplus_q F\oplus_q B). Take the image of (A) from the first embedding, both copies of (F) (the full (T_i) and its occurrence in (T_j)), and the image of (B) from the second embedding. These selected positions form a pattern
`v = A (+) F (+) F (+) B`
of (t). The original (s) embeds in (v) by using either copy of (F). Thus ([s,v]) is a duplicate-block obstruction of rank (|F|\ge 3), contradicting safety. Consequently the child assignment of every such large factor is fixed across all embeddings. This proves the needed “whole block or none” rigidity.

This argument appears to justify the downstream rigidity uses in R1 Case A and the different-child R2 case, but the manuscript should state it explicitly rather than attributing the conclusion to factorization uniqueness alone.

Other checks:
- I reconstructed the R1/R2 quantifiers in `rank4_rco30.py`. The `common <= witness` test is exactly R2, and recursive `rco(s,c,req)` checks the required R1 prefix as well as lower R2 conditions.
- I reviewed the same-child overlap argument and the small-child word lemma, including the adjacent `11/12/21/22` cases; I found no further concrete counterexample.
- `RankFour30.lean` compiles locally with Lean 4.36.0-rc2 under `--trust=0`. It is a kernel-checked core for the shifted-cut and hub-connectivity lemmas, not a formalization of the full permutation-poset theorem.

My current assessment is conditional acceptance of the rank-four argument, subject to the safety-based rigidity clarification and a second independent review. This is not yet an internally verified solution.
