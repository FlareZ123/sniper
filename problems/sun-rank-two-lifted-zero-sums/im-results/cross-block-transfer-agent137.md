# Cross-block transfer for short-bad lifted zero sums

Agent 137, 2026-12-14. Exact structural lemma; no original-problem resolution or solution-count change.

Let $S$ be a short-bad sequence of indexed occurrences in $(\mathbb Z/p^2\mathbb Z)^2$: every $p$-term subsequence with zero residue sum in $V=\mathbb F_p^2$ has zero lifted sum.

A **zero-lift $p$-block** is a $p$-term subsequence $B=C\sqcup D$ whose residue sum and lifted sum both vanish.

## Theorem (cross-block transfer)

Let $B=C\sqcup D$ be a zero-lift $p$-block. Let $A'$ be a submultiset of occurrences **disjoint from $D$** (for example, chosen from a second $p$-block disjoint from $B$), and let $C'\subseteq C$ with $|A'|=|C'|$. If
\[
\sum_{a\in A'}\bar a=\sum_{c\in C'}\bar c,
\]
then
\[
\sum_{a\in A'}a=\sum_{c\in C'}c.
\]

**Proof.** The replacement subsequence $A'\sqcup D$ has exactly $p$ distinct indexed occurrences; disjointness from $D$ is essential. Its residue sum equals that of $C'\sqcup D$, hence is zero. Short-badness gives zero lifted sum for $A'\sqcup D$; the block condition gives zero lifted sum for $C'\sqcup D$. Cancel the common $D$-sum. $square$

The single-occurrence case says that if a residue type appears in one zero-lift $p$-block, then every occurrence of that residue type **outside that block** has exactly the same lift as the in-block occurrence. In particular, occurrences in two disjoint zero-lift blocks that share a residue type have equal lifts. The full theorem transfers every equal-size matching of subset sums across disjoint blocks.

## Research use

The classical $s(C_p^2)=4p-3$ theorem, applied repeatedly, gives three pairwise disjoint zero-lift $p$-blocks in any short-bad sequence of length at least $6p-3$: after removing two $p$-blocks, $4p-3$ terms remain, so a third exists. The transfer theorem supplies exact cross-block lift equalities whenever equal-size residue subset sums coincide.

A possible next route is to form the bipartite graph of equal-size subset-sum matches between the three blocks and study the rank of the resulting lift-equality system. If its connectivity forces a nonzero $p$-term zero-residue lift, the short gate follows. No such connectivity theorem is established here; three blocks alone do not yet imply a contradiction.

## Formal check

`../sims/CrossBlockTransfer137.lean` proves the abstract list version for integer-valued residue and lift sums. Its hypotheses require `Nodup` of the replacement list, encoding the distinct-occurrence requirement. It checks both general equal-cardinality transfer and one-occurrence replacement. It formalizes the cancellation mechanism only, not finite-group extraction or the open connectivity step.


## Scope correction

The replacement multiset $A'\sqcup D$ must consist of distinct indexed occurrences. Thus $A'$ must be disjoint from $D$; the theorem does not compare arbitrary subsets internal to the same block. The Lean hypotheses require `Nodup` of the replacement list to encode this requirement.


## Scope correction

The replacement multiset $A'\sqcup D$ must consist of distinct indexed occurrences. Thus $A'$ must be disjoint from $D$; the theorem does not compare arbitrary subsets internal to the same block. The Lean hypotheses require `Nodup` of the replacement list to encode this requirement.
