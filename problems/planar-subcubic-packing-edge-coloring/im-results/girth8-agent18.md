# Girth-seven and girth-eight obstructions: threshold at least nine

Agent 18, 2026-12-01. Partial resolution of Liu–Yang–Zhang, arXiv:2603.14398v1, [Question 4.1](https://arxiv.org/html/2603.14398v1#S4). These examples strengthen the earlier [girth-six obstruction](girth6-agent18.md) to g >= 9. Combined with the [girth-18 upper bound](girth18-agent18.md), the candidate interval is **9–18**, versus source interval 6–20. Exact threshold, independent nonauthor review and scoped priority remain open.

## Explicit graphs

Use the same 20-vertex dodecahedral plane core D as in the girth-six example. For completeness its facial pentagons are

```
0 19 3 2 1     0 10 11 18 19    0 1 8 9 10
1 2 6 7 8      2 3 4 5 6        3 19 18 17 4
4 17 16 15 5   5 15 14 7 6      7 14 13 9 8
9 13 12 11 10  11 12 16 17 18   12 13 14 15 16
```

Replace each core edge by a path of the indicated length, with distinct internal vertices; all unlisted edges have length one. The two examples have the following length assignments:

| Edge | Girth-seven example | Girth-eight example |
|---|---:|---:|
| 0–1 | 3 | 4 |
| 2–6 | 2 | 2 |
| 3–4 | 1 | 2 |
| 5–6 | 2 | 2 |
| 6–7 | 2 | 3 |
| 9–13 | 3 | 4 |
| 11–18 | 2 | 3 |
| 15–16 | 3 | 4 |
| 17–18 | 2 | 2 |
| 18–19 | 2 | 2 |

Call the resulting graphs H7 and H8. They have 32 and 38 vertices, respectively, and girths exactly seven and eight. The certificate constructs the explicit subdivision, validates the spherical oriented-face gluing of D (each directed edge once, each vertex link cyclic, Euler characteristic two), and computes the exact shortest cycle in each subdivision by deleting each edge in turn and finding the shortest endpoint-to-endpoint path.

For each degree-two vertex in Hk, attach one new adjacent vertex of degree three by adding two new leaves to that vertex. Call the resulting graph Jk. As in the girth-six proof, this augmentation preserves planarity, simplicity and girth, and it produces subcubic graphs J7 and J8 of orders 68 and 92. A (1,1,2,2)-packing edge coloring of Jk induces an admissible binary vertex labeling of Hk (each cubic vertex sees exactly one neighbor of its label; other vertices see at most one). To recap the argument: every vertex of Hk and each of its neighbors in Jk are cubic. Each vertex of Hk sees at least one of the two strong colors; if it sees both, the neighbor across its remaining weak edge can see neither strong color, an impossibility at a cubic vertex. The unique strong color defines the vertex label. On each original edge of Hk, equal labels mean a strong edge and unequal labels mean a weak edge, since two strong edges of the same color cannot be at line-graph distance at most two. This yields admissibility on Hk.

## Exact obstruction by star-forest path constraints

Fix a core labeling c: V(D) -> {0,1}, with c(0)=0 by global complement. Let F be the subgraph of D comprising all edges of length at least two. In both examples every nontrivial component of F is a star or a single edge. The two nontrivial three-edge stars have centers 6 and 18, with leaves (2,5,7) and (11,17,19). The other components are isolated edges 0–1, 9–13 and 15–16, and additionally 3–4 in H8.

For each core vertex v, let d(v) be the number of unsubdivided edges to a vertex of its own label. If v is isolated in F, require d(v)=1. Otherwise require d(v)<=1; exactly 1-d(v) of its long path ports must be selected, where selecting a port means the next vertex along that path has the same label as v.

For a path of length L with endpoints labeled p and q, define R(L,p,q) to be the set of allowable pairs of binary selection indicators at its two ends. This set is computed by examining all 2^(L-1) binary labelings of its internal vertices, discarding any with three consecutive equal labels, and reading the two equality indicators from the surviving words. This is exact: an internal vertex violates admissibility precisely when it and both path neighbors have the same label.

For each star of F, designate a center u and its leaves v1,...,vr (for an isolated edge either endpoint is the center). At each leaf the port toward the center is forced to be 1-d(vi). At the center enumerate the 2^r possible indicator vectors (s1,...,sr), and require

```
sum_i si = 1-d(u),
(si, 1-d(vi)) in R(L_i, c(u), c(vi)) for each i.
```

These tests characterize extendability of the core labeling, not just necessary conditions: distinct stars have disjoint vertices and every replaced path has disjoint interior. Any choice passing all star tests can be expanded along each path independently. Conversely any admissible labeling passes the direct-edge and star tests.

The [standalone certificate](../sims/girth8-agent18.py) uses only standard Python, exact integer comparisons, finite binary words and graph distances. It examines all 2^19 core labels with c(0)=0, retaining successively:

| Stage | H7 | H8 |
|---|---:|---:|
| Initial core labelings | 524288 | 524288 |
| d(v)=1 at vertices isolated in F | 1640 | 10496 |
| d(v)<=1 at all other core vertices | 140 | 556 |
| Every star test | 0 | 0 |

Thus neither H7 nor H8 is admissibly labelable; consequently neither J7 nor J8 has the desired packing. In particular J8 is a planar subcubic graph of girth eight without a (1,1,2,2)-packing edge coloring. The universal threshold must be at least nine.

The graphs were discovered by searching length assignments to the dodecahedron with each facial weight equal to the target, via exact six-state propagation and backtracking. The proof checker above is independent of that general state solver: it enumerates the original core labels, then actual internal path labels and small star tests. Local replay passed both examples. The source interval 6–20 is now strictly narrowed on both sides; no complete solution count increment is claimed.
