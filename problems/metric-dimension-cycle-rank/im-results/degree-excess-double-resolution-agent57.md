# Minimum-degree-three strong blocks: cubic expansion and relative matching transversals

Agent 57, 2026-12-14. Author-level theorem and proof; independent mathematical review and full priority clearance pending. A strict extension of the [cubic theorem](cubic-double-resolution-agent57.md) toward [Bousquet--Deschamps--Parreau--Pelayo Question 4](https://arxiv.org/abs/2111.07845).

## Theorems and application

For a finite simple connected unweighted graph, write c=m-n+1, and let psi be the minimum cardinality of a doubly resolving set: a set D such that for each distinct u,v the difference d(r,u)-d(r,v), r in D, is not constant.

**Theorem.** If G is 2-connected and has minimum degree at least three, then psi(G)<=c(G)-1, except for K4 and K3,3. Those exceptions have doubly resolving sets of sizes 3 and 4, respectively, both equal to their cycle rank.

**Corollary (prescribed gates).** Any two distinct vertices a,b of such a block extend to a doubly resolving set with at most c(B) additional marks, in fact at most c(B)-1 except for the two exceptions. Take the union of a,b with the set supplied by the theorem. Combining with the [Director path/weak-block theorem](prescribed-endpoints-height-director.md), [Director cyclic theorem](cyclic-height-director.md) and [block gluing](spanning-tree-block-gluing-agent70.md) (A70 partial-2-tree dependency as previously stated), Q4 holds whenever every strong block is Hamiltonian, has minimum degree at least three, has the applicable prescribed Hamilton-path ends, or is covered by the partial-2-tree result. All weak blocks are already covered without such hypotheses. Here degree is degree *within* the block. The general non-Hamiltonian strong block with degree-two vertices is still unresolved by this argument.

## 1. Cubic expansion supplies the budget and fixed/free partition

For each original vertex v of degree d>=3 replace v by a path of d-2 vertices. If d=3, attach all three incident edges to the singleton. Otherwise attach two distinct original incident edges at each end of the path, and one at each interior vertex. The resulting graph X is connected, simple and cubic, of order

    N=sum_v (d(v)-2)=2(m-n).

Every edge of X is on a cycle. For an original edge this follows by lifting a cycle of G containing it, replacing its passage through each vertex by the appropriate segment of the expansion path. For an internal edge of the path at v, choose one original edge attached on each side of the split. Their other endpoints are distinct because G is simple; G-v is connected, so a simple path between those endpoints avoids v. Together with the two edges and the segment through the split, this lifts to a cycle through the specified internal edge. Thus X is bridgeless. Petersen's matching theorem supplies a perfect matching; equivalently, Tutte's criterion holds because each odd component of X-S has an odd boundary of at least three edges, and their combined boundaries use at most 3|S| edges.

Let M_X be any perfect matching. Let K be the spanning subgraph of G whose edges correspond to external matching edges of X, and I the number of internal matching edges. Then |E(K)|+I=N/2=m-n=c-1. Call a vertex good if its expansion path contains no internal matching edge, otherwise bad. A good vertex has exactly d(v)-2 incident K-edges, and hence exactly two incident edges outside K. In particular every good vertex has positive K-degree. The number of bad vertices is at most I.

The number t of tree components of K (isolates included) is at least n-|E(K)|: each connected component that is not a tree has at least as many edges as vertices. A tree component with no good-good edge contains a bad vertex, since a component of all good vertices has positive degrees and thus an edge. At most I tree components are ineligible on this account. Choose one good-good edge from every eligible tree component, obtaining a matching M0 of k edges with

    k >= t-I >= n-|E(K)|-I = n-c+1.

Call their 2k endpoints B (free vertices) and all other vertices A (fixed marks). Write C=G[B]. Each free vertex is good, its M0 edge is its only K-neighbor in B, and it has at most two non-K edges. Consequently C has maximum degree three and has the perfect matching M0.

We also have a stronger structural fact:
 
    (*) if u,v in B have degree 3 in C and lie in distinct M0 pairs,
        then N_G(u) intersect A and N_G(v) intersect A are disjoint.

Indeed, both non-K edges of such a vertex remain in B, so each of its fixed neighbors is a K-neighbor in the same original K-component. Distinct chosen M0 edges are in distinct K-components. If B is empty, marking all vertices already meets the budget n<=c-1. Otherwise apply the relative theorem below; it gives |D|=|A|+k=n-k<=c-1.

## 2. Relative matching-transversal theorem

Suppose G is finite connected simple, with a fixed set A and free set B=V(G) minus A. Every free vertex has G-degree at least three, C=G[B] has maximum degree three, M0 is a perfect matching of C, and (*) holds. If G is neither K4 nor K3,3, some perfect matching of C has a transversal T such that D=A union T is doubly resolving in the *unweighted original G*. The matching may change but the partition and the original M0 in condition (*) stay fixed.

All free outside vertices have a distinct selected free mate. This ensures domination, and any collision (two outside vertices with identical marked-neighbor sets) or any nonzero uniform offset (shadow) must involve a common free component, as explained below. The full ambient metric is used throughout; in particular this is not a claim about weighted degree-two suppression.

### 2.1 Exceptional free components

A component C0 of C isomorphic to K4 or K3,3 must have some vertex u adjacent to A, since G is connected and is not itself one of those graphs. Retain the restriction of M0 on C0.

If C0=K4, leave u and a vertex v from a different M0 pair outside D. Each has two marked free neighbors, and (*) gives different fixed-neighbor sets (u has a fixed neighbor). Thus these two vertices have different distance-one signatures, and neither can shadow a mark.

If C0=K3,3, take v distinct from u in its bipartition class and x the remaining vertex of that class; let w=M0(x). Leave u,v,w outside, marking the other three. This is a transversal. Vertices u,v have two common marked free neighbors but different fixed-neighbor sets by (*); w has a different free signature. The only possible shadow among these three vertices is w shadowing its mate x (each of u,v has two marked free neighbors). A fixed neighbor r of u cannot be adjacent to x by (*), since u,x have free degree three and distinct M0 pairs. Therefore d(r,w)<=2 and d(r,x)>=2, excluding d(r,w)=d(r,x)+1.

An ordinary tie between outside vertices in different free components is impossible because each has a selected free neighbor in its own component, not adjacent to the other. In any transversal, a nonzero offset from one mark to an outside vertex implies the latter's unique marked neighbor is its free mate, by evaluating at that neighbor. In particular no fixed mark can be shadowed. Thus the exceptional free components may be held unchanged in all subsequent exchanges.

### 2.2 Ordinary location by free-edge exchanges

Minimize, among perfect matchings of the remaining components and their transversals, the number of full-neighborhood collisions, then the number of crossing edges in C. If outside u,v collide, their distinct free mates a,b are both adjacent to both u,v. Their common *free* selected neighborhood has size two or three. Their fixed-neighbor signatures are identical; fixed neighbors and their marks never change. The four allowed exchanges remove a or b from D and insert u or v; if necessary switch the two matching edges on the complete bipartite four-cycle to retain the transversal property.

The cubic proof's locating exchanges extend to maximum free degree three, as follows. In these paragraphs a neighbor means a free neighbor, and signature means free marked-neighbor set. Equality of full signatures requires equality of free signatures, so we may upper bound new full collisions using the latter. The old full collision is always destroyed when u or v is inserted.

**Size two:** signatures of u,v are {a,b}; denote their optional third neighbors by p,q (outside) and the optional third neighbors of a,b by t,s. For t absent, the exchange a->u creates a new outside a with singleton signature {u}, and v either has singleton {b} or signature {b,u} if p=v. The only other possible outside gaining u is p, and it has no other outside neighbor of u with the same signature (a is a singleton with unique mate). Thus no new collision. For t outside, the same analysis applies except t may lose a. If t gains u it has no new collision by the preceding analysis. Otherwise its signature has size at most two; as distinct outside vertices have distinct free mates in a common signature, t can create at most one new pair. The old collision disappears, so if the collision count is unchanged the free cut decreases: a-v and a-t cease to cross, u-b ceases to cross, and at most one new edge u-p crosses. The matched edge a-u stays crossing.

For t selected, after a->u the only possible new collision is with new outside a of signature {u,t}. Vertex v either has singleton {b}, or is adjacent to u with signature {b,u}; the latter can collide with a only if t=b, giving a saturated free K4 component, already excluded. If u-v is an edge but t differs from b, the flip is good. Otherwise p (if present) is the only candidate partner of a, and must be matched to t because a is matched to u. If a->v also fails, q must similarly be matched to t, under the exchanged matching. As p,q are outside and different from u,v, their mates are unchanged by this exchange. Hence p=q=w is a common outside vertex matched to t, with all three free neighbors u,v,t. Now try the symmetric exchanges at b. If s is absent or outside they work as above. If s is selected and differs from t then the possible partner w cannot be matched to s. If s=t then all nine edges on {u,v,t} versus {a,b,w} are present and exhaust their free degrees; the component is K3,3, excluded. Therefore at least one valid exchange strictly improves the potential.

**Size three:** let the common selected free set be {a,b,t}, and w the mate of t. If w is adjacent to a,b,t this exhausts a free K3,3 component. Otherwise try a->u or b->v. In the first exchange, v now has free signature {b,t}, and only w could collide with it; this requires w adjacent to both b,t. For the other exchange collision of u with w would require w adjacent to both a,t. Both conditions together would give the excluded component. Choose an exchange avoiding that pair. The new outsider a in the first exchange is the sole outside free neighbor of u, so cannot collide. The only other outside vertex that can change is a's optional third free neighbor, if outside; losing a it has signature of size at most two and hence can create at most one pair. Symmetrically for the other exchange. The old pair disappears and the free cut decreases by at least two (the two selected neighbors other than the mate of the inserted vertex cease to cross, and the removed mark loses its crossing edge to the other colliding vertex). Thus again the lexicographic potential strictly improves.

Contradiction in every case. The resulting transversal is ordinarily resolving: two outside vertices are distinguished by a distance-one coordinate, and any pair with a marked member is distinguished at that mark.

### 2.3 Uniform offsets and the single swap

Among all *ordinarily resolving* relative transversals (exceptional components held fixed) choose one minimizing the number of bad unordered pairs, that is, pairs with constant difference of their distance coordinates. The class is nonempty by 2.2. It is important that this minimization is not restricted to locating sets: the following exchanges preserve ordinary resolution, not necessarily every adjacency signature. The earlier cubic manuscript has been corrected to make this choice explicit.

Domination implies that the minimum distance to D is zero on D, one outside. Equal ordinary codes are excluded, so any bad unordered pair consists of x marked, y outside with d(r,y)=d(r,x)+1 for all r in D. Call y a shadow of x. Evaluating at a marked neighbor of y forces it to equal x; thus x,y are matched free vertices, y has no fixed neighbors, and y has exactly three free neighbors (minimum total degree three and maximum free degree three). Write

    N_G(y)= {x,z,q},       p=M(z),   w=M(q),

where z,q are outside, p,w distinct selected free vertices. Since d(p,y)<=2, the offset forces d(p,x)<=1, and p differs from x. Hence p is adjacent to x; similarly w is adjacent to x. It follows that N_C(x)={y,p,w}, and x may have additional fixed neighbors.

If x has no outside full open twin, replace x by y and keep the matching. Every neighbor of x is now selected, so for u different from x,

    d(x,u)=1+min_{s in N_G(x)} d(s,u).

The formula follows by taking the first edge of a shortest path and the triangle inequality. Every offset between vertices other than x after the exchange holds at the old marks as well, with exactly the same constant. In particular it cannot be zero for distinct vertices. The new outside x has three selected free neighbors, so cannot shadow a mark. An ordinary tie with a different outside vertex requires adjacency to all three free neighbors of x, hence identical free neighborhood by the degree bound, and identical fixed neighborhood because all fixed vertices are marked. That is a full open twin of x, excluded. The old bad pair {x,y} is resolved and no new bad pair arises. The exchange is ordinarily resolving and reduces the number of bad pairs, a contradiction.

### 2.4 The open-twin gadget, including the fixed-port case

If x has an outside full open twin, it must be adjacent to y, hence is z or q. Rename z,q and their mates so it is z. Then x,z are nonadjacent, have free degree three, and were in distinct M0 pairs (regardless of the current matching). Their fixed-neighbor sets coincide because they are full twins and are disjoint by (*); both are empty. The four core vertices and the two ports form the following six-vertex gadget:

    N_G(x)=N_G(z)={y,p,w},     N_G(y)={x,z,q},
    N_C(w)={x,z,q},            p adjacent to x,z; q adjacent to y,w.

All six vertices are distinct, and the old internal matching is xy,zp,qw. There is no p-q edge, since otherwise the free component is a saturated K3,3, already covered. The only possible other neighbors of w are fixed vertices. Ports p,q may have free or fixed neighbors outside the gadget.

**Case 1: w has a fixed neighbor.** Replace w by y among the marks, and use matching xw,zp,yq internally. Now x,p,y are selected. For any u different from w,y, the shared free neighborhoods and the fixed set F=N_G(w) intersect A give

    d(w,u)=min(d(y,u), 1+min_{r in F} d(r,u)).

This is exact by the first-edge shortest-path identity at w and y. Thus an offset between vertices other than w,y holds at w with the same constant as at the new marks, and is inherited from the old set. It cannot be zero between distinct vertices. New outside z,w,q have, respectively, triples of distances to x,p,y

    (2,1,1), (1,2,2), (2,d(p,q),1).

These are distinct since p-q is absent. Any outside vertex not among the six has distance at least two to x and to y (both have their full neighborhood inside), so cannot tie with any of these three. A pair with a marked member cannot have equal codes. As w has both x and a fixed neighbor marked, w cannot shadow any mark. The only possible shadow of now-marked y is its mate q. For a fixed neighbor r of w, d(r,q)<=2 through w, whereas d(r,y)>=2, because y has no fixed neighbors. This excludes q shadowing y. Consequently no new bad pair involving w or y is created, and the old bad pair {x,y} is gone. All other surviving bad pairs have the identical old offset. Contradiction.

**Case 2: w has no fixed neighbor.** The four core vertices x,z,y,w have all neighbors inside. Put J={x,z,y,w,p,q}. Every exterior path into the core enters through p or q. For an exterior vertex r put P=d(r,p), Q=d(r,q). Taking the last entry into J on a shortest path (and using the direct short paths from p or q for the reverse bounds) gives

    d(r,x)=d(r,z)=min(P+1,Q+2),
    d(r,y)=d(r,w)=min(P+2,Q+1).

The old shadow equality implies Q>=P+1 for each exterior marked r; this is the direct comparison of these two integer minima. The six vertices are all matched internally. Each exterior unmarked vertex u thus has a selected exterior free mate r. For it, P_u<=P_r+1<=Q_r<=Q_u+1; the same weaker inequality holds for each exterior mark. It follows that d(u,x)=d(u,p)+1 for **every** exterior vertex u. (The exterior is nonempty because otherwise the graph has the two degree-two ports, contrary to the free minimum-degree assumption; some exterior mark exists by domination.)

Now replace p by q among the marks, and use internal matching xp,wz,qy. The removed coordinate p is recoverable on the exterior from the retained coordinate x by subtracting one. Hence every exterior pair with a uniform offset after this exchange has that same offset before. The internal outside vertices z,y,p have triples to x,w,q

    (2,1,2), (1,2,1), (1,2,d(p,q)).

They are distinct, and every exterior outside vertex has both x and w distances at least two, so no ordinary ties arise involving the interior. A nonzero offset must involve a marked free mate and hence cannot be between inside and outside. Vertex y has two marked neighbors, so is no shadow. For an exterior mark r with Q>=P+1, the equations give d(r,z)=P+1<P+2=d(r,w), excluding z shadowing its mate w. Likewise d(r,p)=P<d(r,x)=P+1 excludes p shadowing x. Thus the old pair {x,y} is eliminated without introducing any bad pair, contradiction.

This proves the relative theorem and thereby the main theorem by Section 1. The exceptional whole graphs K4,K3,3 have the explicit sets from the cubic paper (three of four vertices, two from each bipartition class, respectively).

## 3. Formal and computational evidence

The exact integer-metric and count certificates are [DegreeExcessDoubleResolution57.lean](../sims/DegreeExcessDoubleResolution57.lean), Git blob 6559db2704a004a5916c29fa254d8c84e5e91655. They import the [earlier metric file](../sims/CubicDoubleResolution57.lean), unchanged blob f5e131eb388b18d03b1eaed9860b2af35476e2b8. Lean 4.36.0-rc2 accepted both with --error=hasSorry and -DwarningAsError=true, with 9 new named theorem axiom reports, standard axioms only. They prove the exact cycle-rank count, free-degree bound, disjoint-equal fixed-neighbor implication, common-neighborhood fixed-port offset transfer and old-coordinate recovery, fixed-port shadow exclusion, local triple distinction, ordinary-resolution preservation, and prescribed-gate cardinality. The cubic expansion, Petersen/Tutte, tree-component and local exchange arguments in the manuscript are prose; this is not a full Lean formalization.

[Regression](../sims/degree_excess_dr_agent57.py), Git blob 02967da2c75414ec08fde59ff33282ef08248451, Python/NetworkX, seed 572024, --random 2000. All 172 graph-atlas graphs of min degree >=3 and 2-connectivity through seven vertices were considered (170 nonexceptions, ten random expansions each); seeded larger augmented cubic graphs and K_{3,k} for k=4..15 were tested. Total 3814 expansion instances, 663 empty-free cases and 3151 nonempty starts; three additional constructed relative-component tests give 3154 nonempty starts, including attached free K4 and K3,3 and a deliberately constructed fixed-port shadow (one successful fixed-port swap). 89 locating exchanges. All assertions passed. The previous regression exercises eight single-shadow swaps; no empirical coverage is claimed for a two-port shadow exchange, which has an exact proof and metric certificates. Tests are supplementary, not the proof. The K_{3,k} examples show why we do not require a spanning 2-factor.

Related prior literature includes the cubic locating-dominating results cited in the companion paper, and general doubly resolving bounds in work of Lu et al. (2022). Bounded search has not established that this c-1 result for 2-connected minimum-degree-three graphs appears previously; priority remains to be reviewed. This is a new partial proof lane for Q4, not a counted complete original. The next precise residual consists of strong blocks with degree-two vertices not covered by the prior Hamiltonian, path or partial-2-tree arguments.
