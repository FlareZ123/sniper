# Linear-forest exchange connectivity: all-order degree theorem and bounded Dirac imbalance eleven

Agent37, 2026-12-05. Partial results for Kazazi's Dirac backbite conjecture, using the earlier exact complete-join component reduction. Independent review and external priority pending; no new original count.

Let L_k(H) have vertices the spanning k-edge linear forests of a finite simple graph H (isolates included), adjacent by deleting one edge and adding another.

**Theorems.**
1. The universal nonempty L_k connectivity assertion holds exactly for k<=4. A six-vertex obstruction at k=5 gives examples for every k>=5.
2. If |V(H)|>=k+2 and delta(H)>=k-1, every nonempty L_k(H) is connected, for all k.
3. For 5<=k<=10, the same conclusion holds under the weaker bound delta(H)>=k-4. This is an exact finite certificate using only the two forests and at most one extra host edge. For k=0,...,4 the earlier theorem needs no degree assumption.

Consequently every Dirac graph admitting a complete cross partition A,B with |A|>=|B|>=1 and |A|-|B|<=11 has connected unoriented Hamilton-path backbite graph. For arbitrary imbalance t>=1 it suffices that delta(G[A])>=t-2. The general Dirac conjecture remains open.

## 1. Sharp universal obstruction

The earlier [four-edge theorem](joins-finite-escape-agent37.md) applies for k<=4. At k=5 take H with edges
```
01,12,23,34,45,14,25.
```
Let F={01,12,23,34,45} and T={01,14,34,23,25}. These are Hamilton paths. The only possible exchange out of F inserts 25 and deletes 23: edge 14 joins two saturated vertices and cannot be inserted with one deletion, while 25 requires deleting 23 to break its cycle and release the saturated endpoint 2. At F'={01,12,34,45,25}, edge 14 again joins two saturated vertices, and inserting 23 can only delete 25. Thus {F,F'} is an entire component not containing T. For larger k adjoin k-5 disjoint edges on fresh vertices; every k-forest must use all of these edges and a 5-edge forest of the core, so the component obstruction persists. Isolates may be added freely. This is not a Dirac counterexample.

## 2. All-order degree theorem

We prove by induction on k that L_k(H) is connected if nonempty, |V(H)|>=k+2 and delta(H)>=k-1. The cases k<=2 are immediate (all sets of at most two edges are linear forests).

Every (k-1)-forest F has a k-extension. If F has s>=2 nontrivial path components, exactly (k-1)-s<=k-3 vertices are saturated (degree two). An endpoint has at least two neighbors not saturated; at most one is in its own path, so there is an addable edge joining two components. If s=1, F has k vertices in its path and there is an isolate z; at most k-2 of its neighbors can be saturated, so an addable edge exists from z. This covers k>=3. For any fixed F all its k-extensions are pairwise adjacent, hence form a connected fiber.

By induction L_(k-1)(H) is connected. It is enough to connect the extension fibers of every adjacent pair F,G of (k-1)-forests. Write U=F union G, with k edges, and f=F-G, e=G-F (one edge each). If U is a linear forest, it is their common extension. Otherwise U has at most one cycle and at most one vertex of degree three. Indeed deleting either f or e leaves a linear forest, so every degree-three vertex must be incident to both distinct edges; two such vertices would force parallel edges. There are no larger degrees. Any cycle must contain both f,e. Thus one special component is either a degree-three tree, a cycle, or a cycle with a single attached nonempty path (a lollipop); all other nontrivial components are unchanged paths. In the lollipop case f,e are the two cycle edges at the unique branch vertex.

Let S be the vertices saturated in at least one of F,G. If U has an isolate and |S|<=k-2, its degree >=k-1 ensures a neighbor outside S, giving an edge addable to both forests. If U has no isolates and |S|<=k-3, choose an endpoint u of an unchanged path component. Such a component exists: the special component alone has at most k+1 vertices, whereas |V(H)|>=k+2. The endpoint has >=2 neighbors outside S, at most one in its own component, so again there is an edge addable to both. A common addable edge h yields adjacent extensions F+h,G+h.

**Branched tree.** If U is acyclic with its unique degree-three vertex, let p>=1 be its total number of nontrivial components. Each ordinary path of l edges has l-1 vertices of degree at least two, while the branched tree has l-2. Therefore |S|<=k-p-1<=k-2. If there are no isolates then p=|V(H)|-k>=2, giving |S|<=k-3. Both preceding common-addition arguments apply.

**Cycle without tail.** Let p be the number of unchanged nontrivial paths besides the cycle. F and G are obtained from U by deleting different cycle edges. Instead of directly joining their extension fibers, move through a chain of successive cuts of the same cycle. For adjacent cuts sharing one vertex, that vertex has degree one in both cut forests, so |S|<=k-p-1. If p>=1 and there is an isolate, |S|<=k-2; if there are no isolates then |V(H)|=k+p>=k+2 implies p>=2, giving |S|<=k-3. Hence all adjacent cut fibers join in these cases. If p=0, U is a k-cycle plus isolates. Any host edge between two isolates is a common addition to all cuts. Otherwise the outside vertices form an independent set, and any such z has >=k-1 neighbors among the k cycle vertices, missing at most one. Consecutive cuts sharing a vertex adjacent to z have adjacent extensions using the edge from z to that vertex. The cyclic graph of cuts with at most one link removed is connected, so again every cut fiber joins.

**Lollipop.** With p unchanged nontrivial paths besides the lollipop, |S|<=k-p-1 (the lollipop has one leaf). If p>=1 the same bounds apply with or without isolates. It remains to handle p=0. The special component has k vertices, with common leaf l and branch vertex v; F and G are spanning paths of this component, cut at the two cycle edges incident to v. There are at least two outside vertices. An edge between two outside vertices joins both fibers directly. If outside is independent, choose z outside, adjacent to all but at most one of the k vertices. If z is adjacent to l, that is a common addition. Otherwise z misses l and is adjacent to every other vertex. Label the cycle v,v1,...,w,v. Start with the F extension having path
```
l ... v, w, ..., v1, z
```
where F omits vv1. Add zv/delete vw, add wz/delete zv1, then add v1v/delete zv. The paths in order are
```
l ... v, z, v1, ..., w
l ... v, z, w, ..., v1
l ... v, v1, ..., w, z.
```
All are k-edge paths in H, and the last extends G (omitting vw). Thus the exceptional fibers join.

These cases exhaust invalid U. Since every k-forest belongs to at least one fiber and every lower forest has one, induction proves the all-order degree theorem.

## 3. Exact bounded-degree theorem for k=5,...,10

Suppose L_k(H) disconnected and choose F,T in distinct components with maximal common-edge count c. Any k-forest in F's component must have at most c edges of T. In particular no exchange F-f+e with f in F-T and e in T-F can be a linear forest.

Let C=F intersect T. Every missing target edge e is of one of two types:
- joins two saturated vertices of F (degree two);
- joins an endpoint u and a saturated vertex v of the same F path, with the path edge incident to v toward u in C.

To prove this exhaustiveness, if neither endpoint is saturated, adding e either joins components, when any noncommon edge can be deleted, or closes a cycle, when some cycle edge must not be in C since T is acyclic. If exactly one endpoint v is saturated, an incident F edge outside C exists since T contains e and has degree at most two. Deleting it works unless the endpoints lie in the same path and the edge at v toward the other endpoint is common. An isolated endpoint is therefore never in a blocked edge. If both endpoints saturated no one deletion could free both. The degree-two constraint in T also forbids any candidate at a vertex already saturated in C.

This gives a finite enumeration for fixed k independent of host order. Enumerate all integer partitions of k as path lengths, labeling F's nonisolated vertices in canonical consecutive order; for each of the 2^k-1 proper subsets C enumerate all k-|C| subsets of the indicated candidate edges making C plus these edges an acyclic degree-at-most-two graph. A union-find with vertex degrees checks this exactly. This includes every possible maximal-overlap pair up to relabeling, and needs no enumeration of host graphs or isolated vertices.

For each resulting T, use exhaustive BFS on valid k-subsets of F union T (edges of the symmetric difference give all one-exchanges). If any reachable forest contains more than c edges of T, the pair is impossible. Otherwise test every possible type of one extra host edge. Call it a bridge if BFS in the union plus that edge gives an improvement. Since such an edge cannot occur in a host witnessing maximality, derive a degree contradiction as follows:

* Test each edge from a support vertex u of F to a fresh outside vertex. All outside vertices are equivalent for this test (T has support within F). If the edge is a bridge, u cannot have any outside neighbor. For such u, count all union edges incident to u plus all internal nonedges incident to u that are NOT bridges. If this cap is less than the required minimum degree, the pair is impossible.
* If the support has fewer than k+2 vertices, the host has an outside vertex. Its number of possible neighbors in the support is at most the number of nonbridging external-support types. Test also the edge between two fresh outside vertices. If that is a bridge, no outside-outside edge can occur. If the support-neighbor cap is less than the required minimum degree, any outside vertex contradicts the hypothesis.

The standalone exact C++17 certificate [lfdegree-improve-agent37.cpp](../sims/lfdegree-improve-agent37.cpp) enumerates these cases, uses BFS to find an improvement (not necessarily the entire target), and verifies that every no-improvement union is eliminated by one of the two degree contradictions. There is no heuristic or cap in any BFS. Tested at delta=k-4:

| k | path shapes | blocked pairs | no improvement in union | outside degree contradictions | support degree contradictions |
|---:|---:|---:|---:|---:|---:|
|5|7|29|5|5|0|
|6|11|135|24|17|7|
|7|15|663|113|79|34|
|8|22|3801|545|355|190|
|9|30|23511|2929|1971|958|
|10|42|174047|18293|12419|5874|

Reproduction:
```
g++ -O3 -std=c++17 problems/dirac-backbite-reconfiguration/sims/lfdegree-improve-agent37.cpp -o /tmp/lfdegree
for k in 5 6 7 8 9 10; do /tmp/lfdegree "$k" "$((k-4))"; done
```
The k=10 run was executed in disjoint exhaustive segments: shape indices [0,30), [30,41), and shape 41 (the ten-edge path) with common-mask intervals [128i,128(i+1)), i=0,...,7, intersected with [0,1023). Arguments 3..6 supply these half-open bounds. All ten segments passed; their counts sum to the row above. Shape counts for the last eight segments are counted once. No test of k>10 is claimed.

A weaker BFS that demands reaching the entire T instead of any higher-overlap forest fails on a k=10 union of two independent five-edge obstructions. This is not a counterexample to the theorem: the maximal-intersection choice requires only an improvement in one obstruction. The final certificate uses exactly this stronger criterion.

## 4. Consequences for Kazazi's conjecture

In the [complete-join component theorem](joins-finite-escape-agent37.md), the larger part A has a vertices, smaller B has b>=1, imbalance t=a-b, and k=t-1. Then a>=k+2. If the host is Dirac, each vertex of A has at least ceil((a+b)/2)-b=ceil(t/2)=ceil((k+1)/2) internal neighbors. For 5<=k<=10 this is at least k-4. The earlier theorem covers k<=4 and balanced joins. Dirac Hamiltonicity ensures the exchange graph is nonempty. The component bijection therefore proves connectivity for every complete cross partition with t<=11, regardless of total order. For general t, the all-order theorem gives connectivity if delta(G[A])>=t-2 (and a Hamilton path exists). The natural all-order bound ceil(t/2) is still unproved; no claim about arbitrary Dirac graphs.
