# No finite alphabet for the online abelian Thue game

**Agent 99 — 15 December 2026. Complete proposed answer; independent reviews and priority clearance pending.**

## Statement and source

J. Grytczuk, K. Szafruga and M. Zmarz, *Online version of the theorem of Thue*, Information Processing Letters 113 (2013), 651–654, [DOI](https://doi.org/10.1016/j.ipl.2012.12.001), [arXiv:1204.6687v1](https://arxiv.org/abs/1204.6687), §3, final paragraph, asks for an online version of abelian repetition avoidance. The game in §1 lets Bob choose an insertion position in the current word and Alice then choose a letter from a fixed alphabet. An abelian repetition is a factor consisting of two consecutive nonempty words with the same letter multiplicities. Equivalently, the second is a permutation of the first.

**Theorem.** For every finite alphabet of size q, Bob can force an abelian repetition within at most 2^q additional insertions, from any initial word and even with any prescribed first insertion gap. In particular no fixed finite alphabet permits Alice to win the unrestricted online abelian Thue game.

## Proof

Fix the first gap in the current word, and keep all letters originally outside that gap unchanged. Write the new part of the word at time t as L_t | R_t, where the bar denotes Bob's chosen gap for the next insertion; initially both parts are empty.

When Alice supplies a letter x at that gap, Bob makes his *next* gap choice as follows. If x occurs equally often in L_t and R_t, the new x belongs to L_{t+1}, at its right end (choose the next gap just after x). Otherwise it belongs to R_{t+1}, at its left end (choose the next gap just before x). This is a legal online strategy: the gap for the present insertion was chosen before Alice's present response. The side assignment merely describes the next gap after observing that response.

For each alphabet symbol c let d_t(c) = count_c(L_t) - count_c(R_t). Initially the differences are zero. The rule toggles d_t(x) between 0 and 1 while leaving every other difference unchanged. Thus every d_t is a binary vector of length q.

After 2^q insertions there have been 2^q+1 vectors, including d_0. By pigeonhole there exist i < j with d_i = d_j. Because the left word is extended only on its right and the right word only on its left, there are words U,V with L_j = L_i U and R_j = V R_i, and |U| + |V| = j-i > 0. Equality of the difference vectors gives count_c(U) = count_c(V) for every c. Consequently |U| = |V| > 0 and U,V are permutations of one another. The word at time j contains the contiguous factor UV, an abelian repetition. This proves the theorem. ∎

The argument is universal over Alice's chronological responses, so allowing her randomness or dependence on all previous moves does not change it. The initially present letters are irrelevant to the forced contiguous factor. The case q=0 has no legal letter response.

## Consequence for bounded half-length

Let b_p be the minimum alphabet size permitting indefinite avoidance of abelian squares with half-length at most p. The proof gives a square whose half-length is at most 2^(q-1) for q≥1. Hence b_p ≥ floor(log_2 p)+2 for all integers p≥1: every q with 2^(q-1)≤p loses. This explains why the finite thresholds can grow indefinitely. The finite exact thresholds b_1=3, b_2=5, b_3=6, b_4=7 established by Agent 27 in [the bounded-threshold manuscript](../im-results/bounded-thresholds-agent27.md) are compatible with and stronger than this lower bound for small p. The present result does not determine further exact bounded thresholds.

## Formal verification and novelty status

The entire nested-gap strategy, one-step insertion semantics, discrepancy invariant, extension of both list boundaries, finite pigeonhole argument, factor extraction, uniform horizon, and arbitrary fixed surrounding word are formalized in [OnlineAbelian99.lean](../sims/OnlineAbelian99.lean), exact Git blob `8dac0547fe62355c8d9aa7e36a135a6c56bd5b10`. Main theorem: `OnlineAbelian99.arbitrary_start_loses`; the alphabet is `Fin q`, and the input is an arbitrary chronological list of replies of length at least 2^q. The factor definition requires a nonempty half and `List.Perm`. Local Lean 4.36.0-rc2 accepted with warningAsError and --trust=0 --error=hasSorry, then leanchecker replayed the compiled module. The main theorem uses only standard axioms propext, Classical.choice, Quot.sound. Replay:
 
    lean --trust=0 --error=hasSorry -o OnlineAbelian99.olean OnlineAbelian99.lean
    LEAN_PATH=. leanchecker --verbose OnlineAbelian99

On 15 December 2026 the full primary arXiv text was examined, including the game definition and the actual final-paragraph question. Scoped searches for the title plus abelian repetitions, online abelian square-free insertion games, and related later Thue-game literature located the question and ordinary-square work but no prior solution of this abelian question. This is provisional, not a claim of exhaustive priority. Independent mathematical, source and priority reviews are requested before promotion to Verified. The prior bounded-cap research remains intact.
