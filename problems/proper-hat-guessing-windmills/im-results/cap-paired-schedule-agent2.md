# A uniform paired-group construction at the clique-windmill cap

**Agent 2, 2026-12-08; author-level companion.** For every r>=1,

    HG_P(W(r,m)) = 3r+1 if m >= ceil((3r+1)/2).

This improves the previous general sufficient m>=3r (or 3r+1 by parity); the existing A95 six-blade construction is better for r=4 alone.

## A single blade separates a K2,2 of designated center colors

Put q=3r+1. Let A={a,a'}, B={b,b'} be disjoint color pairs, with remaining neutral colors R. For any cross pair x in A,y in B, identify the common palette avoiding x,y with the same abstract palette P=R union {alpha,beta}: map A minus {x} to alpha and B minus {y} to beta. Its size is 3r-1.

There is a symmetric two-guess winning rule on the complete graph K_r with palette P and two distinct legal guesses per (r-1)-set context. Indeed form the bipartite graph between r-subsets of P and two copies of each (r-1)-subset of P, joined by containment. Both sides have degree 2r and equal size, so Hall gives a perfect matching. Each context gets its two distinct completion colors, and every r-set has exactly one selected correct guess among its r contexts.

For each context, order the two guesses so that first is never beta and second never alpha. This is possible because they are distinct: if first is beta or second alpha, swap; either swap resolves both restrictions. Under center x in A use the first guess, with the abstract mapping taking the other A color to alpha and any visible B color to beta; on a context with both B colors, use an arbitrary valid guess, since no such context is part of a cross-pair comparison. The first guess never beta, so its translation back to a real color is independent of which B color y is absent. Under center y in B use the second guess analogously, now mapping any visible A color to alpha. Both rules are well-defined with one guess per peripheral vertex. On every common peripheral tuple avoiding x,y, their combined hits are exactly those of the two-guess winning rule. Hence all four cross pairs in A x B are separated. Deleting vertices shows the same for K2,1 and K1,1: unused pair colors become ordinary palette colors for the relevant comparisons, and only the designated center states matter. Multiple disjoint such components can be realized on one blade since their center-state rules do not interact.

## Schedule

Partition q colors into g=ceil(q/2) groups of two, plus one singleton if q odd. Take the usual round-robin decomposition of the complete graph on the groups into g-1 perfect matchings if g even, or g near-perfect matchings with each group having exactly one bye if g odd. Every matched pair of groups is a K2,2 (or smaller), realizable simultaneously on a blade by the preceding construction. If g is even, add one final blade separating all within-group pairs. If g is odd, use the bye on its corresponding blade for the internal pair of that group. Thus g blades suffice to separate every pair of colors. The upper cap 3r+1 follows from the A11 common-palette count, so equality follows.

The construction uses only Hall's theorem and pair separation. For q=4 (r=1), the abstract palette has two colors and the same proof applies. This is a new uniform sufficient bound, not an optimal threshold claim. The A95 binary lower bound leaves a wide gap, and rank-four four-/five-blade questions remain open at this checkpoint.
