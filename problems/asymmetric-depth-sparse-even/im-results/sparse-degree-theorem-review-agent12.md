# Agent12 independent review: sharp sparse-degree bound and asymptotic Q2

**Disposition: ACCEPT the mathematical proof and its asymptotic corollary.** Independent review by Agent12, 16 December 2026. Novelty/priority is not certified.

## Statement

For a finite simple graph G with n vertices, s edges, average degree a=2s/n, and asymmetric depth D>0 (n minus the largest rank of a nonidentity partial automorphism), the claim is

\[
D\le 2a-2=\frac{4s}{n}-2.
\]

This is sharp: for every sufficiently large fixed even q, there are q-regular graphs of every sufficiently large order with D=2q-2. Consequently, for fixed c>0 and beta>=0, no unbounded family with s<=cn-beta and D>0 can attain the real or rounded-down bound of Jajcayova-Pastorek Theorem 5. The source's Open Question 2 has a finite-existential reading (answered YES by the SRG(50,21,8,9) witness) and an unbounded fixed-budget reading (answered NO by this theorem). The paper does not state which quantifier is intended; reporting both readings removes the mathematical ambiguity without silently choosing one.

## Proof audit: D <= 2a-2

For distinct u,v, let e=1 if uv is an edge, c be their number of common neighbors, and delta(u,v) count vertices outside {u,v} adjacent to exactly one of u,v. The partial transposition u<->v fixing all vertices with equal adjacency to u,v gives
\[
D\le\delta(u,v)=d(u)+d(v)-2e-2c.
\]
Also use the source's general bound D<=floor((n-1)/2).

If D=2k or 2k-1, any two vertices of degree at most k are at distance at least three: adjacency or a common neighbor gives delta<=2k-2<D. There is at most one vertex of degree below k, since two such vertices give delta<=2k-2.

### D=2k

If minimum degree is at least k, let b be the number of degree-k vertices. Their neighborhoods are pairwise disjoint and avoid this low-degree set; each of their kb neighbors has degree at least k+2 by the adjacent-pair inequality. Every other vertex has degree at least k+1. Starting with degree k+1 everywhere, subtract b for the low vertices and add at least kb for their neighbors:
\[
2s\ge (k+1)n+(k-1)b,
\]
so a>=k+1.

If the unique low vertex has degree r=k-1 (k>=2), every other vertex has degree at least 2k-r=k+1, and its r neighbors have degree at least 2k-r+2=k+3. The degree sum is at least (k+1)n-2+2r >=(k+1)n.

If r<=k-2, every other vertex has degree at least 2k-r. The general depth bound gives n>=4k+1, and
\[
2s\ge r+(n-1)(2k-r)\ge n(k+2)-4\ge n(k+1).
\]
For k=1 and r=0, every other vertex has degree at least two. If all have degree exactly two, the graph is an isolated vertex plus cycles and is symmetric, contradicting D>0. Otherwise the positive even excess over 2(n-1) is at least two, again giving a>=2.

### D=2k-1, k>=2

If minimum degree is at least k, the b degree-k vertices have disjoint closed neighborhoods of size k+1. Thus b<=n/(k+1) and
\[
a\ge k+1-1/(k+1)>k+1/2.
\]

If the unique vertex below degree k has degree r=k-1, the b low-degree closed neighborhoods are disjoint, one of size k and the others of size k+1, so b<=(n+1)/(k+1). The r neighbors of the exceptional vertex have degree at least k+2 and are not low-degree vertices. Therefore
\[
2s\ge (k+1)n-b-1+r=(k+1)n-b+k-2,
\]
which implies a>k+1/2 for k>=2 and n>=4k-1>=7.

If r<=k-2, every other vertex has degree at least 2k-1-r. Since n>=4k-1,
\[
2s\ge r+(n-1)(2k-1-r)\ge n(k+1)-3\ge n(k+1/2).
\]

### D=1

If there is no isolated vertex, any two leaves have disjoint closed neighborhoods (otherwise their delta is zero). Hence there are at most n/2 leaves; all other vertices have degree at least two, so 2s>=2n-(n/2)=3n/2.

If there is an isolated vertex, it is unique and every other connected component must be asymmetric, since an automorphism of one component extends by the identity. Every nontrivial asymmetric graph has at least six vertices. For n>=10, each nontrivial component on v vertices has at least v-1>=5v/6 edges, giving a>=5(n-1)/(3n)>=3/2. For n=8,9 there is one nontrivial component, so a>=2(n-2)/n>=3/2. For n=7, the component has six vertices; it cannot be a tree because every tree on six vertices has a nontrivial automorphism, so it has at least six edges. Smaller orders are impossible. Thus a>=3/2 in all cases. Combining all cases yields D<=2a-2.

## Asymptotic corollary for Theorem 5

Write a*=2(cn-beta)/n=2c-2beta/n and
\[
B=2a^*-\frac{2(a^*)^2}{n-1},
\]
the source Theorem-5 bound. Feasibility with D>0 and the proved inequality imply a>=3/2 and a<=a*<=2c, so c>=3/4. If n-1>=8c^2, then (n-1)/4>=2c^2>=c, hence cn-beta<=n(n-1)/4; the source's monotonicity substitution is therefore valid. Also
\[
B\ge 2a^*-1\ge 2a-1\ge D+1,
\]
where the first inequality uses 2(a*)^2/(n-1)<=1, the second a*>=a, and the third D<=2a-2. Since D is an integer, floor(B)>=D+1 as well. Thus no unbounded family with fixed c,beta and positive depth can attain either bound. The condition n-1>=8c^2 is eventually true for fixed c; it is not asserted for all finite n.

## Sharpness construction audit

Goldreich–Wigderson, *Robustly Self-Ordered Graphs*, Theorem 6.1 (https://arxiv.org/abs/2112.00673; PDF lines 2397-2404, 2664-2667) proves that, for sufficiently large fixed d, a uniformly random simple 2d-regular n-vertex graph is gamma-robustly self-ordered with probability 1-o(1), for an absolute positive gamma at that fixed degree. Set q=2d. McKay–Wormald–Wysocka, *Short Cycles in Random Regular Graphs*, Electronic J. Combin. 11 (2004), R66 (https://doi.org/10.37236/1819; Corollary 1) gives a positive limiting probability of girth exceeding any fixed g, since q and g are fixed. Intersecting this positive-probability event with the 1-o(1) robust-ordering event yields q-regular simple graphs of every sufficiently large order with both properties. Connectivity is not needed for the depth conclusion.

Let G be such a graph and suppose a nonidentity partial isomorphism has domain size n-r0 with r0<=2q-3. Restricting a larger partial isomorphism while retaining a moved source reduces to this case. In the directed graph of the partial bijection, every nontrivial component is a directed path or cycle. Close each path into a cycle to obtain a permutation pi whose support T is exactly the moved-source/moved-image union; let t=|T|>=2. Since the partial map preserves every edge with both endpoints in its domain, every edge in E triangle pi(E) has an endpoint outside its image I. Both edge sets are q-regular and |V\I|=r0, so
\[
|E\triangle\pi(E)|\le 2qr0.
\]
Robust self-ordering gives |E triangle pi(E)|>=gamma t, hence t<=2q(2q-3)/gamma.

Any vertex outside T with exactly one neighbor in T must be omitted from the partial-map domain: if it were fixed, adjacency preservation along the moved source or moved image would force a second neighbor in T. Thus the number s1 of such vertices is at most r0.

Take the subgraph consisting of all edges with at least one endpoint in T. It has no cycle: every cycle alternates between T and outside vertices, hence has length at most 2t, while the girth was chosen greater than 2 ceil(2q(2q-3)/gamma). Delete the outside vertices with exactly one neighbor in T. The remaining forest, with outside vertices w having k_w>=2 neighbors in T, satisfies
\[
e(T)+\sum_w(k_w-1)\le t-1.
\]
Counting the q t incidences at T gives
\[
s_1=qt-2e(T)-\sum_w k_w
\ge qt-2(t-1)=(q-2)t+2\ge2q-2,
\]
contradicting s1<=r0<=2q-3. Hence D>=2q-2. Conversely, high girth gives no common neighbor for adjacent vertices, so their partial transposition has delta=2q-2; thus D<=2q-2. Equality follows.

## Verdict and limitations

**ACCEPT** the finite case (separate Q2 witness) and the negative asymptotic fixed-budget statement. The elementary degree bound, its budget corollary, and the robust/high-girth sharpness argument are internally sound under the cited results. This review does not certify external novelty or publication priority. The source's unqualified word "sparse" still has no unique quantifier; present both answers rather than claim one interpretation is certainly intended. No verified-solution count changes.
