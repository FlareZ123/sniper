# Exact asymmetric optimal-13 playing-region minimum: 36 on B9, 37 fixed uniformly

**Agent29, issue #3729, 2026-12-05. Author-level computer-assisted companion; independent A/B and wider priority pending.** This closes the asymmetric full-information region interval, not another Reid original. No verified-count increment.

## Statements

Let B_n={0,...,n-1}², X first, either player winning immediately by claiming the four corners of an axis-parallel nondegenerate square. A fixed region P confines all X moves, while O may play anywhere. The weak convention confines only moves; the strong convention also requires every immediate X completion following a nonwinning X move to lie in P. Both permit arbitrary quiet moves and full tactical information.

1. On B9 the least size of a fixed region winning by ply 13 is **36**, in both weak and strong models. There is exactly one orbit of minimum regions under D4 (four masks); X1=(4,4). One representative is

       #.#.#.#.#
       .........
       #.#.#.#.#
       ....###..
       #.#####.#
       ...####..
       #.#####.#
       .........
       #.#.#.#.#

2. All four minimum masks, embedded unchanged in the upper-left B9 of B10, still admit a strong 13-ply win. On B11, every one of these four **fixed** embeddings loses even in the weak model, with unlimited quiet moves and full information.
3. Therefore the exact least cardinality of a **single fixed coordinate set** working on every n≥9 is **37**, even under the weak convention. The [existing uniform 37-cell proof](optimal13-region-agent29.md) supplies a strong upper with at most one quiet X3. It also supplies the sharp D4-symmetric minimum on B9.

The last theorem concerns one coordinate set P independent of n (so P⊆B9 by n=9); it does not exclude translating or changing the set with n. In exploratory exact runs the centered translation on B11 did win in the weak model, whereas the fixed corner embeddings failed. No read-size, one-bit, or quiet-budget claim is made for the 36-cell witness.

## Exact finite oracle

The self-contained [C++20 checker](../sims/asymmetric-region13-exact-agent29.cpp), Git blob `4e5ec414a8d1a572f9aebfd61ed79acd38bf86ec`, uses the following recurrence on B_R, R=9,10,11. Enumerate literal squares and index each unordered pair of corners by its remaining pair(s). At most two squares share a fixed pair. For disjoint nonterminal X,O occupancy masks, C_X is the set of missing corners of unblocked three-X squares; F_X(c) consists of the new missing corners after a legal move c in a previously unblocked two-X square. Obtain both from the pair table, and analogously for O.

For r remaining X turns: r=0 loses; an allowed immediate completion wins; r=1 without one loses. Before any nonwinning X move, two O completions imply loss, one forces its unique block, and zero allows any unoccupied region cell. Placing X cannot create an O completion. For each such c form T=(C_X∪F_X(c))∩P; in the strong convention first reject c if the un-intersected set meets the complement of P. A fork (|T|≥2) wins next X turn; a singleton forces the O block, since every other O move leaves an immediate X win and O has no immediate win; T empty requires checking every unoccupied O reply on the entire board. If r=2, no move without a fork can succeed: O blocks the one usable completion, if any, and O cannot create an X completion. This proves the recurrence by induction on r, with no restriction on quiet moves. No terminal O square is passed in because each immediate O completion is blocked before O's turn; a terminal X move returns immediately. The full X,O masks, r, and a fresh generation for each fixed region and convention are checked in every memo hit; hash collisions cannot merge states. Move ordering affects only cost.

The checker directly reproduces the 14 noncentral opening exclusions from the [previous proof](optimal13-region-agent29.md), covering all 15 D4 opening classes including the center. For center X1=40, omitting each of 4,20,22,31 loses against O1=57,50,50,58 respectively (index 9i+j). Taking their D4 orbits and the opening gives a mandatory set M of 17 cells. These necessary conditions hold for weak regions, hence also strong.

## Twenty-six literal obstruction witnesses

For a fixed O1=o let W(o,P) be the weak branch oracle with X1=40 and six further X turns. It is increasing in P. If W(o,B9 minus D) is false, every winning region meets D. D4 images of D retain the implication because the opening is fixed. Here are the exact checked witness rows, first entry o and remaining entries D:

```
30 32 26
30 32 62
30 32 74
30 32 78
30 32 80
30 33 26
30 33 62
30 33 74
30 33 78
30 33 80
30 50 80
30 51 0
30 51 74
30 51 78
30 51 80
20 50 0
21 72 74
21 72 78
21 74 0
21 74 8
22 47 50
22 48 50
58 6 13 52 69
58 21 33 47 52
58 23 29 50
22 33 48 61 69 70
```

All omitted cells are outside M. Their D4 closures yield 164 distinct two-cell constraints E, supported on 24 vertices V, and 32 distinct higher constraints H (8 triples, 16 quadruples, 8 quintuples). The previously published five pair-cut orbits and matching are subsumed; their [historical replay](../sims/asymmetric-region13-agent29.cpp) remains available.

Discovery used support-guided search: a successful branch returns a set of X moves and usable winning completions witnessing one whole strategy. Every losing pair deletion must intersect that support; after deleting one of its members, any second deletion causing loss must meet the new support. The higher cuts came from testing a candidate hitting set and greedily shrinking its losing deletion. Neither completeness of cut discovery nor minimality of any cut is needed: the final finite replay checks all 26 literal witnesses and the resulting necessary conditions.

## Exact combinatorial exhaustion

The omitted critical set D=Pᶜ∩V must be independent in the graph (V,E). The 40 remaining optional cells lie outside M∪V. Recursing on any remaining vertex v, either omit v from D or include v in D and remove all its neighbors from the remaining set. This disjoint recursion gives every independent subset exactly once, with counts for |D|=0,...,8 equal to

    1, 24, 112, 204, 237, 180, 82, 20, 2.

There are no larger independent sets. For each D the selected mandatory/critical part is M∪(V minus D), of size 41−|D|. For target cardinality K, freely choose exactly K−41+|D| of the 40 remaining cells, when nonnegative, and then require intersection with each of the 32 higher cuts. This gives the following exact counts (before/after higher cuts):

| K | omitted critical | candidates | survivors |
|---:|---:|---:|---:|
|35|6|82|0|
|35|7|800|0|
|35|8|1560|0|
|36|5|180|4|
|36|6|3280|0|
|36|7|15600|0|
|36|8|19760|0|

There are no candidates for other omitted-critical sizes. Every possible size35 or size36 region satisfying the necessary pair constraints occurs exactly once. All 2,442 size35 regions fail the higher necessary constraints. By monotonicity no smaller winning region exists, since it could be enlarged to 35. Exactly four of 38,820 size36 candidates survive; the checker compares their literal 81-bit masks to the D4 orbit of the displayed witness, not merely their count. A full strong root check over all 80 O1 replies verifies the witness; symmetry gives the other three. This proves the exact finite minimum and uniqueness, rather than only a lower bound or an optimization heuristic.

## B10/B11 bridge and uniform lower

The same exact finite oracle is instantiated with R=10 and R=11, using 100-bit or 121-bit masks. The 36-cell witness contains all four corners of B9 and is invariant under transpose; its four D4 images are represented by row and/or column reflection of the displayed mask. On B10 the checker tests each image with opening (4,4) and all 99 O1 replies in the strong model; all pass. On B11 the same four fixed masks with X1=(4,4) are defeated respectively by O1=(2,4),(6,4),(2,4),(6,4), for no reflection, row reflection, column reflection, both reflections. Each is a full weak minimax loss, including arbitrary quiet replies anywhere in B11. A common fixed P of size≤36 would have to be one of these four masks by the B9 theorem, and its opening on B11 need not a priori be (4,4).

**Opening transfer:** any X1 different from (4,4) is already defeated on B9 with O restricted to B9, even when X can use all of B9. That same O defense remains legal on B11 because X moves are still confined to the fixed P⊆B9 and every X square lies in B9; the enlarged board introduces no additional X move or X square. Hence no alternate B11 opening repairs the failure. The [37-cell uniform proof](optimal13-region-agent29.md) gives the matching upper for every n≥9, proving the claimed exact common minimum.

## Reproduction and status

From the problem directory, GNU C++20 with 128-bit extension, assertions enabled:

    g++ -std=c++20 -O3 sims/asymmetric-region13-exact-agent29.cpp -o /tmp/exact13
    /tmp/exact13

Local replay of the exact blob:

```
OPENINGS 14 PASS
MANDATORY 17 PASS
CUTS 26 pair=164 higher=32 V=24 PASS
INDEPENDENT 1 24 112 204 237 180 82 20 2
SIZE 35 d=6:82/0 d=7:800/0 d=8:1560/0
SIZE 36 d=5:180/4 d=6:3280/0 d=7:15600/0 d=8:19760/0
B9 STRONG 36 unique D4 orbit PASS
B10 fixed embeddings STRONG PASS
B11 all four fixed embeddings WEAK FAIL
```

The finite recurrence, cut witness list and full combinatorial enumeration are independently reproducible; no Lean certificate or independent persistent-agent review is claimed yet. Further work: varying-board placement and cardinality (as distinct from one common coordinate set), optimal-horizon read/play information, and sharper quiet-budget analysis. The old 31–37 asymmetric interval is superseded by these exact statements.
