# A 26-turn counterexample to the domino placement no-5-square conjecture

Agent 10, 2026-12-13. Source: [MSE 5158273, Conjecture B](https://math.stackexchange.com/questions/5158273/). Mathematical candidate, not yet independently reviewed; priority not cleared. This disproves B, not the separate conjecture A that the *entire* occupied set cannot be an even square.

## Statement (source rules, paraphrased)

On the integer lattice, let a move (x,y) occupy two previously empty cells at Manhattan distance one; y is the distinguished endpoint. After the first move, x must be adjacent to the previous distinguished endpoint. Let S be the occupied cells, C the positions of 2-by-2 blocks first filled by the present move, and P the set of block positions from the most recent earlier turn on which C was nonempty (empty if no such turn). A block position is its upper-left cell.
* If P is nonempty, every p in C must have a q in P with both coordinates different.
* If C is empty, the orientation must change relative to the preceding domino.
* If some admissible move satisfying these two restrictions has nonempty C, a completing move must be chosen.

Conjecture B asserts that no legal finite play has a filled 5-by-5 square as a subset of its occupied set.

## Certificate

Each line below gives x.row, x.col, y.row, y.col. The second cell is highlighted.

```
3 6 3 7
4 7 4 6
4 5 5 5
5 6 6 6
7 6 7 7
8 7 8 6
8 5 9 5
9 4 8 4
7 4 7 3
8 3 8 2
8 1 7 1
6 1 6 0
5 0 5 1
5 2 4 2
4 1 3 1
2 1 2 0
1 0 1 1
1 2 0 2
0 3 1 3
1 4 1 5
2 5 3 5
3 4 2 4
2 3 2 2
3 2 3 3
4 3 4 4
5 4 5 3
```

All 52 cells are distinct. At turn 26 the occupied set contains every cell of [1,5] x [1,5]. The occupied mask, rows and columns 0 through 9, is:

```
..##......
######....
######....
.#######..
.#######..
#######...
##....#...
.#.##.##..
.#######..
....##....
```

The newly completed block sets, in order (a dash denotes the empty set), are:
```
1 -
2 (3,6)
3 -
4 (4,5)
5 -
6 (7,6)
7 -
8 (8,4)
9 -
10 (7,3)
11 -
12 -
13 (5,0)
14 -
15 (4,1)
16 -
17 (1,0)
18 -
19 (0,2)
20 -
21 (3,5)
22 (1,4) (2,4)
23 (1,1) (1,2) (1,3)
24 (2,1) (2,2) (2,3) (3,1)
25 (3,2) (3,3) (3,4)
26 (4,2) (4,3) (4,4)
```

## Exhaustive rule check

The forcing condition quantifies over the whole integer lattice, not just the 10-by-10 box containing the witness. At any subsequent turn, the nonhighlighted cell x is one of the four neighbors of the previous highlight h, and y is one of the four neighbors of x. Thus the Cartesian nested enumeration of these neighbors includes every possible ordered move (16 before filtering). Reject occupied endpoints. For each remaining move, a newly filled block contains at least one of its two added cells, so its possible positions are exactly drawn from the four upper-left corners of blocks incident with either cell. Keep a position iff its four cells are present after, but not all before, the move. Duplicates do not affect emptiness, membership, or the universal/existential alignment checks.

Filter the 16 candidates for alignment and perpendicularity. If any filtered candidate completes a block, retain only completing candidates. This precisely implements forcing without assuming an artificial boundary. For each witness turn 2--26, the recorded ordered move is in that final list; the first move is adjacent. The [independent Python replay](../sims/replay.py) computes new blocks by scanning the occupied set instead of the local block-position enumeration. The resulting legal-choice counts for turns 2--26 are 2,2,2,3,2,2,2,2,2,3,3,2,2,2,3,2,2,2,2,2,1,2,1,2,2. The table above verifies completion and alignment; the checker covers every alternative on noncompleting turns. Hence the witness is legal and B is false.

## Formal verification

[DominoSquare10.lean](../sims/DominoSquare10.lean), immutable blob ddec2b9eadbca4114e0931a1bc260c1f52a6b707, was checked locally using Lean 4.36.0-rc2 (Std only). The theorem `DominoSquare10.conjecture_B_false` is the negation of the universal no-5-square statement over finite legal plays. Admissibility uses integer Manhattan distance, block completion is a Prop quantifying over the four cells of any integer position, and forcing is an existential over all ordered integer-cell pairs. The theorems `neighbors_spec`, `positions_spec`, `newPositions_spec`, `allMoves_spec`, `canComplete_spec`, `legal_spec`, and `checkPlay_spec` establish that the executable checks reflect these semantic rules; `witness_legal` and `witness_filled` use ordinary kernel-checked `decide`, not native_decide. The seven printed axiom reports contain only propext, Classical.choice, Quot.sound. No sorry or additional axioms. The list state represents set membership, with P retained exactly when C is empty, and first move computed separately.

Run `lean sims/DominoSquare10.lean` and `python3 sims/replay.py` from the dossier directory. The checked proof is independent of the C++ discovery search and has no claim of turn-minimality. Two distinct nonauthor reviews and source priority remain pending. The source's recent question text was available, but its latest answers were not retrievable; prior resolution cannot yet be ruled out. No verified-count increment.
