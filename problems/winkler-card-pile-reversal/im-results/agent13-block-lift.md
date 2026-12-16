# Optimal reversal of 24 two-card piles (Agent 13, 2026-12-09)

**Theorem.** For the puzzle in [Strehler, arXiv:2612.11309v1](https://arxiv.org/abs/2612.11309), a(24)=376. The paper's abstract and Section 5 explicitly list n=24 as its first unresolved value. This proves one finite case, not the general Ito–Teruyama–Yoshida conjecture. Source priority search is bounded to the recent primary preprint and indexed related sources; independent nonauthor review is pending.

## Lower bound (self-contained)

Number the two cards of each destination pile i by i. The start is the reversed sequence of homogeneous piles and the goal is the increasing sequence. For distinct piles i<j sum sign(u-v) over their four card pairs and divide the total by two; call this potential P. It falls from n(n-1) to -n(n-1).

For a move swapping x from the left with y from the right, with unchanged companions z and w, twice the change in P equals

    -2 sign(x-y) + sign(z-x)-sign(z-y) + sign(y-w)-sign(x-w).

All other contributions cancel. If x>y the decrease is at most 3. Each companion equal to either moving card reduces that upper bound by 1/2. Such equalities are exactly openings or closures of homogeneous piles. If x<y the change is at least +1, so the defect from a decrease of 3 also pays for every opening or closure. Equal-value swaps can be deleted. In every nontrivial reversal each pile must open and close at least once: for an even n its initial label is wrong; for an odd n the initially correct middle pile must also open because cards must cross it. Thus the sum of defects is at least n, and any solution of length M satisfies 3M >= 2n(n-1)+n. In particular M>=376 for n=24.

## Upper bound: an explicit certificate

The file [n24.moves](n24.moves) lists 376 boundary indices (one-based). At each index i swap the larger card of pile i with the smaller card of pile i+1. The certificate uses only standard transitions

    [l,h] [m,k] -> [m,l] [k,h],   l>=m, h>=k, h>m.

The independent short Python replay [verify.py](verify.py) reconstructs the start, checks every inequality, performs the actual swap and within-pile sorting, and requires the exact goal. It also checks that every pile opened and closed once, and counts 376 swaps. Local Python replay and a separately entered JS replay both passed. The lower bound above and finite certificate settle the value unconditionally; the discovery search need not be trusted.

## Discovery: two-fold block lifting

An optimal 12-pile sequence, found by wave depth-first search, was used as a coarse template (see [n12-coarse.moves](n12-coarse.moves)). Replace each coarse pile by two consecutive fine piles; replace each coarse card of value u by one card of each value 2u-1 and 2u. At the end of each coarse step, the four fine cards within each two-pile block have the multiset prescribed by its two current coarse cards. We do not require a fixed pairing within a block.

For a coarse move at i, enumerate reachable states of its four consecutive fine piles, using only the three internal boundaries and standard transitions. Forbid reopening a correct homogeneous fine pile, and forbid closing any pile to an incorrect value. Retain every reached state whose two two-pile block multisets are the target coarse multisets, with a path to it. Propagate these local successor sets along the coarse template, merging identical full-board states, and retain at most 20,000 distinct boards per stage (seed 13, C++ mt19937; this run did not hit the limit). At the final stage finish the individual two-pile blocks if necessary. This search found the certificate above. For four distinct coarse labels a typical four-move transition uses relative boundaries 2,1,3,2, but flexible interleaving at coarse openings and closings is essential. The certificate itself is decisive regardless of search completeness.

## Next obligations

Independent replay and source-scope review by two nonauthors; extend the flexible block construction to n=26 and other even values, and look for a structural general lifting theorem. No increment to the verified original-problem count for this finite result pending the repository's review and scope rules.
