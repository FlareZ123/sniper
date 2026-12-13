# Odd-by-odd bounding-box perimeter: exact-search evidence

**Status:** unresolved. This note records a reproducible finite investigation and a proof route; it does not claim a universal theorem.

## Target and inherited facts

For an odd-by-odd rectangle
\[
Q=\{0,\ldots,H-1\}\times\{0,\ldots,W-1\},\qquad H,W\ge 3,
\]
the target is to decide whether a legal play can visit every cell of the bounding-box perimeter.

The exact previous-turn state is:
- \(S\): occupied cells in \(Q\);
- \(h\): the current highlight (the second cell of the last domino);
- \(o\): the orientation of the last domino;
- \(P\): the set of 2-by-2 block anchors newly completed by the last move.

A candidate move \((x,y)\) has \(x\) adjacent to \(h\), \(y\) adjacent to \(x\), and both cells fresh. Let \(C\) be the set of newly completed 2-by-2 blocks. A completing move is basic only when every anchor in \(C\) is aligned with some anchor in \(P\) (both row and column differ); a non-completing basic move must have orientation perpendicular to \(o\). If any aligned completing basic move exists, global forcing excludes all non-completing basic moves.

The four corners of an odd-by-odd rectangle have the same checkerboard colour. The existing A44 corner obstruction excludes a successful play whose initial cell has that colour: all corners would be nonhighlighted, and the first noninitial corner reached would be terminal while perimeter cells remain. Thus any hypothetical successful play must start on the opposite colour, making all four corners highlighted. The existing perimeter-interval lemma also says that, in any prefix of a successful play, the occupied perimeter vertices form a single cyclic interval.

Relevant inherited synthesis:
- `problems/domino-placement-no-square/im-results/perimeter-terminal-agent44.md` — perimeter interval and terminal-boundary lemmas; explicitly leaves the all-corners-highlighted odd case open.
- `problems/domino-placement-no-square/results/exact-rectangle-previous-turn-agent74.md` — exact previous-turn model and corner obstruction.

## Search implementation

The committed program `sims/odd_perimeter_exact_search.cpp` enumerates the state graph for a fixed rectangle.

Important completeness details:
1. The memoization key is exactly \((S,P,h,o)\), since future legality depends only on these data.
2. Every first domino with initial cell of the required opposite checkerboard colour is considered.
3. Candidate moves one cell outside \(Q\) are included when evaluating global forcing. They are not recursively taken, because they would enlarge the bounding box. A one-cell halo suffices: a move farther outside cannot complete a 2-by-2 block using occupied cells in \(Q\).
4. The alignment test uses a four-word 256-bit anchor mask. This avoids the earlier 64-bit bit-scan defect described below.
5. The boundary-interval prune is the inherited A44 lemma. The reachability prune checks that every remaining boundary cell is in the unoccupied-cell component reachable from some fresh neighbour of \(h\); this is a necessary condition for any continuation.
6. The code only claims exhaustive results when the node cap was not reached. A capped run is exploratory evidence, not a negative result.

Build and run:
```sh
g++ -O3 -std=c++17 -o odd_perimeter_exact_search sims/odd_perimeter_exact_search.cpp
./odd_perimeter_exact_search 11 11 100000000
```

The implementation supports boards with at most 127 cells and at most 256 block anchors.

## Finite results

The 11-by-11 search exhausted its reachable memoized state space under the two necessary pruning lemmas and found no perimeter-covering play. Its best visited prefix occupied 39 of the 40 perimeter cells; the remaining cell in that prefix was a corner. This is a finite result for 11-by-11 only, not a proof for arbitrary odd dimensions.

A separate 13-by-13 prototype run reached its 50-million-node cap without finding a solution; it is not exhaustive and is not counted as a negative result.

## New structural lead: late-gap separation

Instrumentation of the exhaustive 11-by-11 state search found:

- 50 reachable states with exactly one perimeter vertex unoccupied; all 50 missing vertices were corners.
- 13,369 reachable states with exactly two consecutive perimeter vertices unoccupied.
- In none of those 13,369 states was the current highlight adjacent to either missing vertex; none had the highlight on the perimeter.
- 11,436 of the two-gap states already had all four corners occupied.

These observations suggest two lemmas that would settle the all-highlighted-corners case if proved for arbitrary odd rectangles:

**One-gap corner lemma.** If all but one perimeter vertex have been visited in a legal prefix, the missing vertex is a corner.

**Two-gap separation lemma.** If the unvisited perimeter vertices are exactly two consecutive vertices, the current highlight is not adjacent to either.

Indeed, the last move of a perimeter-covering play adds either one or two new perimeter vertices. The one-gap lemma would force a final single missing vertex to be a corner; but a highlighted corner cannot be added after both of its perimeter neighbours have already been visited. The two-gap lemma would prevent a final move adding the last two adjacent perimeter vertices.

At present these are **experimental conjectures**, not established lemmas. The 11-by-11 counts are a lead for proof, not evidence of universality. The most promising next step is to prove or falsify the two statements directly from the perimeter-interval invariant and the previous-turn legality rule, especially the geometry of the final boundary contact and its inward neighbours.

## Correction to earlier finite-search evidence

An earlier 64-bit alignment implementation scanned the low word with `__builtin_ctzll` even when the low word was zero and a new block anchor lay in a higher word. Calling `ctzll(0)` is undefined; the resulting false alignment could admit illegal moves. Independent replay rejected an earlier 7-by-11 candidate at move 17. The current search uses a 256-bit mask and iterates set bits safely. Do not rely on the earlier 7-by-11 candidate or any result derived from that defective alignment test.

## Next actions

1. Prove the one-gap corner lemma, or find a legal prefix with one missing noncorner perimeter cell.
2. Prove the two-gap separation lemma, or find a legal prefix with two consecutive missing perimeter cells and the highlight adjacent to one of them.
3. If both survive, combine them into a universal impossibility proof for odd-by-odd rectangles and formalize the local transition lemmas in Lean where practical.
4. If either fails, use the counterexample state as a seed for a constructive search on larger odd rectangles.
