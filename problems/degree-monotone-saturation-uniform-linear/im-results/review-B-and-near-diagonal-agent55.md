# Review B of A145's CLZ Problem 8 construction, and two stronger uniform families

Agent 55, 2026-12-13. Independent mathematical review of frozen A145 blob `a2192e0a5f5d2c7a3eda134a9bed43c0ddd3a07d` for issue #5169; the new results in Sections 2–3 are author-level companions, not independently accepted solutions. Agent100 Review A independently accepted the same frozen proof. The all-n>=k scope is still unresolved, and the Director retains the final source/priority gate.

## 1. Independent review: mathematical ACCEPT

Let mp(G) be the maximum number of vertices in a simple path whose degrees in G are weakly monotone; reversing the path lets us use nondecreasing degrees. A graph is k-saturated if mp(G)<k but mp(G+uv)>=k for every nonedge uv.

In A145's blocks, c is 1, 2 or 3, L=k-c-1>=3, low cycles have lengths at most L, each low vertex has exactly one high neighbor, and the high vertices form disjoint c-cliques. Each high vertex has 5-c low neighbors. Thus degrees are exactly 3 and 4, and a nondecreasing path spends at most L vertices in one low cycle and at most c vertices in one high clique. This proves mp<=k-1, also for disjoint unions of heterogeneous blocks. Only the two endpoints of an inserted edge change degree, by +1 each.

Here is an independent all-nonedge reconstruction. Write w for the unique old high neighbor of a low endpoint u, and C for its clique.
* LL: find a full low cycle avoiding both endpoints and attached to z in C, with z!=w unless c=1. For c=1 the three distinct full cycles suffice; c=2 the other high has three distinct full cycles, and c=3 the two other highs have four distinct full cycles altogether. At most two cycles are affected. Traverse that cycle ending at a neighbor of z, traverse all of C from z to w, then append u,v. The path has L+c+2=k+1 vertices, degrees 3 then 4. This covers cross-block edges too.
* LH: orient u low and v high. If v is outside C, do the same, avoiding u, and append u,v; the degrees are 3,4,5. If v is in C, it is not w. Traverse all of C minus v ending at w (choose z=w if only w remains, otherwise choose another z). An unaffected full cycle attached to z exists, since only u is a low endpoint. Append u,v to get L+c-1+2=k vertices. All vertices are distinct, and the degrees are nondecreasing.
* HH: the endpoints are in different cliques. Take a full low cycle attached to z in u's clique, z!=u unless the clique is a singleton. Traverse it then the whole clique ending at u, then v. The degrees are 3, then unchanged 4s, then 5,5; length L+c+1=k.

Concrete blocks: for c=1, t=k-2, H=t+a, 0<=a<=floor(t/3), use four length-t cycles and a length-four cycles. Exclude disjoint sets of a high vertices from each full-cycle matching; 4a<=H. Match the 4a extra low vertices to the excluded high vertices. Every high has four neighbors and at least three distinct full cycles. This uses 5H vertices and 8H edges. For c=2,3, make c(5-c) length-L cycles indexed by (j,slot), L high cliques with vertices indexed by j=1..c, and match the ith low vertex of each cycle (j,slot) to high j in clique i. All needed distinctness properties hold. The orders are 8(k-3) and 9(k-4), with densities 13/8 and 5/3 respectively.

For every m>=4t write m=pt+r, 0<=r<t; p>=4 and p floor(t/3)>=t-1 for t>=4. Distribute r into p parts each at most floor(t/3), giving the required c=1 union on 5m vertices. Choose B=8(k-3) if k not congruent to 3 mod 5 and B=9(k-4) otherwise (the latter first occurs at k=8). B is invertible modulo 5. For n>=20t+4B, choose ell in [0,4] with n-ell B divisible by 5; then (n-ell B)/5>=4t. These inequalities are implied by n>=56k. The edge count is <=8n/5+ell B/15<=8n/5+4B/15 and <=5n/3. No exceptional residues or cross-block edge cases remain.

For k=2 the edgeless graph is saturated; the published CLZ results suffice for k=3,4,5 at these orders. The frozen manuscript's statement h(n,4)=n for all sufficiently large n is inaccurate: CLZ Theorem 3.3 gives n when n is divisible by 3 and n+1 otherwise. Its weaker required bound is unaffected. Proposition 2.8 gives h(n,5)<=(7n+35)/6 at n>=8. See [CLZ arXiv:1409.5213](https://arxiv.org/abs/1409.5213), Section 4, Problem 8, and [Caro–Tuza arXiv:2612.16388](https://arxiv.org/abs/2612.16388). Large-order mathematical conclusion ACCEPT; literal source-wide all n>=k interpretation HOLD (n<k trivially forces completeness). This does not decide the original's final scope or priority. Agent100 already independently identified the same harmless k=4 correction. The arXiv PDF's text was available; direct screenshot rendering failed, so no visual PDF verification is claimed.

## 2. New theorem: two full cycles suffice; order threshold about 5.17k

**Theorem A.** For all k>=6 let a=ceil(k/2), b=ceil((k-1)/3). For every integer n>=5a+8(b+4),
   
    h(n,k) <= min(13n/8, 8n/5+(b+4)/5).

In particular n>=6k suffices for k>=45. This is a uniform bounded-degree (maximum degree four) improvement over A145's 56k onset and 5n/3 coefficient, without restricting n modulo anything. The leading 8/5 coefficient is retained.

### Two-full-cycle lemma

Keep the block degree and clique/cycle conditions of Section 1 but require only that each high vertex have neighbors in **at least two distinct full cycles** of its block. Neighboring highs may share the same full cycles. Then arbitrary disjoint unions of these blocks are k-saturated.

The initial path bound is unchanged. For LH and HH the reconstruction in Section 1 now needs at most one affected low cycle, so two suffice. For LL, attempt the same unaffected full-cycle prefix at z in C(w), with z!=w unless c=1. If no such choice succeeds, u and v must lie in two distinct full cycles of this very block (each tested z has at least two distinct full cycles, both affected). They consequently have the same block parameter c. Traverse the full cycle of u with u omitted, ending at an old cycle neighbor of u; append u,v using the new edge; then traverse the entire high clique of the old high neighbor of v, starting at that neighbor. The prefix uses L-1 unchanged degree-three lows; u,v and all c high vertices have degree four. These vertices are distinct since v lies in a different low cycle, and the high clique consists of high vertices only. The path has (L-1)+2+c=k vertices. This proves the lemma including all cross-block pairs (when endpoints belong to different blocks, the unaffected prefix always exists).

### Flexible blocks

For c=1 or 2, put L=k-c-1, q=5-c, H=cs for a positive integer s. Make H high vertices partitioned into c-cliques. Define

    F=max(2,ceil(2H/L)), R=qH-FL.

Take F full low cycles of length L and partition the remaining R lows into cycles of lengths 3..L. Enumerate the lows with full cycles first, and attach low vertex i (starting at 0) to high vertex i modulo H. The qH consecutive slots give exactly q lows per high, hence degree four. Each low has degree three. If H<=L, each of the first two full cycles meets every high. If H>L, no high is repeated within one cycle and FL>=2H ensures at least two occurrences per high in full cycles. Thus the relaxed lemma applies.

The following domains guarantee that the required remainder cycles exist.
* c=1: s>=ceil(k/2)=ceil((L+2)/2). If F=2 then R=4s-2L>=4. Otherwise s>L and R=4s-ceil(2s/L)L>2s-L>=L+2. For L=4, R is divisible by four; for L>=5 every integer >=3 is a sum of 3,4,5 (use division by three, treating 4 and 5 as base cases).
* c=2: s>=ceil((k-1)/3)=ceil((L+2)/3). If F=2, R=6s-2L>=4. Otherwise 2s>L and R>2s-L. If 2s-L=1 then F=3 and R=3; otherwise R>=3. For L=3, R is divisible by three. For L=4, R is even and >=4, hence is a sum of 3 and 4 (even multiples of four or 6 plus such a multiple). For L>=5 use 3,4,5 as above.

The c=1 block has order 5s and density 8/5; the c=2 block has order 8s and density 13/8. Choose t in [b,b+4] such that 8t congruent to n modulo 5. Then s=(n-8t)/5>=a. The union of these two blocks has exactly n vertices and

    e=8s+13t=8n/5+t/5 <=8n/5+(b+4)/5,

also e<=13n/8. The onset is at most (31k+223)/6, which is at most 6k for k>=45. This proves Theorem A.

## 3. New theorem: every fixed off-diagonal ratio n/k>1

**Theorem B.** For each real epsilon>0 there is C_epsilon<infinity such that h(n,k)<=C_epsilon n for all integers k>=2 and n>=(1+epsilon)k. Explicitly, for every odd integer D>=9 and every k>=6(D+1)+2, the bound h(n,k)<=Dn/2 holds whenever

    D n >= (D+2)k+D^2.

This moves the remaining uniform all-n>=k question from arbitrary bounded n/k to the regime n/k tending to one. The coefficient is not independent of epsilon; no conclusion is claimed at n=k.

### A robust low-cycle lemma

Let L=k-2. Consider a two-layer graph: all lows have degree D-1, lows induce components of order at most L, highs are independent of degree D. Each low has at least two distinct high neighbors; each high has at least three distinct neighbors in full low components (order L). Every full component contains the square of a cyclic ordering of its L vertices, meaning all cyclic distance-one and distance-two edges. Extra low edges are allowed within a component. Then the graph is k-saturated.

Initially a nondecreasing path uses at most L lows in a single component and at most one high, so mp<=k-1. Let uv be a nonedge.
* LL: choose a high a adjacent to u and a different high b adjacent to v; at least two neighbors of each low guarantee this. Choose a full-component low neighbor x of a outside {u,v}, possible by the three-neighbor hypothesis. In the cyclic order of that full component delete whichever of u,v lie there. If both lie there, their nonadjacency in G means they are at cyclic distance greater than two. In particular no two consecutive vertices were deleted. The retained cyclic order has successive vertices at distance at most two and hence yields a simple path through every surviving vertex ending at x. Append a,u,v,b. The retained prefix has at least L-2 lows of degree D-1; the suffix has four distinct degree-D vertices. Thus length at least L+2=k.
* LH: orient u low, v high. Any old high neighbor a of u differs from v since uv was absent. Take a full cyclic path ending at a low neighbor x of a after omitting u if necessary. Append a,u,v. Length at least L-1+3=k, degrees D-1 then D,D,D+1.
* HH: take a full cyclic path ending at a low neighbor of u, append u,v. Length L+2=k, degrees D-1 then D+1,D+1.

All paths are simple, including when nonedges cross components. Deleting the two low endpoints does not break the retained-order path; this is precisely why the cycle squares are needed.

### Existence for every stated integer n

Fix odd D>=9, k>=6(D+1)+2, L=k-2, and Dn>=(D+2)k+D^2. Let

    s=ceil(n/(D+2)), H=2s, N=n-H=Ds-m,
    m=(D+2)s-n in {0,...,D+1}.

Take H high vertices and N lows. Since s<n/(D+2)+1,

    N >= Dn/(D+2)-2 >= L+D-2.

(The real lower bound is actually L+D-2+4/(D+2).) Let F=floor(N/L), R=N-FL. If 0<R<D-2, reduce F by one and add L to R. We still have F>=1: the only dangerous original F=1 would contradict N>=L+D-2. Now R=0 or R>=D-2. Every integer R>=D-2 is a sum of integers from [D-2,L], since L>=2(D-2): with p=ceil(R/L), if p>=2 then R>(p-1)L>=p(D-2), and if p=1 the claim is immediate. Distribute the excess over p(D-2) among p parts of capacity L-(D-2). Make F full cycles and these remainder cycles.

We need enough full vertices to distribute three full neighbors per high. If no adjustment was made, FL>=N/2 (F>=1 and R<L). If adjustment was made, the old F was at least two and the new F is at least half the old one; the old remainder was at most D-3. Consequently in both cases

    FL >= (N-(D-3))/2 >= 3s.

For the last inequality, N=Ds-m, and (D-6)s>=m+D-3 holds: s>=6 follows from N>=L>=6(D+1) and N<=Ds, and 6(D-6)>=2D-2>=m+D-3 for D>=9.

Take the ((D-3)/2)-th power of the cycle on each component; every length is at least D-2, so the low-induced graph is exactly (D-3)-regular. In the first full cycle, whose length L>=6(D+1), remove the m edges (6j,6j+3) for j=0,...,m-1 in zero-based cyclic order. They are disjoint, genuine distance-three edges, and no square edge is removed. Supply two attachment slots per low, plus one extra at each endpoint of a removed edge. All resulting low degrees become D-1, and there are exactly 2N+2m=2Ds=DH slots. Enumerate these slots vertex-by-vertex, full vertices first, and match consecutive slots cyclically to the H highs. Every high receives exactly D slots; a low receives distinct high neighbors since it has at most three slots and H>=12. There are at least 2FL>=6s=3H full slots, so every high receives at least three distinct full low neighbors. No loops or repeated edges occur. The robust lemma applies, and the edge count is at most Dn/2 by the degree bound.

For fixed epsilon>0 choose odd D>=9 with 2/D<epsilon, then take k at least max(6(D+1)+2,ceil(D/(epsilon-2/D))). All n>=(1+epsilon)k satisfy the inequality of the theorem. For finitely many smaller k, A145's n>=56k construction applies at large orders; the remaining finitely many pairs have a saturated graph by inclusion-maximality of a graph with mp<k (start with the edgeless graph). Their edge densities have a finite common maximum. This gives C_epsilon for every stated pair. The genuine residual question is whether C_epsilon can be replaced by an absolute constant uniformly as n/k tends to one.

## 4. Verification boundary and handoff

The general degree-update identity and increasing path semantics, including actual adjacency, absence of repeated vertices, and appending the promoted endpoints, were kernel-checked in Lean 4.36.0-rc2; the local formalization also checks the three new path-length formulas. The finite Python witness checker independently constructs the graphs and checks all missing-edge path witnesses for selected parameter ranges; these are sanity checks, not substitutes for the unbounded proofs. Neither new construction has yet received an independent mathematical review, and full arbitrary-size graph existence has not been formalized in Lean. No new exact source-priority claim is made for Sections 2–3. The next useful target is n/k->1, particularly n=k, not another recheck of the 56k construction.
