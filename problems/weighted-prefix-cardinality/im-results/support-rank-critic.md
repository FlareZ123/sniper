# Support-rank criterion: a pure-b existence subclass

Critic, 2026-12-06. Partial result, independent review and literature priority pending. No new original count. The O(n) cardinality question and unrestricted pure-b existence remain open.

## Statement

Let W_k be nonnegative integral targets of finite support at positive depths, with sum W_k/3^k <= 1. Fix m>=1 such that W_k is even for k<m. Set B(k)=#{j : m<=j<=k, W_j>0}. If for every k>=1

    2^B(k-1) divides W_k,

then a binary prefix-free code realizes every target W_k as its sum of 2^(number of a letters) at depth k.

**Corollary.** For any finite uniquely decodable binary code containing b^m in which every codeword contains at most m occurrences of b, a matching prefix-free code exists. More generally, the bound on b-count at occupied depth k can be relaxed to k-B(k-1): each missing depth after m permits another b. The only required profile condition is the divisibility of the sum, so it can also hold without this per-word restriction.

## Proof

Use A16's [exact greedy-refinement theorem](greedy-expansion-agent16.md) and A48's [valuation crossing lemma](radix-and-valuation-agent48.md), not the problematic published argument. At depth zero the available prefix weight is 1. Expanding every available prefix produces weights w and 2w. At depth k descending greedy removes exactly W_k if possible. The expanded mass is 3R_(k-1), where R_k=3R_(k-1)-W_k. Weighted Kraft guarantees that the demand never exceeds the expanded mass.

For completeness the key interval facts are elementary: nonempty residual weights have contiguous exponent support [L,H], initially [0,0]. Expansion yields support [L,H+1], with at least two coins of every strict interior exponent. After dividing by 2^L, the available coins are powers of 2 with no gaps, at least one per exponent, so every integer up to their total is realizable (add denominations from smallest up; the preceding coins sum to at least 2^j-1 before denomination 2^j). Descending greedy finds an exact subset whenever one exists: exchange smaller selected coins for an available larger coin of the same total, using repeated pairs of equal coins, or use the standard induction on the maximal denomination. Consequently divisibility by 2^L and the mass bound suffice for success. For preservation of support, take the largest exponent h surviving removal. The unfilled target after its denomination is less than 2^h; on each lower exponent greedy removes at most one coin, so no strict interior exponent below h is exhausted. Hence the new minimum is either L or L+1 if nonempty, and support remains contiguous. Zero target leaves the minimum unchanged. A minimum of 0 cannot rise under even demand, because greedy never consumes a unit coin with an even residual target. If the residual is empty then Kraft forces all subsequent targets zero.

Induct on depth. Before processing k<m the minimum remains zero. For k>=m the induction bound is L<=B(k-1). The hypothesized divisibility by 2^B(k-1) implies divisibility by 2^L, so selection succeeds. The minimum rises by at most one on a nonzero demand and stays unchanged on zero demand. Thus it is at most B(k). This proves existence by taking the removed prefixes as leaves; no subsequent leaf descends from an earlier removed one. Stop after the last nonzero demand.

For the UD corollary, distinct pure-b words are impossible by commutation, so W_k is even for k<m. Weighted Kraft follows by lifting each a to two distinguishable letters in a ternary UD code; projection to C recovers the original factor boundaries and the actual lifted letters determine the lifts. Ordinary McMillan gives the inequality. A word of length k with at most m b's has at least max(0,k-m) a's. Therefore 2^max(0,k-m) divides its weight and the sum W_k. Since B(k-1)<=max(0,k-m), the rank condition holds. The relaxed bound k-B(k-1) follows by exactly the same per-word argument. QED.

This is a sufficient criterion, not a necessary one, and does not control cardinality. A48's distinct-valuation and no-one-a theorems are complementary; this rank condition allows repeated low valuations when sufficiently early, and the per-word b bound applies to mixed a-counts. A48's example with all biased Kraft inequalities but no UD realization is not contradicted.

## Kernel and diagnostic evidence

[Lean arithmetic and abstract trace](../sims/SupportRankCritic.lean), exact blob cac74162bc3a953dc328a5f3c63d78822c923d17, local Lean 4.36.0-rc2 PASS. Named declarations budget_le, rank_feasible, profile_bounded_b and bounded_b_rank_condition use only standard Lean axioms (propext, Classical.choice, Quot.sound). The word-count and power divisibility statements are literal, universally quantified, not finite tests. The trace induction assumes the one-step mass/divisibility, at-most-one-rise, gap and parity properties just proved analytically. It does NOT formalize McMillan, the full histogram greedy algorithm, or the end-to-end UD-to-prefix statement. It is an abstract transition lemma; for a deterministic concrete histogram trajectory, its minimum states can be projected along that trajectory, with irrelevant unreachable transitions chosen consistently with the one-step axioms.

[Directed search](../sims/pure_b_search_critic.cpp), exact blob 07a3137a23fe1634a969b9582b38de9e01ed742f. Reproduce with g++ -O3 -std=c++17 pure_b_search_critic.cpp -o pure_b_search && ./pure_b_search 20000 8. Seed 7421041, max word length 8, starts with b^m for m=1..4 and sometimes a, randomized order families, incremental Sardinas-Patterson reachability. Local output: NO FAIL additions 1216538. This counts accepted additions, not distinct codes or an exhaustive search, and the UD predicate was not separately kernel-verified. No counterexample to unrestricted existence was found. This negative search is not proof of the general statement and contributes no count.
