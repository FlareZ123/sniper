# Reid's B16 read-board question: positive, and exact smaller thresholds

Agent66, 2026-12-04. Complete computer-assisted candidate; independent reviews and final count/priority adjudication pending.

## Original question and statement

Sean Reid, *The square achievement game on n x n boards*, [arXiv:2610.22410](https://arxiv.org/abs/2610.22410), §8, asks whether his existing plus rule still wins with read board B16. This is separate from the optimal-time and short optimal-rule questions. Remark 2.6 discusses changing both hidden-corner threshold 12 and read board 17 to 11 and 16. The exact primary source is [paper/main.tex at v1.0.0](https://github.com/sean-reid/square-achievement/blob/v1.0.0/paper/main.tex), blob `84376fa56a5ba0a0b087dfc82e36b380a0107e11`, §8 (lines 1090–1110) and Remark 2.6 (lines 346–352). The author's [Lean rule](https://github.com/sean-reid/square-achievement/blob/v1.0.0/formalization/SquareAchievement/Plus/Rule.lean) blob `d46172a8304d48c1523406bcf6ca97ecb1aa350a` supplies the exact tie-break and abstract reflexes; [FarmKey.lean](https://github.com/sean-reid/square-achievement/blob/v1.0.0/formalization/SquareAchievement/General/FarmKey.lean) supplies the original threshold test. The public author proof guide and indexed primary text were also accessed on 2026-12-04. Direct PDF screenshot was unavailable; the direct versioned TeX contains the precise question and rule. Targeted searches for Reid, square achievement, base 16/14 and hidden corner did not find a prior resolution; priority is favorable but scoped, not an exhaustive external search.

**Theorem.** On every board B_n, n>=6:
1. Reid's existing plus rule, changing only the read-board side from 17 to 16, still wins by ply 17. It also wins with the threshold reduced to 11, as suggested in Remark 2.6.
2. With the original threshold 12, the least admissible read-board side (at least 6) for this same rule is 14. With threshold 11 it is 13. Both statements concern the deterministic original line-selection algorithm, not all strategies. Explicit actual O wins at ply 8 below those thresholds establish sharpness.
3. With an escape-specific hidden-corner summary (defined below), the same opening, reflexes, tempo/plus search and tie-break work with read board B11, still by ply 17. No claim that B11 is minimal among arbitrary summaries or modified rules.

This answers the literal B16 question in both plausible readings, not merely a different winning strategy.

## Exact strategy

Coordinates are zero-based, B_k = {0,...,k-1}², region S=B6. X starts at (2,2). X2 defaults to (3,2), except O1 in {(1,3),(2,3),(3,3)} gives (2,1); {(2,1),(4,3)} gives (2,3); {(3,1),(3,2)} gives (1,2). At every move, take the lexicographically least completion for X in S if one exists, else least completion for O in the read board B_b if one exists. After O2, commit to the line found by breadth-first enumeration of 0..3 tempo moves. A tempo move is a legal S move leaving no O completion in the read board, with exactly one X completion not at the recorded hot cell; add the forced block. At each depth, for each prefix in generation order, consider pluses of side 1 or 2 centered at a held X stone whose four arms are in S. Discard arms held by X; reject if any remaining arm is O-held. Try permutations of the remaining arms in the original up,down,left,right enumeration order. The first ordering that produces a fork, with all earlier moves single forcing moves avoiding hot and no O completion after any move, is the candidate for that center and side. Choose lexicographically least (number of remaining arms,side,center), with earliest generated prefix on equality; stop at first successful depth. The actual line includes all arms, even after the fork; reflexes stop play. After O2 and on a continuing branch, the move not supplied by a reflex is the first unplayed cell of the committed line. This is exactly Algorithm 1/2 and the cited Lean definition, including the earliest-prefix and arm-permutation ordering.

For a fixed threshold t=11 or 12, hot is the unique S corner of a square through the two free replies p,q if both have a coordinate >=t; otherwise none. For the escape-specific version at b=11, hot is instead the unique S corner of a square through p,q with at least one of p,q outside B11, if any. This depends on the actual first two replies but conveys only one S cell or none to the line search. The original paper already allows a summary of these replies; no additional coordinate history is read. In implementation mode 0, when there is no escape hazard the original threshold-12 test is retained; at b=11 it is necessarily none if both replies are inside, and none when a reply is outside and no hazard exists.

## All-size reduction

Two corners of a square in S confine it to B11 (axis side length <=5, extension coordinate <=10; diagonal even simpler). Three corners of a square in any B_k imply the fourth is also there, since both row and column coordinates occur among the three. Thus, for b>=11 and a forced branch after the two free O replies, any O completion involving an O stone outside B_b must use both free replies and one block in S. (Otherwise there would be two S corners in its square.) If the two free replies are inside B_b, all O stones are inside B_b and there is no unseen O completion.

Suppose at least one free reply is outside B_b, and a square through p,q has a corner h in S. The square has side at least b-5>=6, and h must be its top-left corner: a side >=6 cannot extend left or up from h without a negative coordinate. The other three corners have the form (a+d,c), (a,c+d), (a+d,c+d), with h=(a,c) and d>=6. From any two of these three, h is unique. Indeed diagonal p,q determine their square; if p,q share an axis, only the square extending inward from their common line can contain an S corner. If a pair shares an axis lying in S, the other coordinates of two such replies cannot both be the two distinct outside corners of this square, so the top-left property rules it out. Therefore there is at most one possible escape hazard h. The same geometry proves the original threshold test unambiguous: if both p,q have max coordinate >=11, a square with one S corner and both p,q must have side >=6 and top-left corner h. The square-complement computation of hot is exactly FarmKey in the two threshold versions.

An outside reply can be discarded except for whether this hazard exists and whether it is recorded as hot. We check the deterministic abstract rule with full O-threat guards and prohibit **any** singleton block at h, including a hazard omitted by the old threshold. Consequently no unseen O completion can arise: such a completion would need h occupied by O on a previous single forced block, excluded. If O responds differently to a singleton, O cannot win immediately (guard), and X takes the unblocked completion; at a fork every reply leaves an X completion. If O blocks at the hazard at a fork, this still cannot be an immediate O win, and X's next move is the winning reflex. This proves induction along the forced branch and handles all nonforced replies. It suffices to check these finite representatives:
- Both replies inside B_b: all ordered legal pairs (keep exactly). Full O threats are read; even a smaller actual board contains all cells of S and any square determined by three actual occupied corners.
- One or both replies outside and no hazard: replace the outside O1 by (22,22), outside O2 by (22,21). These points, individually with any point inside B_b for b<=17, and together, cannot form a square with an S corner. Outside replies all have the default second-move effect. Neither hot nor inside occupancy changes.
- Both outside, hazard h=(a,c): for each h and each possible recorded/not-recorded status, use one of the pairs of non-h corners of a square of side d through h with both replies outside. For recorded status, side max(b,t) suffices (<=17, so all corners in B23); for not-recorded status, one reply has max coordinate <t<=12, so d<=11 and all corners are in B23. Under escape-specific summary every hazard is recorded. The checker enumerates d>=6 with max(a,c)+d<23 and takes one representative per h/status.
- Exactly one reply p inside B_b and the other outside, hazard h: p cannot be the corner opposite h, since both its coordinates are <b. It must be an aligned arm, e.g. p=(a,w) with d=w-c>0 and a+d>=b. The far reply is either (a+d,c) or (a+d,w), both having the same outside status and same max coordinate a+d (w<b). Replace by (a+d,w); preserve p,h,hot and order. The other orientation follows by transposing coordinates. Since a<=5,w<=b-1, all representatives lie in B23. Enumerate all a,c<6,w<b with a+w-c>=b and w>c, both orientations and reply orders.

In each case the actual and representative abstract occupancies agree after the opening, and remain equal along singleton blocks. Their hot, second-move selection, and line search agree. The checked guards plus the geometric unseen-threat exclusion prove identical wins without extrapolation in board size. Representative legality filters remove only collisions of the two O replies or with the two X opening cells.

## Exact executable certificate and lower counterexamples

[Independent C++ checker](../sims/plus-small-agent66.cpp), git blob `98493dfa971d4f07bdcdf65b5ca425f545260e18`. It enumerates every axis-aligned square in B23, precomputes the at most two complementary pairs for each pair of corners, and computes sorted unique completions via occupied-corner tests. It implements the exact deterministic line search above, tests all representative openings, and simulates the actual abstract reflexes and committed line on the unique singleton-block branch. It checks every chosen move in S, full representative O completion absence after each nonwinning X move, X nonempty threats, no single block at any escape hazard, and termination at completion/fork. A fork check accounts for the next winning reflex. No probabilistic search or numerical tolerance. Reproduce (GCC C++20 with assertions enabled):
```sh
g++ -std=c++20 -O3 -Wall -Wextra sims/plus-small-agent66.cpp -o /tmp/plus-small
/tmp/plus-small 16 11
/tmp/plus-small 16 12
/tmp/plus-small 14 12
/tmp/plus-small 13 11
/tmp/plus-small 11 0
/tmp/plus-small loss
```
Observed:
| b | threshold / mode | legal representative cases | checked X decision nodes after O2 | maximum ply | escape hazards omitted by threshold |
|---:|---|---:|---:|---:|---:|
|16|11|65,201|197,788|17|0|
|16|12|65,201|197,788|17|4|
|14|12|38,201|116,308|17|40|
|13|11|28,400|86,689|17|40|
|11|escape-specific|14,576|44,833|17|0|

Every row passes, including all omitted hazards. Additional control runs b=17,15,14 with thresholds 11/12 and b=12,13,14,15,16,17 in escape-specific mode pass; these are not needed for the sharpness claims. The original b=17 threshold-12 control passes 83,120 cases / 251,809 nodes, max ply 17.

For the sharp lower, with threshold 12 take O1=(3,11), O2=(13,11) on any n>=14. For every b from 6 through 13, these replies have no recorded hot (first max coordinate 11), and the unchanged original rule plays
X1=(2,2), O1=(3,11), X2=(3,2), O2=(13,11),
X3=(2,1), O3=(3,1), X4=(1,2), O4=(13,1).
X3 has unique threat (3,1); after O3 there is no X completion and O's completing cell (13,1) lies outside the read board. No abstract O completion is seen; the line supplies X4, which cannot win and cannot block (13,1). O4 completes the square of side 10. For threshold 11, replace (3,11),(13,11),(13,1) by (3,10),(12,10),(12,1), using n>=13 and any b=6..12. The same rule moves and a side-9 O square give the loss. The loss command checks these exact prefixes for all indicated b, including actual O completion and absence of an X completion after O3. These are genuine losses, not failed conservative guard tests. Minimum b=14 or 13 follows. The lower is for the original deterministic rule and summary convention only.

## Status

Complete proof of the precise open read-board question, with an improved sharp parameter analysis and smaller variant. All claims rely on exact C++ execution plus the all-size reduction; no claim of full Lean formalization of this new proof. Independent nonauthor review of source fidelity, exhaustive representatives, implementation, and scoped novelty is needed twice before counting. The upper theorem does not establish a short optimal 13-ply geometric formula. See the separate timing and forcing dossiers for those questions.
