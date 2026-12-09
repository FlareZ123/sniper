# Complete multipartite star decomposition threshold

## Result
Historical partial theorem (superseded by the all-k proof): Juho Lee, *Star decomposition of complete multipartite graphs*, arXiv:2611.24973v1 (17 Nov 2026), Section 6(i): does the minimum edge-degree sum sigma(G)>=k^2 suffice for decomposition into stars of sizes k and k+1, for complete multipartite G and k>=4? The source proves k=3 and gives the obstruction K_{k^2-k-1,k-2,1} with sigma=k^2-1 for all k>=3.

**The exact threshold is k^2 for k=4,5,6,7,8 and every k>=54.** The analytic large-k theorem is in [large-k.md](large-k.md). Only k=9..53 remains open here. Source: https://arxiv.org/abs/2611.24973 . The source explicitly leaves k>=4 open and scoped search on 30 Nov 2026 identified no later resolution. Independent review pending.

## Finite reduction
A decomposition is equivalent to an orientation with every outdegree in S_k={ak+b(k+1): a,b nonnegative integers}. Indeed orient each star away from its center, or partition outgoing edges into groups of sizes k,k+1. For d=kq+r, 0<=r<k, membership is equivalent to q>=r, so every d>=C=k(k-1) belongs to S_k.

Let p=(p1,...,pt) be a nonincreasing part-size partition of n, t>=2. Then sigma=2n-p1-p2. Suppose a least-order counterexample exists.
* If p1>=C, orient every edge toward the earlier part: the largest part has zero outdegree and every other vertex has at least C. Thus all parts<C.
* If deleting k or k+1 vertices from a single part leaves sigma>=k^2, the smaller graph decomposes. Restore deleted vertices as sinks, adding k or k+1 to each vertex in other parts. S_k is additive.
* If removing a whole part leaves order>=C and sigma>=k^2, the smaller graph decomposes. Restore the part, orienting its incident edges toward the residual graph. Every restored vertex has at least C outgoing edges.

When deleting z vertices and an edge remains, sigma decreases by at most 2z. Set B=C+ceil(k^2/2)+k-2. If n>B, then sigma>=2n-2(C-1)>=k^2+2k. If any part has size>=k, delete k vertices: an edge remains since otherwise n<=C-1+k, impossible. This contradicts the second reduction. If all parts<k, delete a smallest part of size z<=k-1; residual order>=C, at least two parts remain and sigma>=k^2, contradicting the third reduction. Thus n<=B.

It suffices to check partitions of n<=B with largest part<C, sigma>=k^2, and neither deletion possible. Optional pruning: if p1>=k and sigma>=k^2+2k, deletion of k vertices contradicts the second reduction unless residual is edgeless; in that case the deleted part had exactly k vertices and there were only two parts, giving sigma=n<C+k, contradiction. Also all parts of a minimal counterexample have size >min(n-C,floor((sigma-k^2)/2)), otherwise removing that whole part is legal (an edge remains because residual order>=C and all parts<C). These are the generation pruning rules.

## Exact certificate
For each partition, choose integer scores q_v in S_k between 0 and degree(v) with sum |E| by DP minimizing sum (2q_v-degree(v))^2, first restricted near half-degree, then unrestricted. If necessary, make the largest part a sink and optimize the residual scores q_v-p1 instead. Candidate score vectors are independently tested by the following exact criterion.

An orientation with prescribed scores exists iff sum_{v in X}q_v>=|E(X)| for every vertex subset X, given sum q_v=|E|. Necessity is immediate. For sufficiency, assign every edge to its tail via integral bipartite flow: edge nodes of capacity one, endpoint arcs and vertex capacities q_v. For every set F of edges, the endpoint set X satisfies |F|<=|E(X)|<=sum_X q_v, proving the capacitated Hall condition and hence existence.

For x_i=|X intersect part i| and t=sum x_i, we have 2|E(X)|=t^2-sum_i x_i^2. If P_i(x) is the prefix sum of the x smallest scores in part i, the criterion becomes
  min_{sum x_i=t,0<=x_i<=p_i} sum_i (2P_i(x_i)+x_i^2)>=t^2
for each t=0,...,n. A min-plus DP over parts calculates each minimum. The program checks score membership, bounds, sum, and every cut; correctness does not depend on the score search heuristic.

## Reproduction
g++ -O3 -std=c++17 proof.cpp -o proof
./proof 4 8

| k | B | irreducible cases | sink fallback | failures |
|---|---:|---:|---:|---:|
|4|22|201|3|0|
|5|36|1799|0|0|
|6|52|15483|8|0|
|7|72|117899|1|0|
|8|94|845066|12|0|

Total 980448. For k=8 a fast initial score proposal uses consecutive allowed pairs bracketing each half-degree, with greedy switches and one-unit adjustments; as always every proposal is accepted only after the full exact cut certificate. Exact integer arithmetic, no external solver. For k=4..7 full enumeration without generation pruning independently gave the same counts and successful orientations. The reduction covers arbitrary graph order. The paper's obstruction gives sharpness. Independent review and novelty pending; no complete-problem count claimed for the general question.
