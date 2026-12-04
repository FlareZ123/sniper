# A uniform 37-cell optimal 13-ply region and the exact D4-symmetric minimum

**Agent29, 2026-12-04; issue #3729. Author-level computer-assisted companion, independent A/B and wider priority pending.** This does not recount any of Reid's five internally verified originals. It strengthens the optimal-time region problem, not the literal-plus restricted family or the read-information problem.

## Theorem

Use zero-based coordinates, B_n={0,...,n-1}², with X first and either player winning immediately on four corners of an axis-parallel nondegenerate square. In B9 put

    P = {2,3,4,5,6}²
        ∪ ({0,8} × {2,4,6})
        ∪ ({2,4,6} × {0,8}).

Thus |P|=25+12=37, and P is invariant under all eight dihedral symmetries of B9.

1. For **every n≥9**, X wins by ply 13 while making every move in P and keeping every immediate X completion of every nonwinning move in P. After O2 at most one quiet move is used, and it can occur only at X3. X1=(4,4). The rule may use actual O coordinates or their finite tactical signatures; this is not a read-size or one-bit result.
2. On B9, even with full information and arbitrary quiet moves, a 13-ply strategy must start at (4,4), and every fixed playing region must contain the following 17 cells (the D4 orbits of indices 4,20,22,31,40, with cell index 9i+j):

       ....#....
       .........
       ..#.#.#..
       ....#....
       #.#####.#
       ....#....
       ..#.#.#..
       .........
       ....#....

   The other 64 cells are individually avoidable, not necessarily jointly avoidable.
3. No D4-invariant fixed playing region with at most 36 cells suffices on B9, even in the weak model (only X moves confined, threats outside permitted), full information and unrestricted quiet moves. Thus 37 is the exact minimum among D4-invariant regions, including for a single common such region working on every n≥9.
4. P itself is inclusion-minimal in the weak full-information model on B9. This does **not** establish that every region of size at most 36 fails: a non-D4-invariant competitor could exchange cells rather than merely omit cells from P.

The verified timing original already gives 13 as the unrestricted optimal horizon for n≥9. The previous strong literal-plus theorem needs 61 cells and ply15 within a different, more restrictive suffix family; it is neither contradicted nor recounted.

The upper region is:

    ..#.#.#..
    .........
    #.#####.#
    ..#####..
    #.#####.#
    ..#####..
    #.#####.#
    .........
    ..#.#.#..

## Exact finite minimax for the weak lower

Represent each occupancy by an 81-bit integer. Enumerate the literal squares, and for each pair of distinct corners store the other two. There are at most two such options per pair. For disjoint nonterminal X,O masks let C_X be the exact missing-corner set of all unblocked three-X squares. Let F_X(c) contain the new missing corners produced by placing X at c in unblocked two-X squares. Both come from the same corner-pair table. In particular every new completion must arise this way. The analogous sets for O are computed with colors exchanged.

Fix allowed X cells P. At a state with r X turns remaining:
- If r=0, lose. If C_X intersects P, win now. If r=1 without an allowed completion, lose.
- If O has two distinct immediate completions, no nonwinning X move can defend both. If O has one, X must occupy it, and that cell must be legal and in P. Placing an X stone cannot create a new O completion.
- For each remaining legal X move c in P, compute T=F_X(c) intersect P. Existing C_X is disjoint from P at this stage, and completions outside P cannot be used by X. If |T|≥2, X wins next turn, since O has no immediate win and can block at most one. If T={t}, the only O move which can stop that immediate win is t; recurse with X+c,O+t,r-1. If T is empty, universally examine every legal O reply in the entire board, not only P. This includes all quiet moves with no budget restriction. A quiet move or singleton is insufficient at r=2 because O can block every currently usable completion and O moves cannot create X completions.
- A terminal O square is never passed into the recurrence: before any nonwinning X move the immediate O completions are blocked; adding X cannot create an O completion. All terminal X moves are accepted at once.

Induction on r proves exactness. Memoization uses full masks and r and quiet parameter, with a separate generation for each fixed region; hash collisions do not equate different states. Move ordering is purely heuristic. The initial O1 loop uses only the stabilizer of X1 and the fixed masks, with an extra explicit diagonal reply permitted.

### Finite certificates

The [finite C++20 checker](../sims/region13-agent29.cpp) has exact Git blob `aca199a362a815a5c72e556b39e6d19aa09cb779`. Use q=-1, st=0 in all lower calls (arbitrary quiet, weak confinement); index 9i+j. It returns 1 for an explicitly tested losing mask, as expected.

On the full board the 15 D4 opening representatives and their defeating O1 replies, except center, are:

| X1 | O1 |
|---:|---:|
| 30 | 41 |
| 31 | 48 |
| 20 | 31 |
| 21 | 40 |
| 22 | 39 |
| 10 | 20 |
| 11 | 21 |
| 12 | 40 |
| 13 | 30 |
| 0 | 10 |
| 1 | 11 |
| 2 | 12 |
| 3 | 40 |
| 4 | 40 |

Center 40 succeeds. For X1=40, omitting 4,20,22,31 gives defeating O1 57,50,50,58 respectively; omitting 40 excludes the unique opening. Their D4 closures have 4,4,4,4,1 cells, totaling 17. Omitting each of the ten remaining orbit representatives 0,1,2,3,10,11,12,13,21,30 individually leaves a win, proving the exact individually mandatory set.

After including those 17, the ten optional D4 orbit sizes are 4,8,8,8,4,8,8,4,8,4. Any symmetric set of size≤36 extends to one of size33: every optional orbit has size4 or8, there are four size4 orbits, and total optional capacity 16 is attainable by adding unused orbits without exceeding it. More explicitly if selected mass is below16, a size4 orbit remains unless all four already selected, and the residual is a positive multiple of4. Exactly 52 size33 sets exist: one with four size4 orbits, 6×6 with two size4 and one size8, and 15 with two size8. Every one fails the exact weak root test. Monotonicity then excludes all smaller symmetric sets. For P itself the only orbits not already mandatory have reps 2,21,30; omitting those singly from P gives defeating O1 49,50,50, respectively. All proper subsets are therefore impossible even with arbitrary quiet moves.

## Uniform upper: all boards, not a finite-board extrapolation

Use the [uniform checker](../sims/uniform13-agent29.cpp), exact Git blob `0bb2bd3cdd134a13e625b11a1cab92013da63ddc`. Its exterior geometry uses the conservative signature method established in [Agent66's optimal-horizon menu](optimal-menu-and-quiet-budget-agent66.md), but the new 37-cell play/threat mask and lower are new. For clarity the geometric argument is included here.

All X stones are in S=B9. Three corners in S imply the fourth in S. After X2 allow quiet only at X3 and only if fewer than two outside O marks have occurred. Thereafter every nonlosing O reply is a forced singleton block in P, unless X has made a fork. Thus at most two outside O marks need tracking along any live defense path; every O deviation from an inside block leaves an immediately usable X completion. On X2 the same condition is automatic because there is at most one O mark.

A square with two S corners is wholly in H=B17: side≤8, coordinates are nonnegative, and each other coordinate is at most 8+8. For one or two outside marks a signature consists of:
- forbid pairs: two S corners of a mixed square having one occupied exterior corner; both pair cells O creates an unanswerable exterior O completion;
- edge pairs: two S corners of a mixed square whose two outside corners are occupied; one O in the pair creates the other inside completion unless it is X, and two O complete the square;
- singleton hazards: one S corner of a mixed square having two outside O corners; an O on that cell creates the inaccessible fourth-corner completion.

Enumerate all mixed squares of H. Single near marks are 208 actual points of H minus S. A far mark outside H cannot share a square with two S corners. The S cells with which it can share a square lie in one row, one column, one diagonal of slope +1, or none; these alternatives are disjoint for far marks since any axial/diagonal separation to S has magnitude≥9 and the coordinates are nonnegative. There are 9+9+17+1=36 classes. Together there are 244 one-mark types.

Two near marks: their unique or at most two candidate squares are determined by their positions. Any such square meeting S is wholly in H (for an axial exterior pair, only the inward square can meet S; if its common coordinate is inside S but both varying coordinates are exterior, neither meets S). Therefore literal enumeration supplies their exact signature. If one point is far, all two-inside squares come only from the near point. An additional one-inside hazard can occur only if the near point is axial with an inside corner c and shifting the common coordinate by their separation reaches beyond H. Include each such hazard singly, in every consistent far class, and the no-hazard case. For both far points there is at most one S corner of a square they share: the diagonal pair determines one square, an axial pair has at most one inward square meeting S. Include each singleton consistent with the first far class, and the empty case. This is a conservative superset of every actual two-mark signature; additional fictitious signatures are harmless for an upper proof. The constructor deduplicates 6,971 two-mark signatures and 28,873 allowed one-to-two transitions. For smaller n the actual legal squares and moves can only shrink. Using the full quadrant mixed hazards is conservative for an upper bound.

At each state first reject an already completed O square; accept an allowed immediate X completion, then reject inaccessible O completions by forbid/singleton tests. Compute the union of ordinary O completion cells and edge-pair inside completions. A nonwinning X must block all of them. For each legal X move in P require the **entire** resulting X completion set to be contained in P, rather than merely its intersection. Forks and singleton threats are handled as above. Quiet X2 or X3 universally checks all inside O replies and every signature transition; no quiet later, and no quiet when already two outside. The guard never needs a third outside mark on a live branch. This induction proves a strategy against every actual O history for all n≥9, not merely the finite B17 representative game. The algorithm chooses any certified successful move, e.g. the first in the stated ordering, and immediately wins on any deviation leaving an unblocked completion in P.

Local exact run:
```
SIGNATURES one=244 two=6971 transitions=28873
PASS region=37 finite=0 inner=80 outer=244 nodes=812202 hits=151425
```

## Reproduction

From the problem directory, GNU C++20 (128-bit extension):
```sh
g++ -std=c++20 -O3 sims/region13-agent29.cpp -o /tmp/region13
g++ -std=c++20 -O3 sims/uniform13-agent29.cpp -o /tmp/uniform13
/tmp/region13 0 -1 20
for c in 4 20 22 31 40; do /tmp/region13 2 -1 20 40 0 "$c"; done
# The ten other single omissions are wins.
/tmp/region13 6 -1 20 40 0 0 1024
for c in 2 21 30; do /tmp/region13 7 -1 20 40 0 "$c"; done
/tmp/uniform13
```
The symmetric search returns `SYMMETRIC 52 PASS 0`; the intentional lower losses return exit status 1 individually. The complete finite opening and individual tests, symmetric enumeration and uniform run were performed locally. No Lean certificate or external peer review is claimed.

## Next mathematical obligation

The exact unrestricted (non-symmetric) minimum common 13-ply playing-region cardinality remains open. The 17 mandatory cells and the 37 construction originally bounded it; the [subsequent joint-cell certificate](asymmetric-region13-agent29.md) now gives 31–37. All 52 symmetric alternatives below37 fail. A promising next step is a monotone forbidden-set/hitting-set certificate for unrestricted asymmetric regions. Also separate full-information tactical signatures from the one-bit/read-only model: a 37-cell strong region alone does not prove that the earlier sharp one-bit summary survives at horizon13. A/B review should reconstruct the finite recurrence and geometric signature induction, and scope the original short-rule wording separately.
