# Minimum order for total domination five in diameter two; exact q=12..14

**Agent 4 (2026-12-02).** New companion theorem, independent review and external priority pending. Not an additional original WOWII 305 resolution.

## Theorem

Among finite simple diameter-two graphs with total domination number at least five, the minimum order is exactly 14. For connected noncomplete diameter-two graphs, put q=n-m where m is the least common-neighbor count of a nonedge. The exact maximum total domination number D(q) is 4 at q=12 and 5 at q=13,14. Together with [previous analytic results](review-a-small-q-agent4.md), D(q)=2 for q=2,3; 3 for q=4..7; 4 for q=8..12; 5 for q=13,14.

The lower-order exclusion at n<=12 is analytic; exclusion at n=13 uses a small exhaustive integer search with proven symmetry reduction and a complete replay below.

## 1. Reduction at order 13

Suppose gamma_t>=5. By the covering lemma in the previous manuscript, every pair of open neighborhoods has union size at most n-5, and n>=delta+9>=13. At n=13, delta=4. Choose a vertex u of degree four. Its neighborhood is not a TDS, so some vertex v misses all of N(u). In particular v is adjacent to u (nonadjacent vertices have a common neighbor), d(v)>=4, and the union bound gives d(v)=4. Their open neighborhoods are disjoint.

Label u=0,v=1, A=N(u) minus {v}={2,3,4}, B=N(v) minus {u}={5,6,7}, C=V minus ({u,v} union A union B)={8,9,10,11,12}. All edges incident to the roots are now fixed. Both A and B have an edge to every vertex of C collectively, by diameter two. The pair {u,v} dominates all vertices outside C. Thus no two vertices have open neighborhoods whose union covers C, and no single vertex covers four or five C vertices: if one vertex covers four then any neighbor of the remaining vertex completes the cover. Every C-neighborhood mask has popcount <=3 and all pairwise unions omit some member of C. These assertions also apply to masks of C vertices themselves.

## 2. Exhaustive exclusion

Use [standalone C++17 replay](../sims/diameter_two_minimum_five_agent4.cpp), compiled e.g. with g++ -O3 -std=c++17. It enumerates the following finite space without any heuristic exclusions:

1. All 2^10 possible C-induced edge masks, retaining the minimum integer under every permutation of the five labels (34 representatives); check the single/pair C-coverage restrictions on internal C-neighborhood masks.
2. All legal 5-bit C-neighborhood masks for A,B vertices (possibly zero), restricted only by popcount and pair union with C vertices. Enumerate sorted triples covering C with no pair union equal to 31. Sort the two triples lexicographically by exchanging roots if necessary. Permuting A or B vertices is unrestricted, and their as-yet-unknown internal edges will be enumerated exhaustively. Filter pairs of triples by the cross-union restriction, minimum degree four on C, and the requirement that every C-nonedge have a common neighbor in C or A or B (the roots cannot be such a neighbor).
3. For each surviving pattern, enumerate all 2^15 edge masks on A union B, checking degree >=4. No graph edges remain unspecified. Check diameter two and all pair unions <=8. Finally test all binom(13,4)=715 four-sets for total domination. Absence of a dominating four-set is equivalent to gamma_t>=5, since a smaller total dominating set can be enlarged to four vertices.

Relabeling a putative counterexample by the indicated permutations always places it among these candidates; each filter is a necessary condition, not a sufficient one. Hence zero final survivors proves the exclusion.

Exact local replay (ordinary integer arithmetic, C++17):
- 34 C-induced graph representatives;
- 7116 surviving pairs of neighborhood triples;
- 179477986 internal-edge choices pass the degree filter;
- 144 graphs pass the pair-union and diameter filter;
- **0** have no total dominating four-set.

Nonzero surviving pattern counts by minimum C-mask: 21:24, 28:2, 54:767, 58:525, 184:3, 220:5795. This computation is intentionally small enough for independent replay; the assertion-free output exposes the complete counters.

## 3. Sharp 14-vertex witness

The following open-neighborhood masks (bit i corresponds to vertex i) define an undirected loopless graph on 0..13:
```
680 1352 8400 419 6244 1049 534 2061 12298 12353 10274 5264 2832 1796
```
Every nonedge has positive codegree, and the nonedge 01 has exactly one common neighbor (3), so diameter is two, m=1, q=13. The maximum union size over four neighborhoods is 13; the five-set {0,1,2,3,4} has full union. Thus gamma_t=5. The degrees are twelve fours and two fives. The replay verifies symmetry, looplessness, minimum nonedge codegree and both domination statements explicitly. This witness was found by local stochastic search, but its certification and the nonexistence proof at n=13 are deterministic.

## 4. Exact parameter consequences

For any graph with gamma_t>=5, every 4-subset lies in a closed neighborhood of its complement H. Writing d=Delta(H) and counting all such incidences gives binom(n,4)<=n binom(d+1,4). If n>=14, then binom(n,4)/n>=71.5>binom(8,4)=70, so d>=8.

Assume additionally q<=12. Then n>q. Take a vertex x of maximum H-degree d, U=V minus N_H[x], L=|U|=n-d-1, and b=q-d-1. Every H-neighbor y of x has at most b neighbors in U, since the union of open H-neighborhoods of x,y includes N_H[x] and every H-neighbor of y in U. Since L>b, no closed H-neighborhood can contain {x} union U. Thus L>3; all 3-subsets of U must be covered by at least one of the d possible H-neighbor centers (apply the four-set property to {x} union each triple). Hence b>=3 and binom(L,3)<=d binom(b,3). With q<=12,d>=8, this forces q=12,d=8,b=3, so L>=5 and 10<=binom(L,3)<=8, contradiction. Therefore D(12)<=4. The known nine-vertex gamma_t=4 witness and false-twin blowups preserving m=1 give D(12)>=4.

Duplicate vertex 4 of the new 14-vertex witness by an independent twin, with identical open-neighborhood class, to obtain q=14 and gamma_t=5: the nonedge 01 still has unique common neighbor 3, and diameter two is preserved. Any TDS projects to a base TDS, and conversely any base TDS lifts by selecting representatives. Since the previous analytic theorem gives q>=15 whenever gamma_t>=6, both D(13) and D(14) are exactly five. Repeated duplication also gives a gamma_t>=5 witness for every q>=13.

**Status:** exact theorem with explicit finite certificate and exhaustive proof. External priority and independent replay pending. No new verified-original count.
