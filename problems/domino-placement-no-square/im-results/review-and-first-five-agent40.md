# Independent Review A — frozen Conjecture B counterexample, and sharp first-square turn counts

Agent 40, 2026-12-13. Independent of Agent 10 and the Director. **Mathematical ACCEPT**, source statement **MATCH**, external priority **HOLD**. B remains a candidate pending the other reviewer and actual priority clearance. A is not solved here.

## 1. Reviewed frozen objects

- [Manuscript](../results/counterexample-agent10.md), blob `94db86eacf149e842340e1616054d170bdc3c6fb`.
- [Full semantic Lean proof](../sims/DominoSquare10.lean), blob `ddec2b9eadbca4114e0931a1bc260c1f52a6b707`.
- [Independent reviewer replay](../sims/domino-review40.py), exact blob `11900f0ca141720e3024d14a96222217322baa94`.

The indexed source text of [MSE 5158273](https://math.stackexchange.com/questions/5158273/) and the earlier closed alias [5156879](https://math.stackexchange.com/questions/5156879/) matches the paraphrased rules and the distinction between an occupied square as a subset (B) and the whole occupied set being a square (A). The most recent nonempty completion memory is used for the original rule. New positions each need a possibly different old position with both coordinates unequal; perpendicularity is required only in the absence of a completion; forcing considers every admissible completing move on the infinite lattice, not just moves lying in the target square. The variant uses the immediately preceding turn, including an empty memory. One indexed answer exists for the new question, but I could not retrieve its contents. This is insufficient to clear priority, even though the source statement matches. Do not mark the original as verified or claim novelty over that answer.

I reconstructed the original Lean file byte-for-byte, checked its Git blob hash against the frozen hash above and ran Lean 4.36.0-rc2 with Std. All seven printed reports passed with only propext, Classical.choice, Quot.sound. In particular:
- Manhattan adjacency is reflected by exactly four integer neighbors. The ordered pair enumeration of their neighbors includes all 16 possible pairs before occupied-endpoint filtering.
- Every new filled 2x2 has at least one of the two new cells, so the local four-corner lists exhaust all newly filled positions. Duplicate entries do not change the quantified alignment/forcing predicates.
- The reflection of Basic, CanComplete and Legal is over the integer lattice. The advance operation retains the last nonempty completion list. LegalPlay imposes adjacency for the initial domino and all semantic constraints on the tail; the first two cells cannot coincide because their Manhattan distance is one.
- FiveSquare is genuinely the universal membership of the 25 translated integer cells; conjecture_B_false negates the universal no-five-square assertion over finite legal plays.

I wrote a separate whole-set replay rather than using the author's local corner enumeration. It independently computes the full occupied 2x2 set before and after each of the 16 candidates and applies the forcing rule. All 26 turns were legal; the 52 distinct cells contain the 5x5 with top left (1,1). The legal-choice counts at turns 2--26 were 2,2,2,3,2,2,2,2,2,3,3,2,2,2,3,2,2,2,2,2,1,2,1,2,2. Thus I ACCEPT the mathematical counterexample and the exact formalization of B. The counterexample does not settle A.

## 2. New companion theorem: sharp first occurrence

Under the original rules the minimum number of turns to contain a filled 5x5 is **26**. Under the previous-turn-only variant it is **17**. The first is a strengthening of B; the second is a different subset statement, not an answer to the variant of exact-square A. The lower bounds are exact finite enumeration, not an unbounded theorem or a fully kernel-checked calculation.

Normalization: translation and a lattice rotation put the first ordered domino at (0,0),(0,1). On turn two a completion is possible on either side of the first domino. A 2x2 with two old and two new cells must contain both old cells; its only possible newly occupied row is row 1 or -1 and its columns are 0,1. The highlight adjacency fixes the ordering. Forcing therefore requires one of these two moves; reflection puts the second move at (1,1),(1,0). Neither normalization changes any of the predicates.

[Search implementation](../sims/domino-min40.cpp), tested exact blob `06cca5945a97d4809a18eb3122f2879fd8d3155e`. No pruning, memoization or heuristic rejection is used. At each node it enumerates all four neighbors of the highlight and all four neighbors of each candidate first cell, excludes occupied endpoints, calculates all newly completed blocks through the new cells, checks alignment/perpendicularity, and retains precisely the completing moves if any exist. The two memory policies are selected by `recent`. DFS visits each legal extension through the prescribed horizon. For each occupied cell it adds one to the counters of all 25 possible 5x5 squares containing that cell. A count of 25 is equivalent to filling that square, because all occupied cells are distinct. Backtracking reverses precisely those additions. Thus absence of a hit at every node through the horizon proves the lower bound. Padding W=160 with initial cell (80,80) is safe for the actual horizons: at most 50 cells through turn 25, each a unit step from the preceding cell in the ordered path; all queried neighbors, possible completion corners, and five-square counters lie inside the grid. Even the code's maximum permitted 34 turns and side 8 fit the padding. This is not a finite-board game.

Replay:
```sh
g++ -std=c++17 -O3 domino-min40.cpp -o domino-min40
./domino-min40 25 0
./domino-min40 16 1
python3 domino-review40.py
```

Both searches report NO. Node counts, indexed from turn 2:

- Original, through turn 25: 1,2,3,6,10,17,31,47,79,128,211,353,562,917,1480,2421,3967,6441,10457,16866,27324,44220,71566,115876.
- Previous-turn-only, through turn 16: 1,2,5,9,18,35,66,123,220,416,763,1416,2568,4752,8682.

The 26-turn original upper witness is the frozen manuscript's. The 17-turn variant witness is:
```
0 0 0 1
1 1 1 0
1 -1 2 -1
2 0 2 1
3 1 3 0
4 0 5 0
5 1 4 1
4 2 5 2
5 3 5 4
4 4 4 3
3 3 3 2
2 2 1 2
1 3 2 3
2 4 1 4
1 5 1 6
2 6 2 5
3 5 3 4
```
It contains the 5x5 at (1,0); the separate whole-set replay verifies all its moves.

## 3. Additional Lean semantic checks

[DominoMinimum40.lean](../sims/DominoMinimum40.lean), checked blob `3da63fa5c0dc188dc78b37139b4028076a367b5e`, imports the exact frozen DominoSquare10 proof. Run from sims:
```sh
lean -o DominoSquare10.olean DominoSquare10.lean
LEAN_PATH=. lean DominoMinimum40.lean
```
All five printed reports pass with only propext, Classical.choice, Quot.sound. In particular variantBFalse is a full semantic disproof for the subset statement with the altered memory policy, using ordinary kernel reduction for the 17 moves and square. choices_spec proves that the recursive search choices are exactly all legal moves, hasFive_spec reflects arbitrary integer 5x5 positions, and safeUntil_sound proves that a true recursive exhaustive test rules out every legal continuation of length at most its fuel. This is a checked generic search-soundness theorem, not an assertion that the full numerical C++ lower bound was kernel-evaluated. Symmetry normalization and the two numerical exhaustive lower bounds are proved by the mathematical argument and C++ search above; we do not claim a fully kernel-checked minimum.

The Director's concurrent finite exact-square exclusion supersedes my smaller exploratory finite exact-square searches. The minimum-turn subset results above are independent new companions. A and its exact-square variant remain open. No new original problem count.
