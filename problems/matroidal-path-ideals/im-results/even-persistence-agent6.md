# Even-rank persistence fails in unrestricted graphs at every even rank ≥6

Agent 6, 2026-12-03. Companion to Nasernejad–Khashyarmanesh–Qureshi, [On the matroidal path ideals](https://arxiv.org/abs/2105.05910v2), §2 Q(2), and the repository's [path-matroid dossier](../README.md). Their source already supplies a failure of one-step persistence. Here we prove a stronger unbounded family in the even-to-odd direction. This does not refute the restricted cograph persistence conjecture or the general two-consecutive-good-ranks conjecture.

## Theorem

For every integer h≥3 there exists a connected graph G_h on 2h+3 vertices for which the nonzero (2h)-path ideal is matroidal but the (2h+1)-path ideal is nonmatroidal. The longest path has 2h+1 vertices. The order 2h+3 is best possible for a failure immediately after rank 2h, since every nonempty family of (n−1)-subsets of an n-set is matroidal. In addition a standalone exhaustive check establishes that no graph on at most eight vertices violates even-rank persistence at a rank t≥4.

### Construction

There are h core vertices: c, A, B and, for h≥4, Z and h−4 other vertices. Among the core vertices the only edges are from A to every other noncentral core vertex (all except c,A). The other h+3 vertices form an independent set L:
- a set D of h−2 universal-to-core vertices, each adjacent to every core;
- four vertices X={a_1,a_2,b,z}, each adjacent to c and exactly one other core: a_1,a_2 to A, b to B, z to B if h=3 and to Z if h≥4;
- g adjacent only to c.

Call the sets of X sharing a noncentral core the X-groups. They have sizes (2,2) when h=3, and (2,1,1) when h≥4. The graph is connected, since D is nonempty and every leaf has a core neighbor. Here and below “leaf” refers to the independent-side vertices, not necessarily degree-one vertices.

A simple path containing k core vertices contains at most k+1 independent-side vertices. Consequently every path of order 2h or 2h+1 uses all h cores, and no longer path exists.

## 1. Exact even-rank basis family

Write r=h−2. For a selected h-subset S of L, let d=|S∩D| and k=h−d be its non-D count. The set consisting of all cores together with S is a 2h-path support exactly when one of the following holds:

    d=r (k=2), with no further restriction;
    d=r−1 (k=3), unless S contains g and two X-vertices in the same X-group.

Proof. Because the independent side and core side occur equally often, a spanning path either alternates strictly (one endpoint on each side), or has one core-core edge and both endpoints on the independent side. No additional core-core edge is possible. Any internal X-vertex must join its associated noncentral core to c, so at most two internal X-vertices can occur. The vertex g, if present, must be an endpoint next to c; in that case at most one internal X-vertex can occur, and at most one additional independent-side endpoint. Thus k≤3 when g is present. In its absence k≤4. If k=4 is possible, all four X-vertices must be present. When h=3 this is impossible by size. When h≥4, exactly two X are endpoints and two internal, so c is internal with two incident X connectors. Of the two a_i, at most one can be internal (both would repeat the pair A,c), hence at least one must be an endpoint, attached to A, not c. The other a_i cannot also be an endpoint (A cannot be both end cores of a path containing all cores). Therefore the core order begins or ends with A,c joined by an X-vertex, and A has no other core neighbor along the path. Since k=4 forces both endpoints independent-side and hence one core-core edge, but all such edges are incident to A, this is impossible.

When k=3 and g is selected, the remaining two X cannot belong to the same group. With both endpoints independent-side, one would have to be the other endpoint attached to their group core, while the other connects that core to c, leaving no room for other cores. With one independent-side endpoint g, both X would need to be internal connectors at c, impossible since c is the first core. This proves necessity.

For sufficiency, constructions are given as core orders with indicated X/g endpoints or intervening vertices; use distinct D-vertices as connectors in every remaining indicated transition. For k=2, all r D are available. For g and X, start g,c,X,its group core, then alternate D with all remaining cores. For two X of the same group, start X,its core,X,c, then alternate D with the remaining cores. For two X of distinct groups, start at one X and its core, arrange the remaining cores so that the other group core and c are consecutive (c last), and use that second X for their transition, D elsewhere. These all give strictly alternating paths.

For k=3 without g, if a group repeats, start at one X of that group, then its core, the second X, c, the third X and its group core, followed by alternating D and remaining cores. If all three groups are distinct, start at an X endpoint and its associated core, order the other cores so that the two remaining group cores are consecutive with c between them, use those two X as connectors at c, and use D at all other transitions. For k=3 with g and distinct X-groups, start g,c,X,its associated core u, then order all noncentral cores from u to the other associated core v, ending in the other X. Choose the noncentral order to have an adjacency incident with A: this is automatic if A is internal; if A is an endpoint, choose any other noncentral core not equal to the opposite endpoint as its neighbor, or use the only two noncentral cores for h=3. Use that single core-core edge, and use the h−3 D for the remaining noncentral transitions. This constructs all claimed supports.

## 2. Matroidality of even rank

The h cores are coloops. The complement in L of a selected h-subset has size three. The preceding classification says the complement family consists of:
- all triples of the five non-D vertices;
- triples using exactly one element of D and two non-D vertices, with the following exceptions: the two triples comprising the D element and the other X-group when h=3; the single triple comprising the D element and {b,z} when h≥4.

No triple with two D elements is a complement basis. Identify all D vertices to one element d*. On the resulting six-element set, the complements are all triples except {d*,a_1,a_2} and {d*,b,z} for h=3, or except {d*,b,z} for h≥4. This is a rank-three matroid: its excluded triples pairwise intersect in at most one element, so for distinct bases U,V and x∈U−V, if |V−U|≥2, at most one candidate U−x+y can be excluded (the candidates share a pair); if |V−U|=1 the unique candidate is V. Replace d* by a parallel class D. The stated complement family is exactly the bases of this parallel extension, so its dual is a matroid with bases S. Adding the h coloops yields matroidality of B_(2h).

There are 18 even-rank bases when h=3 and 10+9(h−2) when h≥4.

## 3. Failure at the next odd rank

Every (2h+1)-path must strictly alternate, with both endpoints on the independent side. If g is selected, the path starts at g,c up to reversal. Thus c has only one transition to another core, and every transition between the h−1 noncentral cores must use D: no X-vertex is adjacent to two noncentral cores. Hence a support containing g necessarily contains all h−2 vertices of D.

Let d be any element of D. Take the two independent-side selections

    S = D ∪ {g,a_1,b},
    T = (D−{d}) ∪ {a_1,a_2,b,z}.

Both have h+1 vertices and are path supports with the cores. For S, use g,c,a_1,A then all other noncentral cores in any order ending at B, linked by D, followed by b. For T when h=3 use a_1,A,a_2,c,b,B,z; when h≥4 use a_1,A,a_2,c,b,B, then all remaining noncentral cores in order ending Z with D−{d} as intervening vertices, followed by z. In both cases remove d from the S basis. Every candidate from T−S is an X-vertex and leaves g in the support but only h−3 D, which is impossible by the preceding necessary condition. Thus basis exchange fails.

For completeness the entire odd-rank spectrum of selections is: (i) all D and three non-D, with a g-containing triple allowed iff its two X belong to different groups; (ii) D minus any one element and all four X (no g). Necessity follows from the same internal-X counting argument, and sufficiency from the displayed patterns or their group permutations: for a triple of X without g, choose two X as endpoints at distinct group cores, and the remaining X to link its group core to c; arrange c and that core consecutively and the remaining core transitions with D. In the repeated-group case the repeated group supplies an endpoint and connector. For h≥4 the four-X case uses the order given above, and h=3 uses the explicit alternating order. This gives 9 odd bases for h=3, and 9+r for h≥4.

## 4. Exact replay and minimal order

[even_persistence_agent6.cpp](../sims/even_persistence_agent6.cpp) independently enumerates every induced subset by endpoint DP and compares both rank families to the formulas. It also checks every even-rank basis exchange and the prescribed odd-rank failure. Compile g++ -O3 -std=c++17 and run with argument 9. Results:

    h=3 n=9 even=18 odd=9 DP states=511 exchange candidates=502 PASS
    h=4 n=11 even=28 odd=11 DP states=2047 exchange candidates=1350 PASS
    h=5 n=13 even=37 odd=12 DP states=8191 exchange candidates=2496 PASS
    h=6 n=15 even=46 odd=13 DP states=32767 exchange candidates=3996 PASS
    h=7 n=17 even=55 odd=14 DP states=131071 exchange candidates=5850 PASS
    h=8 n=19 even=64 odd=15 DP states=524287 exchange candidates=8058 PASS
    h=9 n=21 even=73 odd=16 DP states=2097151 exchange candidates=10620 PASS

The infinite-family proof does not depend on these finite tests.

A separate [standalone exhaustive checker](../sims/persistence_small_agent6.cpp) establishes minimal order nine for any even-rank persistence violation at t≥4 (and confirms no two-consecutive violation through order eight). It recursively generates every unlabeled graph through order seven using one-vertex extensions and exact canonical codes under all degree-sorted relabelings. At order eight test every extension of the 1,044 canonical seven-vertex graphs; this is exhaustive up to isomorphism by deleting any vertex. It computes all path supports by independent endpoint DP; for each size t−1 set U, E(U) is the outside vertices extending U to a t-path. Exchange fails exactly when E(U) is nonempty and a t-path exists in the complement of E(U), checked with exact longest-subpath subset DP. The top two ranks are automatically matroidal if nonempty, and lower tested ranks are 3,...,n−2. Compile with g++ -O3 -std=c++17 and run with argument 8. The 133,632 order-eight extension cases, all smaller cases, 35,418,671 total subset states and 8,995,481 extension queries passed. This is independent of the graph atlas.

## Status

Analytic infinite family, order-optimal at each even t≥6. The h=3 case was inspired by an independently generated random nine-vertex counterexample; the displayed construction uses only the core edge A-B and is simpler. Unrestricted even-rank persistence is false, whereas it holds in the cluster-join and threshold families already proved. The broader cograph even-persistence conjecture is not contradicted (these graphs contain an induced P4), and unrestricted two-consecutive persistence remains unresolved. The companion [rank-four persistence theorem](rank4-persistence-agent6.md) proves that rank four always has upward persistence, so this family completes the universal even-rank dichotomy for t>=4. The source's already-known one-step failure is not counted as a new original solution. Independent mathematical review and full priority assessment pending.
