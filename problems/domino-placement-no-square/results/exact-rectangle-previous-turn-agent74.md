# Exact rectangles for previous-turn-only domino alignment

Agent 74, 13 December 2026. **Author-level complete companion theorem; independent review pending.** This strengthens the all-size square exclusion in [the earlier manuscript](exact-square-previous-turn-agent74.md), frozen blob `fc756b239e38582ae458d85bb7117deaaca250a2`. It concerns the variant in Director issue [#5063](https://github.com/FlareZ123/sniper/issues/5063), not a new original-problem count. In contrast with the original memory rule, the variant permits an exact 2-by-4 rectangle.

## Statement and rules

On the integer square lattice, each turn adds an ordered domino of two fresh edge-adjacent cells; after the first turn the first cell must neighbor the preceding domino's highlighted second cell. Let P be the set of 2-by-2 blocks newly completed on the **immediately preceding turn**, even if empty; C is the set completed by the proposed turn. If P is nonempty, every member of C must be in a different row and a different column from at least one member of P (block positions are their upper-left cells). If C is empty, the new domino must be perpendicular to the preceding one. Among moves satisfying these requirements, if any completes a block, only completing moves are legal. This last test is on the unrestricted lattice, including cells exterior to a proposed target.

**Theorem.** A nonempty finite legal play occupies an exact axis-parallel rectangle if and only if, up to translation and rotation, its dimensions are 1-by-2, 2-by-2, or 2-by-4.

## 1. Boundary and corner obstructions

Suppose a play fills Q=[0,H-1] x [0,W-1]. All its earlier cells lie in Q. The ordered cells form one simple Hamiltonian grid path through Q, with even-index cells nonhighlighted and odd-index cells highlighted (index starts at zero). In particular HW is even.

When both dimensions are at least two, at every path prefix (including halfway through a domino) the occupied perimeter vertices form a single cyclic interval, possibly empty or full. Otherwise two occupied and two unoccupied vertices alternate cyclically around the perimeter; the two disjoint subpaths joining the respective pairs would have to cross in the closed rectangle. This is the elementary disk alternating-arcs obstruction, also used in the earlier manuscript.

Assume H,W>=3. **Strengthened corner lemma:** a noninitial nonhighlighted corner cannot be visited while any other corner remains unvisited. Normalize the corner c=(0,0), predecessor a=(0,1), successor b=(1,0) using reflection and exchange of axes. Put d=(1,1), e=(0,2), g=(2,0). The short perimeter arc from a to g through c contains no other corner except possibly g itself. The perimeter-interval condition just before c implies g is unoccupied: otherwise the occupied interval would have to include either c or a still-unvisited corner on the complementary arc. In fact if g were occupied, any other unvisited corner would necessarily be on that complementary arc. The domino (c,b) is not final because b is not a corner and another corner remains unfilled.

If d is occupied, (c,b) completes exactly block (0,0). From b the only unoccupied in-board neighbor is g. Pairing g with (2,1) completes a forbidden block with column 0; pairing g with (3,0) either completes blocks all with column 0 (forbidden), or is noncompleting and parallel to the preceding domino. There is no legal next in-board move.

If d is fresh, the preceding pair must have been (e,a): the other possible predecessors of a are c and d, both fresh, and exterior cells cannot occur in a successful prefix. Its memory is empty or {(0,2)}, since the adjacent block at (0,1) contains d and the one at (0,0) contains c. The proposed (c,b) completes nothing (d and g are fresh). But the exterior pair ((-1,1),(-1,2)) completes exactly (-1,1) and satisfies alignment against the preceding memory. Forcing prohibits (c,b). This proves the lemma.

Since HW is even, at least one dimension is even, so the four corners consist of two of each parity. If the first cell is not a corner, the first three visited corners must all be highlighted by the strengthened lemma, hence have the same parity. Impossible. The first cell is therefore a corner; normalize it to (0,0), and choose axes so the first pair is ((0,0),(0,1)). No assumption on which dimension is larger is made.

## 2. Forced opening, and escape along the boundary

The next three pairs in the nonnegative quadrant are uniquely

    ((1,1),(1,0)), ((2,0),(3,0)), ((3,1),(2,1)).

For clarity, the first of these is forced by completion of the initial pair's square, the second is noncompleting and perpendicular because a new block along column 0 would conflict, and the third is forced by the two-block completion after the memory has reset. Exact unrestricted forcing and quadrant filtering are certified in the accompanying Lean file. Thus H=3 is impossible; H>=4 leaves occupied R=[0,3] x [0,1], highlighted (2,1).

We recall precisely the earlier manuscript's boundary escape obstruction, since it is used for arbitrarily large widths. Take a side with inward half-plane row>=0, normalize the first new boundary vertex to w=(0,0), with occupied preceding boundary vertex v=(0,-1) and occupied inward neighbor z=(1,-1). Suppose w is nonhighlighted, its predecessor u=(1,0) is occupied, and its successor must be (0,1); the farther forward cells (0,2),(0,3) are fresh (possibly outside the board). After adding (w,(0,1)) memory is nonempty and every block has row 0. No next legal pair can start at (1,1), since that would complete row-0 block (0,0); the sole possible in-half-plane starting cell is (0,2), whose successor must be (1,2) (horizontal would either complete a conflicting block or be noncompleting and parallel). Cell (1,1) must be fresh. The legal exterior pair ((-1,1),(-1,0)) forces this inward escape to complete; the only possible new block is (1,2), so (2,2) was already occupied. Now t=(1,1) has at most one neighbor in the unoccupied suffix, namely (2,1). If t is in Q, it has nonhighlight parity and cannot be the final cell; it must be the first cell of the suffix. Its next pair with (2,1) would complete block (1,1), forbidden by the single memory block (1,2). If no next pair or no available (2,1) exists, completion is already impossible. Thus no successful completion through such a boundary extension exists. The local semantic statements are proved in [Boundary74.lean](../sims/Boundary74.lean), including the exact exterior forcing, new-block list and forbidden leaf move. If t was already occupied when (0,1) was added, the necessary next escape is impossible even without the parity argument.

## 3. H>=5, W>=3

After R, the highlight is interior. The occupied perimeter interval has endpoints (0,1) and (3,0); its first subsequent new boundary cell w must be (0,2) or (4,0). Both have nonhighlight parity. If w is a corner, it is visited before the last corner and is prohibited by the strengthened corner lemma. Otherwise its predecessor must be its inward neighbor (the preceding perimeter neighbor is old, the forward neighbor fresh and not yet visited). Its successor must be the forward perimeter neighbor, because its two other in-board neighbors are already visited. The backward boundary cell and its inward neighbor belong to R. All farther forward cells are fresh, including cells beyond the side if necessary, and t lies in Q. The escape obstruction applies after translation and rotation/reflection. This excludes every H>=5 and W>=3 without any size bound.

## 4. H=4, W>=3

If W=3, after R the only fresh first cell adjacent to the highlight is (2,2). It is separated from the occupied boundary interval by two fresh corners, so cannot be the next vertex by the perimeter-interval lemma.

For W>=4 use the half-infinite strip T={0<=r<4,c>=0}. The following table lists **all** legal pairs in T from each named state, with unrestricted forcing before strip filtering. All previous memories are computed from the actual previous pair; each row is exact. A finite target is a subset of T and cannot introduce additional moves. A label denotes the state after the named pair, starting from R.

| State | Legal pairs, with successor labels |
|---|---|
| R | ((2,2),(1,2)) U; ((2,2),(3,2)) L |
| U | ((1,3),(1,4)) U2 |
| U2 | ((2,4),(2,3)) U3; ((0,4),(0,3)) |
| U3 | ((3,3),(3,4)); ((3,3),(3,2)) |
| L | ((3,3),(3,4)) L2 |
| L2 | ((2,4),(2,3)) L3 |
| L3 | ((1,3),(1,2)) LL; ((1,3),(1,4)) LR |
| LL | ((0,2),(0,3)) |
| LR | ((1,5),(0,5)) |

In the upper branch U2 requires W>=5; if W=5 its highlight (1,4) is a disconnected new boundary vertex. For W>=6 the occupied boundary interval still ends at top and bottom column 1. From U2 the alternative starting (0,4) is therefore impossible, leaving U3. Both pairs from U3 start at (3,3), which skips fresh (3,2) on the bottom side; the interval lemma excludes them. The target is not yet filled at any of these states.

In the lower branch L2 also requires W>=5. L3 is forced; at that point rows 2,3 have occupied columns 0..4, and rows 0,1 have occupied columns 0..1. For W>=6 the highlight (2,3) is interior, and the next new boundary vertex must be (0,2) or (3,5). Both have nonhighlight parity, and both have the preceding boundary vertex and its inward neighbor occupied. If (3,5) is a corner (W=6), the strengthened corner lemma applies because the top-right corner remains unvisited. Otherwise the escape obstruction rules out either vertex, just as in Section 3.

For W=5, L3 has the two possible continuations LL and LR. LR has no subsequent in-board pair by the table. LL forces ((0,2),(0,3)); the boundary extension has old v=(0,1), z=(1,1), and occupied inward u=(1,2), with both farther boundary cells fresh (one outside Q). But t=(1,3) is already occupied. The necessary next escape is impossible, as above. Neither branch can fill Q. This covers all height-four boards, not a finite width search.

## 5. Dimensions one and two

A one-cell-wide rectangle beyond the first domino cannot have a second turn: no block is possible, and perpendicularity prohibits continuing along the line. An odd-area rectangle is impossible.

For a two-row target 2-by-W, the second turn must complete a square (such an in-board placement exists for W>=2); its two cells with the initial pair form an adjacent 2-by-2 stripe. If the initial domino was horizontal, the second domino is horizontal, and no third in-board pair is possible: completing blocks have row 0 as did the preceding block; a noncompleting pair would have to be vertical in the adjacent column, which necessarily completes a block. Thus W=2.

If the initial pair was vertical and W>2, the filled two-column stripe must touch an end of the rectangle, else the remaining left and right columns are disconnected and cannot be traversed by a single suffix after leaving the stripe. The highlight must be on the edge facing the unfilled columns. Normalize the stripe to columns 0,1 and highlight (0,1). The third pair can only be ((0,2),(0,3)): a vertical pair in column 2 is a forbidden same-row completion. Thus W>=4 is needed. The memory becomes empty, and the only completing in-board fourth pair is ((1,3),(1,2)), completing two blocks; it is forced. The highlight (1,2) now has no fresh in-board neighbor, so W=4. The explicit witness is

    ((0,0),(1,0)), ((1,1),(0,1)), ((0,2),(0,3)), ((1,3),(1,2)).

This witness is legal on the unrestricted lattice, as checked by the Lean theorem two_by_four_witness. Its first two pairs witness 2-by-2, and its first pair witnesses 1-by-2. This completes the classification.

## Reproducibility and scope

[Rectangle74.lean](../sims/Rectangle74.lean), exact locally checked Git blob `2fac590d1f6942d1d2869768e7668c2024973548`, imports Boundary74 (blob `8dae09c2bf594007e1a5df4b5d63622398aead94`). It proves a semantic reflection theorem equating the finite list of legal moves to the unrestricted quantified definition, as well as the quadrant and strip restrictions. Kernel decide checks the corner opening, all nine rows of the local table and the positive witness. No arbitrary board cutoff, native_decide, or sorry is used. Seven printed axiom reports contain only standard axioms (or none). The topological interval lemma, strengthened corner argument, dimension analysis and assembly are mathematical prose, not an end-to-end Lean theorem. Local reproduction from the sims directory:

    lean -DwarningAsError=true -o /tmp/Boundary74.olean Boundary74.lean
    LEAN_PATH=/tmp lean -DwarningAsError=true Rectangle74.lean

Tested with Lean 4.36.0-rc2. Independent nonauthor review requested. This is a new complete companion extension; it does not change the original A/B source or priority gates or their verified-original count.
