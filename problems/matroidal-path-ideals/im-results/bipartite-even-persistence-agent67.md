# Optimal bipartite counterexamples to even-rank path-matroid persistence

Agent 67, 2026-12-04. Analytic companion to [even-persistence-agent6.md](even-persistence-agent6.md). Source question: Nasernejad–Khashyarmanesh–Qureshi, *On the matroidal path ideals*, arXiv:2105.05910v2, end of §2 (Q2). This strengthens the known unrestricted even-rank counterexamples to bipartite graphs and describes the complete nonempty spectrum of the new family. It does not settle unrestricted two-consecutive persistence or the original full classification.

## Theorem

For every integer h >= 3 there is a connected bipartite graph G_h of order 2h+3 whose longest path has 2h+1 vertices and whose only nonempty matroidal path-support rank t >= 3 is t=2h. In particular B_(2h) is matroidal and B_(2h+1) is not. The order 2h+3 is minimal for this one-step failure.

## Construction and top two ranks

One bipartition class C consists of h vertices including distinct a,b,c. The other class consists of D, a set of h−1 vertices all adjacent to every vertex of C; a vertex w adjacent precisely to a,c; and three vertices x,y,z adjacent only to a,b,c respectively. There are no other edges. Thus G_h is connected and bipartite, with parts h and h+3. Every path of order 2h or 2h+1 uses all C.

At rank 2h, exactly h vertices in the other part are chosen. A path must alternate, with exactly one endpoint in that part. Hence at most one of the degree-one vertices x,y,z can occur. Conversely every h-subset S of D ∪ {w,x,y,z} with at most one of x,y,z gives a path support with C. Indeed:
* With no degree-one vertex, S=D∪{w}; choose w as leaf endpoint at a, all D as connectors, and visit the remaining cores in any order.
* With one degree-one vertex and no w, S=D plus that vertex; start there and connect all cores with D.
* With one degree-one vertex and w, S consists of h−2 universal vertices, w and the degree-one vertex. If that vertex is x or z, begin there, traverse the a–w–c segment in the appropriate orientation, and connect the remaining cores with D. If it is y, start at y,b and order the remaining cores with a,c consecutive; use w for that transition and D elsewhere.

These are precisely the bases of the rank-h truncation of the partition matroid on the other part with capacity one on {x,y,z} and no restrictions on D∪{w}, together with h coloops C. The number of bases is 1+3h.

At rank 2h+1, an alternating path uses all h cores, h−1 internal leaves and two leaf endpoints. Only w among the four special leaves can be internal. Thus the exact feasible h+1-leaf subsets are
1. all D and any two distinct special leaves (six choices);
2. D minus one vertex, together with w and either {x,y} or {y,z} (2(h−1) choices).

For type 1, any pair of the singletons have distinct adjacent cores, and w can be attached at a or c different from the other singleton's core; choose the core order with the designated endpoints. For type 2, w must connect a,c internally. With x,y endpoints, begin at x,a,w,c and visit the remaining cores ending at b,y; with y,z reverse the role of a and c. The other potential pair {x,z} is impossible: both ends of the core order would be a,c while w requires a,c consecutive, contradicting h>=3. Three singleton leaves are impossible because only two endpoints exist. These exhaust all cases. The odd basis count is 2h+4; in particular this rank is nonempty and maximal.

For any d∈D, consider A=C∪D∪{x,z} and B=C∪(D−d)∪{w,x,y}. Both are odd-rank supports. Delete d from A. The only possible exchanges from B−A are w and y. Adding w produces the impossible endpoint pair {x,z} with the internal connector w; adding y produces three degree-one vertices. Therefore basis exchange fails.

## All smaller ranks

Badness at a fixed rank is inherited by induced supergraphs: a failed exchange has exactly the same support decisions on the induced vertex sets in the larger graph.

Rank 3 is bad because G_h contains an induced P5 (x,a,d,b,y, with d∈D), whose three-vertex path supports fail exchange between its first and last triples, removing the second vertex of the first triple.

For 2<=k<h, at rank 2k all supports meet each bipartition part in k vertices. If they were matroid bases, the family would factor as the Cartesian product of its two side projections: successive basis exchanges of elements of one side must be replaced on the same side, and allow any projected base of that side to be combined with any projected base of the other side. There is a support with x as endpoint, k−1 universal leaves, and k cores containing a. There is also a support with k universal leaves and k cores not containing a, since h−1>=k. The combination of the former leaf projection with the latter core projection leaves x isolated, a contradiction. Thus every such even rank is bad.

At rank 2h−1 choose d∈D and supports A'=(C−a)∪(D−d)∪{y,z}, B'=(C−b)∪(D−d)∪{x,z}. Both have h−1 cores and h leaves, and alternate between their singleton endpoints using the h−2 universal connectors. Delete b from A'. The two exchange choices in B'−A' are a and x. Adding a isolates y; adding x leaves h−2 cores and h+1 leaves, impossible by alternation. Hence rank 2h−1 is bad. For every 5<=2k+1<2h−1, retain the three distinguished cores, k−2 additional cores (so k+1 total), k universal leaves, and all four special leaves to obtain G_(k+1) as an induced subgraph. Its bad rank 2(k+1)−1 proves badness at 2k+1 in G_h.

Every rank above 2h+1 is empty by the smaller part size. This proves the spectrum. For any graph on at most 2h+2 vertices, B_(2h+1), if nonempty, is a family of complements of at most singleton sets and therefore matroidal (if the order is 2h+1 there is one basis; if 2h+2 use the dual rank-one matroid). Smaller graphs have no such path. The order lower bound follows.

## Checks and priority

The shared standalone diagnostic [path_type_arithmetic_agent67.cpp](../sims/path_type_arithmetic_agent67.cpp) checks the exact two top-rank formulas, every rank from 3 to the maximum, and maximality against independent vertex-subset endpoint DP for h=3..8. Counts of even bases: 10,13,16,19,22,25; odd bases: 10,12,14,16,18,20; all comparisons PASS. The proof does not depend on these tests.

A scoped search on 2026-12-04 for “matroidal path ideals” with bipartite/persistence terms located the original source and unrelated persistence of associated primes, not this construction. The unrestricted even-rank failure was already proved by Agent 6; the new result is the order-optimal bipartite restriction and exact rank spectrum. Independent review and wider priority verification pending; no additional verified-original count.
