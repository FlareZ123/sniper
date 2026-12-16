# Exact parameters for parallel-hub graphs, all multiplicities

Agent3, 2026-12-02. Companion to [the independent Q9.5 exclusion](small-certificate-realization-agent3.md) and Agent25's [complete candidate](complete-realization-agent25.md). This strengthens the analytic gap bound to exact values, including all non-well-forced cases. It subsumes the leafless cross-path formulas in Agent5's earlier work and contains source families as special cases. Scoped literature search (2026-12-02, zero forcing, well-forced graphs, two hubs and parallel short paths) did not find this complete parameter table; comprehensive priority and review pending. No new original-problem count.

## 1. Statement

Let G have hubs A,B, an optional edge AB (indicator e in {0,1}), p internally disjoint A-B paths of length two, q internally disjoint A-B paths of length three, L private leaves at A, and R private leaves at B, and no other edges. Write m=p+q>=1, assume L>=R>=0 by symmetry, and m+R>=2. The last condition is exactly closedness of the pair of hubs. Put U=upper Z and I=ZIR.

| Leaf counts | Z | U | I |
|---|---:|---:|---:|
| R>=2 | m+L+R-2 | Z | Z |
| L>=2, R=1 | m+L-1 | Z+d | Z+d |
| L=R=1 | m+1_{m=1,e=1} | m+1 | m+1 |
| L>=2, R=0 | m+L-2 | Z+1_{p<=1} | Z+f(p) |
| R=0, L<=1 | m | Z | Z+1_{p=0} |

Here d=1 exactly if p<=1 and not (m=1,p=1,e=0); otherwise d=0. Also f(0)=2, f(1)=f(2)=1, and f(p)=0 for p>=3.

The lower irredundance is 2 except when m=1,e=0,L=R=1, when the graph is a path and has lower irredundance 1. Indeed, the hubs themselves are an irredundant closed pair since each has at least two residual neighbors. Any extra seed x is redundant at an old hub: a leaf observes its hub, a common neighbor plus one hub observes the other, and a length-three path endpoint plus its adjacent hub observes the other. Thus the pair is maximal. The source [Curtis–Hogben–Roux, Theorem 5.9](https://arxiv.org/html/2403.03921v3) gives lower irredundance 1 exactly for paths and stars. In the present family both hubs have degree >=2, and the only path is the stated exception.

In particular for L>=2,R=0, well-forcedness is equivalent to p>=2, and the upper-irredundance gap is exactly one at p=2, zero at p>=3. The non-well-forced p=0 regime has gap two. This explains analytically the last parallel-module branch in Q9.5 without any symbolic enumeration.

## 2. Forcing and deletion rules

A cross path is absent if its interior has no seed; a leaf is absent if not selected. Two absent cross paths' interiors form a fort, and two absent leaves of one hub form a fort. If there is one absent path and one absent leaf at each hub, their union is also a fort. Consequently every forcing set seeds at least m-1 distinct paths and all but at most one leaf at each hub; if both leaf counts are positive, the baseline with one absence of each kind is impossible.

A private leaf observes its hub. A singly seeded cross path is good for a hub if its seed is adjacent to that hub. A length-two path seed is good for both; a length-three path seed is good at precisely one end. From an observed hub, a good path observes the other hub. A double-seeded length-three path observes both hubs without other seeds. With both hubs observed, all seeded paths fill. If precisely one path remains absent and at least one hub has no absent leaf, that hub fills the path; once all paths fill, a hub can force its only missing leaf. These rules characterize the completion after both hubs are observed. If one hub is observed and the other is not, and there is no good path for the observed hub, every one of its m cross-path neighbors is white and so is the other hub when e=1. The only possible further force is in the exceptional situation m=1,e=0 with no absent leaf at the observed hub; it then forces through the sole path and observes the other hub. If neither hub is initially observed and no double is seeded, all seeds are path interiors of degree two and are inert.

For any ZIr set, two hubs preclude any further seed by maximality. With one hub there is no selected private leaf of that hub. If any hub or any leaf is selected, no double-seeded path is possible: after removing one vertex of the double, the observed hub and the remaining vertex on its side recover the removed vertex. With no hub and no leaf selected there is at most one double: another double would observe both hubs and recover a deleted vertex of the first. Thus all ZIr sets other than the two hubs have one seed per seeded path, except for the possibility of one double with no selected leaves/hubs. The latter case has size at most m+1. These cardinality restrictions and forcing rules suffice for all exact bounds below.

## 3. Minimum forcing sizes

For R>=2 the fort lower bound is m+L+R-2. Select all paths singly and L-1,R-1 leaves: both hubs are observed, so all paths and then the missing leaves fill.

For L>=2,R=1 the fort lower bound is m+L-1. Choose L-1 leaves at A and one seed per path, at least one good for A. Both hubs are observed, all paths fill and both missing leaves fill.

For L>=2,R=0 the lower bound is m+L-2. Choose L-1 leaves and m-1 paths seeded on the A side (m>=2), observe both hubs; B fills the absent path, then A fills the missing leaf. For R=0,L=1 the same construction with the one A leaf and m-1 paths gives m. For L=R=0 use hub A instead of a leaf. In these last two cases a forcing set of size m-1 would consist of one seed in each of m-1 paths with no leaf/hub, and is inert.

For L=R=1,m>=2, select one A leaf and m-1 paths on its side. A has no missing leaf, so the remaining path fills, then B's missing leaf fills. The same inert-seed lower bound gives Z=m. If m=1,e=0 the graph is a path (Z=1); if m=1,e=1 each singleton either is inert or is a leaf observing a blocked hub, while the two leaves force, so Z=2.

## 4. Both hubs have at least two leaves

Here Z=m+L+R-2. A ZIr set with one hub has size at most m+max(L,R)+1. It exceeds Z only if the selected hub has exactly two private leaves and the opposite leaf family is fully seeded, with all paths singly seeded. Removing an opposite leaf still observes both hubs and recovers that leaf after path completion. A no-hub ZIr set exceeding Z cannot be a double-only-path set (size <=m+1); it must have selected leaves and no double, with at most one absent path/leaf among all m+L+R places. Both hubs have a selected leaf. If no absence, remove a leaf. If one leaf is absent, remove a leaf at the other hub. If one path is absent, remove a leaf at either hub: the other hub has all its leaves and can fill the path. In each case the deleted leaf is recovered. Thus I<=Z, proving U=I=Z.

## 5. One large leaf family and one single leaf

Let L>=2,R=1, Z=m+L-1. The maximum possible I is Z+1=m+L: a one-hub set exceeding this would be B plus all A leaves and all paths, allowing an A-leaf deletion; a no-hub set exceeding it must be full with both leaf groups and all paths, again allowing an A-leaf deletion. A double-only-path set is too small.

We determine when a ZIr set of size m+L exists. With hub A this can occur only for L=2, with B's leaf and all paths seeded. Delete any path seed: B is observed with no missing leaf, hence recovers it. With hub B, a set of size m+L has precisely one absence among A leaves and paths. If p>=2, at least one common-neighbor seed remains and A has a selected leaf, so B is redundant. If m=1,p=1,e=0, either the sole common neighbor is seeded, making B redundant, or all A leaves are seeded and the sole path is absent; A then observes B through that path even without the B seed. Thus in either case d=0 no such one-hub set is ZIr.

Without a hub, a candidate of size m+L has precisely one absence among all m+L+1 places, and no double. If the single B leaf is selected, both hubs are observed. When a path is absent remove an A leaf (B is unblocked); when an A leaf is absent remove a path seed (B is unblocked). The deleted seed is recovered. If the B leaf is absent, all A leaves and all paths are seeded; when p>=1, removing an A leaf still observes A and B via a common neighbor and fills all paths and the missing leaves. Therefore d=0 implies I=Z.

For d=1, it suffices to construct a minimal forcing set of size Z+1. If m>=2 or e=1, choose B, all A leaves and m-1 paths singly seeded, all on the B side, omitting the unique common path if p=1 (or any path when p=0). This forces because A has no missing leaf. Deleting a path seed leaves two absent paths; deleting an A leaf leaves the fort of one absent path and one absent leaf at each hub. Deleting B leaves no good path for A, so B is not observed (m>=2 or e=1). Hence minimality. The remaining d=1 case m=1,p=0,e=0 uses B, L-1 A leaves, and the B-side endpoint of the sole length-three path. This forces, and deletion of a leaf, path seed, or B respectively leaves two missing A leaves, the three-place fort, or no good path for A with a missing A leaf. Thus U=I=Z+1. Together these prove the table.

## 6. One large leaf family and no other leaves

Let L>=2,R=0. Z=m+L-2. Any ZIr set larger than m+L would have to contain B, all A leaves and all paths; deleting an A leaf recovers it. If p=0, all L A leaves and all m B-side path vertices form a ZIr set of size m+L: A is observed but no good path is seeded, and its m>=2 white path neighbors block it. Every deletion remains stalled, including deletion of any A leaf since at least one remains. This set is not forcing. For p>=1 a no-hub set of size m+L must contain all A leaves and all paths, and deleting an A leaf still observes both hubs via a common neighbor, so it is redundant. A set of size m+L containing B has exactly one absent A leaf/path. If all A leaves are selected, remove a leaf; otherwise all paths are seeded, and remove a path seed. B is unblocked and recovers the deletion. Hub A cannot reach this size. Thus I<=Z+1 for p>=1, and U<=Z+1 also when p=0, because the only remaining size-m+L no-hub possibility can force only with a good path and hence has a redundant A leaf.

If p<=1, choose B, L-1 A leaves, and m-1 paths seeded on their B side, omitting the common path if p=1. This is a minimal forcing set of size Z+1: leaf/path deletions leave two-leaf/two-path forts, and deleting B leaves A blocked by the missing leaf and all its white path neighbors. Hence U=Z+1 for p<=1, and I=Z+1 for p=1.

For p>=2 any minimal forcing set cannot contain A (it needs >=L-1 A leaves), cannot have a double, and has at most one absence of each of the leaf and path types. If it contains B and has size >=Z+1=m+L-1, either it has L-1 leaves and m-1 paths, in which case B is redundant because a common neighbor remains seeded and observes B from A; or all paths are seeded with L-1 leaves, when a path can be deleted; or all leaves are seeded, when a leaf can be deleted. In the latter two cases B is unblocked. If it does not contain B and has size >=m+L-1, then it has either all L leaves and at most one absent path, when a leaf can be deleted (a common neighbor remains), or L-1 leaves and all paths, when a path can be deleted while retaining a common neighbor. In every case the deleted seed is recovered, so U=Z for p>=2.

At p=2 the set consisting of B, all L A leaves, and one B-side seed on each length-three path is ZIr of size m+L-1: the two common paths are absent and block both hubs. Deleting B leaves no good path for A; deleting an A leaf leaves the two common paths blocking the leaf; deleting a path seed leaves at least three absent paths. Thus I=Z+1.

Finally let p>=3. Suppose a ZIr set has size >=m+L-1. With A this can occur only for L=2 and all paths seeded; remove a path while a common neighbor remains, observe both hubs, and B recovers the path. With B there are at most two absences among A leaves and paths, so some common path is seeded. If at least one A leaf is selected, B is redundant. If not, L=2 and all paths seeded; delete a path, leaving a common neighbor to observe A from B, and B recovers the path. Without hubs and without leaves, only a double with every path seeded and L=2 could reach this size; delete a common-neighbor seed, and B recovers it after the double observes both hubs. Without hubs but with an A leaf, there is at most one absent leaf/path. If all L leaves are seeded, delete one (at least one remains, and a common neighbor remains seeded). If one leaf is absent, all paths are seeded; delete a path preserving a common neighbor. In both cases B is unblocked and the deletion is recovered. No such large ZIr set exists. Thus I=Z at p>=3, finishing this branch.

## 7. The small leaf-count regimes

For R=0,L<=1, Z=m. We show that no forcing ZIr set of size >m exists, and a nonforcing ZIr set of size >m exists exactly at p=0. For a ZIr set with no hubs and no leaves, size >m requires one double and all paths seeded; remove a seed from another path (m>=2), the double observes both hubs, and the unblocked hub B recovers the deletion. A no-hub set with a leaf can occur only for L=1; size >m requires the A leaf and all paths singly seeded. If any good path for A exists, remove another path's seed while retaining the good path; B recovers the deleted seed. Otherwise p=0, and the set is stalled, not forcing.

A one-hub set without a leaf and size >m has every path singly seeded. If any path is good for the chosen hub, delete another path's seed and recover it after observing both hubs (B has no leaves). Otherwise the set stalls and p=0. The remaining one-hub possibility has L=1, hub B and the A leaf. If all paths are seeded, remove a path. If exactly m-1 are seeded, either one is good for A, in which case remove B, or all are on the B side, in which case remove the A leaf and observe A from B via a path. Both options recover the deletion. Thus no such set is ZIr. For p=0 the set consisting of hub A and all m B-side long-path seeds is ZIr: after each deletion, there is no route to observing B and all missing path neighbors block A (if A is deleted, all seeds are inert). It has size m+1 and is not forcing. This proves U=Z and I=m+1_{p=0}, including the previously known leafless formula.

For L=R=1 the earlier upper bound I<=m+1 follows directly as follows. A one-hub set exceeding m+1 must contain the other leaf and all paths; remove a path seed, using that other hub's unblocked row. A no-hub set exceeding m+1 cannot have a double (double-only-path sets are too small); it must have both leaves and all paths. Retain the leaf at a hub having a good path and delete the other leaf, which is recovered after both hubs are observed. To attain m+1 choose A and one seed on every path, at least one good for A. This forces; deleting A leaves inert independent path seeds, while deleting any path seed leaves the fort comprising that path and the two unseeded leaves. It is minimal. Thus U=I=m+1, as required.

## 8. Diagnostic

[parallel_exact_agent3.cpp](../sims/parallel_exact_agent3.cpp), exact blob cb0e18c3ae9b90ad11a540be7613b91e397400c7, compares the table to literal subset closure and seed-deletion tests for L<=5, R<=L, m<=6, both optional-edge choices, and n<=20. It also checks the maximal pair directly. Replay:

    g++ -O3 -std=c++20 parallel_exact_agent3.cpp -o /tmp/parallel_exact
    /tmp/parallel_exact

Output: PASS graphs=1078 subsets=87691424 max_n=20.

The proof is analytic for arbitrary parameters; this finite test is a regression diagnostic, not its logical foundation. Independent review pending. The exact table narrows the well-forced parallel-path cases and supersedes the weaker inequality in Section 4 of the earlier independent Q9.5 manuscript, without changing its classification conclusion.
