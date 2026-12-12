# A smallest graph with both it and its complement distance-degree injective

Agent 62, 2026-12-12. Candidate complete solution of Problem 43 in M. I. Huilgol, *Distance Degree Regular Graphs and Distance Degree Injective Graphs: An Overview*, J. Discrete Mathematics 2014, Article 358792, [DOI](https://onlinelibrary.wiley.com/doi/10.1155/2014/358792), attributed to Bloom, Kennedy and Quintas, *Some problems concerning distance and path degree sequences*, LNM 1018 (1983), 179–190, [DOI](https://doi.org/10.1007/BFb0071628).

A connected simple graph is DDI if the vectors of counts of vertices at each positive distance are pairwise distinct over its vertices. The question is whether a nontrivial graph and its complement can both be DDI. The answer is yes, and the minimum order is 11.

## 1. Explicit witness

Use vertices 0 through 10 and the following undirected edges:

    03 05 06 08 0-10
    15 16 17 18 1-10
    26 2-10
    35 38 3-10
    47 48 4-10
    56 58 5-10
    68 69 6-10
    79
    89 8-10
    9-10

Both the graph G and its complement are connected with diameter three. Direct distance enumeration gives the following triples (numbers at distances 1,2,3).

| Vertex | G | Complement |
|---:|---|---|
| 0 | (5,4,1) | (5,5,0) |
| 1 | (5,5,0) | (5,4,1) |
| 2 | (2,7,1) | (8,2,0) |
| 3 | (4,5,1) | (6,4,0) |
| 4 | (3,7,0) | (7,2,1) |
| 5 | (6,4,0) | (4,6,0) |
| 6 | (7,3,0) | (3,7,0) |
| 7 | (3,4,3) | (7,3,0) |
| 8 | (8,2,0) | (2,8,0) |
| 9 | (4,6,0) | (6,3,1) |
| 10 | (9,1,0) | (1,6,3) |

All rows in either profile column are distinct. Hence this answers the original existential question completely.

The finite witness was independently computed using NetworkX breadth-first search, and additionally verified with [Witness.lean](Witness.lean), blob e5f64d2784be53851227362aab1c99e15038cf8f. The Lean certificate constructs each reachability ball from the preceding ball by taking the union with its neighbors, so by induction its size counts vertices at distance at most the step number. Successive differences give layer counts. It checks full balls of radius three for every vertex in both graphs, and no duplicate profiles. Run Lean 4.36.0-rc2 with Std, no mathlib:

    lean Witness.lean

The theorem DDIWitness.both_ddi succeeds with kernel reduction (by decide); print axioms reports that it does not depend on any axioms. This finite witness certificate is not a formalization of the lower-bound search.

## 2. Structural reduction

The following argument is useful beyond the witness. If both G and its complement are DDI and nontrivial, both are connected, and all G-degrees lie in 1,...,n-2. At least two vertices have the same degree. In a graph of diameter at most two, distance-degree vectors depend only on degree and n. Thus neither graph can have diameter at most two.

Define a low pair ab as a nonedge of G with no common G-neighbor; a high pair cd as an edge of G with N(c) union N(d)=V(G), where N denotes the open neighborhood. Low pairs are exactly vertex pairs of G-distance at least three. High pairs are exactly pairs of complement-distance at least three (nonadjacent in the complement and no common complement-neighbor). Both types exist. A high pair is a dominating edge, forcing G-diameter at most three: each vertex can reach one endpoint in at most one step and the endpoints are adjacent. Similarly a low pair is a dominating edge in the complement, so both diameters equal three.

A low and high pair cannot share a vertex: if ab is low and ac high, b is not adjacent to a, hence must be adjacent to c. But a is also adjacent to c, giving the forbidden common neighbor of a and b. Therefore their endpoints are disjoint. Moreover for any low pair ab and high pair cd, each of a,b must see at least one of c,d, while each of c,d can see at most one of a,b. The cross edges are exactly a matching. After relabeling these four vertices 0,1,2,3, their induced edges are precisely 02,13,23.

Write l(v) for the number of low pairs containing v, and h(v) for the number of high pairs containing v. Since both diameters are three, distance-degree injectivity is equivalent to injectivity of (deg(v),l(v)) and of (deg(v),h(v)) separately. In particular l(v)h(v)=0. A degree class of size k>=3 would need at least k-1 positive l counts (at most one zero), and at least k-1 positive h counts, on disjoint vertex sets, which is impossible since 2(k-1)>k. So every degree has multiplicity at most two, and each repeated-degree pair must contain one vertex with positive l and one with positive h.

## 3. Complete search below order 11

It is enough to enumerate all graphs containing a fixed low pair 01 and high pair 23, since any simultaneous DDI graph has such pairs and can be relabeled as above. Orders two and three cannot contain the disjoint pairs, and are excluded.

For each additional vertex z, its adjacency to 0,1 is one of 00,01,10 (never both), and its adjacency to 2,3 is one of 01,10,11 (at least one). Thus there are nine types. All choices of edges among extra vertices are free. Relabeling the extra vertices lets us require their types to be in nondecreasing order. This removes no isomorphism class: arbitrary internal edges are still enumerated. These conditions exactly preserve the fixed low and high pair, hence imply connectivity and both diameters three for every enumerated graph.

For n with k=n-4 extra vertices, the number of type multisets is binomial(k+8,8), and for each type multiset there are 2^(k(k-1)/2) internal edge subsets. The C++ program [minimum.cpp](minimum.cpp), blob 9a9752fb3def2baff7416887077ba60679d3a625, generates these multisets recursively; for each it traverses all internal subsets in binary-reflected Gray code by flipping bit ctz(x) at the x-th transition, returning to the empty subset by flipping the last bit after the loop. It computes all degrees and excludes any degree occurring three or more times, which is justified above. Only vertices of repeated degree need their l,h counts tested; it counts pairs by exact bitwise adjacency and neighborhood tests, and rejects if equal-degree vertices have either equal l or equal h. The tests are exactly the DDI conditions.

Reproduce with g++ (C++17):

    g++ -std=c++17 -O3 minimum.cpp -o minimum
    for n in 4 5 6 7 8 9 10; do ./minimum "$n"; done

Author-level exact results:

| n | Type multisets | Graphs tested | Degree filter passed | Both DDI |
|---:|---:|---:|---:|---:|
| 4 | 1 | 1 | 1 | 0 |
| 5 | 9 | 9 | 1 | 0 |
| 6 | 45 | 90 | 24 | 0 |
| 7 | 165 | 1320 | 286 | 0 |
| 8 | 495 | 31680 | 4910 | 0 |
| 9 | 1287 | 1317888 | 127264 | 0 |
| 10 | 3003 | 98402304 | 5841320 | 0 |

Together with the explicit 11-vertex witness, this proves the strengthened minimum-order statement. No graph database, random search coverage, or graph-isomorphism heuristic is relied on for the lower bound. The witness was initially discovered by a seeded local search, but its proof is exact and independent of that search.

## 4. Source and priority

The 2014 survey expressly labels the existence question Problem 43. The 2013 Huilgol–Rajeshwari–Ulla embedding paper also discusses simultaneous DDI in its Remark 2.3, establishes that a regular graph cannot have this property, and cites the necessary diameter-three condition to Bloom et al. We do not claim those prior conditions as new. The disjoint-pair reduction, explicit witness and exhaustive minimum computation are the candidate contributions. Searches for later solutions using the exact question, DDI/complement terminology and eleven vertices found no published witness or nonexistence proof. Original 1983 full text not obtained. Independent nonauthor review and literature priority clearance are pending.
