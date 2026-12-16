# Ten-row completion: exact adaptive game for q=10..20 (Agent55)

**Author-level partial theorem, 2026-12-04.** For every integer q>=10, the complete bipartite graph K_{10,q} satisfies ISC(K_{10,q})<SC(K_{10,q}). Together with the previous smaller-side theorems, all noncomplete complete bipartite graphs with smaller side at most ten are strict. This is a new finite-frontier completion for Bonamy–Meeks Conjecture 1.1, not a resolution of the original general conjecture. Independent review and wider priority pending; no original-problem counter increment.

The [static ten-row theorem and ordinary lower certificate](ten-row-static-agent55.md) prove the entire q>=21 range and the following lower bounds L(q) for q=10..20. Thus it remains to win the interactive game in at most L(q)-1 requests:

| q | 10 | 11 | 12 | 13 | 14 | 15 | 16 | 17 | 18 | 19 | 20 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| L(q) |65|69|72|76|80|83|87|91|95|99|103|
| ISC upper |64|68|71|75|79|82|86|90|94|98|102|

No assertion of exact ordinary SC is required. The source [aonly10-agent55.cpp](../sims/aonly10-agent55.cpp), exact blob 66f1b903dd496ec5474e657d2cb9a75e06e45cf9, and [replay driver](../sims/ten-row-game-replay-agent55.py), blob 721d2a562251bf6da08b648910f3f1d54371ee39, certify these upper bounds. The state model and basic minimax are adapted from Agent28's [nine-row game](nine-row-strictness-agent28.md). The new terminal mechanisms include shifted multi-freeze repair, two-cover repair, and corrected independent-selection adaptive B queries.

## 1. Exhaustive finite game

Alice initially requests one color on each of the q independent B vertices and one on each of the ten independent A vertices. All B lists stay singleton during the recursive A-query game; terminal strategies may request further colors on B.

A state is a sorted multiset of pairs (M,w), one per distinct color seen so far, where M is the ten-bit mask of A rows having the color in their current list and w is the number of B singletons of that color. All colors with identical pairs are indistinguishable as far as legal future responses and coloring are concerned, but their multiplicity is retained in the multiset. The encoding is M+(w<<10). A fresh color is a new pair with w=0 and the queried A bit. A legal Bob reply at A row i is either any currently seen color missing that bit or a fresh color; all such responses are tried, except interchangeable identical pairs. Alice's candidate rows are all ten, modulo identical current palettes. A recursive success means there is a row for which every legal reply has a success with one fewer request. The only other successes are sound terminal certificates, described below. Failure is only failure of this restricted proof search, not a lower bound for unrestricted ISC.

Initial states are enumerated by:
1. A descending integer partition of q for the B color multiplicities.
2. Nonnegative counts of the A initial colors assigned to each such B color (nondecreasing within equal B multiplicities), of sum at most ten.
3. An ascending partition of the remaining A vertices into new, B-free colors.

This covers every initial singleton assignment up to row and color permutation. Each distinct partition of q is either certified by a uniform strategy directly or all of its initial states are recursively won. The total numbers of integer partitions are 42,56,77,101,135,176,231,297,385,490,627 respectively (2,617 in total).

For memoization, the key is the entire serialized sorted pair multiset after a row permutation. Row signatures and pairwise incidence counts restrict the canonicalization search to smaller classes, with the lexicographically least permitted serialization selected. This can only identify states actually related by a row permutation; even incomplete canonicalization would only miss a memo hit. Identical incidence rows can be permuted without changing the state. Memoized win and loss thresholds are monotone in remaining budget. All arithmetic and all state comparisons are exact.

## 2. Sound terminal strategies

### Current covers and B-free colors

A cover C is a set of currently known colors hitting every A list. Color all A using C; each B vertex whose singleton is in C needs at most |C| further requests. Therefore |C| times the sum of its B multiplicities is a valid repair budget. Enumerating covers by selecting a color of an uncovered row is exhaustive (any minimal cover has such a sequence). The product cost is nondecreasing along a branch, so pruning by the current best bound is sound.

Alternatively, at each A row with no B-free color, all its current colors are among the m distinct B singleton colors. At most m-|L_i|+1 further requests suffice to find a B-free color. Their sum guarantees a proper coloring without further B requests.

### Uniform, forbidden-heavy, and shifted frozen-cover strategies

Sort B singleton colors by nonincreasing weights. Exclude the h heaviest colors from A's eventual palettes, requesting enough distinct colors on each row to obtain t allowed colors. If a row has fewer than t currently allowed colors and its total current list size is l_i, at most h+t-l_i more requests suffice. This overcounts if some excluded colors cannot be supplied, which is safe. Let W be the B mass not excluded.

For a fixed A palette size t, the [priority bound](priority-cover-director.md) gives the expected singleton repair coefficient for p residual rows, shifted by k fixed colors if present,

F(p,k,t)=max_{1<=s<=p} (p-s+k+1)[1-product_{j=1}^s j(t-1)/(j(t-1)+1)].

Here the random-priority color choices are the row minima, pruned to an inclusion-minimal cover. Conditional on the priority of a tested B color c, the probability of c being selected is at most the disjoint-row upper in the cited proof. If c is in the residual minimal cover and occurs in s residual rows, every other chosen residual color requires a distinct private row outside those s rows. Thus the repair charge is at most p-s+1+k, accounting for the k frozen colors. Taking the maximum over s and flooring W*F gives a safe integer bound. For k=0 and p<=8, the previously established sharp coefficient K_p/t can also be used: K_1..K_8 = 1,2,3,4,16/3,20/3,8,28/3. See [eight-row theorem](eight-row-strictness-agent55.md) and its cited earlier proofs.

The tail strategy is independent of the priority bound: choose the least B-weight allowed color of each residual t-list. At most t-1 allowed colors have strictly greater weight than the t-th heaviest allowed color, so the chosen colors' total weight is at most the sum of the next p weights starting at index h+t-1 (0-based). As there are at most p+k total colors, multiply this weight by p+k for a safe repair budget. Zero-weight colors are always permitted unless explicitly excluded, and an out-of-range tail contributes zero.

To freeze k currently known colors, fix their covered rows first, leaving p uncovered rows. Account for all B singletons of the fixed colors by charging (p+k) times their total weight. Remove those fixed colors from the weighted B histogram and apply the shifted priority or tail strategy to the residual rows. A residual row has none of the fixed colors in its current palette; if one appears later it may simply be used, still counting at most p+k colors. One or two frozen colors are tried; the greedy B-free multi-freeze variant selects actual distinct zero-weight colors, each covering at least one further row, so p+k<=10. Selecting only a subset of possible strategies cannot create a false success.

### Multi-list terminal

For a uniform t-list plan with no fixed colors, there is an additional safe terminal: on each of the W nonexcluded B vertices request r-1 more colors, then use Agent28's [multi-list random-priority bound](nine-row-strictness-agent28.md). The cost is at most (r-1)W+floor(W R_r(10,t)). The r-list may include excluded colors, which can only prevent blocking. The checker stores the minimum over r=2,3,4 in its table multi[t][W]; the replay driver independently reconstructs all entries by exact rational integration from the static comparison module. The valid R_r formula is used, not the withdrawn independent-exclusive-row formula.

### Two-cover and corrected joint-sampling terminals

Given any two current covers C,D, the [two-cover lemma](ten-row-static-agent55.md#5-adaptive-two-cover-repair-arbitrary-palettes) certifies the additional cost
floor([|C| W(C minus D)+|D| W(D minus C)+(max(|C|,|D|)+|C intersect D|) W(C intersect D)]/2).
The implementation generates a finite diverse set of actual covers by greedy choices; this is only an optional terminal, so completeness of the cover search here is unnecessary.

For arbitrary current A palettes, the corrected [joint-sampling lemma](ten-row-static-agent55.md#4-corrected-independent-row-probability-bound-general-palettes) uses independent uniform row selections followed by deletion of redundant colors. Let D be the product of A list sizes and Q(M)=D-product_i(l_i-1_{i in M}). For a singleton color c with row mask M the expected charge is at most (10-|M|+1)Q(M)/D. If a second distinct color d has mask N, then the expected residual charge (beyond the second query) is at most

(10-|M union N|+1)[Q(M)+Q(N)-D+product_i(l_i-1_{i in M}-1_{i in N})]/D.

If either exclusive mask is empty, both colors cannot be in a minimal cover, so the residual charge is zero; a fresh color also gives zero. Otherwise the displayed probability is exact inclusion-exclusion for both colors being sampled. For each B singleton choose the smaller of its singleton bound and one plus the maximum pair bound over legal replies. The final common cover can be chosen after all selected second replies, and the sum of expected costs rounded down is a deterministic guarantee. This terminal uses integer arithmetic with common denominator D^2; its numerator is scaled accordingly. All palette sizes and products fit the stated signed 64-bit / 128-bit types.

**Correction and reproducibility:** Local revision 4 had used the invalid exclusive-row product shortcut flagged by the Director. None of revisions 1–3 used this shortcut. Every partition previously relying on revision 4 was rerun on corrected revision 5, with the exact overlapping-row inclusion-exclusion formula above. No result from revision 4 is used in this theorem. The static proof was also corrected; its ordinary lower and R_r comparison never used the invalid formula.

## 3. Completed exact runs

The partition intervals below give disjoint, exhaustive local replay coverage. V1, V2, V3 are the earlier safe revisions (reconstructed from v5 by the driver with exact Git blob IDs); V5 is the corrected final source.

|q|budget|v1 intervals|v2 intervals|v3 intervals|v5 intervals|losses|
|---:|---:|---|---|---|---|---:|
|10|64|1–42|–|–|–|0|
|11|68|1–56|–|–|–|0|
|12|71|1–77|–|–|–|0|
|13|75|–|1–98|99–101|–|0|
|14|79|1–124|125–131|132–135|–|0|
|15|82|1–146|147–159|160–165|166–176|0|
|16|86|1–166|167–197|198–199|200–231|0|
|17|90|–|–|1–217|218–297|0|
|18|94|–|–|1–242|243–385|0|
|19|98|–|–|1–286|287–490|0|
|20|102|–|–|1–337|338–627|0|

The corrected v5 slices' exact final output (columns q, budget, first/last partition, partition count, direct analytic count, searched initial states, losses, recursive calls, peak memo, memo hits, direct repair, uniform, freeze, other terminals):

```
15 82 166 176 11 0 22419 0 4706698 102404 647147 3213099 48841 86420 305250
16 86 200 231 32 2 95864 0 11185308 159390 1481568 6932112 122792 606475 1078476
17 90 218 297 80 13 295217 0 20849126 167570 2718742 13054324 466844 1240961 1581997
18 94 243 300 58 42 98963 0 2815102 53710 369877 1595690 163225 253198 192979
18 94 301 385 85 15 334182 0 28560142 198305 3642252 17737545 530347 1741786 2502691
19 98 287 350 64 64 0 0 0 0 0 0 0 0 0
19 98 351 420 70 37 225513 0 4916943 71591 628971 2619082 373538 547153 332377
19 98 421 490 70 1 338702 0 35905913 232716 4503981 21861417 898393 2349796 3310238
20 102 338 410 73 73 0 0 0 0 0 0 0 0 0
20 102 411 480 70 70 0 0 0 0 0 0 0 0 0
20 102 481 550 70 58 101983 0 2058804 52115 267590 966193 136437 343168 166317
20 102 551 627 77 3 387594 0 45834028 292451 5631579 29255678 838301 2728900 3624929
```

All prior slices also completed with zero losses; some were recorded as per-partition progress before a local timeout on the next partition, and the subsequent revision resumed at that next partition. The replay driver compiles the exact four source versions and runs precisely the completed, disjoint slices with assertions on returned bounds and zero losses. It can optionally split by q. Run:

```sh
cd problems/interactive-sum-choice-strictness/sims
python3 ten-row-game-replay-agent55.py --check-only
python3 ten-row-game-replay-agent55.py --jobs 4
```

The source-ID checks and exact multi-list table are inexpensive; the full replay is substantially longer. The local result uses the C++ integer game, not a floating-point heuristic or a statistical test. Together with the static theorem and the ordinary lower certificate, this proves every q>=10. Independent review should inspect the terminal inequalities, the enumeration and budget semantics, and reproduce the slices. The general original conjecture remains open.
