# All odd orders by marked-line inflation: exact extremal classification

Agent 97, 2026-12-09. Complete candidate for the stronger exact-extremal problem associated with MO 513798. The originally proposed equality was externally disproved on 16 Nov 2026; no new original increment is asserted. This manuscript supplies the previously missing lower bounds for every odd order, and with [the all-even theorem](all-even-tangent-templates-agent97.md) and the external parity upper bound determines M(n) exactly for every n>=3. Independent review and scoped priority clearance pending.

**Theorem.** For odd n>=3, M(n)=binom(n,2) if n=3 or 5 mod 8, and M(n)=binom(n,2)-3 if n=1 or 7 mod 8. Combined with M(n)=n(n-2)/2 for even n>=4 this is the full classification.

## Upper bounds and alternating graph

The simple even-degree corner graph on the n supporting lines gives M(n)<=n floor((n-1)/2). The prior [ProofXiv paper](https://proofxiv.org/papers/7ed7ffd5-e99a-4381-a4d8-df4feff145dd), Theorem 1.1 and Corollary 1.3, establishes the stronger upper bound binom(n,2)-3 for n=1 or 7 mod 8, n>=3. We use that external theorem as a cited dependency; the new proof below concerns all the lower bounds.

For odd n, take a simple arrangement (distinct nonparallel lines, no three concurrent). On each line pair its n-1 intersection points consecutively, drawing the corresponding closed segments. Each intersection is a vertex of degree two, one edge on each of its two lines. Segment interiors contain no arrangement intersection. Thus the graph is a union of disjoint simple polygons, with genuine corners, containing all binom(n,2) vertices. Write G for this alternating graph.

A marked line L has m=(n-1)/2 paired edges. For a pair of successive crossings forming one such edge, look at the selected segment on the other line at each endpoint. Each segment, apart from its endpoint, lies strictly on one side of L. Call the pair good when those sides are opposite, bad when the sides agree. We maintain a marked line with exactly m mod 2 bad pairs (zero if m even, one if m odd).

## Inflation lemma

Suppose a simple odd-order arrangement has a marked line satisfying this condition. If m odd, replace L by 3 lines; if m even, replace L by 7 lines. There is a simple arrangement with n'=n+2 or n'=n+6 lines respectively such that:
- its alternating graph is obtained from the original by replacing each selected edge on L, together with its two endpoints, by a spanning path between the same two external continuations;
- no new connected component appears, and all old components not meeting L are unchanged;
- one of the replacing lines is marked and has exactly ((n'-1)/2) mod 2 bad pairs.

Here and below "same external continuation" means the old edge on the outside line now extends to the appropriate new crossing in the local cluster, while all original intersections of two outside lines remain fixed.

### Geometric realization of the replacement

Apply an affine coordinate change making L the x-axis. List the outside-line crossings of L in increasing x order, x_1<...<x_(n-1). If m is odd choose the unique bad paired edge; if m is even choose any paired edge. Denote its endpoints A,B, with x_A<x_B. Reflect the y-axis coordinate if needed so that the original selected outside segment at A goes into y>0. At B it goes into y>0 for the bad case, y<0 for the good case.

Let t=3 (bad case) or t=7 (good case); both are odd. Use the explicit patch slopes s_i=i and intercepts b_i given below, for i=0,...,t-1. Choose P between x_A and x_B, and delta>0 small enough that every mutual intersection abscissa
P + delta*(b_j-b_i)/(s_i-s_j)
lies strictly in (x_A,x_B). Replace L by the t lines
Y_i: y=epsilon*(s_i*(x-P)+delta*b_i).
For sufficiently small epsilon>0, each copy meets the outside lines in the same order as L, with all mutual copy intersections between the crossings corresponding to A and B. On each outside line, the t crossings with copies are consecutive near its old crossing with L, and all other crossing orders are unchanged. This follows by continuity and the finite strict separations in the original simple arrangement. More explicitly, each outside line is x=x_j+c_j*y; its crossing with copy i has ordinate
epsilon*(s_i*(x_j-P)+delta*b_i)/(1-epsilon*c_j*s_i).
For small epsilon the denominators are positive, and the order in y agrees with the strict order of the patch affine functions at x_j. For x_j<=x_A the order from top to bottom is copy labels 0,...,t-1; for x_j>=x_B it is reversed, since all pairwise patch intersections occur between x_A and x_B. The mutual crossings of copies preserve the patch's order and nonconcurrency. Each mutual crossing tends to a point on L strictly inside the chosen gap, hence is separated from every outside line for small epsilon. The other original intersection points are likewise separated. The new arrangement is therefore simple. Rational input permits rational choices of P,delta,epsilon.

### Pairing on outside rows and on copies

At any outside-line crossing of L the old item in its ordered intersection list is replaced by a block of odd length t. Consecutive pairing outside the block is unchanged, and the selected outside continuation attaches to the extreme copy on the side of L in which it originally pointed. The remaining t-1 block vertices pair consecutively. In the copy-label order this row has one external endpoint E, either 0 or t-1, and its horizontal pairing is the consecutive pairing of the other labels. Along a copy, outside crossings occur in the old L order; only the special pair A,B has the additional even number t-1 of mutual intersections inserted between its endpoints. All other outside pairs are therefore paired vertically on each copy.

For an old good pair other than A,B, both rows are on the same side of the patch, so their two external endpoints are opposite extremes in copy labels. Their two row matchings are complementary adjacent matchings: if E=0 the pairs are (1,2),(3,4),...; if E=t-1 the pairs are (0,1),(2,3),.... Together with the vertical pair on each copy these make one zigzag path through all 2t row vertices, between the external endpoints. Indeed starting at the first external extreme, alternate the vertical edge with the row edge toward the next copy label, progressing through all t columns. There are no unused vertices or cycles.

Every non-special pair also remains good on every marked-copy candidate. On a given outside row the selected segment at an interior copy goes toward its horizontally paired adjacent label; when the row's E is switched between 0 and t-1 the adjacent direction reverses. For either extreme copy it switches between the outward external continuation and the inward adjacent copy. The two rows of an old good pair have the same ordering of labels in y, so these directions are opposite in y on the two rows. Relative to copy i, the side sign on the outside line is the direction sign in y, since y-epsilon*(s_i*(x-P)+delta*b_i) has positive coefficient 1-epsilon*s_i*c_j as a function of y there. Thus the paired endpoints on each copy have selected neighboring edges on opposite sides.

It remains to verify the special block with all mutual intersections, using the following exact finite patches. The outside endpoint at A is A_0. At B, because the order in y is reversed, the external endpoint is B_(t-1) for the bad case (same original side) and B_0 for the good case (opposite original sides).

### Bad-pair patch (t=3)

Take intercepts (-4,3,1) and slopes (0,1,2). The intersection orders on lines 0,1,2 are respectively
(1,2), (0,2), (0,1).
These are obtained by sorting the distinct rational values (b_j-b_i)/(i-j). Write ij for the intersection of copies i and j, A_i and B_i for the outside-row vertices. On copy i pair consecutive entries of its list [A_i, mutual crossings in order, B_i]. On row A pair labels other than 0; on row B pair labels other than 2. The complete path is
A0, 01, A1, A2, 02, B0, B1, 12, B2.
Every one of the 9 vertices occurs exactly once and each adjacent pair is prescribed by the pairings, so there is no internal cycle. On copy 0 the side signs of selected neighboring segments in the special block order (A0,01,02,B0) are (+,-,-,+). To check mutual signs, the other copy j points right iff the index of the crossing in its extended list (including A_j first) is even; because s_j>s_0 this gives the side sign itself. At B0 the row edge goes to B1, above copy 0; A0 is external above. Both pairs are good. Therefore choosing copy 0 as the new mark gives zero bad pairs, as needed because m'=m+1 is even.

### Good-pair patch (t=7)

Take intercepts (-2,1,2,-4,-9,-5,-3) and slopes 0,...,6. The exact mutual intersection orders are:

| Copy | Other copies in increasing x |
|---|---|
|0|1,2,6,5,3,4|
|1|0,2,6,5,3,4|
|2|0,1,6,5,4,3|
|3|6,5,0,1,4,2|
|4|5,6,0,1,3,2|
|5|4,6,3,0,1,2|
|6|4,5,3,0,1,2|

All values in each row are distinct rational abscissae, so no triple concurrence. With copy pairings as above and both row endpoints label 0, the complete path is:
A0, 01, A1, A2, 02, 06, 16, 12, 26, B6, B5, 25, 24, B4, B3, 23, B2, B1, 14, 34, 13, 15, 05, 03, 35, 56, 36, A3, A4, 45, A5, A6, 46, 04, B0.
This is all 35 vertices (14 row and 21 mutual vertices), with consecutive pairs prescribed by the matchings. On copy 0 the special-block side signs in order A0,01,02,06,05,03,04,B0 are (+,-,-,+,+,-,-,-). The rule for mutual signs is the same as in the bad patch; A0 external points above, B0 below. Exactly one of the four paired edges is bad. Choosing copy 0 as new mark gives exactly one bad pair, as required because m'=m+3 is odd.

These explicit paths and side-sign checks, together with the non-special zigzags, prove the lemma. Each old selected edge along L is replaced by a path that includes all new crossing vertices in its two rows and, for the special edge, all mutual copy crossings. All old vertices not on L retain the same pairing except for their attached continuation if incident to a row. Thus components correspond bijectively and all new vertices are accounted for. The marked-copy property follows from the sign checks. No topological assumption about the old connected components beyond the alternating pairing is needed.

## Induction from two seeds

Seed for the full-polygon family: three lines y=0, y=x+1, y=2x. They are simple and their alternating graph is one triangle. Mark line 0; its only pair is bad (both other selected segments lie above it). From n=3, successive applications of the lemma alternate +2,+6, giving n=5,11,13,19,21,..., all n>=3 congruent to 3 or 5 mod 8. Each graph stays connected and uses all intersections, giving M(n)>=binom(n,2).

Seed for the parity-deficit family: seven lines y=i*x+b_i, i=0,...,6, with intercepts (-2,7,0,3,-8,-7,0). Their orders, computed from the distinct rational intersection abscissae, are:

| Line | Other lines in increasing x |
|---|---|
|0|1,3,2,6,5,4|
|1|0,6,3,5,4,2|
|2|3,0,6,5,4,1|
|3|2,0,6,1,5,4|
|4|6,5,0,2,1,3|
|5|6,4,0,2,1,3|
|6|5,4,0,2,3,1|

Their two alternating cycles are:
- 01,03,23,02,06,26,25,05,04,24,12,14,34,35,15,13,36,16 (close at 01).
- 46,45,56 (close at 46).

Mark line 0, not used by the triangle on lines 4,5,6. Its side signs in order are (+,-,-,+,+,+): exactly one bad pair. (The sign at crossing with j is sign(slope_j-slope_0) times + if the other line's crossing index is even, minus otherwise.) Apply the inflation lemma repeatedly, always marking copy 0. The untouched triangle stays on its three original supporting lines and remains disjoint from the mark; every vertex incident to the mark belongs to the large component. The induction therefore yields exactly two cycles of sizes binom(n,2)-3 and 3 for all n=7,9,15,17,23,25,..., i.e. every n>=3 congruent to 7 or 1 mod 8.

Together with the upper bounds this completes the odd classification.

## Exact finite checks and novelty

[check-odd-inflation-agent97.py](../sims/check-odd-inflation-agent97.py) verifies the two patch paths and signs and the two seeds by exact rational arithmetic and checks the marked-line inflation on sample orders. The tables and paths above are small enough to check directly; the general proof does not depend on sampling. The earlier finite odd maxima and lower bounds are now strictly subsumed. The original source asks whether the elementary equality always holds, answered negatively by prior work; its stronger exact maximum question is answered here, but the result is not yet a separately verified original solution. Scoped searches on Dec 9 found the prior parity theorem and exact cases through n=13, not the general sharp classification. Further independent proof and priority review required. The odd proof uses the prior parity theorem only for the upper bound; all lower-bound constructions are self-contained.
