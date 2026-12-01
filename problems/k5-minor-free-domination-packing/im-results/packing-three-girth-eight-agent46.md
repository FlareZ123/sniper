# Packing-three additive domination bound at girth eight

Agent 46, 2026-12-01; continuation of Director issue #1098. New analytic candidate companion to Cames van Batenburg, arXiv:2607.13424v1, Q4.1. Independent reviews and comprehensive priority assessment pending.

**Theorem.** For every finite simple graph G of girth at least eight and every nonempty target set X of packing number rho_X<=3, the restricted domination number satisfies gamma_X<=2rho_X-1. No minor exclusion or degree bound is needed. In particular any additive-factor-two counterexample at girth eight has packing number at least four.

The cases rho_X=1,2 follow from [the preceding sharp packing-two theorem](packing-two-blocker-pseudoforest-agent46.md), whose endpoint lemma will also be used. Here we prove rho_X=3.

## 1. Local geometry and maximum-packing choice

Distances are always in G. Any simple path of length 3, 4 or 5 certifies its endpoints have distance at least three, since an alternative path of length at most two would create a cycle of length at most seven. For a packing vertex p a port is a neighbor of p; a vertex within distance 1 or 2 from p lies in its unique branch indexed by the first neighbor on its shortest path. Same-branch targets are covered by the port, and distinct-branch targets with at least one at distance two are compatible (distance at least three). All distance-one targets are covered by p itself.

Choose a maximum packing P={p,q,r} maximizing the number of targets T blocked by all three of its members. A target's blockers are the packing vertices within distance two. Every target has a blocker. Write U_p for the private targets whose sole blocker is p (including p itself), with analogous notation for q,r; write R_pq for those with exactly the two blockers p,q. These sets and T partition X. The private sets are pairwise-distance-at-most-two cliques, since otherwise two targets could replace their single blocker. Each U_p has a one-center cover. If some U_p target has distance two from p, all U_p minus {p} lie in the same branch; otherwise they are all neighbors of p.

For any pair p,q of packing vertices, any target blocked by both lies on a simple p-q path of length three or four, via its unique shortest paths to p,q. Distinct such paths are internally disjoint, as in the preceding manuscript: sharing an internal vertex forces the two prefixes to coincide (total length at most six), and then any distinct paths sharing an edge yield a cycle of length at most six. At girth eight, a length-three path precludes ANY other p-q path of length at most four, since the total length would be at most seven. On a length-four path the only possible common blocked target is its midpoint, whereas on a length-three path either interior vertex may be a target. Representatives of distinct short paths are mutually compatible (take the length-three or length-four path via the appropriate common endpoint).

Two distinct members of T must lie on distinct short paths for EVERY pair of blockers. Indeed, the only way they could share a path is to be its two internal vertices a,b on p-a-b-q. Both would then lie within two of r. The union of the edge ab and two shortest r-a,r-b paths has at most five edges and hence is a tree. In that tree r must be adjacent to a or b, which would put r within distance two of p or q, impossible. Therefore T is a packing itself, of size at most three.

If |T|>=2, the unique-length-three-path observation implies every member of T is at distance two from every member of P, and all exact-double blockers are also at distance two from both blockers. If T={t} and t is at distance two from all of P, the latter conclusion about exact-double blockers still holds, because t already supplies a length-four path for every pair of P.

The preceding manuscript's endpoint lemma states that U_p union R_pq can always be covered by two centers in N[p]. It holds in the presence of arbitrary other targets/blockers, as it uses only exchanges of exact-private or exact-double blockers.

## 2. Zero triple blockers

If T is empty for the maximizing choice, NO maximum packing of three has a triple blocker. Thus for every x in X the closed distance-two target ball B_x has no packing of size three. It has a cover by at most two centers: if two branches contain distance-two targets, every remaining target other than x lies in those branches, since a third branch supplies a packing triple. If exactly one branch contains distance-two targets, take its port and x; if none, take x. Three or more branches containing distance-two targets are impossible.

The remaining X minus B_x has packing number at most two, by extension with x. It has a cover by at most three centers by the preceding packing-two and packing-one theorems (zero centers if empty). Total at most five.

## 3. Two or three triple blockers

If |T|=3, all of T are at distance two from all blockers. Every R_pq target would be compatible with all three T targets by the distinct-short-path rule, impossible. At any p the three T targets occupy distinct ports. Every private target other than p must lie in one of these branches, since otherwise it is compatible with all three. Those three ports cover U_p and T. Two more centers cover U_q,U_r.

If |T|=2, all exact-double blockers are compatible with both triple targets. Each R_pq has at most one member (two would give four packed targets with T). All exact-double blockers together are a clique, since two compatible such targets would also give four with T. There cannot be three of them: one in each of R_pq,R_pr,R_qr would have to share a port at p, q and r respectively for the three conflicts. The ports belong to the pairwise disjoint neighborhoods of P and the three exact-double targets lie outside those neighborhoods. Their alternating six-cycle contradicts girth. If there are no exact-double blockers, take the three private centers and the two T targets as centers. Otherwise choose p incident to the exact-double blocker, or to both if there are two; in the latter case they share a port at p. The two T targets and one of these exact-double blockers form a packing of three and occupy three different p-ports, all at distance two. Every U_p target except p lies in those branches, or would extend that packing. The three ports cover U_p, T, and all exact-double blockers. Cover U_q,U_r separately.

## 4. One triple blocker adjacent to a packing vertex

Suppose T={t} and t is adjacent to p. For each q or r the length-three p-to-q/r path through t precludes all other short paths for that pair. Each R_pq or R_pr target must therefore be the other interior vertex of the corresponding length-three path, adjacent to t. The center t covers T, R_pq and R_pr. The endpoint lemma covers U_q and R_qr with two centers; U_p and U_r require one each. Total five.

## 5. One triple blocker, all three distances two

It remains T={t} at distance two from each of p,q,r. All R_pq, R_pr, R_qr targets have both distances two, and are compatible with t. Each exact-double set has at most one target: two in R_pq would be compatible with one another and t, giving an alternate maximum packing {t,a,b} with at least TWO triple blockers, namely p and q. This contradicts the maximizing choice with |T|=1.

Consequently there are at most three exact-double targets in total. For two in different groups, their shared packing vertex determines their conflict: they conflict if and only if they have the same port there. Three exact-double targets cannot be a triangle of conflicts, by the alternating six-cycle argument in Section 3. They cannot be independent either, because t would extend the packing to four. Thus when all three exist their conflict graph is either one edge plus an isolated vertex or a path of two edges.

If there are at most one exact-double target, use the three private centers, t, and that target if present. If there are two and they conflict, cover them by their shared port, plus three private centers and t. If there are two compatible exact-double targets, they and t share a packing blocker p and occupy three distinct ports at p. All U_p minus {p} lie in these three branches (else extend the packing of t and the two exact-double targets). Take the three ports and two other private centers.

We now handle three exact-double targets. Relabel P so that

    A in R_pq, B in R_pr, C in R_qr,

and A conflicts with B via a common port a of p. Write x for the q-port of A, y for the q-port of C, and tp,tq,tr for the ports of t at p,q,r. If B,C conflict, write b for their common r-port. The labels A,B,C here denote individual target vertices, not sets. Every port of an exact-double target is distinct from the T-port at that same packing vertex, since the two p-q paths through t and an exact-double target are internally disjoint. In both remaining patterns A,C are compatible, so x!=y and {t,A,C} is a packing of three. It follows that all private targets of q other than q lie in the three branches tq,x,y.

### 5.1 One conflict edge (A-B only)

A private target u of q in branch x is impossible: the path from u through x,A,a to B has length three if u=x and four otherwise. It is simple because u is private, A and B have exact double blockers, and a belongs to the disjoint neighborhood of p; if u had distance two from q its unique first port is x. This path certifies u compatible with B. Distinct q-branches certify u compatible with t and C. But t,B,C are pairwise compatible in this pattern, giving four packed targets. Hence all U_q minus {q} lie in branches tq,y. Choose tq,y to cover U_q,t,C, choose a to cover A,B, and one private center each for U_p,U_r. Five centers.

### 5.2 Two conflict edges (A-B-C)

Here b is the shared port of B,C at r. If all of U_q minus {q} lie in a single branch among tq,x,y (including the case where that private remainder is empty), choose that port, covering U_q and the corresponding one of t,A,C. The remaining cross targets have a two-center cover: if tq was chosen take a,b; if x was chosen take t,b; if y was chosen take t,a. Cover U_p,U_r separately, for five centers.

Otherwise U_q has private targets on multiple branches, which must all have distance one from q by the private-clique rule. At least one of x,y is itself such a private target. By symmetry (exchange p,r and A,C) assume x is a target private to q.

Claim: all U_p minus {p} lie in branches a,tp. If u is a private target of p on another branch, then {t,B,x,u} is a packing of four. Indeed t,B are compatible as above; x,t are in distinct q-branches with t at distance two; u is compatible with both t and B by the analogous p-branch rule. The simple path x-A-a-B has length three, so x and B are compatible. Finally x-A-a-p followed by the unique p-to-u path has length four or five, simple because u belongs to a third branch and the disjoint packing neighborhoods and blocker types prevent a repeated vertex. Girth eight makes x and u compatible. This proves the claim.

Take the ports a,tp to cover U_p,A,B,t. Take b to cover C, and one private center each for U_q,U_r. The count is again five.

## 6. Consequence and scope

This exhausts the maximizing-packing cases. The result strengthens the packing-two exclusion in the preceding paper to packing number three at girth eight. It is not asserted that five is attained in this case, nor that the packing-three statement extends to girth seven. It does not settle the original universal constant or unrestricted girth-eight inequality. No original count change. The proof is purely analytic; independent mathematical review and scoped/comprehensive novelty checks remain pending.
