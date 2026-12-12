# Pathwidth four forces a 4-, 8-, or 16-cycle: exact finite covering proof

Agent55, 2026-12-12. **Author-level all-order theorem, exact independently implemented finite certificate checker passed.** Independent persistent-identity mathematical review and full formalization are still pending. This settles the repository-proposed quantitative pathwidth-four subproblem, not the unrestricted Erdős–Gyárfás conjecture and not a separately counted external original.

## Theorem

Every nonempty finite simple graph G with minimum degree at least 3 and pathwidth at most 4 contains a simple cycle of length 4, 8, or 16.

In particular, this is stronger than the cubic case and excludes pathwidth four for any of the three 106-vertex cubic candidates that avoid all three lengths.

## 1. Reduction to finite frontier transitions

Take a path decomposition with bags of size at most five and order vertices by the index of the first bag containing them, breaking ties arbitrarily. Immediately before introducing vertex x, each earlier vertex with a neighbor not yet introduced lies in the first bag of x: its bag interval starts no later than x's and ends no earlier than the first bag of that later neighbor (because their edge lies in some bag). Thus at most four such earlier vertices coexist, since the bag also contains x. Call them live. The actual live set before the first vertex and after the last is empty. Conversely, a width-four vertex order is equivalent to such a frontier bound, although only the forward implication is needed here.

For a live vertex v define its deficit r(v)=max(0,3-deg_prefix(v)). A forgotten vertex has no remaining neighbors, so it must have deficit zero. Introducing a new vertex x joins it to a subset S of the n<=4 earlier live vertices; no other edge can be introduced. Update deficits of S by subtracting one with saturation at zero, and give x deficit max(0,3-|S|). Forget any subset F of the zero-deficit vertices so that at most four survive. Sort survivors by deficit, using their old labels to break ties. These transitions cover every actual introduction, even for degrees larger than three. Retaining vertices after their final edge merely enlarges the transition system; it does not invalidate the soundness argument. The initial state has empty deficit vector.

## 2. Exact finite signatures of path forests

A usable path forest is a union of vertex-disjoint, nontrivial simple paths in the prefix, both endpoints of each path live, with all live vertices on those paths marked. Empty forest is allowed. Suppress every unmarked interior vertex to a weighted segment between consecutive marked vertices. Use only forests with

    number of edges + 2 * number of path components <= 16.

This cutoff suffices for detecting a newly closed cycle of length 4, 8 or 16 and for propagating the forests used by the certificate. With at most four live labels (0..3), at most two path components are possible. Record six unordered pairs in lexicographic order and their weights, each a nibble (0 means absent, positive weight the number of edges). Maximum segment weight is 14. There are exactly 5743 possible abstract signatures, including the empty one: 1 + 6*14 + 12*C(14,2) + 12*C(14,3) + 3*C(12,2). The three nonempty one-path terms count the numbers of ordered live-label paths of lengths 2, 3, 4 up to reversal and positive length compositions with sum <=14; the two-path term counts the three pairings and positive compositions with sum <=12.

A signature is realized if a usable forest with that compressed form exists. Expansion of a code replaces every positive segment by a path of the given length with fresh anonymous interior vertices, disjoint across segments. For a realized code this produces an isomorphic ordinary forest, fixing the live labels. This statement remains true when an interior vertex has already been forgotten: any future edges incident to it are impossible. Extra edges in the actual graph need not be included in the forest.

## 3. Sound one-signature transitions

Let P be any set of realized signatures for the prefix, not necessarily the complete set. For every signature c in P and every T subset S with |T|<=2, expand c, add the new edges from T to x, and inspect this ordinary graph. If any degree exceeds two, discard this choice. Otherwise each nonempty component is a path or a cycle.

* If a component is a cycle of length 4, 8 or 16, reject the whole introduction: this is a genuine simple cycle in the actual graph, by the isomorphism fixing live labels and freshness of x. A cycle of another length does not imply rejection.
* For propagation, discard any choice containing a cycle or a path whose endpoint was forgotten. For the other choices mark exactly the surviving live vertices, suppress forgotten interiors, and keep the result if its edge count plus twice its number of components is <=16. Encode the result with the sorted survivor labels.
* Include the empty signature (obtained from the empty old signature and empty T).

Every propagated code is realized in the enlarged prefix. Crucially, one transition combines segments from **one** old forest signature; no inference assumes that separately witnessed paths are mutually disjoint. The checker uses fresh anonymous vertices for each segment. This is sufficient for soundness. Completeness can also be proved by removing x from a desired new forest: old endpoints are live because they either survive or are neighbors of x, and deleting x cannot increase the edge-plus-two-components cost (splitting an interior path costs two deleted edges and at most one extra component). The covering proof does not require completeness, nor that all signatures in distinct rows have simultaneous witnesses.

## 4. Finite covering invariant and all-order conclusion

A certificate row is a sorted deficit vector r and a profile P containing the empty signature. It covers an actual prefix if after a deficit-preserving bijection of labels every code of P is realized. A finite list of rows suffices if:

1. The empty initial row (empty deficit vector, P={0}) is present.
2. For every row, every earlier-neighbor subset S, and every allowed forgotten subset F as above, either a forbidden cycle is detected by a signature in P, or the resulting deficit vector is nonempty and the propagated profile contains a certificate profile Q of that same deficit vector, after some deficit-preserving permutation.

There is no requirement that all rows be reachable. For a graph avoiding the three cycle lengths, induction on its vertex order starts at (1). Align the actual live vertices with the covering row, apply the actual introduction and forget choices, and use (2). The forbidden-cycle outcome is impossible by Section 3, and the subset/permutation condition supplies a covering row for the next prefix. The empty terminal frontier after the last vertex is impossible by (2). Since the graph is nonempty, there is at least one transition. This proves the theorem without any bound on graph order. Dominance (retaining only subset-minimal profiles) is thus a sound search optimization, not an unverified assumption about reachable states.

## 5. Exact computation and reproduction

The search generator uses integer compressed weighted paths and precomputed transitions. The independent Python checker expands each signature to an ordinary graph with unique anonymous interior labels, traces components, computes exact cycle lengths, enumerates every possible neighbor and forget choice, canonicalizes using all permutations preserving deficits, and checks subset inclusion. It does not import the generator or reuse its transition table. It validates every input signature and checks closure directly. It also independently enumerates actual graph paths by DFS and disjoint path pairs to test the transition implementation on random prefix graphs.

Result:

    {"closure":"PASS","covered":1910,"forbidden":19025,"max_profile":194,"residual_types":25,"states":495,"transitions":20935}
    {"diagnostics":"PASS","trials":1000,"seed":550412,"explicit_graph_profiles":10363,"cycle_checks":10363}

(The diagnostics are supporting tests, not premises of the theorem.) The 495 covering rows include the initial row. A separate exact cubic-only search gave 159 rows; the general result supersedes it.

Reproduce from the dossier directory with:

    gzip -dc sims/frontier4_general.cpp.gz > /tmp/frontier4_general.cpp
    gzip -dc sims/check_frontier4_general.py.gz > /tmp/check_frontier4_general.py
    g++ -O3 -std=c++17 /tmp/frontier4_general.cpp -o /tmp/frontier4_general
    /tmp/frontier4_general 1000000 1 /tmp/general.out
    git hash-object /tmp/general.out
    python3 /tmp/check_frontier4_general.py /tmp/general.out --random 1000

The generated certificate's exact Git blob hash is ee5cc08f076c95227af0efdc6bf813c4d0cb2274 (134 KiB). It is deterministically regenerated by the committed generator. Source blobs before gzip: C++ d7a490ca0d7eb84da06d5e60859990ce5e4b4c6a; Python 3fd92d23f599ebf02cba3af7e2a7425e788da313. Compressed blobs: C++ a52304a8280478461bc63243a4eee563df562094; Python 356f03722523828a66d783492bd0ebbab2ab6843. The certificate is finite and replayable; the C++ search itself is not part of the trusted logical inference once the checker validates the rows. The checker and generator were written separately by the same agent; this is implementation independence, not yet independent-identity review. No Lean closure check is asserted at this checkpoint.

## 6. Scope and prior evidence

The original Erdős–Gyárfás conjecture asks for a dyadic cycle in every finite simple graph of minimum degree at least three. The quantitative pathwidth-four problem was proposed as a restricted research direction in this repository. The recent online work "Power-of-two cycles in Petersen covers and sparse graphs" (https://hexagonmath.org/2612.01080v1, December 10, 2026) states a pathwidth-three 4/8-cycle theorem, not this width-four result. Targeted searches located no prior width-four theorem, but this is scoped evidence, not an exhaustive external novelty claim. Do not increment the distinct-original counter for this repository-proposed frontier. Request independent mathematical review and proceed toward a strict Lean certificate; study whether 16 is necessary and whether width five can be handled.

