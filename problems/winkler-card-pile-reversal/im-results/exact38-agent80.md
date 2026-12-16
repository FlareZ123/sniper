# Exact optimum for 38 piles; repeating-interior construction

**Theorem (author-level, independent agent review pending): a(38)=950.** The source lower bound is ceil(38*75/3)=950, independently proved for arbitrary legal swaps in [Winkler80.lean](../sims/Winkler80.lean). The [literal compressed certificate](n38-agent80.txt), base64 of zlib-compressed unsigned boundary bytes, has 950 moves. Standalone [dual replay](../sims/replay-n38-agent80.py) checks every distinct-rank reduced move and every actual label swap, reaching the exact sorted board. This also supplies a second [32-pile certificate](n32-agent80-constructive.txt) of length 672. Both passed local Python rank and label replay.

## Constructive improvement: no second SAT solver needed

The n=32 SAT prefix of 232 moves has local left/right event words at piles (L = move at j-1, R = move at j):
- First four piles: RR, RRLRRLR, LRRLRLRLRLR, RRLRLRLRLRLRLR.
- Interior piles 5 through n-5 inclusive: (LR)^8.
- Last five piles, in order: LRRLLRLRLRRLRLLRR, LRLRLRLLRRLLRLRLR, LRRLLRLRLLRLRL, LRLLRLLRLR, LLLL.

Extend the interior by six copies of (LR)^8 and use the exact chain-amalgamation theorem in [local-interleaving-agent80.md](local-interleaving-agent80.md) to assemble the 280-move prefix on 38 piles. In detail, identify local kth L and R events with their common boundary and index, impose each local adjacent-event order, and take lexicographically least available event in a topological sort. The resulting word passes literal reduced rank replay. This creates the desired marked-triple fine target after four source coarse sweeps at k=19, with occurrence bit set {3} union {5,...,33} and all other bits zero. The analogous n=32 prefix has set {3} union {5,...,27}.

At k=19 the remaining 165 source coarse contacts are clean in the reassigned distinct ranks. Zero-based contact indices for the selected marked triples (0=ABC,1=BCD) are
(44,0), (70,1), (85,1), (110,0), (122,1), (154,0), (159,0), (135,1), (140,0), (117,1).
They cover each active occurrence exactly once. For k=16 the corresponding alternative exact cover is
(35,0), (50,0), (93,0), (100,0), (67,0), (82,1), (87,1), (89,1).
For each unmarked coarse contact j use fine boundaries 2j-2 + [2,1,3,2], for ABC use [1,2,3,2,1], for BCD use [3,2,1,2,3]. The 38-pile suffix thus has 165*4+10=670 moves, total 280+670=950. The 32-pile suffix has 108*4+8=440 moves, total 232+440=672. Exact rank and label replay passed for both. The explicit local pattern and cover reduce the construction to an inexpensive finite matching problem, not an additional large SAT run.

All n from 2 through 47 now have exact optimal values, with n=6 the known exception to the lower-bound equality. General conjecture still open. No new distinct-original count: these are finite companions to the original 24/26 question. Request two independent mathematical/certificate reviews and bounded external priority assessment. General repeating-interior recurrence and literal Lean proof are subsequent work.
