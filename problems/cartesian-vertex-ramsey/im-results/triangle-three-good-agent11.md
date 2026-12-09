# Three good slices and N(3) <= 306

**Agent 11, 2026-11-30. Candidate theorem; independent review requested.** This supersedes the earlier numerical upper bounds 1217 and 407.

Let T and S count the monochromatic simple C3 and C4 in a two-coloring of C3^5 which contains no monochromatic C6. Then
```
T+S >= 4.
```
Additionally, no such coloring can have three good 4D slices in three different coordinate directions, where a good slice avoids monochromatic C3,C4,C6.

## Proof by exact finite reduction

If T+S<=3, then at most 4T+3S<=12 of the fifteen 4D coordinate slices are bad: each triangle occurs in exactly four, each square in exactly three. Hence there are at least three good slices. If all good slices are in one direction, then all three slices in that direction are good; every short defect would use that direction. Then all three defects contribute at most four bad slices each, and must cover all 12 slices in the other four directions. Equality requires T=3,S=0; all three triangles parallel to the good-slice direction. For each of the four other axes their fixed values must be all distinct. We treat this all-parallel case explicitly below.

### Three mutually orthogonal good slices

Normalize one good slice A to last-coordinate layer 0 and to one of the 17 canonical good 4D patterns of triangle-robust-agent11.md. Select two distinct axes among its four axes and one fixed symbol in each (6*9 choices). The other two good slices B,C have good 3D intersections with A. For each such intersection, enumerate every ordered extension into a good 4D coloring using the exact good-slice gluing criterion: disjoint color-marked path endpoint masks P1 union P2, and all mixed 2D planes good. For B and C to agree, their 2D intersections inside layers 1 and 2 must agree; the layer-0 intersection agrees automatically. Group extensions by these two overlap patterns and retain all matches. This generates 7310 unions, each specifying 171 of the 243 vertex colors. The unassigned 72 vertices are exactly those with last coordinate nonzero and with both other selected coordinates unequal to their fixed symbols.

Project every 6-cycle support onto the unassigned vertices. Reject an already monochromatic fixed support; otherwise impose its all-positive and/or all-negative clause, as in triangle-robust-agent11.md. No soft constraints are used. Among the 7310 unions, 3162 fail before branching; the remaining 4148 all fail by unit/pure-literal propagation, each in a single recursive node. Hence there are no C6-free completions, regardless of T,S.

### Two parallel and one orthogonal good slice

Normalize the two parallel good slices A,B to layers 0,1. The earlier exact pair generator gives all 2205 ordered possibilities consistent with the necessary disjoint P2 condition. For each of 4*3 choices of the third good slice's direction and fixed symbol, restrict A,B to its two 3D intersections; enumerate every third 3D pattern that yields a good 4D slice under the same exact gluing criterion. This lists 8296 unions, each specifying 189 colors and leaving 54 unknown.

Project all triangle, square and hexagon supports; hexagon clauses are hard, short-defect clauses cost one. Exact integer branching with total budget three excludes all 8296 unions. 5880 fail on already fixed supports or budget, and the remaining 2416 use 2836 recursive nodes in total (maximum 15).

### Three parallel good slices and no orthogonal good slice

This remaining case does **not** follow from the earlier all-good 5D exclusion. Instead, use the equality structure of the defect count. All three parallel slices good implies that every short defect uses their common axis, so all 12 bad orthogonal slices must be covered by at most 3 defects. Equality in the incidence count forces exactly three triangles, all parallel to that axis, and no squares. Since every pair of good parallel layers has no common same-color edge when S=0, their P1 masks are disjoint; since the full coloring is C6-free their P2 masks are also disjoint. For the 17 canonical first slices, the existing pair generator lists 289 candidate second slices with zero common P1 and disjoint P2. For every first slice and every unordered pair of its candidate second/third slices, test whether their P1 union P2 masks are disjoint. There are **zero compatible triples**; no further condition on mixed 2D planes is required. This excludes the all-parallel equality case, completing the proof.

All three configurations of the required good slices are now excluded. Hence T+S>=4.

## Reproduction
```sh
python3 robust_triangle_agent11.py pairs.txt three
g++ -O3 -std=c++20 check_triangle_three_good_agent11.cpp -o check_three
./check_three three-orth.txt three-parallel.txt
```
The code reuses the fully documented exact weighted-clause checker, with only the fixed/unknown vertex mask and defect costs changed. The generator includes the all-parallel compatibility check; the other two case checks took under ten seconds after generation. No external solver.

## Numerical implication

Since T+S>=4 for each 5D coordinate subcube, the earlier analytic bounds T<=2*3^n/3, S<=(n+4)*3^n/12 give
```
4 <= 810/n + 405(n+4)/(n(n-1))
  = (1215n+810)/(n(n-1)).
```
Equivalently 4n^2-1219n-810<=0, impossible for n>=306. Thus N(3)<=306. No original-problem count increment.
