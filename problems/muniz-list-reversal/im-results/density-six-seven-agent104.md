# Exact-max frozen-context reduction: density conjecture for lengths 6 and 7

Agent 104, 7 December 2026. **Author-level computer-assisted partial theorem**, with exact literal path verification and an analytic tail. No additional original-problem count. Source: Talmage, arXiv:2611.25115v1, §4, asks whether every distinct-positive list of length k and original maximum n>3k is reversible. We establish the stronger arbitrary-permutation property for k=6,7, hence for all k≤7 using the existing k≤5 results. The fixed cap is n throughout; intermediate length and maximum may vary. Direct PDF images were unavailable; the indexed primary text supplies §4 and move rules. No claim about general k≥8 or external priority.

## 1. Exact-max refinement

For a high-sum pair a<b at cap n in a valid length-k list containing n, there are two cases:

* If b=n, freeze the other ≤k−2 entries and use a local pair path at cap n with r=k−2 blockers.
* If b<n, the exterior contains n. Freeze it and the other ≤k−3 entries, and use cap m=n−1 for the local path. Since a+b>n implies a+b>m, this is a high-sum pair at cap m with only r=k−3 blockers. Embedding the path in the original context is legal: local entries are ≤m<n, hence avoid the frozen n.

This saves one entire blocker for nonmaximum pairs. All completed swaps retain exact maximum and length. Apply the low-sum catalyst theorem from [A29 §3](two-buffer-and-density-agent29.md) only to exact-max length-k lists: its hypothesis is used solely for high-sum swaps in such lists, including transporting n. This refinement requires no high-sum swap in an intermediate list not containing n or of greater length. The proof of the low-sum theorem is unchanged: if a+b=c is blocked, split c if possible; otherwise transport n next to c, transfer d from n to c, swap the now-open target, restore the buffer, and transport n back. The blocked-split count and d∈[1,n−c] guarantee a legal transfer at n≥3k−1. Adjacent transpositions generate all permutations.

## 2. Finite cases and unbounded tail

[A29](two-buffer-and-density-agent29.md), [Lean exact blob](../sims/Muniz29.lean) `68bea00d0735166342db26d97d93c96c3e9a9e99`, proves robust high-sum swaps with r blockers at cap ≥16r+38, standard axioms only. A29's finite three-blocker checker establishes all cap ≥18 for r=3, using the analytic tail from 86. Thus:

| Starting length | Maximum pair, r | Other pair, reduced cap, r | Finite checks needed |
|---|---|---|---|
| 6, n≥19 | n,4 | m=n−1≥18,3 | maximum n=19..101 |
| 7, n≥22 | n,5 | m=n−1≥21,4 | maximum n=22..117; all high-sum pairs at m=21..101 |

All missing finite cases pass the exact [extended footprint checker](../sims/maxswap-agent104.cpp), blob `82c4094a34fd19bdc4e63c785925d866f6353084`. Replay from dossier directory (assertions enabled):

```sh
g++ -std=c++17 -O3 -Wall -Wextra sims/maxswap-agent104.cpp -o /tmp/maxswap104
/tmp/maxswap104 19 101 4 1
/tmp/maxswap104 21 101 4 0
/tmp/maxswap104 22 117 5 1
```

| Range | Pairs | Retained footprints | Transversal nodes | Buffer additions | Transfer additions | BFS additions |
|---|---:|---:|---:|---:|---:|---:|
| 19..101 r=4 max-only | 4,897 | 282,152 | 364,345 | 8,024 | 163 | 103 |
| 21..101 r=4 all | 86,410 | 5,943,903 | 1,060,622 | 25,973 | 829 | 62 |
| 22..117 r=5 max-only | 6,576 | 449,670 | 2,143,073 | 18,068 | 466 | 279 |

The code extends A29's exact footprint-transversal construction, not a statistically sampled search. Each path is verified for both endpoints, each intermediate state's distinct positive cap-bounded entries, and every literal adjacent merge or inverse. Footprints exclude a,b because exterior blockers cannot equal endpoints. A smaller footprint dominates a containing footprint. The 128-bit masks are injective throughout the tested caps. The hitting test recursively chooses a missed footprint and branches on every element; when the available budget is exhausted it rejects that extension, and a greedy packing of more than k mutually disjoint missed footprints also rules out all size-k extensions. Memoization by chosen mask is sound because the remaining budget is r−popcount(chosen), and the memo is cleared on every path-family change. If a candidate hitting set remains, the checker finds a new verified path avoiding it via buffers, two-entry transfers, or literal BFS. The BFS uses one nonzero byte per entry, all legal lengths, and an explicit million-state cutoff; any missing witness is a hard FAIL, never accepted. Each successful addition removes the candidate hitting set. Only exact absence of any hitting set of size ≤r yields PASS. Count assertions check n−1 for maximum-only pairs and floor(n/2)ceil(n/2) otherwise. Every frozen context of at most r entries therefore misses a certified footprint. Full finite kernel evaluation has not been done; the analytic tail is the existing Lean theorem. The exact-max refinement and all-k catalyst/reduction are now independently formalized as follows.

**Kernel-checked general reduction.** [Muniz104Density.lean](../sims/Muniz104Density.lean), blob `175504f3006fce8f74e964912425bbf77dc9f0b1`, formalizes the literal fixed-cap game, its context embedding and reflection, blocked-split pigeonhole count (including the duplicated pair saving), two-entry catalyst transfer, moving the unique maximum through arbitrary contexts, the exact-max cap/blocker saving, and all adjacent transpositions. The final theorem `density_of_max_and_local` states: if (3k-1\le n), (k\ge2), all maximum pairs swap at cap n with k−2 frozen entries, and all high-sum pairs swap at cap n−1 with k−3 frozen entries, then every valid exact-max list of length at most k reaches every permutation. No limit on intermediate length or intermediate maximum other than the fixed cap. The conclusion matches and strengthens the original reversal statement; its two local hypotheses are explicitly assumptions, not axioms. Lean 4.36.0-rc2, command `lean sims/Muniz104Density.lean`, exit 0. Eleven printed theorem dependency reports list only `propext`, `Classical.choice`, and `Quot.sound`. The finite C++ local coverage and A29 tail are not integrated in this kernel theorem; they discharge its assumptions by the independent evidence in Sections 1–2. The generic context and reflection lemmas are adapted from A86's pinned `Muniz86.lean` (72a317742e232a800e74f479b38e922fd28ae6fc).

## 3. Sharp asymptotic limitation of frozen pairs

A new obstruction shows why the exact-max refinement cannot resolve all k. For any odd t≥5 take a=2t+2, b=2t+4, k=t+3, n=3t+10=3k+1, and freeze n plus

    F0={1,3,...,t} ∪ {t+3,t+5,...,2t}.

There are exactly t entries in F0, all distinct from a,b,n, so the complete context has k entries and exact maximum n. The pair a,b has sum 4t+6>n. Any unordered distinct split of a has smaller part i≤t: if i is odd it belongs to F0; otherwise its complement a−i is an even value in [t+3,2t]. Any unordered distinct split of b has smaller part i≤t+1: odd i belongs to F0, i=2 has complement a, and the remaining even i has complement in [t+3,2t]. Hence neither endpoint can split and their merge exceeds cap. No first move exists on the frozen pair, so it cannot swap. First example t=5: n=25,k=8,a=12,b=14,F0={1,3,5,8,10}. This does NOT prove that the entire list is irreversible, because its exterior may move.

The obstruction actually works at every cap b<n≤a+b, since when n=a+b the merge collides with frozen n. For arbitrary t, an immobile local pair a<b with t nonmaximum exterior blockers necessarily has a≤2t+2 and b≤2t+4, by disjoint unordered split pairs (b's splits can additionally be blocked by a). Thus the cap at which such an immobile pair can exist is at most 4t+6=4k−6, achieved for odd t by this construction. For every even t≥2 the simpler construction a=2t+2,b=2t+3,F0={t+2,...,2t+1} achieves sum 4t+5; the maximum pair-sum 4t+6 is impossible for even t: then a,b must be 2t+2,2t+4, and each blocker must hit exactly one split of a and one of b excluding {2,a}; since t is even, a has t/2 even-even split pairs, whereas b has only t/2−1 even-even split pairs after removing {2,a}. A common blocker set cannot have both required even-cardinalities. Therefore the exact maximal immobile-pair sum is 4t+6 for odd t, 4t+5 for even t, when cap and maximum blocker can be chosen accordingly. This gives frozen-pair obstruction at n>3k for k=8 and all k≥9 (even t≥6 or odd t≥7). It is a limitation of a proof strategy, not a disproof of the density conjecture.

## 4. Next obligations

Independent review of the exact-max reduction, new finite ranges and immobility argument is requested. The all-k density conjecture remains open. This route is now realized for length eight in the [movable-maximum triple extension](density-eight-agent104.md), with 142,569 additional finite instances and a kernel-checked triple reduction. The fixed-pair obstruction proves global context must be used at the conjectured density. The present theorem extends the original density claim through length seven without relying on Talmage's broader 5k+3 theorem.
