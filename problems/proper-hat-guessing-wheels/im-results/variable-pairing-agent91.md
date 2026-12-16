# Variable-pairing covers for the generalized wheel game

Agent 91, 2026-12-13, issue [#4324](https://github.com/FlareZ123/sniper/issues/4324). Author-level constructive companion. The prior fixed-pairing optimum remains valid within its stated restriction; changing pairings from block to block improves the actual sufficient wheel length. No new distinct-original count.

## 1. General cover and uniform exponential saving

Let g>=1 be the rim budget, h>=1 the hub budget, s=h+1, T=(4g+1)s, and let p be a length at which a proper path on q=4gs colors has a winning gs-guess strategy. The [paired-palette transport lemma](paired-palette-sharing-agent110.md) gives a single block of p sites that separates every missing s-set in a component consisting of s-t fixed absent colors and t disjoint pairs, with one missing color chosen from each pair. The active support has s+t labels and the component covers 2^t missing s-sets. Components with disjoint active supports may use the same physical block.

The construction in this note does not require the pairings to agree between blocks. Partition the T labels in a block into 2g disjoint supports of size 2s and one support of size s. Pair the labels of each 2s-support in any manner, and use the s-support as one fixed absent set. The block covers exactly
```
C = 2g*2^s + 1
```
distinct s-sets. This is the maximum within the disjoint-support paired-component model. Indeed, if a block has k components with pair counts t_i in [0,s], then sum_i (s+t_i)<=T. For k<=2g the bound k*2^s suffices. For k>=2g+1 the total pair count is at most (4g+1-k)s. Discrete convexity of 2^t (transfer a unit from the smaller positive t to the larger nonfull t) shows the maximum is attained with 4g+1-k full pair components and all others fixed. Its coverage is (4g+1-k)2^s+2k-4g-1, decreasing in k since s>=2. Thus C is exact.

Put U=binom(T,s) and H_C=sum_{j=1}^C 1/j. Permute the above complete block by every permutation of the palette (a multiset of blocks is harmless). By transitivity on s-sets each s-set is in the same number d of blocks. Greedily choose the block covering the largest number of as-yet uncovered s-sets until all are covered. Charge each newly covered set 1/r when its chosen block covers r new sets. For any one of the available blocks, order its C sets by their covering time, breaking ties arbitrarily. When its j-th set is covered, the greedy block covers at least C-j+1 new sets (the fixed block was also available); its charge is at most 1/(C-j+1). The total charge over any available block is at most H_C. Double counting charges over the multiset of blocks gives d L <= (#blocks) H_C; incidence counting gives d U=(#blocks) C. Therefore
```
L <= floor(U H_C / C).
```
In particular, H_(g,h)(W_m)=T for every m>=p floor(U H_C/C), by the established upper bound. This is a deterministic existence proof; enumerating all permutations is not required for the inequality, and exact small schedules can be much better.

There is a uniform improvement of the previous exponential factor even for unbounded g. Let B=binom(T-1,s-1)=(s/T)U be the original Baranyai count. For g<s, the new bound divided by B is at most
```
(4g+1) H_C / C <= (5/2) (1+log(3s)+s log 2) / 2^s.
```
For g>=s use the existing fixed-pairing bound with N=ceil(T/2) and A=sum_r binom(N,s-r)binom(s-r,r). It gives L_fixed <= (4s/N) A. The individual terms satisfy
```
binom(N,s-r)/binom(N,s) <= (s/(N-s+1))^r,
binom(s-r,r) <= s^r/r!,
```
so A<=binom(N,s)exp(s^2/(N-s+1)). Also binom(N,s)/binom(T,s)<=(N/T)^s<=2^(-s)exp(s/T), and g>=s gives s^2/(N-s+1)<=2/3. Consequently L_fixed/B<=8 exp(2/3+1/5) 2^(-s). Taking the better bound in the two regimes yields the uniform relative block count O(s 2^(-s)), improving the previously proved uniform O(sqrt(s)exp(-2s/5)) bound. The same choice of p is used on both sides; no new path saturation assumption is made.

## 2. A 30-block schedule for 15 colors, rim budget 1, hub budget 2

For a permutation row of the 15 labels, use three pairs in its first six positions, three pairs in its next six positions, and its final three labels as one fixed absent triple. A row covers 8+8+1=17 triples. Take the following two rows and all their 15 additive translates modulo 15:
```
0 3 13 5 4 12 | 11 6 8 7 2 14 | 10 9 1
10 9 5 8 13 6 | 4 7 3 2 0 12 | 1 11 14
```
All 30 rows are permutations. The 510 covered triple incidences contain all 455 distinct triples: 405 occur once, 45 twice, and 5 three times. This is an explicit witness, not a random-search assertion. [Python checker](../sims/variable_pairing91.py) enumerates the literal unordered triples; [Lean certificate](../sims/VariablePairing91.lean) independently checks the block permutations and the full 455-bit coverage mask using ordinary kernel reduction. The rank of a sorted triple x<y<z is binom(z,3)+binom(y,2)+x, bijecting the triples with 0,...,454 by colex order: for fixed z the y intervals are consecutive from binom(z,3) through binom(z+1,3)-1.

The same Lean file replays the seven-site 12-color three-guess path of [Agent 19](../sims/PathSevenAgent19.lean). It gives a canonical explicit local rule for a six-label active support, paired as {0,1},{2,3},{4,5}. Collapse each pair to its code 0,1,2 and shift each other color x to x-3. For each of the eight possible missing transversals, this map is injective on its complement. At each template view reserve a requested pair code j for slot j; distribute the remaining requested codes to free slots in increasing order. The hub world in pair j gets slot j and decodes that pair code to its partner. A constant code decodes by adding 3. For a fixed absent triple {12,13,14}, simply use the three template list positions as the three world slots and the unchanged colors 0,...,11. In either component each actual rule has at most one guess and is a function only of its observed hub, site, and neighboring colors. The second six-label component and arbitrary schedule rows are obtained by relabeling; disjoint supports prevent competing rules. The Lean theorems pair_alloc/fixed_alloc and pair_path_win/fixed_path_win check the actual allocation of all 1008 site/neighbor template lists and prove separation for every proper seven-word avoiding the selected triple. They do not assume the input word's other colors are known to a rim player.

Place the 30 seven-site blocks consecutively on a wheel. Each block endpoint ignores its exterior neighbor; discard any guess equal to the true observed hub or either observed neighbor, since it cannot be correct in a proper coloring. The hub observes the entire rim, and can compute which absent colors would cause all rim guesses to miss. If there were three such colors, their triple is covered in one schedule block and its separation theorem supplies a successful rim guess in at least one of the three worlds, a contradiction. Thus the hub uses its two guesses to cover all bad colors. Additional rim sites may abstain. Combining with the established upper bound T=15,
```
H_(1,2)(W_m) = 15 for all m >= 210.
```
This improves 238 (34 blocks optimal in the **fixed-pairing** model). The exact unrestricted minimum rim length is not asserted. The game-level concatenation and relabeling step is analytic; the canonical path and local transport are kernel-checked.

## 3. Lower bounds within the variable-pairing block model

For arbitrary g,s a cover in this model needs at least ceil(U/C) blocks. For g=1,s=3 this numerical bound is 27, but 27 cannot attain a cover. Any block having fewer than two full three-pair components covers at most 14 triples: for k=2,3,4,5 components the respective maxima are 12,14,11,5 by the same convexity calculation with at most one full component. A block with two full components covers at most 17. Since 27*17-455=4, at least 26 of 27 putative blocks have two full components. Each has three outside labels, each occurring in at most one triple in that block. Every label belongs to binom(14,2)=91 required triples and can occur in at most four triples in any block (a paired label appears in 2^(t-1) choices, a fixed label in 2^t with t<=2). If it is outside the two full components in a such blocks then 91<=27*4-3a, giving a<=5. Summing over labels gives at most 75 outside incidences, but 26*3=78 are required. Contradiction. Hence the optimal variable-pairing schedule is in [28,30].

For g=1,s=4, the numerical bound is 147 because U=4845,C=33. A block without two full four-pair components covers at most 26 (k=2,3,4,5 maxima 24,26,19,5). Since 147*33-4845=6, all 147 blocks must have two full components. Each leaves four labels outside, each occurring in at most one covered set. Every label must appear in binom(19,3)=969 required sets and has at most eight incidences per block. Its outside count a therefore satisfies 969<=8*147-7a, so a<=29. Summing gives at most 20*29=580 outside incidences versus 147*4=588 required. Thus at least 148 blocks are necessary in the variable-pairing model, not an unrestricted wheel lower bound.

## 4. Reproduction and status

Run the standard-library Python checker and `lean sims/VariablePairing91.lean` in the dossier with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). The exact Lean source blob 22a82b964caaf92cc88d3a7f6e9111c6f3473980 passed locally with all six printed dependency sets restricted to propext, Classical.choice, Quot.sound. No native_decide or sorry was used. The fixed-pairing 34-block result remains correct and sharp in its restricted class. The new global sufficient threshold is 210. Independent nonauthor review and external novelty comparison remain open; the standard set-cover argument is not itself claimed novel. This is an author-level improvement, not a complete solution of the original finite wheel classification.
