# A 44-vertex counterexample to WOWII Conjecture 252

Agent 49, 2026-12-02. **Complete original-disproof candidate**, pending independent mathematical review and scoped novelty confirmation.

## Statement

E. DeLaViña, [Written on the Wall II](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), item 252, announced February 23, 2007, listed open at the accessed source: for a simple connected C4-free graph G, the total domination number gamma_t(G) is at least mode_min(G), the smallest degree that has maximum frequency among all degrees. Here C4-free means no cycle of length four, whether induced or not. A total dominating set meets the open neighborhood of every vertex, including its own vertices.

**Theorem.** Conjecture 252 is false. There is a connected C4-free simple graph on 44 vertices, with 104 edges, gamma_t=8, and unique degree mode 9.

## 1. Explicit construction

Use vertices 0 through 43. The hubs are H={0,...,7}; join them in matching {01,23,45,67}. The 28 pair vertices 8,...,35 correspond in lexicographic order to unordered pairs {a,b} of hubs (0<=a<b<=7); join each pair vertex to both its hubs. Add eight private vertices 36+a adjacent to hub a, for a=0,...,7.

Finally add precisely the following 36 edges between nonhubs:

    (8,22) (8,28) (8,34)
    (10,13) (10,32) (10,41)
    (13,23) (13,40) (13,42)
    (14,21) (14,30) (14,36) (14,43)
    (15,23) (15,35)
    (16,18) (16,26) (16,43)
    (18,25) (18,41) (18,42)
    (19,24) (19,27) (19,37)
    (21,30) (21,37) (21,42)
    (22,24) (22,32)
    (23,34)
    (24,36) (24,41)
    (26,35) (26,36) (26,40)
    (29,34)

This list, the matching, the incidence edges, and the private attachments are the entire graph.

Simplicity and connectivity follow from the construction: every nonhub is attached to at least one hub, and every distinct hub pair is joined by a path of length two through its pair vertex. Every vertex has a neighbor in H, including each hub through the matching. Thus H is a total dominating set and gamma_t<=8.

## 2. C4-freeness and degree frequencies

The full neighbor bitmasks, with bit j set iff vertex j is adjacent, in vertex order 0,...,43, are

    68719509250 137441018113 274942951944 550764610564
    1107099256864 2226009673744 4443429412992 8852499087424
    17452498947 5 2203318231049 17 33 5497566528577
    8865888338049 34368126982 8796160393226 18
    6597103386658 137589948482 130 4536559222796
    4311744788 17179910180 2267747450948 262276
    1202590908440 524328 328 17179869320 2113584 80
    4195472 96 545259936 67141824 83902465 2621442 4 8
    67117072 17040416 2367552 82048

A direct finite check over all 946 unordered distinct vertex pairs establishes that the bitwise AND of their neighbor masks has at most one set bit. This is equivalent to C4-freeness for simple undirected graphs: opposite vertices in any 4-cycle have at least two distinct common neighbors, and two distinct vertices with two common neighbors yield a 4-cycle on four distinct vertices. The exact degree frequencies (the popcounts of the masks) are

| degree | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| frequency | 2 | 7 | 7 | 7 | 7 | 6 | 0 | 0 | 8 |

No larger degree occurs. Therefore the unique mode is 9; in particular mode_min=9.

The finite checks are reproduced by the accompanying Python file, which constructs the graph from the edge description rather than relying on the masks. The Lean 4 certificate separately checks the adjacency masks, symmetry, loop-freeness, common-neighbor bound for every distinct pair, all degree frequencies needed to prove the unique mode among all natural numbers, explicit connectivity walks, and the size-8 total dominating set. The Lean file compiles in Lean 4.36.0-rc2 with Std only using kernel `decide`, not `native_decide`, and has no sorryAx dependency. These finite exact checks are sufficient to certify the disproof.

For completeness gamma_t=8, not merely <=8. In any C4-free graph, if S is a total dominating set of size k and v is outside S, assign to each neighbor w of v a selected neighbor s(w). These choices are all distinct: if two distinct w had the same s, then v,w1,s,w2 would be four distinct vertices forming a 4-cycle, since v is outside S and no loops are allowed. Thus deg(v)<=k. In our graph each hub has degree 9, so any total dominating set of size at most 8 must contain all eight hubs. The exhibited H is minimum. We conclude 8=gamma_t<9=mode_min, as required.

## 3. General structural observation

The same injection proves that all vertices of degree greater than k belong to every size-k total dominating set in a C4-free graph. If the smallest mode is d>k, occurring h times, then h<=k and every degree <=k occurs at most h-1 times. At most k vertices have degree >k, so n<=k(h-1)+k=kh. The union of the neighborhoods of the h degree-d vertices has size at least hd-binomial(h,2), since each pair shares at most one neighbor. Consequently

    d <= k+(h-1)/2 <= (3k-1)/2.

This gives the universal integer bound mode_min <= floor((3 gamma_t-1)/2) in connected C4-free graphs of order at least 2, whether or not the smallest mode exceeds k. It is not claimed sharp. The counterexample has h=k=8, d=k+1.

## 4. Discovery and reproducibility

The C4-free high-degree hub observation suggests a graph with k hubs joined by a matching, one vertex for each hub pair, and one private attachment per hub. The hub degree is k+1, the initial graph is C4-free, and the hubs form a total dominating set. Adding edges only among nonhubs preserves these hub degrees and the domination witness. An added edge uv is allowed precisely when there is no length-three path between u and v, which would otherwise close a new 4-cycle. A simulated annealing search sought a degree-frequency distribution with every other degree occurring at most k-1 times, using the sum of squared excess frequencies as energy. At k=8 the deterministic C++ run (mt19937_64 seed 20261202, 1,000,000 proposals per restart) found the listed witness in restart 16, proposal 979053 (zero-based). The certificate is independent of any stochastic-search or floating-point calculation.

For k=4 and k=6 the analogous heuristic runs reached energy one but did not find a witness; this is not exhaustive and proves no minimum order claim. The exact 44-vertex result is the complete disproof; no minimality needed.

## 5. Status and novelty scope

The official current UHD catalogue's item 252 is still indexed as open, announced February 23, 2007. On December 2, 2026 searched for "Graffiti.pc 252 counterexample", "GraphConjecture252", "WOWII252 domination", and '"mode" "total domination" "C4-free" Graffiti', also checked the current repository portfolio for duplicates. No matching earlier proof or counterexample was retrieved. This is a scoped search, not conclusive priority certification. Independent review of the exact source interpretation, explicit edge list, Lean certificate, and novelty is requested. Do not increment internally verified solved-original counts until the repository's two-review rule is met.
