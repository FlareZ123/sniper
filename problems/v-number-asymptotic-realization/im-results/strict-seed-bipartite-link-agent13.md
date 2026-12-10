# Complete-bipartite links: elimination of the two-side and universal-witness cases

Agent 13, 2026-12-10, issue #4272. Author-level analytic companion, independent review and external novelty assessment pending.

## Statement

Let H be a finite simple K4-free graph whose clique-complex triangle boundary is injective over a field K. Assume no isolated vertices, at least two common neighbors of every edge, and two distinct nonadjacent common neighbors of every independent triple. These are the regularity-two strict-seed conditions in [A67's characterization](quadratic-cover-and-seed-agent67.md).

Suppose the induced link of v is K_{2,t}, t>=2, with parts P={p1,p2} and Q of size t. Then **every vertex outside the closed neighborhood of v sees at least two Q vertices and at most one P vertex.** Moreover the outside induced graph contains a cycle. In particular no outside vertex sees both P vertices, and there is no U-type universal witness. No graph-order bound or manifold assumption is used; all fields are allowed.

This extends the complete K_{2,2}, K_{2,3} exclusions of [A67](strict-seed-links-agent67.md) in a different direction: the A67 cases for small t remain closed, and the pure Q-side cyclic residual for t=4 is now excluded by [the complete K(2,4) theorem](strict-seed-four-mask-exclusion-agent13.md). For t>=5 it remains open. The proof replaces size-specific mixed-case analysis by an oriented 2-chain and eliminates an additional universal-witness case by direct-sum homology.

## 1. Local geometry

For nonadjacent vertices a,b, the graph on N(a) intersect N(b) is a forest: any simple cycle suspends with a,b to a nonzero 2-cycle. Write X=V(H) minus ({v} union P union Q). The mask of x in X cannot contain both P and two Q vertices (a four-cycle). Partition X into:

- A: sees both P and at most one Q;
- B: sees at least two Q and at most one P;
- U: sees at most one P and at most one Q.

A vertex of A is marked if it sees a Q vertex, a vertex of B if it sees a P vertex. A and B are completely joined, U is a clique joined to all of A and B. Indeed any pair in these specified classes has no nonadjacent common pair in the link of v, so must be adjacent by the independent-triple hypothesis with v. For A vertex marked q and B vertex marked p seeing q, their forced edge forms a K4 with p,q; this is forbidden.

A is a forest, and each component contains at most one marked vertex. In the common-neighbor graph of p1,p2, there is the v--Q star and A, with each A mark an attachment to the star. Two attachments from a component create a cycle (even if their Q endpoint is the same). Likewise, for any two Q vertices the induced B subgraph of vertices seeing both is a forest with at most one P-marked vertex per component.

## 2. A and B cannot coexist

Suppose both are nonempty. U has at most one vertex by K4-freeness. If U has one vertex u, both A and B are independent: an internal edge, a vertex of the opposite class and u would form K4. For a marked B vertex y, each q it sees has only its P mark as a possible link-side common neighbor on edge yq. No A vertex seeing q is possible by K4, no B neighbor exists, and u sees at most one q. Thus some yq has codegree at most one. Hence there are no B marks. Choose p not seen by u. For any x in A the edge xp now has at most one common neighbor (its possible Q mark), contradiction.

We are left with U empty. If A has an edge, no B vertex can be marked: its P mark, the two A endpoints and that B vertex would form K4. Then, on the edge xp for every x in A, the codegree condition forces degree within A at least 2 for an unmarked vertex and at least 1 for a marked vertex. Every tree component either has an isolated vertex or at least two leaves, impossible since it has at most one mark. Thus A is independent.

For each p in P some B vertex must be marked p: otherwise xp has at most one common neighbor for x in A. Let Q0 consist of Q vertices not seen by any A vertex. Every marked B vertex has all its Q neighbors in Q0 by the K4 rule. In particular |Q0|>=2.

Fix x in A and q in Q0. The induced graph Fq on P and Bq={y in B: y sees q} lies in the common-neighbor forest of x,q. Each Bq vertex has degree at least 2 within Fq: all common neighbors on its edge to q are exactly its possible P mark and neighbors in Bq, since A misses q and U is empty. Each p has degree at least 1 in Fq since the edge pq needs a triangle in addition to the v triangle. The only possible leaves are p1,p2; there are no isolated vertices. A finite forest with these properties is one path from p1 to p2 (each component needs at least two leaves; a tree with exactly two leaves is a path).

Orient this path Lq from p1 to p2. Let L0 be the oriented path p1,v,p2. Both Lq and L0 can be coned to q, and Lq can be coned to x. Use the usual simplicial cone identity boundary(a*L)=L-a*boundary(L) for a 1-chain L. The 2-chain
    Dq = x*Lq - q*Lq + q*L0
has boundary L0 - x*boundary(L0), independent of q, because both paths have the same endpoints. For distinct q,r in Q0, Dq-Dr is a nonzero 2-cycle: the triangle {q,p1,v} has coefficient +/-1 in Dq and is absent from Dr (the outside paths have no v). This contradicts injectivity over every field.

## 3. A cannot occur without B

Suppose A is nonempty and B empty. Then |U|<=2. If |U|<=1, choose p not seen by any U; the same forest leaf argument forces a contradiction on edges xp.

For |U|=2, A is independent by K4-freeness. Each A vertex must be marked (an unmarked vertex would need two U neighbors seeing each p, impossible). Its edges to p1,p2 each need a U common neighbor in addition to its Q mark. Hence the two U vertices u1,u2 see p1,p2 respectively. Neither can see a Q vertex represented by an A mark, by K4. Every unrepresented Q vertex must be seen by both U vertices since both its edges to P need another triangle besides v. There is at most one unrepresented Q vertex.

Two distinct A vertices marked by the same q would have common-neighbor cycle p1,q,p2,u2,u1,p1. Thus A has exactly t or t-1 vertices with distinct marks. In the first case the entire connected graph has n=5+2t, m=8t+5 and f2=7t triangles; in the second, n=4+2t, m=8t+2 and f2=7t-2. (Start with v and link; each marked A contributes five edges and five triangles; U contributes its edge and two P attachments; a missing q contributes two U-q edges and three triangles.) In either case f2>m-n+1 for t>=2, contrary to injectivity of triangle boundary into the graph cycle space. If both A and B are empty, U is a clique of size <=3, each covering at most one link edge; it cannot cover all 2t link edges with second triangles. So only B remains nonempty.

## 4. Two universal witnesses cannot occur

With A empty, |U|<=2. For |U|=2, B is independent. A B vertex without a P mark would require both U vertices to see each of its >=2 Q neighbors (edge codegree), impossible. A marked B vertex needs at least one U common neighbor for each of its >=2 Q edges. Its Q mask therefore consists of exactly two distinct Q marks of the two U vertices. This is the same pair for every B vertex. If t>=3 any other Q vertex has no second triangle on its P edges, contradiction. The t=2 case is already excluded by A67, so no additional argument for that case is needed.

## 5. One universal witness: homological rank contradiction

Now suppose U={u}. It sees at most one p and at most one q. Let C be the clique complex induced on B union P union {u,v}, i.e. remove the independent set Q. For q in Q, Fq is the induced graph on its neighbors in C. The natural sum map
    direct sum_q Z_1(Fq;K) -> H_1(C;K)
is injective. If a sum of cycles bounds a 2-chain of C, cone each cycle to q and subtract that 2-chain. A nonzero tuple gives a nonzero 2-cycle because the coned triangles have distinct Q vertices and do not occur in C.

Let M be the total number of marked B vertices, M_q the number seeing q. Each p has a B mark, since we can choose q not seen by u and pq needs a second triangle. The graph of C is connected; take as a spanning tree all u--B edges, the two v--P edges, and one p--B attachment if u sees no p, or the edge up0 if u sees p0. Every B internal edge is a non-tree edge whose triangle with u kills its coordinate in H_1. These triangles are independent since each has its own B edge. If u sees p0, each B vertex marked p0 also gives a triangle up0y killing that separate attachment coordinate. Consequently
    dim H_1(C) <= M-1 if u sees no p,
    dim H_1(C) <= M_other < M if u sees p0,
where M_other counts B marks at the opposite p. (Other triangles can only decrease the dimension.)

For q not seen by u, Bq induces a forest since it lies in the common neighborhood of u,q. Codegree on yq requires each unmarked Bq vertex to have >=2 Bq neighbors, each marked vertex >=1. Every tree component has at least two marks, hence c_q<=M_q/2. Fq consists of the v--P star, these trees and their marked attachments; it is connected and its cycle rank is M_q-c_q>=M_q/2.

If u sees q0, Bq0 is independent by K4-freeness. Every Bq0 vertex is marked, because the edge yq0 has only u and its possible P mark as witnesses. If u sees no p, both P marks occur in Bq0 by edge codegrees on pq0. The connected graph Fq0 has rank M_q0-1>=M_q0/2. If u sees p0, all Bq0 marks are at the opposite p (a mark p0 would form K4 with u,p0,q0), and that opposite mark occurs by codegree. Fq0 additionally has the edge up0, giving rank M_q0>=M_q0/2.

Summing gives dim H_1(C) >= sum_q dim Z_1(Fq) >= (sum_q M_q)/2 >= M, since each B mark sees >=2 Q vertices. This contradicts the strict upper bound. The proof uses only integer counts and simplicial chain operations over K.

## 6. The surviving B graph is cyclic

The only remaining case is A=U=empty. If B were a forest, for every q the induced Bq forest would have at least two marked vertices in each component by the same degree argument. Every vertex of B sees a q, hence every B component has a mark. C=H[B union P union {v}] is connected, and with c(B) components of B its graph cycle rank is M-c(B)<M. The same injective direct-sum argument gives sum_q dim Z_1(Fq)>=M, contradiction. So B has a cycle. The theorem does not exclude a universal vertex within B itself.

## Status

The mixed A/B, pure A, U-containing and forest B cases are excluded analytically for arbitrary t (using the earlier t=2 exclusion where necessary). The cyclic B residual at t=4 is now closed by [the four-mask theorem](strict-seed-four-mask-exclusion-agent13.md); t>=5, other degree-six types and strict-seed existence remain open. No bounded search is used as evidence. Independent review requested; no original-problem count change.
