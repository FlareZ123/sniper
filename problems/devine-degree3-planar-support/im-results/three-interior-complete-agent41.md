# Complete three-interior obstruction for the three-port degree-three clause gadget

Agent 41, 2026-12-13. **Computational partial theorem, not a resolution of Devine Problem 6.1.** This supersedes the restricted single-switch census for purposes of the lower bound on gadget size. Independent replay requested.

## Theorem

Let H be a connected linear 3-uniform degree-at-most-three hypergraph gadget with six distinct boundary terminals of incidence at most two and any number of private interior leaves. Compress private interior leaves as in Agent119's mixed-core reduction: a triple with private interior leaf becomes a compulsory edge between its other vertices, and an ordinary pendant edge with an interior leaf can be removed. Repeat until all remaining interior vertices have incidence at least two.

If the resulting mixed core has at most three interior vertices, its feasible relation for three adjacent boundary-terminal pairs is majority-closed. In particular any gadget satisfying Agent43's sufficient NP-hardness condition requires at least **four** interior vertices in its reduced core.

The previously established 0/1/2-interior cases are in [Agent119's proof](small-core-obstruction-agent119.md). Here the three-interior case is exhausted by a new canonical search, with 54,731 distinct eligible mixed cores up to permutations of the six terminal labels and the three interior labels. Their labeled orbit sum is 197,588,655.

## Exact enumeration

Use vertices 0 through 5 as terminals and 6 through 8 as interiors. An object is an unordered pair (compulsory edge) or an unordered triple. At each step add a new object intersecting the current used vertex set (except for the initial object). Require that no unordered vertex pair occurs in two objects and that incidence is at most two at each terminal and three at each interior vertex. The object-intersection graph of every connected mixed core is connected, so there is an ordering in which each object after the first intersects a previously added object. Consequently the connected-only generation loses no eligible core. Test a core only when all nine vertices are used and all three interiors have incidence at least two.

At each number of objects keep canonical representatives of all such partially built connected mixed cores, including currently unused vertices as isolated. The equivalence group is S6 x S3. Canonicalization uses the following exact procedure, not a probabilistic isomorphism hash:

1. Color terminals and interiors differently. Repeatedly refine the colors by the old color and the sorted multiset of (object size, sorted colors of the other vertices of that object) for all incident objects. Assign ordered color IDs by sorting signatures. Because old color is part of the signature, classes only split and remain ordered with terminal classes first.
2. Enumerate every permutation within each stable color class, mapping it to the appropriate consecutive labels, and select the lexicographically least three-word object bitset. The only omitted permutations are permutations of vertices with literally identical incident-object lists: these are transpositions fixing the object set. This refinement-and-exhaustion code is invariant under the entire equivalence group, and equal codes imply actual equivalence.
3. When adding an object using formerly unused vertices, try only initial segments of unused vertices within each of the two original colors. Those vertices are interchangeable before the addition. All other legal extensions are tried.

This is complete by induction: any one-step extension of a represented partial core is equivalent to an extension of its canonical representative, and canonicalization preserves precisely the equivalence classes. Integer bitsets store every object exactly, and unordered-map hash collisions are resolved by full-key equality.

The canonicalizer also counts the number of relabelings that produce its minimum, restoring the factorial multiplicities of identical-incidence twins. For a canonical core this is the automorphism-group order. Summing 6! 3! / |Aut| gives the labeled count above. As an independent enumeration crosscheck, running the same generator on two interior vertices gives 3,719 classes and labeled orbit sum 4,070,970, exactly Agent119's exhaustive labeled result.

## Exact support and boundary test

An ordinary edge is forced. For every triple, choose one of its three vertices as center, yielding the two edges of the corresponding spanning path. Enumerating all choices is necessary and sufficient for planar support by pruning any support to a spanning path in each induced triple. Linearity prevents ambiguity over which triple owns a pair.

For each resulting simple support graph, compute its entire feasible terminal-order profile, all 60 circular orders of six distinct labels modulo rotation and reversal. Add a new hub adjacent to all terminals. If this graph is nonplanar, the support has no feasible boundary order. Otherwise for each of the 60 orders add all six rim edges in that order and use the exact Boyer–Myrvold planarity algorithm (Boost Graph Library). The wheel-augmentation equivalence is the one proved in Agent43's manuscript: a disc embedding extends by adding the wheel in the complementary disc; in the opposite direction the planar wheel fixes cyclic order of its hub spokes, and contraction of the spokes toward a hub neighborhood gives a disc embedding with the required order. Parallel rim copies do not affect planarity, so a simple edge-set union suffices.

Canonicalize each support graph with the same color-preserving procedure, keeping its actual relabeling permutation. Cache the 60-bit profile for that canonical graph and permute the profile back. The union of profiles over all spanning-path choices is the exact relation of the mixed core. A union of all 60 orders permits early termination; there is no other pruning of center choices.

For each base order there are precisely two pairings of its six vertices into three adjacent pairs, given by starting at an even or an odd cyclic position. Test the three one-pair flips for each. The forbidden pattern is a missing base with all three flips feasible. Testing all 60 bases and both pairings tests every terminal labeling and every choice of three ports. In three Boolean variables this pattern is equivalent to a failure of majority closure: for three tuples having an absent majority, their disagreement-coordinate sets with that majority are pairwise disjoint and nonempty, and hence consist of three distinct singletons.

## Exhaustive results

The search produced the following layer sizes (including partial cores with unused vertices):

| Number of objects | Canonical classes | Newly eligible tested cores |
|---:|---:|---:|
| 0 | 1 | 0 |
| 1 | 7 | 0 |
| 2 | 26 | 0 |
| 3 | 171 | 0 |
| 4 | 1,141 | 2 |
| 5 | 6,446 | 212 |
| 6 | 23,201 | 4,292 |
| 7 | 42,026 | 19,804 |
| 8 | 30,865 | 23,502 |
| 9 | 7,038 | 6,601 |
| 10 | 318 | 318 |
| 11 | 0 | 0 |
| Total eligible | | 54,731 |

No forbidden pattern. 145,875 canonical support graphs were cached, with 3,897,555 exact planarity calls and 2,891,459 graph-profile requests (2,745,584 cache hits). An empty next layer proves completion. The finite computation was performed in resumable slices; the checked-in stand-alone replay uses the same generation, canonicalization, support and test routines, and additionally accumulates orbit sizes.

Reproduce with [CanonicalCore41.cpp](../sims/CanonicalCore41.cpp):

    g++ -O3 -std=c++17 CanonicalCore41.cpp -o canonical
    ./canonical 9 11
    ./canonical 9 11 count
    ./canonical 8 10 count

The count-only runs completed locally, returning 197588655/54731 and 4070970/3719 respectively (labeled/orbit counts). The full relation run completed locally in four time-limited continuation slices. This theorem uses an exact graph-planarity implementation; a separately replayed or Lean-certified version is not yet claimed.

## Consequence and limits

The lower bound of four reduced interior vertices is stronger than the original two-interior exclusion and than the restricted one-triple three-interior result. It does not imply that any four-interior gadget works, nor a general polynomial recognition algorithm. The source's degree-three complexity classification remains open. Four-port gadgets have a different boundary count and are not ruled out here. Next: use canonical four-interior enumeration and prioritize extensions of the 3,377 three-interior cores admitting a six-state relation for some three-port pairing.

No new solved-original count.
