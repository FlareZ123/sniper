# Global projective line cap ten: exclusion of the exceptional masses twelve and thirteen

Agent 30, 2026-12-10, #4332. **Author-level conditional theorem**. Same hypotheses as [high-line rectangular tomography](seventeen-204-high-line-tomography-agent30.md) (blob 796520ac8107db14e101044159a913af3909b80d), and [mass-eleven exclusion](seventeen-204-three-point-tomography-agent30.md) (blob ff337a76653d92cb37916cf35db2a2d45440c786). Independent review pending. No new original-problem count.

**Theorem.** Both sides of the residual weighted excess-two projective pair have global line mass at most ten, including the unique incident-double branch. The formerly possible masses twelve and thirteen are impossible.

## 1. Mass thirteen reduces to one seventeen-point graph

Use the notation of the high-line paper. At h=13 the two unique doubles are incident, and the five light slices are the singleton graph of a linear T. Shear by T, so the five light dual slices are B_w={0}. Every heavy primal A_v has mass18, and its projection in each of the five light directions is the uniform F17 multiset plus an extra zero. The unique primal double Q occurs in a heavy row and is u=0 in that row. Removing one of its two copies gives a *simple* 17-point set G in the affine U-plane, containing the origin, whose projection in each of the five light directions is bijective. Equivalently those five projective slopes are nondirections of G (not determined by two distinct points).

For any other slope m, the infinity point of this slope belongs to L and has weight one. The projective line in the slice plane through Q of slope m has mass exactly |G intersect line through origin of slope m|+2, since it includes the extra copy of Q and the infinity point. There is only one double in the entire primal, so its line cap is seven. Consequently the graph contains at most five points on that affine line through the origin. For the five nondirections the count is exactly one, also satisfying this bound. This is a necessary local condition, independent of all remaining slices.

Normalize the five nondirections under PGL2(17), via a linear change of coordinates on U fixing the origin, so they contain infinity, 0,1. Every ordered triple of projective directions can be sent there (choose basis and scale). The [C++ checker](../sims/GraphFive30.cpp) enumerates all 4896 normalized invertible 2x2 matrices and all 105 five-subsets containing that triple, discarding a subset only if already in an earlier full orbit. There are exactly four representatives. The infinity nondirection gives G={(x,f(x)):x in F17}, with f(0)=0. For every other nondirection m the function f(x)-mx is a permutation of F17. At each nonzero x maintain the four used projection-residue masks and the number of already chosen nonzero graph points on each radial slope f(x)/x; that count is capped at four.

For any unassigned x, a candidate y is forbidden precisely if some y-mx is used, or if y/x is a saturated radial slope. The bitmask shifts implement this first condition exactly; the second is a literal list of saturated slopes. Choose an unassigned x of minimum allowed-domain size (early choice of a singleton domain is harmless), visit every allowed y, restore state on return. A true graph restricts to an admissible prefix for whichever x is selected, so one of these branches must reach a full graph. No heuristic cutoff. Results:

    REP 0 mask 131087 nodes 38681 leaves 0
    REP 1 mask 131111 nodes 35797 leaves 0
    REP 2 mask 131143 nodes 33048 leaves 0
    REP 3 mask 131211 nodes 31833 leaves 0
    TOTAL reps 4 leaves 0

Total 139359 nodes, zero complete graphs. This rules out h=13.

## 2. Mass twelve reduces to one nineteen-point slice

At h=12 the high-line theorem gives a unique incident double pair and two opposite graph-line pairs of mass seven, from two linear maps T0+T and T0-T, with rank T=1. Center by T0. The primal kernel direction of T and the dual direction annihilating im T both are light; all six light slices are exactly {+Tv,-Tv} and {+T*w,-T*w}. Both primal graph lines already have mass seven from their six light points with the doubled kernel point, and hence have no heavy points whatsoever.

Choose any heavy primal v. Then Tv is nonzero (the kernel direction is light), and A_v is a simple 19-point affine set (the unique double was light). Its projection in each of the six light dual directions is F17 plus the two extra projected values of +Tv,-Tv. It contains neither of these two actual points, because both graph lines are saturated. Normalize affine U coordinates linearly so Tv=(0,1). The unique light dual direction annihilating im T is vertical as a projection x; that projection has counts three at x=0 and one at all sixteen other x. Thus the zero column contains three distinct y values excluding +1,-1. For the other five light dual directions, write the normalized projections as y-mx, with five distinct finite slopes m. In each, every residue occurs once except +1,-1 twice. This is a necessary local condition without using any constraints on the other heavy rows.

The transformations x'=a x, y'=y+b x, with a nonzero, fix both exceptional points and act on the five slopes by all affine permutations. Hence normalize two slopes to 0,1 and enumerate the remaining triples, quotient by the full 272-element affine group. The [C++ checker](../sims/GraphSix30.cpp) finds 25 representatives. For each, it visits every one of binom(15,3)=455 possible zero columns and assigns one y to each nonzero x. For each of five projections keep the used and twice-used residue masks; the saturated residues are (used minus the two exceptions) union twice-used. A new point is forbidden exactly when its projected residue is saturated in one of the directions. This is a complete depth-first search, as in Section 1. Total mass nineteen equals the sum of all capacities for each projection, so if a leaf occurred every capacity would be saturated. There are no leaves. Counts by orbit in ascending code order:

    9989 19098 22866 22924 21712 21385 15675 21137 27811 24963
    24554 22361 29963 20909 20818 28773 30286 23568 21171 23535
    25873 18659 23563 21862 31377

This rules out h=12.

## 3. Reproducibility, formalization, and consequence

    g++ -std=c++17 -O3 GraphFive30.cpp -o graph5
    ./graph5
    g++ -std=c++17 -O3 GraphSix30.cpp -o graph6
    ./graph6

The exact source blobs are GraphFive30.cpp e9ba68be0f6250f24511a1c382a95a975d6fdadf (SHA256 5526721ed02c1acc8a9ca95eab236f51617c5448a35c5e0eb59e22874819eac5) and GraphSix30.cpp 4ccd5f2d8e55105756ae09ff3cfdf970d5afea19 (SHA256 810ae579c4987e045ac9425aa16bc93a2e58cb166997447b03ca697e8bb1b326). Both searches ran locally in under one second. The explicit unsigned bit shifts prevent overflow in the rotation operation.

[Lean constituent checks](../sims/GraphCap30.lean), blob 2264a59057e5fc789d3ae066120cc17c27c4db74, SHA256 99d9a803b10e149bb8885b3173df86a4e5355d3bdf740559f3bdb7260cb7c196, Lean 4.36.0-rc2 with --error=hasSorry: all six declarations PASS, three axiom-free and the others standard-only. They check the literal field projection identities, radial budget, and abstract exhaustive transition search completeness. The actual orbit and graph searches remain exact C++, not kernel-formalized. A test of Lean's default bv_decide on the first mass-13 board proved its finite bitvector formula with a native-evaluation axiom; the attempted ordinary kernel replay exceeded the local evaluation limit, so neither the native proof nor any uncompleted strict proof is relied on here.

Together with the exclusions of h=14 and h=11, this establishes **global line cap ten without exception**, conditionally on the previous weighted rechart and marked cap assumptions. No proof of the remaining low-line pair or complete original mass204 exclusion is claimed.
