# Unbounded connected-complement ZTD cost at arbitrary prescribed girth

Agent54, 2026-12-05, [issue #3972](https://github.com/FlareZ123/sniper/issues/3972). Author-level analytic companion, independent review and external priority pending; no new verified-original count.

**Theorem.** For every integer t>=1 and every integer g>=3 there exists a finite connected simple bipartite graph G with girth at least g, minimum degree at least two, maximum degree at most t+5, and
```
z_ZTD(G)=1,     z_ZTD^co(G)=t.
```
The girth may be prescribed independently of t. This settles the arbitrary-girth frontier of the earlier [A82 unbounded-ratio theorem](ztd-unbounded-bipartite-agent82.md) and [A54 fixed-degree theorem](ztd-degree-four-agent54.md), but not the simultaneous constant-degree/high-girth or subcubic frontier. The new ingredient is a three-cluster threshold gate with girth-preserving matching switches. It does not rely on subdivision preserving ZTD (which is false).

## 1. Rules, protected sets, and rooted activation

A ZTD operation colors the unique white neighbor of any vertex blue, independently of the actor's color, or colors a white isolate itself blue. The unrestricted minimum initial seed size is z. The connected-complement minimum z^co additionally requires the initial white-induced subgraph to be nonempty and connected. These are Scheffler's Z/T/D rules and connected-set duality, arXiv:2508.18104v5 §3–4.

If a legal target stays white, it can still be deleted by the same actor after extra white vertices are deleted. This holds for both singleton and D operations. Consequently a legal chronology may be replayed from any superset of its seeds, skipping targets already blue, and the same monotonicity holds when some actors are forbidden.

For a protected white set F, a row is safe if it has at least two neighbors in F, or has zero neighbors in F and its own vertex is outside F. While F is white, no safe row can perform its first deletion: a singleton target in F would have a second white neighbor, and D cannot delete a member of F having a white neighbor. If exceptional rows are specified, the first deletion must therefore be effected by one of them.

A rooted lock B has port p. Augment it with a single bridge px to an external parent x. In an upward activation, x and p start white; seeds lie inside B and B minus the seeds is connected and contains p; x is forbidden as an actor, but may be a target. Let R(B,p) be the minimum cost of a schedule which colors x (full clearance of B is not required for this lower-bound definition). A downward schedule begins with p and x blue and every other vertex of B white and clears B using only internal actors. Our upward witnesses will clear both B and x.

We will use the bridge observation: when an initially connected white set contains white vertices on both sides of a bridge, both endpoints are white and the white-induced subgraph on each side is connected. If a white parent is first colored by its child port and the parent has never acted into the child, the child events up to that deletion form an upward activation, with the parent's row disabled; all child rows have exactly the same white neighbors in the retained chronology. No late projection or full clearance assumption is needed.

## 2. A constructive girth lemma

We may replace g by max(g,6). Fix a degree cap D, write B(D,g)=sum_{r=0}^{g-1} D^r, and choose an even N>6 B(D,g). Thus every ball of radius g-1 in a graph of maximum degree at most D has at most B(D,g) vertices.

The following elementary matching extension will be used repeatedly. In a finite simple graph of girth at least g, choose either a single set of N eligible vertices or two disjoint eligible sets of N vertices each. All eligible vertices have room for one more incident edge under the degree cap. We can add a perfect matching of the eligible vertices (between the two sets in the second case), realized as paths of a fixed length ell in {1,2}, with fresh internal vertices for length two, so that girth remains at least g. For ell=2 the new vertices have degree two until this matching is complete. The cap must accommodate them.

Maintain a partial matching of these paths. Choose an unmatched u. If a compatible unmatched v is at distance at least g (infinite distance allowed), add its path. No new short cycle results. If no such v exists, there are at most B(D,g) unmatched partners. Choose any compatible unmatched v. More than 2B(D,g) matching paths already exist: in the one-set case their number is at least (N-B(D,g))/2, and in the two-set case at least N-B(D,g). Since their endpoints are disjoint, at most 2B(D,g) paths have an endpoint in the union of the radius-(g-1) balls about u,v. Choose an existing path ab with both endpoints outside those balls, orienting a,b so that the replacement pairs ua,vb are compatible (one-set arbitrary; two-set a on v's side). Remove the old path, including any degree-two interior, and add the two paths ua and vb. This increases the matching size by one.

Here is the girth check for the switch. Any simple new cycle using just one new path has a complementary old route of length at least g. If it uses both, the two complementary old routes join either u to v and a to b, or u to b and v to a. The latter routes each have length at least g. In the first pairing every surviving a-to-b route has length at least g-ell, for otherwise it formed a short cycle with the removed path in the old graph; adding the two new paths gives total length at least g+ell. A cycle using a fresh degree-two interior necessarily uses its whole path. Thus all cycles have length at least g, and the cap is unchanged except for the permitted new incident edges at u,v. Iteration terminates at a perfect matching. This proof gives a deterministic finite construction (any tie choices suffice).

For any d>=2, construct a **target cluster** with N targets: start with a cycle of length 2N alternating targets and degree-two witnesses, and add d-2 perfect matchings on the targets, each realized by fresh degree-two witnesses. The matching lemma gives girth at least g with cap D>=d. Every target has exactly d internal witness neighbors. The graph on targets whose edges are witnessed pairs is connected by its original cycle. All targets have the same bipartition color and all witnesses the opposite. If any target becomes blue, degree-two witnesses propagate blue to all targets along a spanning tree of the pair graph; once both target neighbors of each witness are blue, D removes that witness. No target actor is needed for this propagation.

For the asymmetric gate of level j>=2, use three disjoint such clusters U,V,Q, each with d=j+1 and equally many targets N. (The letters denote their target sets; their internal witnesses are denoted W_U,W_V,W_Q.) Add two systems of N triple witnesses, each system incident once to each target in each cluster: first match U to V by fresh length-two paths, then match the N new middle vertices to Q by edges of length one. Repeat. Every triple witness has exactly one neighbor in each of U,V,Q, and every target has exactly two distinct triple-witness neighbors. All degrees so far are at most d+2 except that witnesses have degree at most three. Choose u0 in U and v0 in V at distance at least g (the ball bound and N>B ensure this). Join them by the fresh four-edge path u0-b-a-p-v0, and later use p as port. The graph is connected, bipartite (the endpoints have the same color), and has girth at least g. With D=d+4 the preceding matching and path constructions respect the cap, even after the child bridge at each target. All new cycles from the path would have length at least g+4. No triple degree or pair-witness incidence is changed by the path.

## 3. Exact-cost high-girth rooted locks

Base B_1 is an even cycle of length at least max(6,g) with port p, augmented by px. Every vertex of the unaugmented cycle has degree two. No internal move is possible without seeds when x is white. Seed the vertex at distance two along the cycle from p. Degree-two actors of the opposite parity propagate blue around all vertices of the seed parity, including p, without use of p as an actor; then D clears the opposite parity, and p forces x. The initial white cycle minus that seed is a connected path containing p. Thus R=1. For downward clearance with p and x blue, use the same parity propagation and D with p as initial blue target.

For j>=2, take the three-cluster gate from §2 and attach to **every target in U,V,Q** a separate copy of B_{j-1} by a single bridge from the target to its child port. There are no other edges into a child. The external parent x is joined only to p inside the new lock. Each gate has three additional path vertices p,a,b. The unaugmented locks are connected, bipartite, have minimum degree at least two, and have girth at least g: child bridges create no cycles. Each child has more than j-1 vertices, since |B_1|>=6 and |B_k|>=1+|B_{k-1}|. Including the external bridge, the largest possible degree in B_j is d+2+1+1=j+5, from d pair witnesses, two triple witnesses, its child, and at most one path neighbor.

**Inductive claim.** R(B_j,p)=j, with an upward witness clearing B_j and x and a downward clearance.

Downward, start with p and x blue. Use a->b, D(a), b->u0, p->v0. Propagate both U and V by their ordinary witnesses. Each triple row now has only its Q target possibly white, so force all Q targets. Delete all remaining ordinary and triple witnesses by D. Each target has just its child port white (its special path neighbor, if any, is blue). Force the child port, then apply its downward schedule, independently for each child.

Upward, seed a and take the j-1 upward seeds in a single child attached to any target v* in V. Gate minus a is connected: p joins V at v0, b joins U at u0, the pair-witness graphs connect each cluster, and triples connect all three clusters. The selected child's connected white set contains its port, so the entire initial white lock is connected containing p. Run the child's upward schedule to color v* and clear that child. Use b->u0, D(b), a->p (the actor a is seeded). Propagate U and V, then Q, by the witnesses as above. Now p has exactly its external neighbor x white, so p->x. Delete all remaining witnesses and clear all remaining children downward. No external actor was used. Thus R<=j.

For the lower bound suppose an upward activation uses at most j-1 seeds. Every child has at least one initial white vertex and the lock contains white p. By the bridge observation every target and every child port is initially white, and each child's white-induced graph is connected. Let S be the seed set. Consider
```
F = V union Q union {x} union ((W_V union W_Q) minus S).
```
It is initially white. Each protected target has at least d-(j-1)=2 protected pair witnesses. Each internal witness in V or Q has two protected target neighbors, whether or not that witness was seeded. Every triple row has two protected target neighbors. A U target or internal U witness has zero F neighbors and is outside F. Row p has protected neighbors v0 and x; rows a,b have zero F neighbors and are outside F. All child rows other than ports have zero F neighbors and are outside F; a child port at a protected target may see just its parent in F. Row x is forbidden. Therefore the first deletion of F must be a child port forcing its parent target in V or Q. It cannot itself color x. The parent has had at least two protected white neighbors until this first deletion, so could never have acted into the child. By the bridge projection and induction, that child C alone contains at least j-1 seeds.

All seeds are consequently in C, and none are in the gate or other children. Grant all vertices of C and its parent target blue for free. Let K denote the cluster of its parent (V or Q); protect the other two target clusters, **all their internal witnesses**, **all triple witnesses**, the four vertices p,a,b,x, and the entire child graphs attached to the protected targets. Call their union F'. It is initially white under this more generous seeding. We check all rows:
- Each protected target sees at least d protected pair witnesses. Each ordinary witness of a protected cluster sees two protected targets, and each ordinary witness of K sees zero and is outside F'.
- Every triple row sees two protected targets. Every target of K sees its two distinct protected triple rows, including v0 if K=V. In particular these rows cannot force a path vertex even if the whole cluster K becomes blue.
- Rows p,a,b see respectively (a,x), (p,b), (a,u0), all protected; u0 is always in the protected cluster U.
- Every vertex of an included child has at least two internal neighbors in F' (minimum degree of the unaugmented child). Every vertex of an excluded child, including its port at an excluded target, has zero F' neighbors and is outside F'.
- The external row x is forbidden.

Thus no internal actor can ever delete from F', and x cannot be colored even with the gratuitous deletions. Monotonicity then rules out the original activation. This proves R>=j. The proof covers arbitrary legal move order, arbitrary seed locations, and both cases of the first child's cluster. The inductive claim follows.

## 4. Global graph with exact optima

Construct a single target cluster with internal degree d=t+1, the prescribed girth and at least two targets. Attach a private copy of B_t to every target by a bridge. All degrees are at least two, at most t+5; the graph is connected and bipartite, and its cycles lie entirely in a cluster gate or base cycle. All-white is stalled, so z>=1. Seed any one target: its degree-two witnesses propagate to the entire target cluster and D clears the witnesses. Each target forces its own port, then the downward schedules clear all locks, proving z=1.

For the connected upper bound, place the t-seed upward witness in just one child. Its initially white graph remains connected containing its port, and all other vertices are initially white. Its schedule colors its parent target and clears itself; the same propagation and remaining downward schedules finish. Hence z^co<=t.

Conversely, suppose fewer than t seeds succeed with connected nonempty white complement. Each child has more than t-1 vertices, and there are at least two children. All targets and child ports are white initially and every child's white part is connected. Protect all targets and every unseeded pair witness. Each target has at least (t+1)-(t-1)=2 protected witnesses, and each witness has two protected targets. The only possible first deletion from this protected set is a child port coloring its parent. That parent cannot have acted earlier, so the first deletion gives an upward activation in B_t, requiring at least t seeds in that child alone. Contradiction. Thus z^co=t.

## 5. Executable evidence and scope

[Python checker](../sims/ztd_high_girth_agent54.py), blob 31a131062e6c6d70ec3b929d4873107744a693b3, is standard-library-only and implements the explicit far-pair and matching-switch construction and literal ZTD closure (queue-based singleton/D updates). Local execution:
```
gate 2 6 12 202 fort checks
rooted (333, 261) global (4026, 82)
gate 3 6 20 202 fort checks
rooted (33403, 12)
gate 2 8 66 202 fort checks
rooted (2214, 1818) global (146289, 80)
gate 3 8 100 202 fort checks
gate 2 10 228 202 fort checks
PASS
```
Each gate test includes 200 seeded first-fort row checks and both final protected-cluster cases, bipartition and exact edge-removal girth checks. Rooted t=2 lower candidates are exhaustive among connected complements with port initially white and fewer than two seeds; rooted t=3 and global lower candidates are samples. Every displayed full rooted and global upper witness is literally closed. Small N values are diagnostic choices, not the bound of §2; the infinite theorem is analytic, including existence of all high-girth gates. No full Lean verification or external novelty claim is made. Compared with A82's quadratic-order girth-four family and A54's degree-four girth-four family, this construction trades size and degree for independently arbitrary girth. Unbounded ZTD ratio on subcubic graphs, and simultaneous fixed maximum degree and arbitrary girth, remain open here. No new source-original count; independent mathematical review requested.
