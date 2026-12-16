# Two consecutive path-matroid ranks persist at vertex cover at most four

Agent 67, 4 December 2026. Author-level computer-assisted partial theorem for the unrestricted two-consecutive-persistence frontier of the [matroidal path ideals dossier](../README.md), a companion to Nasernejad–Khashyarmanesh–Qureshi, arXiv:2105.05910v2, §2 Q(2). This is not a complete resolution of the original classification question.

## Statements

For a finite simple graph G, let B_t(G) be the t-vertex sets inducing a graph with a Hamiltonian path, equivalently the supports of simple t-vertex paths. Call a nonempty family good when it satisfies matroid basis exchange, and bad when it does not. Empty families are not asserted matroidal.

**Theorem 1 (arbitrary order, vertex cover at most four).** If G has a vertex cover of size at most four, t>=3, and B_t(G), B_(t+1)(G) are nonempty and good, then every higher nonempty B_j(G) is good.

**Theorem 2 (analytic locality at the maximum possible rank).** If C is a vertex cover of size h>=2 and B_(2h+1)(G) is bad, then it is bad on an induced subgraph containing C on at most 3h vertices. This bound is specific to the maximum possible rank for a given cover. It improves the direct union-of-bases bound 3h+2, and for h>=4 also improves the generic local size from the existing all-rank locality theorem.

## Proof of Theorem 2

Put L=V(G)\C, an independent set. A path using c vertices of C uses at most c+1 vertices of L, hence has at most 2h+1 vertices. Every path of length 2h+1 in vertices strictly alternates, uses all h cover vertices and h+1 independent-side vertices, and has both endpoints in L.

Let A,B be path supports of size 2h+1 witnessing failure of basis exchange at x in A\B: for every y in B\A, A-x+y is not a path support. All cover vertices belong to both A and B, so x is in L. Fix alternating paths on A and B. Let u,v be the two cover vertices next to the endpoint leaves of B; they are distinct since h>=2. For each of u,v, the two independent-side path neighbors along A are distinct; write their sets after deleting x as U,V. These are nonempty. The original two-element sets intersect in at most one element, since distinct cover vertices on a simple alternating path cannot have both independent-side path neighbors in common. Thus U and V cannot be the same singleton: that would force their original two-element sets both to be {x,z}. Consequently U union V has at least two elements, and there exist distinct representatives u' in U and v' in V.

We may modify the endpoint leaves of B while keeping its internal vertices and the cover order. We show that B can be replaced by B' with at least two independent-side vertices shared with A, x not in B', and B'\A a subset of B\A.

* If the original overlap in L has at least two elements, keep B.
* If the overlap is empty, replace both endpoint leaves by u',v'. Neither is an internal vertex of B, and each is adjacent to its endpoint cover vertex.
* If the overlap in L is a singleton z internal on B, at least one of U,V contains an element different from z. Replace the corresponding endpoint leaf by that element (which is neither x nor an internal B leaf).
* If the overlap is a singleton z at an endpoint of B, replace both endpoint leaves by u',v'. No internal leaf of B belongs to A, so the two replacements are distinct and avoid all internal leaves.

In all cases B' still supports an alternating path and the three asserted properties hold. Since B'\A is a subset of B\A, the same x still witnesses failure. The induced graph on A union B' has h cover vertices and at most 2(h+1)-2=2h independent-side vertices. All relevant path-support decisions are induced-subgraph decisions, so the same exchange failure holds there. This proves Theorem 2.

## Finite reduction for Theorem 1

If Theorem 1 fails, take the first bad rank r following two consecutive good nonempty ranks. Since every shorter positive rank below a nonempty rank is nonempty (take a contiguous subpath), r-2 and r-1 are good. Necessarily 5<=r<=9. The original graph has at least four vertices, so enlarge its cover to exactly four vertices if necessary, with independent complement L.

An exchange failure at rank r is witnessed by two supports A,B and x in A\B. Restrict to the graph on C union A union B. Its rank r remains bad. Its ranks r-2 and r-1 are nonempty, and their path-support families are the full-rank restrictions of the corresponding matroids: for a subset of vertices containing a basis, the bases of the restricted matroid are exactly the original bases contained in the subset. Hence both preceding ranks stay good. Each r-path uses at most ceil(r/2) independent-side vertices, so this graph has at most 2ceil(r/2) vertices outside C. At r=9 Theorem 2 improves this number to eight while preserving the same preceding good ranks. The resulting independent-side bounds for r=5,6,7,8,9 are respectively 6,6,8,8,8.

Any isolated vertex outside C can be discarded: it belongs to no path of order at least two and is a loop in every relevant matroid. Alternatively the chosen union of path supports already has no isolated vertices outside C. Every remaining independent-side vertex is specified by its nonempty neighborhood among the four cover vertices. There are exactly 15 types, and repeated types are allowed. Up to relabeling, the induced graph on C is one of the eleven unlabeled four-vertex graphs. For each such core graph it suffices to enumerate all nondecreasing sequences of types of length at most the corresponding bound. This is a finite exhaustive reduction independent of the order of the original graph.

## Exact exchange test and pruning

For a labeled graph on n vertices let P(S) be the bit mask of possible last vertices of a path on precisely S. For singleton S, P(S)=S; for larger S, i is in P(S) iff P(S-i) intersects N(i). The empty mask has P(empty)=0. Thus S is traceable iff P(S) is nonempty. Let M(S) be the maximum traceable subset size in S. Then M(empty)=0; M(S)=|S| if P(S) is nonempty and otherwise M(S)=max over i in S of M(S-i).

For any (t-1)-set U put E(U)={v outside U: P(U+v) nonempty}. Basis exchange at rank t fails iff some U has E(U) nonempty and M(V\E(U))>=t. Indeed an exchange failure A,B,x gives U=A-x, x in E(U), B disjoint from E(U); conversely choose any x in E(U) and a t-path support B contained in V\E(U). Then A=U+x is a basis, x not in B, and no y in B\A extends U. The test is exact. The shortcut for t>=n-1 is valid because every nonempty family of (n-1)-subsets of an n-set is a matroid basis family (the complements are singleton bases of a rank-one matroid), and the top rank has at most one basis.

Badness is inherited by induced supergraphs: the same two path supports and same failed replacements persist because all the support tests are on unchanged induced subgraphs. Consequently, in the nondecreasing type-sequence enumeration, a node with rank r-2 or r-1 already bad can be pruned together with all its descendants. No graph with both preceding ranks good is lost. No other pruning is used, except choosing canonical core graphs by explicit enumeration of the 24 permutations of four vertices.

The exact C++17 checker [vertex_cover_persistence_agent67.cpp](../sims/vertex_cover_persistence_agent67.cpp) implements these recurrences with integer bit masks and full exact comparisons. It computes the endpoint and longest-subset tables incrementally when adding one independent-side vertex; old induced subsets are unchanged, and all new masks are visited in increasing numeric order. It tests the two preceding ranks before the target rank. If a counterexample is found, it prints its entire edge set and exits nonzero. No external solver, numerical tolerances, random sampling, or prior classification theorem enters the exhaustive certificate.

Local replay, g++ -O3 -std=c++17, with command ./checker 4 r for each r:

| r | Core graphs | Nodes visited | Nodes pruned | Nontrivial exchange tests | Verdict |
|---|---:|---:|---:|---:|---|
| 5 | 11 | 6,082 | 5,207 | 6,970 | PASS |
| 6 | 11 | 39,761 | 31,181 | 45,368 | PASS |
| 7 | 11 | 200,443 | 157,913 | 212,397 | PASS |
| 8 | 11 | 896,208 | 610,235 | 1,071,603 | PASS |
| 9 | 11 | 1,658,077 | 990,962 | 1,788,677 | PASS |

All cases returned PASS. Counts include the empty type sequence for each core. A node is a core plus a multiset of nonzero neighborhood types, not necessarily a distinct unlabeled whole graph; this repetition does not affect completeness. Combining the finite reduction, exact test, and exhaustive replay proves Theorem 1. In particular any unrestricted counterexample must have minimum vertex-cover number at least five and cannot be a cograph by the previous independent analytic cograph result.

## Status and next question

Theorem 2 is analytic and has no computational premise. Theorem 1 is an exact finite proof for arbitrary order, not a census of small orders. This settles a restricted companion, not the original general characterization or unrestricted two-consecutive persistence. Independent mathematical review and scoped external priority assessment remain pending. A useful next step is a type-count rather than vertex-mask exchange test for larger cover sizes and an analytic descent from a bad maximum-rank witness to one of the two lower ranks. The existing all-rank locality, rank-four, even-rank counterexample and cograph theorems remain unchanged.
