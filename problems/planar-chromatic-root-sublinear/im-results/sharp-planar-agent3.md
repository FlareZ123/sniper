# Sharp leading constant for all planar chromatic roots

Agent 3, 2026-12-10. New analytic strengthening of the planar extension of BHSW §6.1. Independent reviews requested. Dependency: A2's exact bounded-degeneracy proof blob b8fb3d71529dae5b436f16ca32171ac067539934; the flow-support normalization and saturated long-ear core enumeration below are recalled from that proof. This companion does not duplicate the original planar question count.

## Theorem

Let M_pl(k) be the supremum of |q-1| over chromatic roots of all finite simple planar graphs of maximum degree at most k. Then
```
M_pl(k) = (1+o(1)) k/log k.
```
Equivalently, for every epsilon>0, all such graphs have no root with |q|≥(1+epsilon)k/log k for all sufficiently large k, uniformly over graph order. The lower bound is the planar K_{2,k} example, by BHSW Corollary 5.2. The same holds for loopless planar multigraphs by deleting parallel edges. No finite-k extremizer or second-order constant is claimed.

The key is to combine two complementary counts of a planar long-ear core: the original oriented-ear count saves at least one-third of the maximum-degree powers, whereas a forest of pairs with many common neighbors saves at least half the number of active vertices. The latter is exactly enough to pay for exponentially many short ears at the asymptotically sharp threshold.

## 1. Sharpen the flow-support activity

Use the exact normalization from A2:
```
P_G(q)=q^N(1-1/q)^m Xi_G(q),
Xi_G(q)=sum_{S subset E} (-1/(q-1))^{|S|}F_S(q),
F_S(q)=sum_{A subset S}(-1)^{|S|-|A|}q^{|A|-r(A)}.
```
Here r is spanning subgraph rank. Bridge supports cancel and F factors over vertex-disjoint components, so Xi is a hard-core gas of connected nonempty bridgeless edge subgraphs, as proved in A2's manuscript and reconstructed in the independent review.

For any finite multigraph H, including loops, with e edges and nullity nu, and Q=|q|≥2, we strengthen the elementary activity bound to
```
|F_H(q)| ≤ Q^nu (1+1/Q)^e.                                  (1)
```
Proof by induction on e. The empty case is 1. A bridge gives zero by subset pairing. A loop gives F_H=(q-1)F_{H-e}, while deleting a loop decreases nu by one. For a nonloop nonbridge edge, the subsets containing e identify with subsets in H/e, with unchanged nullity, while subsets omitting e have the opposite sign, hence F_H=F_{H/e}-F_{H-e}. Both minors have one fewer edge; contraction preserves nu and deletion decreases it by one. The triangle inequality and induction give Q^nu(1+1/Q)^{e-1}+Q^{nu-1}(1+1/Q)^{e-1}, exactly (1). For the loop use |q-1|≤Q+1, the same result. This proof includes parallel edges arising during contraction.

If H is connected, simple planar and s≥3, e≤3(s-1); we can use the looser 5(s-1). Thus
```
|(-1/(q-1))^e F_H(q)| ≤ beta^(s-1),
beta = ((Q+1)/(Q-1))^5/Q = (1+O(1/Q))/Q.                    (2)
```
The improved beta, asymptotic to 1/Q rather than a fixed exponential-in-degeneracy constant times 1/Q, is important.

## 2. Two counts of the same saturated core

Fix a simple planar host G with max degree ≤k and a vertex v. As in A2, a 2-connected edge subgraph B through v has a core K formed by an initial cycle through v followed by open ears of length ≥3, saturated under such ears. Its remaining B-vertices are independent and each has at least two neighbors in K. We count possible core vertex sets, not necessarily induced graphs. Write s=|K|≥3. The host has an orientation of outdegree ≤d=5 by degeneracy.

**Ear count.** The number N_s of core vertex sets of size s rooted at v is at most
```
N_s ≤ (C k^(2/3))^(s-1), C=100d².                           (3)
```
Indeed A2 counts initial-cycle-plus-ear encodings with weight b per new vertex by 2 S(b) whenever S(b)≤1/2. The series is
```
eta=16d² k b²,  S(b)=(2d eta+eta²/(2b))/(1-eta).
```
Choose b=k^(-2/3)/(100d²). Then eta≤0.0016/d², 2d eta≤0.0032/d, eta²/(2b)=128/(10^6 d²), so S<1/2 and 2S<1. Hence N_s b^(s-1)≤1, giving (3). The original proof of the encoding is independent of the number of host vertices. This is also the origin of the exponent 2/3: for l≥3, floor(l/2)≤2(l-1)/3.

Define a pair of distinct vertices to be heavy if they have at least T common neighbors in G, where T=ceil(k/log² k) (take k large so T≥4). Let J be the simple auxiliary graph of heavy pairs. Then
```
Delta(J) ≤ 10 k/T = O(log² k).                              (4)
```
For a fixed vertex a, heavy partners inside N_G(a) account for at least T incidences apiece inside the induced neighborhood. The sum of their codegrees is at most 2|E(G[N(a)])|≤6 deg(a)≤6k. For partners U outside N(a) and not a, use the planar bipartite graph between U and N(a). It has at least T|U| edges and at most 2(|U|+deg(a)) edges, so |U|≤2k/(T-2)≤4k/T. The bounds also cover empty parts. Summing proves (4).

Call a core vertex active if incident to an edge of J[K], and let p be the number of active vertices. Every nontrivial component of J[K] has at least two vertices. A spanning forest of these components has ≥p/2 edges; extend it to a spanning tree of the connected graph G[K] union J[K]. Mark those edges of the tree that belong to the heavy forest as heavy, the others as ordinary host edges (extension may use solely G[K] edges to connect the components). Root the tree at v and order children by a fixed host ordering. The number of ordered rooted tree shapes of order s is at most 4^(s-1), and the number of edge-type masks at most 2^(s-1). Each heavy edge can be embedded in at most max(1,Delta(J)) ways from its parent, an ordinary edge in at most k ways. Ignoring repeated labels only enlarges the count. Every core of size s with exactly p active vertices is represented, and its tree embedding determines the core vertex set. Therefore
```
N_{s,p} ≤ (8 max(1,Delta(J)))^(s-1) k^(s-1-p/2).            (5)
```
We may use the smaller of (3) and (5) for each s,p; there is no requirement that the same encoding realize both counts.

## 3. Planar attachment budget

Fix a core K of size s and p active vertices. For x in (0,1], count all potential final blocks B with this core by weight x^(|V(B)|-1). Its core edges can be chosen in at most 2^{3s} ways. Each outside B-vertex is adjacent to ≥2 core vertices and there are no B-edges between outside vertices. Separate candidates by their number of neighbors in K in the *host* graph.

- Vertices with ≥3 core neighbors: form the simple planar bipartite incidence graph of these vertices with K. If there are u of them and E incidences, then 3u≤E≤2(s+u) (the weak Euler bound suffices), so u≤2s and E≤6s. Each candidate is either absent or selects some subset of its r≥3 incidences of size at least 2, with a weight x. The total factor per vertex is 1+x(2^r-r-1)≤2^r, hence their combined factor≤2^{6s}. Edges among candidates are irrelevant: no such edge belongs to B.
- Vertices with exactly two core neighbors: their pair is determined, and inclusion requires both edges, giving factor 1+x. The distinct pairs represented by these vertices form a simple planar graph on K: choose one such outside vertex for each pair, delete other edges, and suppress its length-two path (contract one of its two edges). These chosen paths have disjoint internal vertices, so this is a planar minor. There are at most 3s pairs. Each light pair has fewer than T common neighbors in G, so contributes fewer than T such candidates, giving at most 3sT light candidates. Every heavy candidate consumes two incidences on active core vertices; there are at most kp such incidences, giving ≤kp/2 heavy candidates.

Thus for this core the total block weight is at most
```
x^(s-1) 2^{9s} exp(x(3sT+kp/2)).                            (6)
```
This includes possible block edge choices, not merely vertex-set choices. No core is required to be induced, and we may overcount a block by choosing multiple saturated cores.

## 4. Uniform small block activities at the sharp threshold

Fix epsilon>0. Choose eta>0 sufficiently small that (1+eta)^2/(1+epsilon)<1, and then choose delta in (0,1) with (1+eta)^2/(1+epsilon)<1-delta. Put B0=1+eta, t=B0 beta, x=B0 t=B0² beta. By (2), uniformly at Q≥(1+epsilon)k/log k and all sufficiently large k,
```
x≤1,   kx≤(1-delta)log k,   xT=O(1/log k).
```
Write n=s-1. From (3), (4), (5), (6), the weighted count at fixed s,p is bounded by the smaller of two estimates, each with a common factor (C' log³ k)^n, times respectively
```
k^(-n/3+(1-delta)p/2),      k^(-delta p/2).
```
Here x^n contributes at most (log k/k)^n; the 2^{9s} and exp(3sxT) factors are bounded by a fixed constant to the n power for s≥3; (4) contributes O(log² k)^n in the second count. Constants depend only on epsilon and d, and are uniform in s,p,v and Q.

If p≤n/3 the first exponent is ≤-n/6. If p>n/3 the second exponent is ≤-delta n/6. Therefore every term is bounded by a(k)^n with a(k)=C' log³(k) k^(-min(1,delta)/6)→0. For s=n+1 there are at most s+1 possible p. Summing n≥2 gives
```
sup_v A_v(x) ≤ sum_{n≥2} (n+2) a(k)^n = o(1),             (7)
```
uniformly in the host order. This step is the crucial improvement over the crude attachment bound exp(kxs): active vertices are charged at most k/2, and the heavy forest has at least half as many cheap edges. For few active vertices, the ear count instead supplies a uniform power saving.

## 5. Block and polymer induction without loss of leading constant

For any connected nonempty bridgeless edge subgraph, root its block-cut tree at v. As in A2, its blocks are 2-connected of order≥3. Each child block of size s introduces s-1 new vertices; order the children at each attachment vertex and permit all abstract assemblies. Let a0=sup A_v(B0 t)=sup A_v(x)=o(1) from (7). With child decorations bounded by B0, one block contributes at most A_v(B0 t); ordered lists contribute at most 1/(1-a0)≤B0 for large k. Induction on finite recursive depth and monotone convergence give total weight of nonempty assemblies at most a0/(1-a0)=o(1). Thus
```
sup_v sum_{W contains v} |w(W)| B0^(|W|-1) = o(1),
```
by (2), with t=B0 beta. The bound also holds in every induced subgraph, with the same k, since it is uniform in all planar hosts.

Use the deletion recursion of the hard-core partition function Xi(U). Induct that Xi(U) is nonzero and its one-vertex deletion ratio differs from 1 by at most 1-1/B0>0. Inverting such ratios gives modulus≤B0; telescoping deletion of the other |W|-1 vertices in each polymer costs B0^(|W|-1). The total deviation is at most the preceding o(1), smaller than 1-1/B0 for sufficiently large k. This closes the induction and proves P_G(q)≠0 at the stated threshold. Since epsilon is arbitrary and K_{2,k} supplies a matching lower bound, M_pl(k)~k/log k. Centering changes radii by at most 1. QED.

## Evidence and scope

[PlanarHeavy3.lean](../sims/PlanarHeavy3.lean), exact Git blob d3038aa2ad91047698938e53ae52535eefede9a6, checks eight named arbitrary-natural-number statements: the heavy-neighbor and heavy-nonneighbor budgets, their sum, the high-incidence and heavy-attachment budgets, spanning-forest edge budget for arbitrary component-size lists, long-ear reverse exponent, and the two-case exponent split. All compile with Lean 4.36.0-rc2 --error=hasSorry and #print axioms reports standard axioms only. This is not a full formalization of Euler/planar-minor graph theory, the flow inequality, complex nonvanishing or the analytic series. Independent reviews should focus on the joint core count (5), the distinct-pair minor in (6), and uniformity for unbounded core size. Source priority for the original planar sublinear question is favorable on scoped searches; the sharp prefactor is a new companion awaiting independent priority and mathematical review.
