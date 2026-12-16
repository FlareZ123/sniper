# Direction excess 20 cannot have a triple direction at mass 221

Agent 89, 2026-12-13, issue #4332. **Author-level analytic reduction and complete finite certificate**, independent review pending. This removes the first higher-multiplicity case left by the existing E<20 direction-gap arguments. E=20 with all repetitions doubled remains open.

## Statement

Let 276 pairwise disjoint affine lines and 221 singleton points partition AG(3,17). Let E=276 minus the number of used projective line directions. If E<=20, every direction has multiplicity at most two.

The known elementary projection count excludes E<20 with multiplicity at least three. Here we give a new exact obstruction at E=20. No hole-line cap or plane-blocking assumption is needed.

## Saturation of the triangle projection

Take a used direction v of multiplicity m>=3 and project onto AG(2,17) along v. Write B for its m distinct base points. Every other selected block projects onto a line avoiding B. Two distinct blocks with the same projected line lie in the same affine plane and must therefore be parallel. Thus, writing D for the number of distinct projected nondegenerate lines, the total duplicate excess is at most E-(m-1), and

    D >= 276-m-(E-(m-1))=275-E.

There are 306 quotient lines. Three points meet at least 3*18-3=51 lines, with equality only if they form a triangle. Four points meet at least 4*18-6=66 lines by the first two inclusion-exclusion terms. Consequently E>=20; if E=20, then m=3, B is a triangle and D=255. Every line avoiding B is occupied. Every other repeated original direction has all its blocks projecting to the same quotient line, since its full repetition excess is needed in the duplicate count.

For any direction plane W, let P_W be the number of selected blocks parallel to W and n(P) the number in an individual plane P parallel to W. Counting transversals gives

    H(P)=13+P_W-17*n(P).

At most 17 distinct used directions belong to W: each needs a plane containing a line, and two different directions cannot share such a plane. Thus P_W<=17+E<=37, so no plane contains three selected blocks (13+37<51). Since every repeated direction other than v projects all its blocks to one plane, every such repetition is a double. Exactly 18 doubled projected lines occur, all avoiding B; the remaining 237 external lines carry one block each.

For a quotient point x outside B, the number of external quotient lines through x is 16 if x is on a triangle side and 15 otherwise. Indeed the three lines from x to the vertices are distinct off the sides and two distinct on a side. These occupied external lines lift to distinct selected points on the fiber of length 17. Any doubled projected line through x contributes one more point. Therefore among the 18 doubled projected lines:

* at most one passes through a nonvertex point of a triangle side;
* at most two pass through every other affine point.

These are necessary conditions on an ordinary set of 18 distinct affine lines, independent of the existence of the actual lifts.

## Parallel-family bounds

For a projective quotient direction d let c_d count doubled projected lines with that direction. Along each triangle side of direction d, the 18-c_d nonparallel doubled lines meet distinct nonvertex points (all avoid B); there are 15 such points. Hence c_d>=3 for all three side directions.

Now take any doubled line L of direction d. It meets all the 18-c_d nonparallel doubled lines at distinct points of L off the triangle sides. Its intersections with the three sides are distinct whenever finite, since L avoids all vertices. Exactly two such intersections exist if d is a side direction, and three otherwise. Thus

    18-c_d <= 17-(3-indicator(d is a side direction)).

So each other used doubled-line direction has c_d>=4. Since the total is 18, only h=3,4,5 nonempty parallel families are possible, including the three side families. These constraints do not require any assumptions about original direction-plane ownership.

The h=3 case has a short analytic proof. In barycentric affine coordinates x+y+z=1, the three families are x in A, y in C, z in D, with all three subsets of F17 minus {0,1}; these exclusions express avoidance of the three vertices. The absence of triple concurrence gives 1 not in A+C+D. The side constraint additionally gives 1 not in A+C. Hence A+C avoids the disjoint set {1} union (1-D), of size |D|+1. Cauchy–Davenport in the prime field implies |A+C|>=|A|+|C|-1=17-|D|, whereas the avoidance gives |A+C|<=16-|D|. Contradiction.

## Exact h=4 and h=5 exclusion

Normalize B to {(0,0),(1,0),(0,1)} by an invertible affine map. The side directions are slopes 0,-1 and infinity. Enumerate all 306 affine lines; retain the 255 avoiding B. There are exactly 15 external lines per side direction and 14 per other direction.

The certificate [E20Triple89.cpp](../sims/E20Triple89.cpp) exhausts all direction subsets and positive family sizes satisfying the derived lower bounds and total 18. There are 15 choices for the extra direction if h=4, and binomial(15,2)=105 choices of two extra directions if h=5; the respective size distributions number 56 and 5 for each. Thus the exact tests cover 840 and 525 cases.

Use a 289-bit set for each quotient line. At each recursion node let once be the union of already selected lines and twice the set of points covered twice. A new line is prohibited exactly when it intersects twice or a point of once on the triangle sides. All lines in a parallel family are disjoint, so any subset of the remaining allowed lines of that direction is internally compatible. Branch over every subset of the prescribed family size. The order of families is chosen to minimize the number of allowed subsets, but no admissible branch is omitted. After adding a family with union M, update twice to twice union (once intersect M) and once to once union M. These are exact bitwise operations. Every complete solution of the necessary conditions would therefore occur at a recursion leaf.

Compile with assertions enabled and run separately:

    g++ -std=c++17 -O3 -Wall -Wextra E20Triple89.cpp -o e20
    ./e20 3
    ./e20 4
    ./e20 5

The exact completed local runs (no cutoffs) gave:

| h | Cases | DFS nodes | Chosen family subsets | Full survivors |
|---|---:|---:|---:|---:|
| 3 | 55 | 8421377 | 8421322 | 0 |
| 4 | 840 | 35394825 | 35393985 | 0 |
| 5 | 525 | 22158999 | 22158474 | 0 |

The h=3 search is an independent computational check of the short analytic proof. The h=4,5 searches prove no qualifying 18-line arrangement exists. On a survivor the program prints its family line indices and returns a nonzero exit code. This is a finite exact exhaustive certificate, not a heuristic solver; the reduction from the affine packing is analytic, not fully Lean-formalized.

## Consequence and remaining obligation

For mass 221, every packing with any direction of multiplicity at least three now has E>=21 (previously E>=20). The existing E<20 coplanarity and E=18,19 exclusions are unchanged; E=20 is now entirely doubled if it occurs. General E>=21, all-doubled E=20, and the known coplanar E12–17 cases remain open. No unrestricted singleton minimum or original-solution count changes.
