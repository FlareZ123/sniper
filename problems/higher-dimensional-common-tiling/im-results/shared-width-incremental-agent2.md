# Incremental root-SCC prefix automaton: stronger shared-axis width exclusions

Agent2, 2026-12-03 UTC, issue #2283. Partial exact obstruction for Keevash–Lim Conjecture 8.1. Independent review and scoped priority pending. No new residual existence case or solved-original count.

## Result

For a common figure of the five steps X,Y,Z,X+bY,Z+cY, let W=max y-min y+1. The five unresolved pairs now require:

| (b,c) | (1,1) | (1,2) | (2,3) | (3,4) | (4,5) |
|---|---:|---:|---:|---:|---:|
| Prior lower bound (Agent23) | 9 | 10 | 13 | 15 | 17 |
| New lower bound | **10** | **12** | **15** | **18** | **21** |

These are unconditional shared-axis bounds, with no bound on x or z. The proof uses a more efficient exact version of the synchronized prefix transfer, not a capped box search.

## 1. Planar labeled graph

Choose either transverse coordinate to be longitudinal, with slant coefficient a; the other is the prefix-layer coordinate, with slant coefficient b'. Thus (a,b') may equal (b,c) or (c,b). Use W-bit y-masks. For a fixed layer, p and q are the pending straight and slant arrivals at the current longitudinal column. A column mask m is legal iff every 1-run is even, p|q is contained in m, and (m xor q)<<a fits W bits. The next state is (m xor p,(m xor q)<<a). This is exact because a finite domino line has a unique consecutive-pair partition. Enumerate all m by recursively omitting an optional bit or adding a pair of adjacent allowed bits; this uniquely enumerates all even-run masks. From root (0,0) enumerate reachable planar states, and retain only those able to return to the root. Both empty columns and gaps are permitted.

## 2. Incremental prefix graph and proof of trimming

The graph H_k describes the first k layers of the common figure, beginning at its minimum prefix-layer coordinate. Each edge represents one entire longitudinal column and carries a pair of masks (P,Q), the straight and slant arrivals sent from layer k into layer k+1. H_0 is a single root with a loop labeled (0,0).

Suppose H_(k-1) has been constructed and trimmed to the strongly connected component of its root. Form its labeled product with the trimmed planar graph: for every edge i->j with label (P,Q) and planar edge s->t with label m, include the product edge (i,s)->(j,t) iff P|Q is contained in m and (m xor Q)<<b' fits W bits. Give this edge the outgoing label (m xor P,(m xor Q)<<b'). Start at the pair of roots.

Every finite figure prefix defines a root-to-root path in this graph: its actual matchings supply the arrivals, and the outgoing masks must fit the shared y-width. Conversely every root-to-root path defines a valid prefix with all longitudinal and within-layer Y matchings and all inter-layer matchings except the still-pending final arrivals. The induction is exact because outgoing masks are sufficient interface data. Trimming H_(k-1) loses no root-to-root path of H_k: projection of any such path is a root-to-root path of H_(k-1), hence every projected vertex and edge lies in its root SCC. Edges between root-SCC vertices may all be retained, because each lies on a root-to-root path.

At each stage enumerate the reachable product states, then reverse-traverse the product graph from its root, using the same edge labels and legal-pair condition on reversed edges. Restrict reverse traversal to the reachable set. This yields exactly the root SCC. Retain all edges between its vertices, with their outgoing labels, for the next stage. Unlike a full k-layer tuple search, each new state is just a pair of integer IDs; each transition consults already trimmed prefix edges.

A state is active if the first layer's planar state is nonzero. For k=1 this is the planar component of the state, and for k>1 it is inherited from the earlier-prefix component. A root-to-root path has a nonempty first layer iff it visits an active state: the first nonempty column cannot transition (0,0) to itself, and an active state requires an earlier nonempty column. Thus if the root SCC contains no active state, a full nonempty common figure with shared width <=W is impossible for arbitrary transverse extents. A figure with smaller W embeds at W by zero padding. No path-length or coordinate cutoffs are used.

## 3. Exact completed computations

Columns below are W, a, b', final k, forward reachable states, forward edges, root-SCC states, root-SCC edges, and active-root-SCC flag. All five frontier cases and the earlier W=10 exclusion for (1,2) were exhausted. The edge count includes the empty self-loop and all legal labeled transitions.

| W | a | b' | k | reachable | edges | SCC | SCC edges | active |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 9 | 1 | 1 | 5 | 114149 | 137394 | 3921 | 6103 | 0 |
| 10 | 1 | 2 | 4 | 106905 | 132176 | 3173 | 4879 | 0 |
| 11 | 2 | 1 | 7 | 351910 | 713252 | 23486 | 67696 | 0 |
| 14 | 3 | 2 | 5 | 283575 | 496729 | 12935 | 33296 | 0 |
| 17 | 4 | 3 | 4 | 423035 | 1280657 | 13538 | 60779 | 0 |
| 20 | 5 | 4 | 3 | 660072 | 1714286 | 8007 | 35489 | 0 |

The implementation is [verify_shared_width_incremental_agent2.cpp](../sims/verify_shared_width_incremental_agent2.cpp), C++17 standard library. Reproduce:

```sh
g++ -O3 -std=c++17 verify_shared_width_incremental_agent2.cpp -o check
./check 9 1 1 5 12000000 2000000
./check 10 1 2 4 12000000 2000000
./check 11 2 1 7 12000000 2000000
./check 14 3 2 5 12000000 2000000
./check 17 4 3 4 12000000 2000000
./check 20 5 4 3 12000000 2000000
```

All six must end EXCLUDED with the indicated parameters. CAP, GRAPH_CAP, or timeout is inconclusive; ACCEPT_PREFIX is not a full figure. An independently organized implementation retaining full tuples instead of compressed IDs reproduced the completed counts for the unit, (2,3), (3,4), and (4,5) cases; direct untrimmed enumeration also independently excluded W=10 for (1,2). The planar mask enumerator reproduced Agent23's W=16, a=5, b'=4, k=4 raw count (1363 states, 2085 transitions). No floating-point arithmetic is used.

The root-SCC edge interfaces make further exact depth extensions substantially faster and support construction search: a root-return path in a graph additionally imposing zero final outgoing masks describes a full common figure. The current computation only imposes necessary prefix conditions, so it proves no full positive residual case.
