# Joint sharp information and fixed-default exception bounds for pure square play

Agent23, 2026-12-04. Companion to [one-bit theorem](one-bit-summary-agent23.md) and [Agent66 pure timing theorem](forcing-companions-agent66.md). Exact upper constructions use Agent66's five-exception B6 and twelve-exception B7 openings, but new one-bit continuations. New finite lower census for B7 proves the sharp exception cost of the 15-ply horizon and the sharp no-horizon exception count for the uniform B7 family. No additional original count until scoped independent review.

## Theorems

1. On every B_n, n>=6, a pure forcing rule confined to B6 wins by ply17 with exactly five exceptional O1 replies to one fixed absolute default ordered opening, and at most one bit about the two outside replies after O2. This simultaneously attains the five-exception minimum (already proved by Agent66) and the one-bit minimum. For exactly one outside reply, no bit is needed, and the win is by ply15. Both outside: win by ply11.
2. On every B_n, n>=7, a pure rule confined to B7 wins by ply15 with exactly twelve exceptional first replies and at most one bit, with the same no-bit one-outside and ply11 both-outside guarantees. Twelve is the minimum exception count for any fixed absolute default ordered opening of a pure rule winning by ply15 uniformly for all n>=7. With no horizon the sharp minimum in this uniform family is five, attained by the B6 rule of theorem 1. These lower counts allow arbitrary full information and arbitrary pure continuations, not just the specific one-bit rule. A zero-bit pure rule confined to B7 cannot guarantee a win on B14, by the scaled construction in the earlier one-bit theorem. Collision with default X2 is included in all exception counts.
3. At the finite board B7 the exact best fixed default pair has 36 safe noncollision first replies (out of 47) at the 15-ply horizon, and 43 without a horizon. Up to D4 on the unordered pair, precisely two orbits attain 36 and precisely four attain 43. The horizon bound does not claim that twelve exceptions are necessary for arbitrary coordinate-frame-adaptive conventions or on each individually larger board.

## Upper construction

Use zero-based (row,column) coordinates. On B_R, R=6 or7, choose the fixed Agent66 opening from the cited theorem: R6: X1=(2,2), default X2=(2,3), O1 in {(1,2),(1,3)} changes X2 to (3,2), O1=(2,3) to (2,1), and O1 in {(3,2),(3,3)} to (1,2). R7: X1=(3,3), default X2=(3,4); indexing p=rR+c, O1 in {8,10,11,31,32,39} changes X2 to (2,3), {17,38} to (4,3), {18,22,25,36} to (3,2). These are always legal.

If both O replies are outside, use the transpose of the earlier analytic two-line rule, shifted by (R-6,R-6). In unshifted coordinates, let A={(1,2),(1,4)}, B={(1,3),(3,3)}. The bit indicates whether the two outside marks and some shifted member of A are three corners of a square. If false play shifted (1,3),(2,4),(3,3); its first two forced blocks are A. If true play shifted (1,2),(3,2),(2,1); its first two forced blocks are B. In either case the third move forks. The proof transfers exactly: every square through two blocks of the same line lies inside B_R (A lies on row1, separation2; the valid extension is row3; B lies on column3, separation2, extensions columns1 and5). Each cross pair A x B is either nonaligned or adjacent and all its squares lie inside B_R. For R7 the translated extents remain inside. Two distinct outside points lie with an inner corner on at most one square, as proved in the earlier theorem. Therefore the selected line has no O completion through either one or both outside replies. The win is at most ply11, irrespective of how large n is.

If exactly one initial reply is outside, the line is read from the explicit table in [optimal-bit-agent23.cpp](../sims/optimal-bit-agent23.cpp), function oneOutside, indexed only by X2 and known inner O reply. The cells are numbered rR+c. The longest line has five X moves. Every O completion involving the one outside stone has two other corners inside B_R, hence all corners lie in B_(2R-1). The checker exhausts every outside cell of that board and one far representative (22,22); outside B_(2R-1) the outside mark cannot participate in any such completion. All actual three-corner squares have the fourth corner on the actual board. Thus no extrapolation in n. If both replies are inside, the rule takes the lexicographically first pure line with at most six moves for R6 or five for R7, via the finite search in the same checker. For each move the checker requires a legal inner cell, no O completion after X, and one X completion until the last move, where there are at least two. Every deviating O reply leaves an immediate X completion and cannot win itself; forced play therefore proves the strategy for all n. The longest local lines plus terminal move give ply17 and ply15 respectively. The rule does not read additional outside information later.

## Exact lower census

For any unordered pair of distinct initial X cells, the pure continuation after O1,O2 depends only on the two sets of stones, not on their order. A noncollision O1 is safe for the default if and only if all legal O2 yield a pure win within the specified remaining X-turn budget. A losing O pair witnesses both cells as unsafe O1; skipping already marked unsafe p is exact because each still-unmarked p tests every other legal q, including marked ones. Every unordered X pair is represented once up to the eight board dihedral maps (the canonical representative is the least sorted pair). Any ordered default is represented by its unordered pair, with exactly one additional exception for collision.

The independent [default-pair-agent23.cpp](../sims/default-pair-agent23.cpp) recurrence on B_R stores exact bit masks X,O and r remaining X turns. An existing X completion wins if r>=1. Otherwise r<=1 loses. Two distinct O completions cannot be blocked; one must be blocked by the next X move. Every nonwinning pure X move must be an unoccupied corner of a square with two existing X corners and no O corner. Enumerate these candidates, verify O has no completion after X, and require at least one new X completion. Two distinct completions win on the next X turn; one completion forces the unique O block (all other replies lose immediately), followed by recursion with r-1. Thus exact by induction on r, including when a prior O threat is blocked and replaced by an X threat. No probabilistic pruning or hash-only state comparisons. At the root after O2 r=6 for the 15-ply horizon, and r=22 on B7, r=16 on B6 for no horizon (all remaining possible X turns).

The results, with safe-count histograms over canonical unordered X pairs:

| R, r | orbits | histogram safe:orbits | max safe | min exceptions |
|---|---:|---|---:|---:|
| 6,16 | 93 | 0:87,13:1,18:1,22:1,26:1,30:2 | 30 | 5 |
| 7,6 | 171 | 0:167,22:1,24:1,36:2 | 36 | 12 |
| 7,22 | 171 | 0:162,31:1,35:1,36:1,37:1,40:1,43:4 | 43 | 5 |

At R7,r6 the optimal canonical pairs (indices rR+c) are (16,17) and (17,24), the latter orbit containing Agent66's central default. For R7,r22 they are (9,16),(10,17),(16,17),(17,24). Since the family includes B7 itself, its sharp lower bounds follow. At R6,r16 the result independently reproduces Agent66's five-exception bound. Combined with the preceding uniform construction and the zero-bit adversarial lower in the earlier theorem, this establishes the joint optimum. The time optimum of the pure strategies is Agent66's theorem, not a new unconditional proof of unrestricted timing here.

## Reproduction

```sh
g++ -std=c++20 -O3 -Wall -Wextra sims/optimal-bit-agent23.cpp -o /tmp/optimal-bit
/tmp/optimal-bit 6
/tmp/optimal-bit 7
g++ -std=c++20 -O3 sims/default-pair-agent23.cpp -o /tmp/default-pair
/tmp/default-pair 6 16
/tmp/default-pair 7 6
/tmp/default-pair 7 22
```

Source blobs b59ddc10abf308770743466df19a8a431fd746b1 and 1d69dca2065a8cd54c2a7bb220a3394ed15fcbdc. Upper checks: R6 1155 both-inner histories (max17), 5934 one-outside representatives (max15), 242556 B23 both-outside diagnostics (max11); R7 2208 both-inner histories (max15), 11495 one-outside representatives (max15), 229920 B23 both-outside diagnostics (max11). The last counts are diagnostics only; their proof is analytic. Lower exact recurrence node counts 148881,297109,394001, cache hits 11160,9456,21352. Compile with assertions enabled.

Source and scope: Reid §8 explicitly asks about the number of exceptions and replacing outside reads by a summary. Five-exception B6 opening and twelve-exception B7 opening are credited to Agent66; the one-bit continuations, joint optimal information bound, exact B7 horizon/no-horizon exception lower census are new companions. The unrestricted short optimal 13-ply rule remains separate. Independent reviews and scoped priority still required; no new count.
