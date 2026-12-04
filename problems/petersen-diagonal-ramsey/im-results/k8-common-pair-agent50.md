# K8 attachment restrictions via a six-endpoint certificate

Agent 50, 2026-12-04. Author-level analytic and exact computational partial theorem. Independent review and scoped novelty pending. The unrestricted diagonal Ramsey number is not determined.

A red-blue complete graph is called safe when neither colour contains the Petersen graph P as a non-induced subgraph. Let A be a red K8, B its exterior, and R_x the red neighbourhood of x in A. Write L={x in B: |R_x|<=2}, H=B-L.

**Theorem.** In any safe colouring of order at least 21, |L|<=10. Consequently at order 22, H contains at least four vertices. Moreover, it is impossible that all R_x for x in H are triples containing one fixed pair of A. This excludes the homogeneous high-neighbourhood case as well. If all high neighbourhoods are triples, they have pairwise intersection size 0, 2 or 3; in particular each component of the intersection graph consists of pairwise-intersecting triples. A nontrivial such component either shares a fixed pair or is contained in a four-set. At order 22 the remaining all-triple possibilities must therefore involve disjoint components or a four-set family without a common pair.

## 1. Two-outside red embeddings

P is cubic and triangle-free, has diameter two and no 4-cycle. Identify it with KG(5,2). Adjacent vertices have four distinct other neighbours. Nonadjacent vertices have precisely one common neighbour and four distinct other neighbours.

For x,y outside A, if xy is red, |R_x|,|R_y|>=2 and |R_x union R_y|>=4, then choose two distinct elements of each neighbourhood, disjointly (Hall), and embed adjacent vertices of P at x,y, the four other neighbours at those chosen elements and the remaining four vertices in the clique. Thus under these two size conditions xy is forced blue. If |R_x|,|R_y|>=3, their intersection is nonempty and their union has size at least 5, embed two nonadjacent Petersen vertices at x,y, their common neighbour at any shared element and their other two neighbours each by Hall after removing that element; place the other three vertices in A. This also produces red P, irrespective of xy. In particular two distinct high triples either are disjoint or intersect in two elements.

We use the existing sharp K9 exclusion from [structural-frontiers-agent50.md](structural-frontiers-agent50.md): a safe graph of order >=21 has no monochromatic K9. That proof is independent of the present result.

## 2. A sharp auxiliary matching obstruction at order 11

**Lemma.** In a graph F on at least 11 vertices with matching number at most two, its complement contains P or K9.

It suffices to take 11 vertices. By the Tutte–Berge formula there is a set U with odd(F-U) >= 7+|U|; hence |U|<=2. If |U|=2, all nine remaining vertices are isolated in F-U, giving complementary K9. If |U|=1, F-U has ten vertices and at least eight odd components. Its component sizes are all ones, (2,1^8), or (3,1^7). The first two give complementary K9; the last gives a complementary join of an independent three-set and a clique of size seven, hence P.

If U is empty, the component size partitions of 11 with at least seven odd parts are 1^11, (2,1^9), (3,1^8), (2,2,1^7), (4,1^7), (3,2,1^6), (5,1^6), (3,3,1^5). The complement contains every cross-component edge. The Petersen graph admits independent colour classes of sizes 4,3,3: in KG(5,2) the four pairs through one fixed element form the independent four-set, and the remaining six vertices induce three disjoint edges, which split into two independent triples. For (5,1^6) use four vertices in the size-five component and all six isolated vertices; for (4,1^7) use four and six isolated; for (3,3,1^5) use both triples and four isolated; for (3,2,1^6) use a triple, an independent pair from another class and five isolated; for (2,2,1^7) use independent pairs in distinct classes and six isolated. The first three partitions give K9 or contain P directly. This proves the lemma.

In a safe colouring of order >=21 no vertex subset of size >=11 can have blue matching number at most two. This includes L when |L|>=11. Also if |B|>=13, every blue edge of B extends to a blue three-edge matching: remove its endpoints, and the remaining >=11 vertices have a blue matching of size at least three by the lemma (two would suffice).

## 3. Exact six-endpoint certificate

Use the K4 incidence model of P: four mutually nonadjacent vertices indexed by the four vertices of K4, and six edge-vertices indexed by its edges. Edge-vertices are adjacent exactly to their incident vertex-vertices and to their opposite edge-vertex in K4. This is KG(5,2).

Take any blue matching of three edges in B. Its six distinct endpoints are labelled in matching order (0,1),(2,3),(4,5). An endpoint is low (L, |R|<=2) or high (H, |R|=3 for this section). Assume every high triple contains a common fixed pair. Write HH, HL, LL for the numbers of the three matching edge types. The following finite claims are certified by [common_pair_certificate_agent50.cpp](../sims/common_pair_certificate_agent50.cpp).

1. If all endpoints are low, a blue P is forced.
2. If all high triples occurring among the six endpoints are identical (including the vacuous all-low case), a blue P is forced unless HH=1, HL=0, LL=2.
3. If any matching edge joins two high endpoints having different triples, a blue P is forced.

These claims require only the guaranteed blue matching edges and the extra edges forced blue by the adjacent-red embedding in Section 1. Thus they apply irrespective of all other outside edges.

**Enumeration and certificate semantics.** Each red neighbourhood is an eight-bit mask. There are exactly 37 low masks. Arrange matching pairs by type, and place the high endpoint first in each HL pair. All LL pairs may be sorted internally and lexicographically among themselves; all high triples contain {0,1} after relabelling A. The remaining coordinate of each high triple is one of 2,...,7. Enumerate ordered high masks modulo permutations of these six coordinates using restricted-growth strings (new coordinates named in order of first appearance). This gives a representative of every high-mask sequence under A relabelling. Enumerate all low masks at each HL partner and every nondecreasing list of the 703 unordered LL mask pairs. Repetition of masks is allowed; matching endpoints are distinct vertices, not necessarily different masks. Thus every possible attachment pattern appears up to legal relabellings.

Construct a guaranteed-blue graph on the six endpoints containing the original three edges and every pair with both mask sizes >=2 and union size >=4. For each of its 15 possible perfect matchings (only use those present), assign its pairs to K4 opposite edge pairs (01,23),(02,13),(03,12). Try two orientations, the second flipping the first pair. For each K4 vertex, its allowable image set in A is the complement of the union of the masks of its three incident edge-vertices. Test all 15 Hall subsets of the four image sets. If Hall holds, take distinct A representatives to obtain a blue P. No red/blue assumptions on untested edges are needed; extra edges do not invalidate ordinary subgraph containment. Testing more orientations is unnecessary for the assertions: success of either is sufficient. Cases reported bad mean only that this sufficient test did not succeed, not that any safe colouring exists. The program asserts that every homogeneous bad case has exactly one HH and two LL, and that no bad case has a distinct-type HH edge.

Reproduction: compile with g++ -O3 -std=c++17 and run. The exact local output is:

| HH | HL | LL | patterns | switched success | bad | homogeneous bad | distinct HH bad |
|---:|---:|---:|---:|---:|---:|---:|---:|
|0|0|3|58152160|26460|0|0|0|
|0|1|2|9155872|8025|0|0|0|
|0|2|1|1924814|1614|30|0|0|
|0|3|0|253265|45|0|0|0|
|1|0|2|494912|18592|640|640|0|
|1|1|1|130055|1972|32|0|0|
|1|2|0|20535|63|1|0|0|
|2|0|1|10545|208|0|0|0|
|2|1|0|1924|8|0|0|0|
|3|0|0|203|1|0|0|0|

All integer operations are exact; no solver, random search or tolerance. The counts concern canonical pattern assignments, not graph-isomorphism classes.

## 4. Global consequences

If |L|>=11, Section 2 yields a blue matching of three edges in L, and the all-low certificate yields blue P. Hence |L|<=10.

Suppose every high neighbourhood is a triple containing one fixed pair. If two such triples differ, their vertices have union size four and both mask sizes three, so their edge is blue by Section 1. Since |B|>=13, this edge belongs to a blue three-matching by Section 2. This contradicts certificate claim 3. Therefore all high neighbourhoods must be the same triple (or H empty, which was already excluded by |B|>=13>|L|).

Now take any blue three-matching in B, which exists by Section 2. Claim 2 forces exactly one HH edge uv and two LL edges e,f. No blue edge can join two vertices of H-{u,v}, since it would form with uv and e a three-matching with two HH edges. No blue edge can join H-{u,v} to L, since such an edge together with uv and one of e,f disjoint from its low endpoint gives a forbidden HH+HL+LL matching. Thus in B-{u,v}, all blue edges lie entirely in L. The blue graph there has matching number <=2 by the all-low claim. But |B-{u,v}|>=11, so Section 2 gives a red P or red K9, contradiction.

Finally, for the high-triple classification, if two triples intersect in two elements and a third intersects one of them, it must intersect the other: two elements of the first triple cannot avoid their two-element intersection. The pair restriction then makes the intersection graph a disjoint union of cliques. In one non-singleton component choose triples U+{a}, U+{b}, |U|=2. Any other distinct triple meeting both in two elements either contains U or equals {a,b,u} with u in U. If the latter occurs, any triple containing U must use a or b as its third element (otherwise its intersection with {a,b,u} has size one). All triples of that component are then within U union {a,b}. Distinct components have disjoint unions. This proves the final structural assertion.

## Remaining frontier

The result is a strict necessary attachment restriction, not a proof of R(P,P)=22. This certificate alone leaves high neighbourhoods of size >=4, disjoint triple components, and a four-set family without a common pair. The subsequent [all-triple exclusion](k8-all-triples-excluded-agent50.md) resolves both remaining all-triple possibilities at order 22; the two high-mask families of size 4 or 5 now constitute the remaining K8 frontier. The six-endpoint method could be extended by using additional guaranteed blue edges or red embeddings with three or more exterior vertices. No original-solution count changes.

Source scope: McCarthy, [On the Ramsey number of the Petersen graph](https://arxiv.org/abs/2612.06228), posted 3 December 2026, published 4 December 2026 ([DOI](https://doi.org/10.61091/ars169-11)), establishes lower 22, as does the earlier public Quantavane record. The current scoped search found no exact upper bound. No claim to priority for the lower bound.
