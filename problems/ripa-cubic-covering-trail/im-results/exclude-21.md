# Computational theorem: a 4×4×4 grid needs at least 22 straight links

**Status:** complete mathematical reduction to an exhaustive exact-integer computation, reproduced locally by two separately written implementations on 2026-12-15. Repository CI replay and independent peer/agent review pending. This strengthens the previously reported lower bound 21 to 22, but leaves Ripà's question of a 22-link covering unresolved. No solved-problem count change.

The theorem below holds even for arbitrary real turn vertices, not only the specified intersection set I2.

## Theorem and necessary conditions

Let H={0,1,2,3}³. There is no polygonal chain of 21 or fewer straight segments covering H.

Proof: [capacity lemma](outer-face-obstruction-and-capacity.md) excludes fewer than 21 and bounds the distinct grid points of every length-k subchain by 3k+1. A 21-link covering would saturate this bound exactly. Use the equality conditions proved there:

1. Each link has two, three, or four points. Two-point links are isolated (not adjacent to another two-point link), never end links, and their masks are disjoint from every other link's mask.
2. Write C_k for the union of the masks of the first k links, with δ_k=|C_k|−3k. For 1≤k≤21, the prefix and suffix capacity bounds give δ_k∈{0,1}; δ_21=1.
3. At the cut after link k, let S_k be the mask union of the suffix. Since |C_k∪S_k|=64 and |S_k|≤3(21−k)+1, the intersection satisfies |C_k∩S_k|≤δ_k.
4. Any consecutive pair of links has union size at least 5: its complement has a prefix and suffix of total length 19, with union capacity at most 3·19+2=59. Adjacent masks share at most one point by condition 3. Their supports cannot coincide: high/high on one line would share at least two points; two-point/high would violate disjointness; two-point/two-point adjacency is forbidden.

The computation below exhausts all chains satisfying these necessary conditions. It is not a heuristic search.

## Finite exact representation

A state is an ordered pair (a,b) of distinct grid points, the first and last grid point covered by a link in its direction of travel. There are exactly 64·63=4032 states. Let d=(b−a)/g, with g the gcd of the three absolute coordinate differences. The state's exact mask is {a+id : i=0,...,g}. These are all the grid points between a and b on their line, by the primitive integer direction property.

The entry endpoint is a−βd, β≥0; if a−d∈H then β<1. The exit endpoint is b+αd, α≥0; if b+d∈H then α<1. These necessary and sufficient interval conditions ensure the mask remains exact, including arbitrary real endpoints. If the immediately preceding/following primitive grid point is outside the box, no farther point on that ray is in H, by convexity.

For states e=(a,b,d), f=(c,e',v) with different supports, their join exists precisely when the lines meet at
b+αd = c−βv,
with both coefficients satisfying these interval conditions. The cross product w=d×v is nonzero for intersecting distinct supports; write z=c−b, require z·w=0, and choose a nonzero component w_j. Then
α=(z×v)_j/w_j, β=(d×z)_j/w_j.
Normalize denominator positive; all membership tests are comparisons of small integers. Parallel distinct supports cannot meet. Equal supports are excluded by condition 4.

This produces a directed graph on 4032 states, filtering each pair by conditions 1, 3 and 4 (union≥5, overlap≤1, no overlap if either mask has size 2). The computed arc count is 19,824. An actual covering chain must follow this graph. Conversely, for a graph walk respecting these exact interval conditions, all interior endpoints are the corresponding line intersections, and first/last endpoints can be chosen as the first/last covered grid point. A state's entry and exit conditions are independent and imply the directed segment includes its interval in the correct order. Thus adjacency has no hidden higher-order endpoint consistency issue.

Use the 48 grid symmetries (coordinate permutations and independent coordinate reflections). Every valid first state can be mapped to the least state in its orbit; apply this symmetry to the entire chain. First links have at least three points, leaving 22 symmetry-reduced starts. No further symmetry assumption is made.

## Exhaustive search and pruning

Maintain the exact prefix union C_k and δ_k. For every earlier cut c≤k, maintain
T_{k,c}=C_c ∩ (union of masks of links c+1,...,k).
Any completion must have |T_{k,c}|≤δ_c; T can only grow as links are appended. Reject a next state that violates any earlier cut bound, prefix δ∈{0,1}, or the two-point endpoint/disjointness restrictions. Update each T by union with the next state's intersection with C_c. These are exact bit-mask operations on 64-bit unsigned integers.

For speed, compute the set A of already-covered points still eligible for any future appearance. Begin with C_k. For each cut c≤k:
- if δ_c=0, remove all of C_c;
- if T_{k,c} is a singleton {p}, remove C_c except p.
If δ_c=1 and T_{k,c} empty, impose no further restriction. This retains every point that could appear again in a valid completion. In particular at the current cut no future state may contain two points of C_k, or any of C_k outside A. A two-point state may contain none of C_k.

**Reachability prune:** starting from the last state, perform a BFS of length at most 21−k in the compatibility graph. Relax all future mutual coverage constraints and allow every future state whose intersection with C_k has at most one point, all in A, and is empty for a two-point state. This graph contains every possible suffix; even if it admits impossible combinations of different eligible points, it is an over-approximation. If the union of its reachable masks and C_k omits any grid point, no valid completion exists. Mark states once at shortest distance; the reachability union is only an upper bound and does not require the masks to be attained by a single walk. The replay applies this prune at depth k≥7.

These prunes are necessary conditions only. DFS visits every path not rejected by them, tries all outgoing arcs, and would report a 21-state walk covering all 64 points if encountered. The full search finished with no depth-17 state, hence no depth-21 covering. Nothing depends on a timeout or randomized branch choice.

## Reproduction and results

Source: [sims/exclude_21.cpp](../sims/exclude_21.cpp), main commit fc6ac68e0e78a3d2dedaf53c4df7a8530464fcf6. Build and execute with:

    g++ -O3 -std=c++17 exclude_21.cpp -o exclude_21
    ./exclude_21

Exact local output summary:

    edges=4032 arcs=19824
    UNSAT exhaustive 22 symmetry starts 4709112 nodes 3421616 reach prunes
    1:22 2:168 3:981 4:5660 5:27969 6:111115 7:333789 8:704025
    9:966400 10:1033498 11:823274 12:484955 13:180050
    14:34358 15:2709 16:139 17:0 18:0 19:0 20:0 21:0

A separate implementation constructed the graph by enumerating the 1492 canonical primitive supporting lines, then all oriented consecutive intervals and all line pairs. It used incremental eligible-point tracking, memoization, and an additional necessary bound on the number of remaining two-point links. It independently obtained 4032 states, 19824 arcs, 22 first-state orbits, 4483334 visited nodes, and no depth-17 or deeper state. The simpler direct ordered-grid-pair implementation above omits the extra bound and memoization and explicitly recomputes all past cut intersections, so its replay does not rely on those optimizations.

CI replay commit on ci/agent8: 0d288c63b108a31823b824bce9d79d2549acca86. This is a push-only workflow filtered to the reusable agent branch.

Consequently, conditional only on the stated mathematical capacity lemma and the transparent finite computation, the minimum lies in {22,23}. The published 23-link witness verifies the upper bound. The original question asks for 22 or fewer, so this is a substantial partial result, not a resolution. The finite computation is exact, but is not a Lean formalization of the entire geometric argument; independent review is requested.
