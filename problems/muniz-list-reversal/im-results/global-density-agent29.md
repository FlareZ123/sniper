# Global Muñiz density: descending obstruction transport and a 4k+O(log k) bound

**A29 author-level theorem, 2026-12-08.** Complete analytic proof and end-to-end Lean kernel check; independent review and external priority not yet established. This is a material improvement over the stated 5k+3 source bound, but not a proof of the general n>3k conjecture. Source: Talmage, arXiv:2611.25115v1, §4, indexed primary text (PDF images not accessible). The game consists of distinct positive integers at most a fixed cap n; a move replaces adjacent x,y by x+y, or splits z into two positive summands, with every resulting list valid. There is no requirement that intermediate lists attain n or maintain their length. The results below even hold without n in the starting list.

## Theorem 1 (all low sums at cap 4k−2)

For any valid list of length at most k, k≥2, if n≥4k−2, every adjacent pair (a,b) with c=a+b≤n can be swapped, with all other entries and their order unchanged.

Proof by descending induction on c from n to 1, for all valid lists of length ≤k simultaneously. If c is absent, merge the pair and split it oppositely. Otherwise c is a unique entry outside the target. If c admits a legal split x,y in its own location, split it, swap the target by merge/split, then recombine x,y. All exterior labels remain fixed for these three stages.

Suppose c cannot be split. Among the h=floor((c−1)/2) unordered positive distinct split pairs {i,c−i}, each contains an occupied label outside c; they are pairwise disjoint. The pair {a,b} contains two occupied labels, so there are at least h+1 distinct occupied labels <c outside c. In particular h≤k−2, c≤2k−2. Thus c+a,c+b≤n, strictly greater than c. If the entire list is a,b,c (in either order with a,b adjacent), merge to the total 2c≤n and split back to swap only a,b. For example (c,a,b) -> (c+a,b) -> (2c) -> (c+b,a) -> (c,b,a).

Otherwise take a largest entry d other than a,b,c. The sum c+d is strictly larger than each list entry, hence unoccupied. Transport c toward d, using the descending induction hypothesis to swap c with each encountered entry x whenever c+x≤n. Every such sum strictly exceeds c. Treat the adjacent target a,b as one marked block: if crossing it is necessary, two successive larger low-sum swaps move c across without changing the order of the target entries. Both sums fit because c≤2k−2. This transport preserves all labels and length at the checkpoints. Stop at the first other entry x for which c+x>n or c+x is unoccupied. Such a terminal is reached no later than d. The nonterminal steps use only the induction hypothesis.

If c+x≤n, their unoccupied sum permits the adjacent merge, freeing c. If c+x>n, necessarily x>c, because n≥4k−2 and 2c≤4k−4. Use the buffer transformation (c,x) -> (c,t,x−t) -> (c+t,x−t), or its reflected version, choosing integer 1≤t≤n−c<x. This frees c without changing any exterior label. To see a valid t exists, let F be the exterior of (c,x), |F|≤k−2, and let L count its labels <c. Since x>c and the blocked split pairs above lie below c, L≥h+1. A label f<c forbids at most two t (t=f or x−t=f), and every other label at most three (also c+t=f). At most four additional intrinsic conflicts occur: t=c, x−t=c, t=x−t, c+t=x−t. Thus the number of forbidden t is at most 4+3|F|−L≤3k−3−h. The number of candidates is n−c≥4k−2h−4, strictly greater, since k−h−1≥1. All intermediate states are therefore legal. Both resulting buffer entries differ from c, and every entry is positive and ≤n.

With c absent, exchange a,b by merge/split, undo the buffer transformation, then retrace the transport of c. The reversed transport uses the same larger-sum induction hypotheses even if it crosses the now-flipped marked block: the set of occupied labels is the same and each individual swap still has sum >c and ≤n. This restores every other entry and its position. QED.

The induction does not assume that any high-sum pair can swap or that the maximum is movable. This is the crucial difference from the earlier conditional catalyst reduction.

## Theorem 2 (all permutations, explicit uniform density)

For any integers k≥2 and t≥0, set m=k+2t. If n≥4m and n−2m<2^t, every valid list of length ≤k at cap n is arbitrarily permutable. In particular, choose t=ceil(log2 n): n≥4k+8ceil(log2 n) suffices. For k≥32 the simpler length-only threshold n≥4k+8ceil(log2(8k)) suffices (for n≤8k use t=ceil(log2(8k)); for n≥8k use t=ceil(log2 n), since n/2≥8ceil(log2 n) at n≥256). Hence a sufficient cap is 4k+O(log k), improving the leading constant 5 of the source theorem. Reversal follows as a special permutation.

Proof. First consider one large entry z>n/2 in a valid list of length at most m. Since z>2m, H=floor((z−1)/2)≥m. Each exterior label forbids at most one unordered distinct split {p,z−p}, 1≤p≤H. Among the m largest lower indices H−m+1,...,H, at least one is not forbidden by the at most m−1 exterior labels. Its smaller part p≤n/2 and larger part q≤floor(z/2)+m. Consequently q−2m≤floor((z−2m)/2). This uses the ordinary integer inequality when z>2m; if q≤2m it is already small. Repeat on the larger part if it still exceeds n/2. If the initial excess z−2m<2^t, within t splits every fragment is ≤n/2, by successive halving of the excess. At each stage the length budget is respected: reserve t extra entries for each target's refinement.

For an arbitrary adjacent pair a,b, refine a into an ordered block U of small entries using at most t splits, then b into V using at most t splits. The current length is at most m and both refinements avoid all other occupied labels. Every cross pair (u,v) has u+v≤n. By Theorem 1 (n≥4m−2), swap the two blocks via adjacent cross transpositions, preserving each block's internal order. Undo b's refinement, then a's. The exterior sets when undoing each split are identical to the ones at the corresponding original split, since the block exchange merely changed their order. Thus all inverse moves remain legal. This implements the arbitrary adjacent swap, restoring the original length and labels. Since adjacent transpositions generate all permutations, the conclusion follows. QED.

## Formal verification

Exact source [MunizGlobal29.lean](../sims/MunizGlobal29.lean), blob 351e8053ffee085b9329b8b6289e44bce5136e74, imports [MunizSharp29.lean](../sims/MunizSharp29.lean), blob 25e6e2610883423a42dd68d3345555d8fd9d21b5. Locally run supplied Lean 4.36.0-rc2 from the sims directory:

    lean -o MunizSharp29.olean MunizSharp29.lean
    LEAN_PATH=. lean MunizGlobal29.lean

Thirteen explicit kernel axiom reports PASS, all using only propext, Classical.choice, Quot.sound: terminal_buffer, marker_buffer, right_scan, scan_both, triple_low, low_left, low_step, low_swap, balanced_split, refine_local, block_swap, all_swap, all_permutations. The named low_swap and all_permutations establish the literal fixed-cap reachability theorem for all lists and all parameters (not just arithmetic side conditions), including both orientations, exact contexts, blocked split cardinalities, strict descending induction, fragment refinement and undoing. Generic context and permutation lemmas adapt A104's Muniz104Density.lean; new induction/terminal and refinement are A29's. No sorry or unproved high-sum premise. The displayed logarithmic corollary is elementary arithmetic outside Lean, while the quantified exponential condition is fully kernel checked. The formal theorem is author-level; it does not establish independent review or external priority.

## Remaining challenge

Proving the stronger n>3k conjecture needs either a sharper transport bound at the 3k density (where a high-sum neighbor can be below c and a transfer can have insufficient candidates), or a different global strategy. The fixed-exterior pair obstruction at k≥8 rules out treating every pair in isolation. We have also extended the n>3k slices through k=13; see [finite extension](density-thirteen-agent29.md).
