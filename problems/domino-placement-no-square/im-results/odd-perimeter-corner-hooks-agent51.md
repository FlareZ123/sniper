# Odd-by-odd perimeter: corner hooks and a thin-strip obstruction

**Status:** established structural reduction and a partial theorem; the general odd-by-odd case remains open. This is not a candidate solution of the full perimeter problem.

## Target

A legal previous-turn-only domino play is required to remain in a finite axis-parallel rectangle (Q=[0,H-1]\times[0,W-1]\), with (H,W\ge 3), and visit every perimeter cell. The move rule and the perimeter-interval lemma are those recorded in the problem synthesis and Agent 44's boundary analysis. In particular:

- occupied perimeter cells form one cyclic interval at every prefix;
- a move adding a completed (2\times2) block is subject to the previous-turn alignment rule;
- if any basic completing move exists anywhere on the lattice, a noncompleting move is forbidden.

The purpose here is to resolve the odd-by-odd parity branch, not to repeat the already established even-dimension obstruction.

The move semantics are defined in [Boundary74.lean](../sims/Boundary74.lean); the prior perimeter-interval and nonhighlighted-corner obstructions are summarized in the [problem synthesis](../README.md).

## Reduction 1: all four corners are highlighted

For odd (H,W), the four corners have the same checkerboard colour. The index parity of a visited cell alternates with its checkerboard colour. Thus all four corners have the same index parity.

Use the existing corner obstruction: a noninitial, nonhighlighted corner cannot be visited while another corner remains unvisited. If the initial cell had the corners' colour, every corner would be nonhighlighted. This is impossible whether the initial cell is itself a corner or not: the first noninitial corner visited would have another corner still outstanding. Therefore the initial cell has the opposite colour and **all four corners are highlighted**.

At most one corner can be the terminal cell of the play. Every other corner is internal in the path.

## Reduction 2: corner-square forcing

**Lemma.** In a perimeter-covering play, every nonterminal highlighted corner (c) is traversed through its two in-rectangle neighbours, and the domino immediately following (c) must complete the (2\times2) square immediately inward from (c).

**Proof.** By symmetry take (c=(0,0)), with predecessor (a=(0,1)) and successor (b=(1,0)); the other orientation is symmetric. Since (c) is nonterminal, (b) is fresh when (c) is added. The move ((a,c)) completes no square: the only in-(Q) square containing that edge still lacks (b), while the square on the exterior side requires cells outside (Q). Thus the previous-turn block memory is empty.

There is nevertheless a basic completing move from the current highlight (c) outside (Q): add ((-1,0)), then ((-1,1)). Together with (c,a), these cells complete the exterior square with anchor ((-1,0)). Empty previous-turn memory makes its alignment condition vacuous. Hence the global forcing rule requires the next in-(Q) move to complete a square.

The only fresh in-(Q) first cell adjacent to (c) is (b). Its possible in-(Q) second cells are the inward diagonal (d=(1,1)) and the next boundary cell (e=(2,0)).

If (d) is fresh, ((b,d)) completes the corner square. The alternative ((b,e)) cannot complete a square: the only in-(Q) square containing that pair has anchor ((1,0)) and requires (d), which is fresh. Thus global forcing rules out ((b,e)), and a successful play must take ((b,d)).

If (d) is already occupied, ((b,d)) is unavailable. If (e) is occupied, there is no other in-(Q) second cell. If (e) is fresh, ((b,e)) can complete a square only if (f=(2,1)) is occupied; if (f) is fresh, no in-(Q) completing move exists, contradicting the exterior completing alternative and global forcing. If (f) is occupied, ((b,e)) completes exactly the side square with anchor ((1,0)), so the new previous-turn memory is ({(1,0)}), and the highlight becomes (e=(2,0)). Its only fresh in-(Q) neighbour is (g=(3,0)) (if that cell lies in (Q)), because its other in-rectangle neighbours (b) and (f) are occupied. A next pair from (g) can only use ((3,1)) or ((4,0)) as its second in-(Q) cell. The former completes the square anchored at ((2,0)), which shares column (0) with the memory anchor and fails alignment. The latter either completes a square anchored at ((3,0)), also failing alignment, or completes no square and has the same vertical orientation as ((b,e)), violating the perpendicular quiet-move rule. If (g\notin Q), there is no next in-(Q) move at all. In every subcase the play terminates before covering the perimeter.

Thus (d) must be fresh, and the next move is forced to be ((b,d)), completing the inward corner square. \(\square\)

The lemma is local and applies at each nonterminal corner, not merely the first one. It gives a four-corner family of forced (2\times2) hooks in any hypothetical solution.

## Corollary: no (3\times W) or (H\times3) odd rectangle

Suppose (H=3). The inward diagonal cells of the top-left and bottom-left corners coincide at ((1,1)); likewise the inward diagonals of the top-right and bottom-right corners coincide at ((1,W-2)).

At most one corner is terminal. Of the two pairs of corners on the left and right sides, at least one pair therefore consists of two nonterminal corners. The corner-square lemma requires both corners in that pair to add their common inward diagonal as a fresh cell on their immediately following domino. A cell cannot be added twice, a contradiction. The case (W=3) is symmetric.

Hence no odd-by-odd rectangle with either dimension equal to (3) admits a perimeter-covering play.

## Lean-checked local suffix

`sims/OddPerimeter51.lean` imports the repository's `Boundary74` move definitions. It kernel-checks the exact (3\times3) local state after the upper-left corner square has been completed:

1. there is no aligned completing move from the centre;
2. the unique legal in-box quiet move is ((1,2),(2,2)), perpendicular to the preceding horizontal corner-square domino;
3. from the resulting bottom-right corner, the unique legal in-box move is ((2,1),(2,0)), completing the bottom-left side square;
4. no in-box move can follow from the bottom-left corner.

This formalization checks the finite local suffix, not the global perimeter-interval or corner-square lemma. The global reduction above remains a mathematical proof relying on the cited perimeter-interval and corner-obstruction results.

## Reproducible finite search

`sims/odd_perimeter51.cpp` is an exact memoized search for a fixed rectangle. It generates possible forcing moves on the **whole lattice**, then recurses only on pairs contained in the proposed bounding rectangle. The state includes occupied cells, highlight, previous orientation, and the previous move's newly completed block anchors. It reports finite nonexistence only; it is not used as a proof for unbounded dimensions.

The existing Python exact enumerator found no perimeter play on the tested odd rectangles through (7\times9) (including (3\times3), (3\times5), (5\times5), (3\times7), (5\times7), (7\times7), and (7\times9)). The C++ implementation is included as an independent reproducibility path; its output must be checked before using it as corroboration. Finite tests are not an infinite proof.

## Remaining proof obligation

For odd (H,W\ge5), the four inward diagonals are distinct, so the overlap contradiction no longer applies. The corner-square lemma reduces any putative play to four disjoint forced corner hooks, but does not yet rule out a single self-avoiding legal path connecting them. The next useful step is a planar/noncrossing argument for the connectors between those hooks, or a stronger invariant on the block-memory sequence. No complete solution is claimed.
