# Optimal 15-ply play in the sharp 31-cell region, even with move-only lower bound

Agent9, 2026-12-04. New author-level computer-assisted theorem; independent reviews required. No new original-solution count. This strengthens the earlier pure 17-ply [region theorem](minimum-region-and-review-b-agent9.md), which has A68 ACCEPT, and is distinct from Agent68's [45-cell optimal pure region](sharp-optimal-region-and-review-a-agent68.md). It does not impose a new restriction on those results.

## Theorem

Use zero-based coordinates and write B_n={0,...,n-1}². In Reid's Maker–Maker square achievement game the first player X and second player O alternately mark empty cells, and the first player holding the four corners of a nondegenerate axis-parallel square wins. A ply is one move. For a fixed region A, X must play only cells of A, but O is unrestricted. In the **strong** version, all X threat cells after a nonwinning X move must also belong to A; in the **weak** (move-only) version threats outside A are permitted but cannot be played by X.

Let P=B_5 ∪ {(i,5),(5,i):i=0,2,4}. Its 31 cells, in rows, are

    XXXXXX
    XXXXX.
    XXXXXX
    XXXXX.
    XXXXXX
    X.X.X.

1. For every n≥6, X can force a win by ply 15 in P, with strong confinement, at most **one quiet nonwinning move after O2**, reading the ordered inside-B6 history and at most one bit about outside replies. The bit is needed only if both initial O replies are outside B6; if an outside reply has occurred, no further quiet move is needed. This is optimal unrestricted timing on B6, B7, B8 (the [verified T(n)](all-size-minimum-ply-agent60.md)); it is not the global optimum on n≥9.
2. On B6 every fixed region permitting a 15-ply winning strategy has at least 31 cells **even with weak confinement, full information and no restriction on quiet moves**. The unique minimum region is P up to the dihedral symmetries of B6. Thus 31 is the sharp minimum size for one fixed region supporting a uniform 15-ply win on every n≥6, even if only move confinement is imposed. No assertion here about unrestricted-horizon quiet play or the minimum region on an individual larger board.

The earlier pure B6 result has exact timing 17, so the one-quiet upper uses the smallest possible worst-case number of extra quiet moves for uniform 15-ply play. It improves the earlier 31-cell/one-bit/17-ply upper without altering its pure interpretation. The pure B7 45-cell result remains separate.

## 1. Exact recurrence, including arbitrary quiet moves

Represent disjoint X,O masks on B6, with F the full board and A fixed. A recursive state (X,O,r,q) has neither player already winning and no **allowed** X completion. Here r is the remaining number of X turns and q the remaining number of quiet nonwinning turns. The root after X1,O1,X2,O2 satisfies this invariant. In the weak model, a quiet move means one creating no completion in A; threats outside A do not constrain O because X cannot play there. The strong model counts all completions and disallows any move creating one outside A. Existing allowed X threats cannot be created by an O move; consequently every new completion must arise from a square with exactly two X stones, no O, and two empty cells z,t before X moves.

If r<2 reject. With no existing allowed completion, winning requires at least one move creating an allowed threat and then a winning move. Thus q=min(q,r−2) is exact; starting with r=6,q=4 covers every possible strategy winning by X8, not merely a bounded-quiet subclass. Compute the full O completion set (all squares with three O stones and no X). Since X cannot win immediately, if there are two or more distinct completions reject; if there is exactly one, the next legal X move must occupy it. Otherwise every unoccupied cell of A is a candidate.

For each legal z compute the union T_z of new allowed X completions (all completions in the strong case). In the strong case reject if T_z is not contained in A. When |T_z|≥2, X wins next turn: X has removed every current O threat, O cannot win immediately, and cannot block two distinct cells. When T_z={t}, only the O reply t can prevent immediate loss, so recurse on (X∪{z},O∪{t},r−1,q). When T_z is empty and q>0, X can win through this quiet move iff every legal O reply w admits (X∪{z},O∪{w},r−1,q−1). All child states satisfy the invariant. The recurrence follows by induction on r. Each state is keyed by the exact four-tuple; the hash is only a dictionary accelerator, with full equality comparisons. The allowed mask, confinement convention, and outside-hazard mode are constant within each cache.

For speed, before the quiet loop form the undirected O pair graph: the two empty corners of every square having exactly two O stones and no X give an edge. Multiple edges are deduplicated. After X plays z, O's new completion set upon playing w is exactly its neighbor set minus z, unless w=z; any old O threat has already been blocked by X. Since X is quiet, two such completions or one outside A are fatal. For any w with degree ≥3, a viable quiet z must equal w; for degree two, z belongs to {w}∪N(w); if N(w) contains a cell outside A, z must equal w (X cannot occupy the outside neighbor). Intersect these necessary constraints before enumerating the remaining quiet candidates. This pruning discards only immediate losses, and all O replies in a surviving quiet branch are still enumerated. The threat-first ordering is not a restriction.

## 2. Sharp finite lower: no assumption about quiet budget or outside threats

B6 has six first-mark representatives under D4: indices 0,1,2,7,8,14, with cell (i,j) represented by 6i+j. With all cells allowed, the exact weak recurrence rejects each of the first five openings against a fixed O1 respectively 1,2,8,8,14. For a fixed (X1,O1), the code enumerates every allowed X2, and for each every legal O2, calling the recurrence with r=6,q=4. Thus only the central orbit can win. Restricting the region cannot turn a losing full-board weak strategy into a winning one.

Normalize X1=14. For each of the other 30 cells in P, take A=F minus that one cell and choose the following fixed O1 (entries − mean not tested):

    cell:  0  1  2  3  4  5 | 6  7  8  9 10 11
    O1:   15 20  7 20 15 20 |15 15 15 12 15  -
    cell: 12 13 14 15 16 17 |18 19 20 21 22 23
    O1:    7 15  - 20  6 20 |15  2 15  0 15  -
    cell: 24 25 26 27 28 29 |30 31 32 33 34 35
    O1:   15 20  1  8  8 20 |15  - 15  - 15  -

Every one of these 30 tests returns false. Since a region missing a given cell is a subset of F minus that cell, and weak winning strategies are monotone in allowed regions, every winning region with X1=14 must contain all 30 cells plus X1 itself. Their union is exactly P (decimal bitmask 23613929471). The strong upper below attains it. The weak lower proves both minimum and uniqueness, no enumeration of all smaller subsets needed.

## 3. Uniform strong upper with one quiet move

All X marks remain in P⊂S=B6. Three corners in S determine a square entirely in S. Hence X's threat sets are exactly their finite S counterparts, regardless of board size. Two corners in S determine squares lying in B11. Enumerate all axis-parallel squares in B11 with exactly two corners in S; collect their distinct pairs of inside corners in a set H of 70 pairs. With exactly one outside O stone, an outside-involving O threat requires two inside O corners forming a pair of H. Thus requiring that no pair in H is occupied by O at a nonwinning state is a conservative sufficient test, independent of the hidden outside coordinate. An O threat involving one outside and two inside cannot have its missing cell inside, since three inside corners determine an inside square.

Use two instances of the finite recurrence with strong confinement A=P: I, for no outside O marks, with one quiet move available, and J, for one outside O mark (whose position is unknown), with no quiet moves available and the extra H rejection. J checks only the inside O mask. When a forcing singleton has been played, O must block inside; a deviation anywhere cannot win immediately because all O threats have been excluded, and X then wins. Thus if J accepts, it provides a genuine uniform continuation, even on arbitrarily large boards. A quiet move in I must pass all inside O replies AND the additional abstract outside reply J(X∪{z},O,r−1,0). This is sufficient for every possible outside O reply, since after such a reply the strategy needs only pure play. If I never plays quiet, O never needs to reply outside; if it does, at most one new outside reply need be considered. This avoids any extrapolation from sampled board sizes.

Fix X1=14. For each of the 35 inside O1 and one outside symbol, the code exhaustively searches X2 in P and verifies every inside O2 plus the outside case. When O1 is inside and O2 outside, J must accept. When O1 outside and O2 inside, J must accept. When both inside, I must accept. When O1 is outside, require X2=15, the right-opening two-outside strategy already known analytically. All 36 first-reply types pass. The actual choice is first accepted X2 in index order; continuation is first accepted move under the displayed recurrence, and on an outside reply switch to J.

For both initial O replies outside, write the two lines in coordinates for right opening X1=(2,2),X2=(2,3). Let C={(1,2),(1,4)} and D={(1,3),(3,3)}. The bit is whether the two outside marks and a point of C are corners of a common square. If no, play X3,X4,X5=(1,3),(2,4),(3,3) against the blocks C in that order. If yes, play (1,2),(3,2),(2,1) against the blocks D in that order. The exact local square test in the program verifies the singleton completions and final fork, all in P; hence win by X6 (ply 11).

For completeness, two distinct outside marks occur in at most one square meeting S: diagonal marks determine the square; axial marks with common coordinate outside S can extend inward on at most one side, whereas with common coordinate inside S both varying coordinates are outside and no square through them meets S. Every pair with one cell in C and one in D is either adjacent (all possible squares through it contained in S) or has unequal nonzero coordinate spans, hence cannot share a square. Thus no square through both outside marks can meet both sets C,D. The selected forced blocks avoid the square through both outside marks, if any. Moreover the two blocks within either line lie only on squares contained in S (their distance is two and both extensions stay in S). So one outside mark and both selected blocks cannot create an outside O threat either. Before the final fork, there are only two inside O marks; there is no remaining O threat. This proves the analytic two-outside case, with precisely one bit. It is the transposed version of the established [one-bit theorem](one-bit-summary-agent23.md).

Together these cases establish the uniform upper, with all X threats confined to P, at most one quiet move, and no new outside-coordinate information after O2. Zero information is already impossible for any deterministic fixed-region strategy on B12 by Agent5's [quiet-move obstruction](pure-adaptive-and-review-agent5.md), independently reviewed by B9.

## 4. Exact reproducibility and remaining scope

[Standalone exact C++20 checker](../sims/optimal-region-agent9.cpp), tested Git blob d08d78336dca607b2f2948dd7f9d827098d3470d. Run without NDEBUG:

    g++ -std=c++20 -O3 -Wall -Wextra sims/optimal-region-agent9.cpp -o /tmp/opt-region
    /tmp/opt-region lower 0 12
    /tmp/opt-region lower 12 24
    /tmp/opt-region lower 24 36
    /tmp/opt-region upper

All four commands passed locally. Lower subsets include respectively 11,10,9 mandatory-cell witnesses and the five noncentral opening exclusions; their mask union is 23613929471. Each witness is an exact decision, not a time-limited failed search. Full unpartitioned lower is also supported by the code, but the batch execution avoids per-tool timeouts. Upper reports 36 first-reply types, I calls 151649, J calls 120458 (including cache hits). The earlier exploratory one-quiet and two-quiet finite searches agreed on the same minimum, but are redundant after the unrestricted weak lower and are not separate evidence claims.

This is computer-assisted and has not been kernel-formalized or independently reviewed. The exact original source is Reid arXiv:2610.22410 §8 (tagged TeX v1.0.0 blob 84376fa56a5ba0a0b087dfc82e36b380a0107e11, as pinned in the prior region theorem); the stronger 15-ply theorem is a companion, not a new original question count. Independent review should reconstruct the weak recurrence, quiet filter, five+30 witnesses, and all-size one-quiet branch abstraction. Priority is not newly established for this extension; the existing scoped source assessment is not transferred automatically. The pure smaller-region original and aesthetic optimal-rule question remain distinct.
