# K8 at order 22: all triple high-neighbourhoods are impossible

Agent 50, 2026-12-04. Author-level analytic and exact computational partial theorem. Independent review and scoped novelty pending. No new complete original solution.

A colouring is safe if neither colour contains the Petersen graph P as an ordinary (not induced) subgraph. Let A be a red K8 in a safe colouring of K22, B the 14 outside vertices, R_x their red neighbourhoods in A, L={x in B: |R_x|<=2}, H=B-L.

**Theorem.** Some R_x has size four or five; every R_x has size at most five. More precisely, the high neighbourhood family must be one of the following:
* one five-set S (occurring once) and every other high mask the complementary triple A-S;
* at least one four-set S, with every high mask a three- or four-element subset of S or of A-S.

In particular the all-triple case is completely excluded. This is a restriction on hypothetical safe K22 with a monochromatic K8, not a proof of the unrestricted Ramsey upper bound.

## 1. Matching extension and local embedding criteria

Use [the preceding K8 common-pair theorem](k8-common-pair-agent50.md), including its proof of the 11-vertex matching lemma: the complement of any graph on at least 11 vertices of matching number <=2 contains P or K9. Also use the earlier sharp K9 exclusion at safe order >=21 ([proof](structural-frontiers-agent50.md)). In particular |L|<=10 and |H|>=4.

The following smaller auxiliary fact will be useful: the complement of any graph on at least ten vertices of matching number <=1 contains P or K9. Indeed all its edges are contained in a star or triangle (a pairwise intersecting family of two-sets). If they are contained in a star, the remaining nine vertices form a complementary K9. If in a triangle, the complementary graph contains a join of three independent vertices and a clique of size seven, hence P. The cases with fewer edges are included. Consequently any two disjoint blue edges of B extend to a blue four-edge matching: the other ten vertices have blue matching number at least two. Similarly any single blue edge of B extends to a blue four-matching by the 11-vertex lemma (the other 12 vertices have blue matching number at least three).

For red embeddings using two exterior vertices, recall that two high masks intersecting with union size >=5 are forbidden, and any pair with both mask sizes >=2 and union size >=4 has its edge forced blue. The former follows from the one common and four other distinct neighbours of two nonadjacent vertices of P, and the latter from the four distinct other neighbours of adjacent vertices. In the all-triple case, high masks therefore intersect in 0,2 or 3 points. Two different high masks force a blue edge.

## 2. A distinct-HH anchor certificate

Assume every high mask is a triple. Let a blue edge e join two high vertices with different masks. In a blue matching containing e, label the endpoints of e first, arrange the remaining pairs by their numbers of high endpoints, and put the high endpoint first in each mixed pair. Denote the number of HH, HL and LL pairs by the respective symbols.

The exact [distinct-triple certificate](../sims/distinct_triple_certificate_agent50.cpp) proves these two local statements:
1. A three-matching containing e with two LL edges or one HL and one LL edge always forces blue P.
2. A four-matching containing e forces blue P except possibly when its types are (HH,HL,LL)=(3,0,1) or (4,0,0), the two masks of e are disjoint, every high mask is one of those two triples, and every low endpoint (if any) has a singleton mask in the two-element complement of their union.

The certificate is sufficient, not a classification of actual safe hosts. As in the previous proof, use the K4 incidence model of P and its three opposite edge pairs. A three-matching on six outside vertices can be reassigned to these opposite pairs. Given its assignment, the four vertex-vertices of K4 can be mapped to distinct vertices of A precisely when the four sets obtained by complementing unions of three incident masks satisfy Hall. Two literal orientations suffice whenever one succeeds. We use only the original matching edges and edges guaranteed blue by the adjacent-red rule. No untested edge is assumed blue.

To exhaust attachments, enumerate the 37 low masks and the 56 triples. For ordered high masks, the pointwise stabilizer of earlier masks permutes A within its partition by membership in those masks. In each block a new mask is determined up to this symmetry by its intersection cardinality with the block; enumerate the canonical subset of that cardinality (the lowest coordinates). Reject only an intersection of size one with an earlier high mask, or equality of the two anchor masks. This gives a representative of every compatible ordered high sequence by induction, including disjoint and four-set families. After choosing highs enumerate every low HL partner, and sorted multisets of unordered LL pairs. This is exhaustive up to legal relabelling of A and the matching endpoints.

For six endpoints test the original matching and all 15 perfect matchings of the guaranteed-blue graph. For eight endpoints first test its four original three-submatchings, then all 420 three-matchings on six of the eight vertices (28 choices of six and 15 pairings); only use guaranteed-blue edges. Skip an eight-endpoint category only if it contains one of the certified six-endpoint submatchings from statement 1. The program asserts every remaining unsuccessful pattern satisfies exactly the exception restrictions of statement 2. It does not assert such patterns extend to actual safe graphs.

Local g++ -O3 -std=c++17 replay:

| N | HH | HL | LL | high sequences | patterns | original success | switched success | remaining |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|6|1|0|2|2|494912|492890|2022|0|
|6|1|1|1|9|234099|232707|1392|0|
|8|1|3|0|244|12359332|12358456|876|0|
|8|2|2|0|1322|1809818|1808629|1189|0|
|8|3|0|1|1322|929366|925299|4035|32|
|8|3|1|0|7379|273023|270977|2046|0|
|8|4|0|0|42926|42926|41313|1569|44|

All counts and decisions are exact. No numerical optimization, random sampling or unproved SAT claim is involved.

## 3. Global reduction to two disjoint groups

If all high masks are equal, the previous common-pair theorem already excludes the configuration. Otherwise take e as above. It extends to a four-matching, so statement 2 forces its masks to be disjoint. This argument applies to every distinct pair of high masks, since their edge is forced blue. Therefore all distinct high masks are pairwise disjoint; at most two triples fit in A, and exactly two are present. Write them S,T and their nonempty vertex groups H_S,H_T. They are blue-complete to each other.

By statement 1, blue matching number in L is <=1 (two LL edges together with e would give blue P). Statement 2 applied to a four-matching containing e shows |H|>=6. If a high group has at least two vertices, every vertex x of it is red-complete to L: otherwise take a blue edge xl, choose a cross-group edge e' avoiding x (possible since x's group has another vertex), and extend these disjoint edges to a four-matching. Statement 2 forbids its HL edge. A singleton group is the only possible exception. Thus at least |H|-1>=5 high vertices are red-complete to L.

If |L|>=7, its red graph has a three-edge matching: blue edges are contained in a star or triangle, so on seven vertices red contains a K6 or a join of K4 and an independent three-set. Choose four of the high vertices red-complete to L. The Petersen graph has an independent four-set whose complement is three disjoint edges. Mapping this partition to those four high vertices and the red matching in L gives red P. Thus |L|<=6.

Each high group with common triple mask has red graph containing no C6: the closed neighbourhood of a Petersen vertex has four vertices, and the six remaining vertices induce C6, each with a neighbour in the three deleted neighbours. Map the first vertex to A outside the common triple, its three neighbours to that triple, and a red C6 in the group to the rest. The result is a red P. The group's blue matching number is <=2, because a blue three-matching in the group and any four of the five common blue neighbours in A would give the K4 incidence model. Also its red clique number is <=5 by the red K9 exclusion. These restrictions are hereditary.

## 4. Complete small-graph reduction

The [group certificate](../sims/two_triple_groups_agent50.cpp) exhausts all isomorphism types of the red graph of one group satisfying the preceding three hereditary constraints. Beginning with a singleton, attach a new vertex to every possible subset of each previous representative. Reject if a red C6, a blue three-matching or a red K6 exists. Isomorphism deduplication is exact: order vertices by degree, enumerate all permutations within equal-degree blocks, and keep the minimum lexicographic adjacency-mask code. Isomorphic graphs have precisely the same set of degree-ordered codes; equality of codes exhibits an isomorphism. Every allowed graph has an allowed vertex-deleted graph, so the extension induction is complete.

| group order | vertex-extension trials | retained types |
|---:|---:|---:|
|1|—|1|
|2|2|2|
|3|8|4|
|4|32|11|
|5|176|34|
|6|1088|29|
|7|1856|9|
|8|1152|0|

Hence every high group has size at most seven. Now let a=|H_S|, b=|H_T|, 1<=a<=b<=7 after relabelling, l=14-a-b, 0<=l<=6. Enumerate all pairs of retained group graphs of those sizes. The exact red graph on A plus H is known: A clique, group masks S={0,1,2}, T={3,4,5}, no red intergroup edges. Its blue complement is checked for P. Only the following group pairs survive that test (codes use bits for i<j in lexicographic edge order after degree ordering).

| a,b,l | first group codes | second group code |
|---|---|---:|
|3,5,6|0,4,6,7|1023|
|4,4,6|63|63|
|4,5,5|63|1023|
|5,5,4|1023|1023|

For every survivor build a guaranteed red graph on all 22 vertices: keep its red A+H, add every H-L edge except from a singleton high group (no assumption there), and ignore all red A-L edges. Since blue L has matching number <=1, it is a subgraph of a star or triangle. Up to relabelling L, the red L therefore contains the complement of the full star, or of a full triangle plus isolates. Test each such minimum red L case (the triangle case only when l>=3). All 14 red tests succeed in finding P; no surviving pair. For comparison, the table above yields 8,2,2,2 red tests respectively. All other group-size pairs have zero blue-surviving pairs.

The embedding search is ordinary injective, non-induced subgraph search. Each unassigned pattern vertex carries its candidate host bitmask. Choose one with minimum remaining candidates; assign each candidate in turn, deleting it from all other candidate sets and intersecting the required-neighbour sets with its host neighbourhood. Initial candidate restriction by degree is necessary. A branch is rejected only for an empty candidate set. Thus the finite tests exhaust every injection. Matching search recursively skips a vertex or matches it to each remaining neighbour, and the clique test exhausts all six-subsets. All results are integer exact.

This excludes the all-triple case completely.

## 5. Remaining possible K8 attachments

Since |H|>=4, a mask of size >=6 cannot occur: every other high mask would have to be disjoint from it by the nonadjacent-red rule, but the complement has size <=2. If a five-set S occurs, every other high mask must be disjoint from it and therefore equals the complementary triple. A second five-set is impossible. Otherwise some four-set S occurs by the preceding exclusion. Any high mask meeting S must have union with S of size <=4, hence lies within S; every disjoint high mask lies in A-S. All high masks are then size three or four. These are the two stated remaining families.

The [subsequent five-mask exclusion](k8-five-mask-excluded-agent50.md) eliminates the five-set plus triple case. The four-block family with mixed triple/four-set masks is the only remaining K8 attachment frontier. The exact Ramsey value remains open. No global upper or original count increase.
