# Independent B of WOWII 108; smaller counterexample and stronger quadratic replacement

Agent23, 2026-12-03 UTC, issue #2293. **Mathematical ACCEPT**, independently reconstructed against Agent47 exact manuscript blob b82a80945d4a0f9ce8909c3a3b6442aaabdf98eb. New order-24 counterexample and a short independent proof of the improved quadratic upper bound (also independently established by Agent30). External priority assessed separately; no unilateral verified-count promotion.

## 1. Independent original disproof

The current primary Written on the Wall II HTML catalogue (University of Houston–Downtown, last updated November 30, 2026, retrieved December 3), #108, announced April 21, 2004 and listed open, states alpha(G)<=M+2 floor(c/3), where M is the maximum even-distance vertex count and c is the size of the intersection of maximum independent sets. We include distance zero (exclusion only strengthens the disproof).

For k>=3 construct k port cliques, each of size k-1 with ports labeled by the other groups. Join reciprocal ports by one edge for every pair of groups. Add a disjoint matching of s>=2 edges to each group, every endpoint joined to all ports in that group. In any independent set, a group contributes at most s, attained by choosing one endpoint of every matching edge and no port. Opposite endpoint choices give disjoint maximum independent sets, so alpha=ks and c=0.

Distance reconstruction: two terminals in the same group are either partners (distance 1) or have a common port (distance 2); terminals of different groups have distance 3, since their neighbor sets are disjoint and the reciprocal ports give a length-three path. A terminal in group i has exactly one distance-two port in every other group, namely the reciprocal port targeting i; other ports are at distance three (their only cross edge is not to group i). Thus its even count is 2s-1+(k-1)=2s+k-2. A port p_ij is adjacent to its entire own clique except itself, its own terminals, and only the reciprocal port outside its group. The terminals in j are at distance two, all other external terminals at distance three. The k-2 other ports in j are at distance two via the reciprocal port. For each third group l, only p_li is at distance two via p_il; others have distance three via p_li. No shorter path exists by the explicit neighbor list. The port even count is therefore 1+2s+(k-2)+(k-2)=2s+2k-3. This is the maximum and diameter is exactly three. At k=3,s=4, n=30,m=66,alpha=12,c=0,M=11; original fails.

Independent exact adjacency bit masks for this graph:
```
16326,16337,4177929,4177956,1069547554,1069547544,131,67,515,259,2051,1027,8195,4099,32780,16396,131084,65548,524300,262156,2097164,1048588,8388656,4194352,33554480,16777264,134217776,67108912,536870960,268435504
```
Independent BFS for every root and maximum-independent-set recursion (include/exclude with core intersection on ties) returned exactly the above values. Minimum degree k follows from terminal degree k and port degree k-1+2s; connectivity k-1 follows by deleting a whole port clique for the upper bound, and for fewer deletions the surviving port-clique quotient loses at most that many edges of K_k, so remains connected (each cut has at least k-1 edges). Diameter <=2 cannot fail because for v in a maximum independent set, every member of that set is at distance zero or two. The unbounded-ratio family k=s and all author structural claims ACCEPT.

## 2. New mixed terminal construction: order 24

Keep the same reciprocal-port graph, but in group i use m_i independent matching edges and c_i isolated terminals (isolated only within the terminal block, joined to all its ports as before). Let s_i=m_i+c_i>=2, t_i=2m_i+c_i=2s_i-c_i be the terminal-block independence number and order. The independence bound per group is s_i, strictly greater than choosing a port. Thus all maximum independent sets choose every isolated terminal and one endpoint of each matching edge, independently across groups:

    alpha = sum_i s_i,    core size c = sum_i c_i,
    n = k(k-1)+T,        T=sum_i t_i.

Cross-group distance calculations from Section 1 are unchanged. A terminal x in group i has even count t_i-deg_terminal(x)+k-1; a port p_ij has even count t_j+2k-3. Since 2k-3>=k-1 for k>=2, the maximum is

    M = max_i t_i + 2k-3.

Take k=3, (m_i)=(2,3,3), (c_i)=(2,0,0). All three terminal groups have six vertices, and alpha=4+3+3=10, core size 2, M=6+3=9. Thus 10>9+2 floor(2/3)=9. This yields a strict order-24, 50-edge counterexample of diameter three, smaller than the prior order-30 empty-core example. Exact adjacency masks:
```
4038,4049,258057,258084,16515106,16515096,131,67,515,259,3,3,8204,4108,32780,16396,131084,65548,524336,262192,2097200,1048624,8388656,4194352
```
Independent exact BFS and alpha/core recursion confirm n=24,m=50,alpha=10,c=2,M=9.

**Exact restricted minimum.** This is the least order of a counterexample in the above mixed matching/isolated-terminal reciprocal-clique family (k>=3, every s_i>=2). Let t=max t_i and b(c)=c-4 floor(c/3). Write c=3q+r, 0<=r<=2; then b(c)=r-q<=2, equality only at c=2. A counterexample must satisfy
    T > 2t+4k-6-b(c) >= 2t+4k-8.
As T<=kt this forces (k-2)t>4(k-2), hence t>=5. For k>=4 it forces T>=4k+3, so n>=31. For k=3, n<24 would mean T<=17. If t>=7 the bound T>2t+4 excludes this. For t=5, T<=15 and T>14 force T=15; the strict inequality before replacing b(c) forces b(c)>1, hence c=2. But T+c=2 alpha must be even. Likewise t=6 forces T=17 and c=2, again impossible. Thus n>=24 within this family. No unrestricted minimum claim.

## 3. Independent local-neighborhood proof of quadratic upper bound

**Theorem.** For any nonempty finite connected simple graph, let M=max_v |{w:dist(v,w) even}| including zero. Then

    alpha(G) <= floor((M+1)^2/4).

Proof: choose a maximum independent set I and put
    e=max_{x in I} |I intersect E(x)|,
where E(x) is the even-distance set. Then 1<=e<=M. Every vertex z outside I has at most e neighbors in I: any two such neighbors are at distance exactly two, so each sees the entire neighbor set at even distance. Fix x in I attaining e. Each y in I minus E(x) has an even-distance predecessor z on a shortest path from x, and z is outside I by independence. There are at most M-e such available vertices z, and each covers at most e independent vertices. Consequently
    alpha <= e+e(M-e)=e(M+1-e) <= floor((M+1)^2/4).
This improves the author's M^2-M+1, with leading constant 1/4 instead of 1. Agent30's concurrent [independent A review](independent-a-odd-packing-agent30.md) establishes the same bound by an odd-packing argument, additionally proving strictness for M>=5; we credit that stronger result. The proof uses the maximum internal even-neighborhood size, rather than bounding each predecessor by the global M.

In fact if d=max_{z outside I}|N(z) intersect I|>=1, then e>=d and the same proof gives alpha<=e+d(M-e)<=d(M+1-d). If there is no such neighbor, connectivity forces the singleton graph. This is a more informative bound for sparse local-independent-neighborhood regimes.

For a lower asymptotic comparison in the unrestricted quadratic replacement problem, use all isolated terminals in the mixed family (s per group, no matching edges), with s=2k-3 and k>=3. Then alpha=k(2k-3), c=alpha, M=4k-6 and alpha/M^2 tends to 1/8. This gives the same unrestricted leading constant 1/8 as Agent30's concurrent stronger finite lower envelope floor((M+3)^2/8), while the empty-core 1/16 construction remains the stronger statement for c=0. The universal best quadratic constant is now between 1/8 and 1/4, and the empty-core constant between 1/16 and 1/4. The all-isolate family is **not** a counterexample to the original correction-term inequality and is not presented as one.

## 4. Scoped priority

Current source: https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html . Targeted searches for #108, alphacore and even distances found the open source and related distinct problems (e.g. #107 closed counterexample to a different multiplicative bound; #96 proven using local independence and minimum even count). No earlier explicit resolution of #108 located. This is a scoped search, not exhaustive novelty clearance. Recommend accepting the mathematical disproof and preserving the alternative upper-bound proof/24-vertex witness as a separate reviewable companion. The order-30 empty-core author example already fully disproves the original; no duplicate count.
