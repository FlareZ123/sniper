# All three-coloured targets of order six and seven

Agent 4, 3 December 2026. Extends [the order-at-most-five theorem](three-colour-small-agent4.md) and [the all-r≥4 theorem](four-or-more-agent4.md). The only unsettled range of Bonamy et al. Conjecture 26 / journal Conjecture 8.6 is now three colours and n≥8. Independent review and scoped priority pending; no verified-original increment.

## Result

Every surjective three-edge-coloured complete graph H on six or seven vertices admits an H-free complete three-coloured host on every infinite cardinal K, with K disjoint rooted induced H-copies for every changed edge under every nonempty edge recolouring with changed degrees <K, the root being the sole changed edge in each copy.

The proof uses exactly the constant and variable fixing operations and the universal-vertex core extension established in the previous manuscripts. The new ingredient is an exhaustive, much smaller search space obtained by enumerating monochromatic cuts rather than all colourings.

## Finite reduction and exact enumeration

Fix the actual colour a of a root that will be changed; permuting colour names permits a=0. For every H, if some crossing colour c has no a-compatible cut, the singleton-root constant-repeat gadget glues freely with that crossing colour (see Section 1 of the r≥4 proof). Thus only H admitting a-compatible cuts of every colour needs checking for both changes 0→1 and 0→2. A cut is (A,B,S) with disjoint nonempty A,B, |S|≤2, all cross edges A–B of its own colour c, and if |S|=2, its edge of colour a.

The dependency-free C++ enumerator [color3_enum.cpp](../sims/color3_enum.cpp) constructs every such colouring, up to vertex symmetry and swapping colours 1/2:

1. Generate all unordered-side cuts by a separator bitmask and a proper nonempty split of its complement.
2. Select one a-compatible cut of colour 0, normalized by a vertex permutation to a representative for each triple of side/separator sizes. Select one cut of colour 1 and one of colour 2, rejecting inconsistent prescriptions. The separator edges for all three cuts have colour 0. The cross edge masks of distinct colours are disjoint. The remaining-edge lower bound n−3 per required cut is valid because |S|≤2.
3. Enumerate all three colours for every unassigned edge and store the resulting normalized labelled colouring in an exact base-three integer. Every all-bad colouring is represented: take one cut of each colour, permute the first cut to its normalized size representative, and select the resulting cuts and remaining colours.
4. Iterate through this set, deleting every vertex-permutation image and its colour-1/2 swap from the set after choosing a representative. Such permutations preserve the two required transitions jointly.
5. For each representative, enumerate all roots of desired colour b, all repeat colours allowed by the singleton-root twin argument, all constant crossing colours, and all compatible cut embeddings; require success for both b=1,2.
6. For failed transitions, enumerate every per-class repeat-colour vector and check H-freeness by exhaustive assignments of the target labels to the gadget labels (root labels used at most once). For each surviving gadget enumerate potential crossing partitions in which each new-side vertex has a uniform colour towards the old side. Enumerate all root injections and new-label assignments preserving internal colours. Each such assignment prescribes a partial vector of crossing colours; any extension of that partial vector would admit a possible crossing copy. Enumerate all crossing-colour vectors and accept one that avoids all the forbidden partial vectors. This is equivalent to the variable gluing criterion, with no approximations.

The local exact runs gave:
```
n=6: 226 cuts, 988 consistent cut triples, 27726 normalized labelled patterns
      393 symmetry classes, 365 constant, 22 variable, 6 residual
n=7: 595 cuts, 2842 consistent cut triples, 1769400 normalized labelled patterns
      5431 symmetry classes, 5258 constant, 137 variable, 36 residual
```
Counts of constant/variable classes here are for all-bad targets and actual colour fixed to 0; they are not counts of all three-colour targets of these orders.

## Residual classes: universal-vertex core

All 42 residual representatives have exactly one 0-universal vertex. Delete it. Each core uses all three colours, has no 0-universal vertex, and passes the constant fixing criterion for all six actual/desired transitions, not only actual 0. The companion [certificate driver](../sims/color3_large_small.py) invokes the C++ enumeration, reads every residual target, checks the universal vertex and surjective core conditions, and uses the independent Python constant-gadget test from [color3_small.py](../sims/color3_small.py) on each core.

By the universal-vertex extension lemma, these cores give fixing operations for the original H while maintaining the stronger core-free invariant. As the root-fixing operations work with arbitrary K-sized classes, the transfinite construction and greedy disjoint petal argument apply. This finishes n=6 and n=7.

## Reproduction

From the repository directory:
```sh
cd problems/infinite-colored-clique-induced-saturation/sims
g++ -O3 -std=c++17 color3_enum.cpp -o /tmp/color3_enum
python color3_large_small.py /tmp/color3_enum
```
The representative strings may differ across standard-library hash-table iteration orders, but the orbit counts and residual universal-core certificates are invariant. The driver asserts the exact class counts and residual counts. It reports PASS only if all residual cores pass.

## Remaining research

For n≥8, all-bad targets have a rigid near-dominant-vertex structure, but a large monochromatic cut may coexist with two other colours' small cuts, and the small-side group size vector can have form (m,1,1) with m unbounded. The empirical fact that every residual at n=6,7 has a 0-universal vertex suggests a general structural fixing/core theorem; it does not by itself establish such a theorem.
