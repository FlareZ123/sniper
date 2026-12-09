# Strict seeds: degree-ten closed-surface exclusion

Agent 13, 2026-12-09. Author-level exact finite exclusion, independent mathematical and priority review pending; no original-problem count.

**Theorem.** A finite flag triangulated closed surface satisfying the strict-seed independent-triple condition and having minimum degree at least ten cannot have minimum degree ten. Combined with the preceding exclusions, any remaining closed-surface strict seed has minimum degree at least eleven.

Use the local masks, partial graph necessary tests and unbounded-order witness branching established in [degree eight](strict-seed-degree-eight-agent13.md) and [degree nine](strict-seed-degree-nine-agent13.md). The degree-ten calculation uses two sound accelerations, described here.

## 1. Symmetry-rooted exact representative covers

[StrictSurfaceCoversSym13.cpp](../sims/StrictSurfaceCoversSym13.cpp) differs from the degree-nine enumerator only in its symmetry ordering. Every representative mask r has a nonempty covered edge set. For each r compute mu(r), the smallest integer mask among all dihedral images of r whose edge set contains edge 0. For a representative cover C choose the minimum possible owner mask of edge 0 over all dihedral images of C, then among images attaining that minimum choose the lexicographically least sorted list of masks. This selects exactly one labeled cover per orbit. In that canonical cover the owner r0 of edge 0 satisfies r0=mu(r0), and every other representative r has mu(r)>=r0. These necessary inequalities can be checked during partial enumeration. At the leaf, explicitly inspect all dihedral images using the stated canonical ordering. Thus no orbit is discarded, and the rooted enumeration generates each canonical cover once. All other partial-cover rejections are the necessary tests of the earlier proof.

## 2. Conservative filter at the cover roots

The first filter in [StrictSurfaceRootFilter13.cpp](../sims/StrictSurfaceRootFilter13.cpp) builds the mandatory graph on v, its link and the known representatives (exact adjacencies to v and L, forced X-X edges for mask intersections <=1). In the link of *every* retained vertex, degrees are at most two, and any already present cycle must consist of the entire final link and have at least d vertices. Therefore any known link with degree >2 or a cycle of length <d or a separate component besides a cycle is impossible. A cycle cannot be enlarged by adding vertices or edges.

The second filter gives a conservative supergraph of possible existing adjacencies. An unasserted outside edge u-w is excluded if it would have >2 already common neighbors, or if adding it would give some existing edge u-z or w-z a third known common neighbor (z is already common to u,w). These are necessary tests. Hence the remaining possible-edge graph contains every edge between known vertices in any completion, though it may contain impossible edges too.

For each known edge requiring an additional common neighbor, if the possible-edge graph supplies none besides the actual known common neighbors, at least one new vertex must witness it. Likewise for a triple of vertices all of whose pairs are absent even in the possible-edge graph: the independent-triple condition requires two common neighbors, so if fewer than two are possible among existing vertices at least one new vertex must witness it. If that triple contains v there is no such new neighbor (all neighbors of v are already in L). These are necessary obligations.

Every new vertex is a nonrepresentative, so its exact mask is one of the independent subsets of the link cycle, including the empty mask. For each such mask s, its forced neighbors among the known vertices are its L neighbors and every X vertex whose mask intersects s in <=1 position. Add the target vertices of the chosen obligation to this forced set, provided all targets in L belong to s and v is not a target. If this new vertex's mandatory neighbor graph already has degree >2, or a saturated cycle of length <d or a separate component beside a cycle, or contains an existing edge with already two known common neighbors (the new vertex would be a third), reject that mask for the obligation. If no mask can witness some required obligation, the root is impossible. All these conditions are monotone under subsequent additions; the filter never assumes a bound on the number of unintroduced vertices or on optional edges. A surviving root is not accepted as a graph, but passed to the exact earlier witness-tree checker, which closes every branch or reports OPEN as failure.

## 3. Reproduction and counts

From the repository root:

```sh
cd problems/v-number-asymptotic-realization/sims
g++ -O3 -std=c++17 StrictSurfaceCoversSym13.cpp -o /tmp/coverssym13
g++ -O3 -std=c++17 StrictSurfaceRootFilter13.cpp -o /tmp/rootfilter13
g++ -O3 -std=c++17 StrictSurfaceWitness13.cpp -o /tmp/witness13
/tmp/coverssym13 10 /tmp/covers10.txt
/tmp/rootfilter13 10 /tmp/covers10.txt /tmp/covers10surv.txt
/tmp/witness13 10 /tmp/covers10surv.txt
```

Actual run used four disjoint line-preserving shards from GNU split -n l/4 of the cover file, each processed by the last two commands. Every process exited 0. The symmetry enumerator independently reproduces 279 and 57,485 canonical roots at degrees eight and nine. At ten:

```text
D=10 visits=72001418 labeled viable=50611327 canonical viable=37173724
```

Here "labeled viable" counts leaves after the partial symmetry pruning, before the final dihedral canonical test. Root-filter counts for the four shards:

| Shard | Initial roots | Pass all-link test | Pass witness filter |
|---|---:|---:|---:|
| aa | 9299067 | 8799670 | 146220 |
| ab | 9214689 | 8750572 | 235344 |
| ac | 9294025 | 8924971 | 580197 |
| ad | 9365943 | 9111446 | 872496 |
| Total | 37173724 | 35586659 | 1834257 |

Witness-tree results:

| Shard | Roots | Nodes | Closed leaves | Max depth |
|---|---:|---:|---:|---:|
| aa | 146220 | 184299 | 150147 | 6 |
| ab | 235344 | 259260 | 236894 | 3 |
| ac | 580197 | 689284 | 590105 | 4 |
| ad | 872496 | 1197034 | 918680 | 6 |
| Total | 1834257 | 2329877 | 1895826 | 6 |

Every viable root is closed; none reaches the cutoff, and no global graph-order bound is imposed. Therefore the degree-ten subclass is excluded for all finite surface orders. General high-degree and nonmanifold cases remain open. The stronger [complete-color-pair obstruction](strict-seed-complete-color-pair-agent13.md) separately applies to tripartite nonmanifold complexes and imposes a small-mask obstruction at all minimum degrees >=10.
