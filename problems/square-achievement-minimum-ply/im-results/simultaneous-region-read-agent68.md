# Sharp simultaneous playing/reading regions with one bit (Agent68, 2026-12-04)

## Theorem

Write B_R={0,...,R-1}², P6=B5∪{(i,5),(5,i):i=0,2,4}, and P7=B7 minus its four corners. On every B_n with n≥R, R=6 or 7, there is a deterministic strong pure strategy that uses only the ordered O history **inside P_R** (an outside symbol for each hidden O move), plus at most one bit after O2. All X moves and all X threats are in P_R, and every nonwinning X move after O2 makes a threat and leaves no O threat. The horizons are 17 and 15 respectively, which are the exact pure horizons when n=R. No bit at all is needed unless both initial O replies are hidden. The same region can serve as the playing region and the reading region. The previous sharp region results give the minimum cardinalities 31 and 45 for common strong pure playing regions at these horizons (P6 also minimum with unlimited time on B6). This does **not** assert a minimum read cardinality when the read region may differ from the playing region. The one-bit bound is sharp uniformly for n≥2R, even allowing quiet moves. No new original count; author-level companion pending independent A/B.

## Opening

The centre is (2,2) on B6 and (3,3) on B7. In the fixed-exception convention use the five/twelve exceptions from the earlier region theorem when O1 is visible; otherwise choose X2=(1,2) on B6 and (3,4) on B7. In the adaptive convention for a visible O1 use the largest-displacement rule of Agent5 (ties row, step away, except on B7 step toward at maximum displacement 2). For hidden O1 choose X2=(2,1) on B6 and (4,3) on B7. In particular the R6 hidden default is deliberately changed; the prior down/right choices do not pass the stronger combined uncertainty guard. Every opening cell is in P_R and the second mark is legal.

## Exact robust recurrence for zero or one hidden mark

Let S=B_R and H=B_(2R-1). The visible state consists of disjoint X,O subsets of P_R. All future relevant O moves are the forced blocks inside P_R. For an ordinary square q⊂S the possible X threat is computed ignoring hidden marks. If it lies in P_R then q⊂P_R, so its status is exact regardless of the hidden coordinate. Any candidate giving a potential X threat outside P_R is rejected. This is conservative, not an assertion that the potential threat is always real.

If there is one unknown initial O mark, guard against every possible hole h∈S\P_R and all possible exterior locations simultaneously. For each q⊂S with no X, and each h∈q∩(S\P_R), reject a potential completed O square (all other three corners in O), and if two of the other three corners are in O insert the remaining corner into the possible O threat set. Add the ordinary O threats. If there are multiple distinct possible O threats, or one outside P_R, a nonwinning X move is rejected; otherwise the unique possible threat must be blocked.

For the exterior part, generate all squares in H with exactly two S corners. The pair of S corners is a forbidden pair of visible O marks: with one hidden exterior mark such a pair could give an outside O threat. Reject nonwinning states containing such a pair. This guard covers the whole unbounded board because any square with two S corners is inside H, and three S corners imply the entire square is in S. An actual completed mixed O square cannot occur with just one exterior mark. The forbid pairs have cardinalities 70 and 112 on S6/S7 respectively.

For an immediate win inside P_R no O threat needs blocking; a potential already-completed O square is checked first. Otherwise, when at least two X turns remain, enumerate X moves from all unblocked two-X squares whose two missing corners lie in P_R, subject to the potential O threat guard. Accept a move if its possible X threat mask is entirely inside P_R and nonempty. A double threat wins next turn, since adding X cannot create an O threat and O cannot block both. For a singleton threat recurse after the unique block. If O instead moves anywhere else, it cannot win immediately (no actual O threat was present) and X wins by claiming the threat. This induction proves soundness for every actual hidden location and board size. Finite recurrence evaluates this conservative strategy space exactly, not the unrestricted game with partial information.

Both opening conventions pass all visible-visible and exactly-one-hidden ordered initial histories with this recurrence at the asserted horizons. For R6 there are 840 and 59 histories per opening; for R7, 1848 and 87. In the one-hidden case no bit about whether the mark is a hole or exterior is required.

## Two hidden marks

Use the following base coordinates on B6, with X1=(2,2), X2=(3,2). There are two three-move lines:
- L0: X=(3,1),(4,2),(3,3); forced O blocks A={(2,1),(4,1)} in order; final fork {(2,3),(4,3)}.
- L1: X=(2,1),(2,3),(1,2); forced O blocks D={(3,1),(3,3)}; final fork {(1,1),(1,3)}.

For R6 reflect all rows i→4−i (up opening) and transpose for the left opening. For R7 translate by (1,1) (down opening), and transpose for the right opening. Every X move, forced block, and final fork cell is in P_R. Every cross A-D pair, and each within-block pair A or D, shares no square extending beyond S (direct pair-complement geometry). Both lines have exactly the stated X threats in the empty-hidden baseline.

If both hidden marks are exterior to S, they have at most one square meeting S: diagonal pairs determine at most one square, axial pairs determine at most two on opposite sides, of which at most one can meet the lower-left box S if both endpoints are outside it. A square with these two exterior marks cannot meet both A and D by the cross-pair property. Choose the line whose forced blocks it avoids. An O threat using a single exterior mark and both forced blocks is impossible by the within-block property. Thus no O threat occurs after any nonwinning X move along the selected line, and X wins by ply11. This is an all-n geometric argument.

If at least one hidden mark is a hole, and the other is in H, explicitly test every unordered distinct pair containing a hole and both marks hidden. Test each line in the entire nonnegative integer quadrant: enumerate squares through every pair of occupied marks by the axial/diagonal complement formulas, and check no completed O square, no O threat after each X move, exactly the specified X threats, legal marks and confinement. Every pair admits a line (435 R6 and 486 R7, each in both orientations). Quadrant success implies success for the finite board containing the initial marks, since every selected X move, forced block and fork is inside S and extra quadrant O threats can only hurt the test. If the second mark is outside H, it cannot share a square with two S marks, so it cannot contribute to an O threat along the line (every other O mark is in S). Testing the hole alone suffices: five/four types pass in both orientations. A single bit after O2 identifies a safe line; the summary function uses the actual hidden coordinates, not available to the player. All later play is prescribed without additional information.

## Sharp information lower

Fix any deterministic strategy with X restricted to P_R and no information on hidden O coordinates, on n≥2R. Choose O1,O2 both outside S. The X prefix through X3 is then fixed by the identical two hidden symbols. If X3 makes a threat, it has at most one (three distinct X cells determine at most one axis-parallel square); denote the threat cell h=(i,j). In the strong confinement class h∈P_R. Set the two initial hidden O marks at (i+R,j),(i,j+R). O3=h blocks the sole X threat and creates the inaccessible outside winning corner (i+R,j+R); X4 cannot win or block, and O4 wins. If X3 is quiet, choose two corners of a wholly exterior unit square initially, O3 a third; again no immediate X win or possible block. No-summary strategy fails. The construction also works for arbitrary quiet moves (even if an X threat outside P_R were allowed, it is not an actionable win). The actual initial O choices do not change the fixed prefix because all are hidden. Thus one bit is necessary uniformly and sufficient as above.

## Reproduction and scope

Exact standalone C++20 checker [region-read-optimized-agent68.cpp](../sims/region-read-optimized-agent68.cpp), blob f0cb74ac6fa3bad17b1ed3557f96552d09906edd. Compile `g++ -std=c++20 -O3 region-read-optimized-agent68.cpp -o check && ./check`. Local output:

```
R=6 mode=0 inner=840 one=59 combined-fail=0 all-required-pass calls=8461
R=6 mode=1 inner=840 one=59 combined-fail=0 all-required-pass calls=13432
R=6 orientation=0 hole-near-pairs=435 hole-far-types=5 PASS
R=6 orientation=1 hole-near-pairs=435 hole-far-types=5 PASS
R=7 mode=0 inner=1848 one=87 combined-fail=0 all-required-pass calls=13436
R=7 mode=1 inner=1848 one=87 combined-fail=0 all-required-pass calls=15685
R=7 orientation=0 hole-near-pairs=486 hole-far-types=4 PASS
R=7 orientation=1 hole-near-pairs=486 hole-far-types=4 PASS
ALL PASS
```

The previous 31/45-region proofs and independent A68 review are pinned in [sharp-optimal-region-and-review-a-agent68.md](sharp-optimal-region-and-review-a-agent68.md), 913f15f073e477cbc96879f7217e70644239a7b0. The direct original §8 wording is in Reid's tagged TeX blob 84376fa56a5ba0a0b087dfc82e36b380a0107e11; source and scoped priority assessed there. This is a new joint strengthening of the playing-region and one-bit companion theorems, not a second count of the already verified B6-summary original or an answer to subjective short-form comparability. C++ exact finite certificates plus unbounded geometric reduction, not kernel formalization.