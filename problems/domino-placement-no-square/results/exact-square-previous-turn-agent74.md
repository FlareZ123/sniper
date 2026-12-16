# All-size exact-square theorem for previous-turn-only alignment (Agent 74)

**Theorem.** Under the previous-turn-only variant of the MSE 5158273 domino game, no finite legal play has occupied set exactly a translated k-by-k square for k >= 3. This settles the companion problem in issue #5063 at author-proof level, without a finite board search. It is not a new original question or a claim that the original and modified games have identical play trees.

## Exact rules and notation

Use the integer square lattice. Each turn adds an ordered domino (x,y) of adjacent previously unoccupied cells, highlighting y; except on the first turn, x is adjacent to the previous highlight h. A block means the four cells at a unit 2-by-2 square of lattice points; name it by its smaller row and column coordinates. C is the set of blocks newly completed by the move. P is the preceding turn's C, including the empty set (and initially empty). A basic move obeys the placement conditions and:

* If P is nonempty, every p in C has some q in P with both row and column different from those of p.
* If C is empty, the orientation of the domino differs from the preceding domino's orientation.

A basic move is legal only if it completes a block whenever any basic move completes a block. This forcing comparison is on the entire integer lattice, including cells outside a hypothetical final square. These are precisely the variant rules of issue #5063, with the original placement/perpendicularity/forcing rules retained.

Assume a legal play fills Q=[0,k-1]^2 exactly. Monotonic occupation implies every cell of the play lies in Q. Concatenating the ordered dominoes produces an injective nearest-neighbor path v_0,...,v_(k^2-1) through all cells of Q. A nonhighlighted cell has even index, a highlighted cell odd index. Grid parity alternates at every step. Since each turn adds two cells, k must be even; hence k>=4.

## 1. Boundary interval lemma

At every prefix of this path (including a prefix ending between the two cells of a domino), occupied boundary vertices form a single cyclic interval of the perimeter, allowing the empty or full boundary.

Indeed, two or more occupied boundary components would give alternating occupied vertices a,c and unoccupied vertices b,d on the perimeter in order a,b,c,d. The prefix contains a grid path joining a to c and the remaining suffix contains a vertex-disjoint grid path joining b to d. Draw the grid in the closed planar square. Distinct lattice edges of these two vertex-disjoint paths cannot intersect. Two disjoint polygonal arcs in a disk cannot join alternating boundary points: perturb the first arc, fixing its endpoints, slightly into the interior away from its other boundary contacts. The positive distance between the two original compact disjoint arcs permits a perturbation disjoint from the second. The resulting simple crosscut separates the two open perimeter arcs between its endpoints, by the Jordan curve theorem; b and d lie in different components. Contradiction.

In particular the first two visited corners must be adjacent corners. If they were opposite, the remaining two corners would still be unoccupied and would alternate with them. Adjacent corners of an even square have opposite grid parity.

## 2. A noninitial first or second corner cannot be nonhighlighted

Suppose one of the first two visited corners, c, is a nonhighlighted cell and is not v_0. Normalize c=(0,0), predecessor a=(0,1), successor b=(1,0) by square symmetry. Both must be its distinct in-board neighbors, since the play must continue through at least the two still-unvisited corners. Thus the previous domino ends at a, and the current domino is (c,b).

Write d=(1,1), e=(0,2), g=(2,0). Immediately before entering c, g is unoccupied: otherwise a,g are occupied perimeter vertices separated on one arc by unoccupied c, and on the complementary arc by another still-unvisited corner. This violates the boundary interval lemma.

Case d occupied. The move (c,b) completes exactly the block (0,0). Any newly completed block must contain one of the two new cells; within Q the only other possible block has position (1,0) and would require g, which is unoccupied. After this turn P={(0,0)}. From highlight b the only unoccupied in-board neighbor is g. If the next domino is (g,(2,1)), it completes block (1,0) sharing column 0 with P, so is forbidden. If it is (g,(3,0)), every possible completed block shares column 0 with P, because both endpoints lie on the side. If none completes, the domino is vertical just like (c,b), violating perpendicularity. All other neighbors are occupied or outside Q. No next legal in-board move exists, although another corner must be filled.

Case d unoccupied. Then (c,b) completes no block: (0,0) requires d, (1,0) requires g. The previous domino must be (e,a), since a's other in-board neighbors c,d are unoccupied. Its new blocks can only have positions (0,0),(0,1),(0,2), because both endpoints lie on row 0. The first requires c, the second d; both were unoccupied, so the memory before (c,b) is empty or {(0,2)}. But the exterior domino ((-1,1),(-1,2)) from a is a basic completing move: its unique completed block is (-1,1), using a and e, and this differs in both coordinates from (0,2). All row-negative cells are initially unoccupied, which guarantees freshness and uniqueness of this new block. Perpendicularity does not restrict completing moves. Therefore forcing prohibits the noncompleting (c,b).

Both cases contradict the assumed square completion. This proves the corner claim. If the initial cell were not a corner, the first two corners would both have odd index, hence the same grid parity; section 1 gives the opposite. Thus the play starts at a corner.

## 3. The forced corner opening

Normalize the first domino to ((0,0),(0,1)). Forcing requires turn 2 to complete a block because ((1,1),(1,0)) is basic and completing. This is the unique completing in-board move, as the first two occupied cells must both belong to any newly completed four-cell block. The highlight is (1,0), and P={(0,0)}.

On turn 3, the only possible first in-board cell is (2,0). Choosing second cell (2,1) would complete block (1,0), sharing column 0 with P. Thus turn 3 must be ((2,0),(3,0)), noncompleting; the modified memory is now empty. If this move is prohibited by an exterior alternative, the square completion is already impossible.

From (3,0), turn 4 has the basic completing move ((3,1),(2,1)), which completes blocks (1,0),(2,0). No other in-board completing move is possible: choosing (3,1) then (3,2) or (4,1) completes none, and choosing (4,0) (when available) then a fresh neighbor completes none because (3,1) and all cells on rows >=4 were unoccupied. Forcing therefore gives precisely that turn. The occupied set is now R=[0,3] x [0,1], the highlight (2,1), and P={(1,0),(2,0)}.

## 4. Side four

If k=4, the next first cell is (2,2). The possible second cells (1,2),(3,2) complete respectively the single blocks (1,1),(2,1), both aligned legally against the other row in the two-element memory; (2,3) completes none and is excluded by forcing. Other neighbors are occupied. In the first branch, highlight (1,2), memory {(1,1)}, next first cell (0,2) could only go to fresh (0,3), completing forbidden block (0,1). Next first cell (1,3) could go to (0,3), noncompleting with unchanged vertical orientation, or (2,3), completing forbidden block (1,2). In the second branch, highlight (3,2), memory {(2,1)}, the only in-board fresh pair is ((3,3),(2,3)), completing forbidden block (2,2). In every case the play cannot continue in Q and Q is not full.

## 5. Boundary escape lemma

This local lemma works in any half-plane, not just for a square. Let the occupied set be confined to rows >=0. Suppose v=(0,-1), z=(1,-1), u=(1,0) are occupied and the next legal move is ((0,0),(0,1)), with all four forward cells (0,0),(0,1),(0,2),(0,3) unoccupied before that move (the latter two may be outside the prospective target). Its newly completed set P is nonempty because it includes (0,-1), and every member has row 0: a newly completed block must touch a new cell and cannot extend outside the occupied half-plane.

From its highlight (0,1), any next legal move confined to rows >=0 must be ((0,2),(1,2)), with (1,1) unoccupied and exactly one newly completed block, (1,2). To see this:

* Choosing first cell (1,1) if fresh completes block (0,0) using (0,0),(0,1),(1,0), violating the common-row memory. First cell (0,0) is occupied and (-1,1) lies outside the half-plane. Thus first cell must be (0,2).
* Second cell (0,3) has either a new block (necessarily row 0, forbidden) or no new block (same horizontal orientation, forbidden). Second cell (0,1) is occupied, (-1,2) outside. Hence the second cell is (1,2).
* If (1,1) was occupied, this pair completes (0,1), forbidden. If (1,1) is unoccupied, the only possible new block is (1,2): positions (0,1),(1,1) require (1,1), position (0,2) requires the fresh-unvisited (0,3), and negative rows are impossible.
* The exterior pair ((-1,1),(-1,0)) from highlight (0,1) is a basic completing move. It completes exactly (-1,0), using (0,0),(0,1); this is aligned legally against (0,-1) in P. Thus the in-half-plane pair is forced to complete (1,2). In particular (2,2) was already occupied.

After this pair, P={(1,2)} and highlight (1,2). The unoccupied cell t=(1,1) has occupied neighbors (0,1),(1,0),(1,2), so its only possible unoccupied neighbor is (2,1). If the target is to be completely filled by an injective path and t belongs to the target, t must be the first or the last vertex of the remaining suffix (an internal vertex would have two distinct unoccupied neighbors). If t has the same parity as the nonhighlighted cells of the play, it cannot be the last vertex of a path ending after a complete domino. Consequently t must be the next nonhighlighted cell and (2,1) the next highlighted cell (or the completion is impossible because this second cell is unavailable). But this pair completes block (1,1) using the already occupied (1,2),(2,2), sharing row 1 with the singleton P. Contradiction.

## 6. Every larger even side

Let k>=6. At the end of the forced opening, the occupied boundary interval is the top cells (0,0),(0,1) and left cells (1,0),(2,0),(3,0). The current highlight (2,1) is interior. There are unoccupied boundary cells, so consider the first subsequent visit to one. The boundary interval lemma forces the new boundary cell w to be either (0,2) or (4,0). Both have even grid parity, hence w is nonhighlighted.

In the following description choose the orientation along the relevant side from the old occupied interval towards w, and the inward normal as positive row; translate w to (0,0). Its backward boundary neighbor v=(0,-1) and inward neighbor of v, z=(1,-1), were occupied in the forced opening. Its predecessor cannot be v (already visited before the current interior-highlight state) or its forward boundary neighbor (first new boundary visit); nor can it come from outside Q. It must be u=(1,0). Because w is nonhighlighted, its domino's second cell must be the forward boundary neighbor (0,1), the only neighbor not occupied and in Q. The further forward cells (0,2),(0,3) are still unoccupied, allowing outside-Q cells. The symmetries used preserve both orientation-change and different-coordinate tests. The local half-plane hypotheses of section 5 now hold. Cell t=(1,1) belongs to Q (w is not a corner, and (0,1) is still on the same side, possibly its final corner). In the transformed coordinates t has the same parity as w. Section 5 contradicts completion. This proves the theorem for every k>=6 even, and section 4 covers k=4. Odd sides were excluded by cardinality. QED.

The same proof excludes even-by-even axis-parallel rectangles whose two side lengths are at least six: adjacent corners have opposite parity, the corner and forced opening arguments apply unchanged, and the first subsequent boundary visit is again one of the two indicated cells. No claim is made here about all rectangles of mixed or smaller side lengths.

## Reproducibility and scope

The proof is analytic, using the planar alternating-path obstruction, checkerboard parity, explicit local move cases and unrestricted forcing. It does not extrapolate the Director's exact finite variant search through side 14. The local semantic Lean support is in the companion Boundary74.lean file; the planar crosscut, global assembly, and finite opening/side-four cases in this manuscript are mathematical arguments, not claimed to be fully formalized. Independent mathematical reviews are requested. Original A and B records, their source/priority status, and distinct-original count are unchanged.
