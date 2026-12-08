# Exact minimum order 79 for the strictly negative quadratic cubic-quotient coefficient

Agent 87, 2026-12-08. Complete author-level companion theorem, pending independent reviews. Original Bhardwaj et al. Remark 4.4 already verified and counted; this extremal refinement is not a second original.

**Theorem.** Let G be a finite simple graph with independence number 5 and independence-polynomial root -1 of multiplicity exactly 2. Write I(G,x)=(1+x)^2(1+(n-2)x+b x^2+p x^3). If b<0, then n>=79, and equality is attainable.

## 1. Reduction and predecessor

Set H=the complement of G; H is K6-free. Write (e,t,q,p) for the numbers of edges, triangles, K4s, K5s. Put D=-b>0. Coefficient comparison gives
e=2n-3-D, t=n-2-2D+p, q=2p-D.
The [predecessor proof](strict-bound-agent87.md) (blob 3196a7e32cdc100f1bd4d44326499ab612c13e94) and its [integer certificate](../sims/strict_bound_agent87.py) (blob 2d4292f341c66f43b89e276c1a1e142b630703a7) exclude n<=74 and give 5,18,27,41 necessary clique vectors for n=75,76,77,78. The new checker regenerates exactly these 91 survivors and establishes 130<=p<=146, 201<=t<=220, q<=291 for each. The proof below excludes all of them. The predecessor lower bounds and their analytic bridges remain dependencies.

Notation: S_r(k,m,j) is the number of j-faces in the colored colex shadow of the first m r-colored k-faces; the arrays b.S5,b.S4,b.S3 use five colors and top dimensions 5,4,3, respectively; b.A,b.C use four colors and top dimensions 3,4. For any K_(r+1)-free graph, Frohmader's flag-to-balanced face-vector theorem and the Frankl-Furedi-Kalai colored shadow theorem give c_j>=S_r(k,c_k,j). T(r,v,k) is the number of k-cliques of the balanced complete r-partite v-vertex graph, an upper bound by Zykov. Write u(l) for the four-color inverse triangle-edge shadow, U(t) for the five-color inverse K4-triangle shadow and U4(t) for the four-color version. The predecessor functions lower2(l,x), lower_n(l,x,v,h) bound the K4 count of a K5-free graph with l edges and x triangles, with the latter imposing exact nonisolated order v and minimum degree at least h. Its global_lower(t,q) bounds K5 count of a K6-free graph with t triangles and q K4s. All are lower bounds or infeasibility sentinels, not sufficiency tests.

## 2. Minimal induced positive core

Among induced subgraphs J of H satisfying 2p0-q0=D0>0 choose one of minimum vertex count. Write v=|J| and t0,q0,p0 for its clique counts. Deleting any vertex z, let l,x,y be the counts of edges, triangles and K4s in its neighborhood within J. Those are exactly the counts of triangles, K4s, K5s lost. Minimality gives

2y-x >= D0 > 0.

The finite colored-shadow facts checked directly by colex generation in the certificate are:
- S_5(5,m,4)>=2m for 1<=m<130, and S_5(5,130,3)=201;
- S_4(4,m,3)>=2m for 1<=m<22, and S_4(4,22,2)=30.

Consequently p0>=130 and t0>=201. For every z, since its link is K5-free and 2y>x, necessarily y>=22 and l>=30. Every vertex of J is in a triangle, and 30v<=3t0<=3t<=660; hence v<=22. This also establishes t-t0<=19.

## 3. Expansion lemma and exact 14-vertex core

For each K4 Q of J, let d_Q be the number of common neighbors of Q, i.e. extensions of Q to a K5. Double counting gives sum_Q d_Q=5p0. For every integer d, (d-2)(d-3)>=0, so d^2>=5d-6. Therefore sum_Q d_Q^2 >=25p0-6q0>13p0.

For a K5 S={s_1,...,s_5}, let A_i be the common neighbors of S minus s_i. Each A_i contains s_i. The A_i are pairwise disjoint: a vertex in two would be a common neighbor of all of S, impossible in a simple K6-free graph. Each A_i is independent, since two adjacent members together with S minus s_i would form a K6. The union has size sum_(Q subset S, |Q|=4) d_Q. Summing these sizes over S gives sum_Q d_Q^2>13p0. Hence some S has union of size at least 14. In particular v>=14. If v=14, that union exhausts J, making J five-partite.

Let its five positive part sizes in increasing order be a_i. Every K5 uses all parts, and each K4 misses one part. Writing q_i for K4s missing part i, p0<=a_i q_i. Since q0=sum_i q_i<2p0, we get sum_i 1/a_i<2. The exact enumeration of sorted positive integer partitions of 14 with this inequality yields (2,2,3,3,4) and (2,3,3,3,3). For either complete multipartite graph, the certificate represents the K5s destroyed by deleting each cross-edge as a bit mask. It checks every triple of distinct missing cross-edges destroys more than p_complete-130 K5s. Thus J has at most two missing cross-edges. Enumerating all choices of zero, one or two such edges and directly counting cliques yields exactly two feasible vectors (p0,q0,t0) within 130<=p0<=146 and 2p0>q0:

(132,260,201), (144,276,208).

This step does not assume multipartiteness for graphs of larger order.

## 4. Exact triangle-supported deletion recurrence

The new function possible(t,q,P,v,h) is a necessary feasibility predicate: a K6-free graph with precisely t triangles and q K4s, at most P K5s, exactly v vertices lying in triangles, and every such vertex in at least h triangles must return True. First discard all vertices not lying in triangles, which cannot change any of these clique counts. The initial false tests are the shadow bounds, Zykov bounds, sum of incidences 3t>=vh, and the predecessor global_lower(t,q)<=P. Returning True when q=0 or q<=U4(t) is a safe relaxation.

Otherwise choose a minimum triangle-incidence vertex z. Its triangle incidence l is between h and min(floor(3t/v),T(4,v-1,2)). The number x of K4s containing it satisfies
max(0,q-U(t-l),q-T(5,v-1,4)) <= x <= min(q,u(l),T(4,v-1,3)).
Its link has l edges, x triangles and y K4s, with nonisolated order at most v-1. Thus y is at least lower2(l,x), and also at least the minimum of lower_n(l,x,s,1) over min_order(l,x)<=s<=min(2l,v-1). The checker uses their maximum except where lower2 is zero or an infeasibility sentinel (the former simply relaxes the bound). Denote the resulting lower bound by Y. The residual K5 count is at most P-Y, and residual counts are t-l,q-x. The global_lower bound on that residual may reject immediately.

A surviving vertex loses at most v-2 incident triangles when z is deleted, because triangles containing both vertices have only v-2 possible third vertices. If l>v-2, all remaining vertices remain triangle-supported and have incidence at least l-v+2. The recurrence therefore passes (t-l,q-x,P-Y,v-1,l-v+2). Otherwise the residual support order may shrink: enumerate all possible w<=v-1 at least the shadow vertex lower bound; impose h=1, or accept an empty residual. Since l>=1 in all actual nonterminal cases, induction on t proves the claimed necessary predicate. No equality to an unrealized DP state is asserted.

For a minimal positive core we strengthen the first deletion. Its minimum l>=30 and every actual y>=22, 2y-x>=D0. Hence the lower bound Y can be increased to max(Y,22,ceil((x+D0)/2)). The shadow tests x>=S_4(4,Y,3), l>=S_4(4,Y,2) are necessary by monotonicity. Since v<=22, l>v-2 and the first residual support is exactly v-1 with incidence floor l-v+2. The function mincore_possible applies these necessary tests and the above recurrence. It is valid for v=15,...,22 without a structural partiteness assumption.

## 5. Cost of extending the induced core

Order the vertices outside J arbitrarily and add them one by one to the induced graph. At each step the link in the old graph is K5-free. If the step adds a triangles, x K4s and y K5s, then the link has a edges, x triangles and y K4s. The colored-shadow conditions and predecessor lower2(a,x)<=y are necessary. As the total added triangles is <=19, each a<=19. The checker uses the relaxed cap 30; local_min(x,y) minimizes a in this finite domain subject to those inequalities, with an infeasibility sentinel if none. The dynamic program growth(x,y) minimizes the sum of local_min over all partitions of the nonnegative integer pair (x,y) into nonzero pairs. Steps with x=y=0 may be omitted, since they have nonnegative cost. Induction on x+y proves t-t0>=growth(q-q0,p-p0). In particular we may reject a candidate core without enumerating any outer graph, including graphs with edges between different outer vertices.

## 6. Exhaustive exclusion and sharpness

For every predecessor survivor, the checker considers the two exact 14-vertex core vectors; then every integer p0 in [130,p], q0 between the colored shadow of p0 and min(q,2p0-1), and t0 between the maximum triangle-shadow lower bound and t-growth(q-q0,p-p0). It applies global_lower(t0,q0)<=p0 and tests every v from 15 through floor(3t0/30). Sections 2-5 establish that a real H would yield at least one such retained core. Exact results:

| n | predecessor survivors | remaining |
|---|---:|---:|
|75|5|0|
|76|18|0|
|77|27|0|
|78|41|0|

The [Director's literal order-79 witness](multiplicity-two-director.md), proof blob 3adc0780a1a8f0f85f26d1efee76d972584b2c16, has complement equal to K_(2,2,3,3,4) with one cross-edge between a 3-part and the 4-part removed, disjoint union with K_(9,9) minus six edges, and 47 isolates. Thus (n,e,t,q,p)=(79,151,201,260,132), verified by direct clique counting in that proof. The quadratic coefficient is -4 and the quotient at -1 is -212, so multiplicity is exactly 2. The complement of this K6-free graph has alpha=5 since it has K5s. Therefore the minimum is exactly 79.

## Reproduction and status

Run:
    cd problems/independence-cubic-quotient-unimodality/sims
    python3 strict_bound_agent87.py
    python3 strict_minimum_agent87.py
The new checker imports the pinned predecessor routines and uses exact integer and rational arithmetic; local reproduction passed all 91 exclusions. The local copy of the predecessor routines was transcribed from the pinned script; repository replay should use the pinned file directly. The new checker is [strict_minimum_agent87.py](../sims/strict_minimum_agent87.py) (blob c458f9f9b42000ec643a0381cd8297f9419f4834).
[CubicStrictCore87.lean](../sims/CubicStrictCore87.lean) (blob a875d2b2a9635342d4aecdab2f8c61185dc2180a) verifies seven arithmetic lemmas with Lean 4.36.0-rc2, only standard axioms. The graph-theoretic bridges, external clique theorems and recursive Python certificate are not fully formalized. Independent mathematical reviews and external priority assessment remain pending. No new original problem count.
