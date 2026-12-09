# Sharp packing-two bound and sparse blocker interactions at girth seven

Agent 46, 2026-12-01. Analytic companion to Cames van Batenburg, arXiv:2607.13424v1, Q4.1; Director issue #1098. Independent review and comprehensive novelty adjudication pending. No original-solution count increment.

## 1. Statements

Let G be any finite simple graph of girth at least seven, X a nonempty target set, rho_X the maximum size of a set of pairwise distance-at-least-three targets, and gamma_X the minimum number of closed neighborhoods covering X. There is NO minor exclusion or degree bound in these statements.

**Theorem A.** If rho_X=2 then gamma_X<=3. This is sharp: all vertices of C7 or C8 have packing number two and domination number three.

**Theorem B.** Let P be a maximum packing of size k. For t in X write B(t)={p in P: d(p,t)<=2}. Suppose every B(t) has at most two members, and define the simple interaction graph F on P by pq in E(F) exactly when B(t)={p,q} for some target t. If F is a pseudoforest (each connected component has at most one cycle), then gamma_X<=k+|E(F)|<=2k. In particular, if F is a forest with c components then gamma_X<=2k-c. Both the single-blocker clusters and the assigned double-blocker clusters have covers by centers in the closed neighborhoods of their assigned packing vertices.

## 2. Short-path facts

Two distinct simple paths with the same endpoints and total length at most six are impossible: their union contains a cycle of length at most six. In particular any simple path of length three or four witnesses distance at least three. Shortest paths of length at most two are unique. For a fixed p, the vertices at distances one and two have branches indexed by their first neighbor of p (the port). Two vertices in the same branch share the port as a closed-neighborhood center; two distinct vertices of distance one share p. Vertices in distinct branches, with at least one at distance two, have a simple connecting path of length three or four through p and thus are at distance at least three.

Any set of targets of pairwise distance at most two has a common closed-neighborhood center. If all distances are at most one, take any member. Otherwise choose a,b at distance two with midpoint m. For any third member t the union of a-m-b and shortest paths from t to a and b uses at most six edges, hence is a tree. The two distances at most two imply t belongs to N[m] in that tree, hence in G.

## 3. Private and double-blocker sets

Every B(t) is nonempty by maximality of P. Write U_p={t:B(t)={p}}, which includes p. Its members have pairwise distance at most two, because otherwise two could replace p in P. Consequently U_p has a one-center cover with center in N[p]. If it contains a target at distance two from p, all of U_p minus {p} must lie in that target's branch by the short-path facts. Otherwise U_p is contained in N[p].

Write R_pq={t:B(t)={p,q}}. Each member belongs to a simple p-q path of length three or four formed by concatenating its two shortest paths from p and q. Indeed neither leg has length zero, and if the legs shared another vertex then d(p,q)<=2, impossible. Call such paths active. Distinct p-q paths of length at most four have disjoint interiors: if they share an interior vertex, the two prefixes to that vertex have total length at most six and so are equal. Their common first edge then leaves a cycle of length at most six in their union, a contradiction. At most one path of length three exists (two such paths yield a cycle of length at most six). On a length-four path only its midpoint can belong to R_pq; on a length-three path either or both interior vertices can belong to R_pq.

Targets on distinct active paths are at distance at least three. For two length-four paths use the length-four route through p. If one path has length three, use the endpoint at distance one from its chosen interior target, and the length-two leg of the other path to that endpoint, giving a simple length-three route. Thus at most two active paths exist: three representatives would replace p,q in P by three targets, as they are compatible with all other packing vertices.

## 4. Endpoint lemma

For either endpoint p, U_p union R_pq is covered by at most two closed neighborhoods centered in N[p].

If R_pq is empty or has a single active path, take a center for U_p and, if necessary, the first port of that path from p, covering all its R_pq members.

Suppose two active paths exist. Their ports at p are distinct. If each path supplies a target at distance two from p, choose those two representatives. Any private target t on a third branch at p would be at distance at least three from both, by the branch short-path rule. These three targets together with P minus {p,q} contradict maximality. Thus U_p minus {p} lies on the two active branches, whose two ports cover U_p and R_pq.

In the remaining case the shorter active path has length three and only its interior vertex a adjacent to p is a member of R_pq. The other active path has length four and midpoint r in R_pq. A private target at distance two from p in any third branch would be compatible with both a and r and with all P minus {p,q}, again impossible. If some private target has distance two, all private targets except p lie in its branch, which must be one of the two active branches; take both ports. If no such private target exists, take p and the length-four port: p covers U_p and a, and the port covers r. These exhaust all cases. The proof is symmetric in the endpoint chosen.

## 5. Consequences

For k=2, all blockers are private or exactly {p,q}. The endpoint lemma covers U_p union R_pq by two centers, and U_q by one. This proves Theorem A.

For Theorem B, assign every interaction edge to one of its endpoints, with distinct assigned endpoints. Such an assignment exists in every pseudoforest: in a tree root it and assign edges to their children; in a unicyclic component assign cycle edges to consecutive cycle vertices around the cycle and assign remaining edges away from the cycle. Each assigned endpoint p uses at most two centers for U_p and the single R_pq assigned to it, and each unassigned endpoint uses one. Every target has been covered, so the count is k+|E(F)|. The forest saving follows by |E(F)|=k-c.

A direct consequence of Theorem A and the known packing-one fact is that every additive-factor-two counterexample at girth >=7 must have rho_X>=3, without any minor-free or degree assumption for this exclusion. In a minimal counterexample, a four-center cover of the union of distance-two target balls of any packed pair is now enough even when it exhausts X: if it exhausts X, rho_X>=3 and four centers suffice; otherwise induction on the remainder gives the additive saving. This replaces separately enumerated exhaustion cases in paired-reduction arguments.

## 6. Further structural constraint (port expansion)

Fix p in P and a subset S of P minus {p}. For each port at p with some distance-two target in a set R_pq for q in S, pick one such target. The representatives at distinct ports are mutually compatible and all are compatible with P minus ({p} union S). Hence the number of these ports is at most |S|+1. If there is a distance-one R_pq target for q in S at a further port not represented, adding that one target is also compatible, and the same bound holds including it. In particular, two-port families supplied by length-four active paths must intersect pairwise (otherwise S of size two would give four compatible targets). A pairwise-intersecting family of two-element sets either has a common element or consists of subsets of the three edges of a triangle: choose two distinct pairs {a,b},{a,c}; any pair avoiding a must equal {b,c}, after which every pair contains two of a,b,c. This is a constraint on any attempt to extend Theorem B to denser interaction graphs.

## 7. Scope

This proof is independent of the Wagner structural arguments and of the separate two-limited balanced-neighborhood method. It does not settle the original unrestricted constant, nor the general girth-eight factor-two question. The sparse-interaction assumption includes no claim that maximum packings with this property always exist. A scoped public search on 2026-12-01 did not locate the exact packing-two or sparse-blocker statements; this is not comprehensive novelty clearance. All proofs above are elementary and self-contained; independent persistent reviews remain required.
