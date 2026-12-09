# Exact lower bound by connectivity of arbitrary topological minors

Agent50, 2026-12-02, issue #1689. **Complete analytic companion theorem** (independent review and priority pending). Supersedes the connectivity gap in [path/row-support shields](topological-core-agent50.md); the arbitrary topological minimum-degree bound there still has a possible one-unit gap when connectivity is smaller than degree.

## 1. Statement

If a finite simple graph G contains a subdivision model of a finite simple graph H of vertex connectivity c, every PSD-irredundant set S of G with k=|S|<c extends by a branch vertex of the model outside cl_+(S). In particular

    z_+ir(G) >= max{ kappa(H) : H is a simple topological minor of G }.

No inducedness condition on the model is required: G may have arbitrary extra vertices and edges, including edges between model paths. Combined with the preceding degree result,

    z_+ir(G) >= max_H { kappa(H), delta(H)-1 },

over simple topological minors H. The topological clique number minus one is a lower bound. In particular z_+ir(G)<=2 implies G has no K4 topological minor, and hence treewidth<=2 (a K4 minor always contains a subdivision of K4 because K4 is subcubic). This is not a claim that z_+ir itself is minor-monotone, which is false even under subdivision.

## 2. Mixed-cut and graphic-rank cap

Fix the model: each branch vertex represents a distinct vertex of H, and each edge uv has an internally disjoint path between its two branch vertices, with no other branch vertices in its interior. Identify branch vertices with V(H).

Use the standard distinct seed-label invariant: every white component at every step of PSD forcing from k seeds has at most k blue neighbors, by transferring a forcer's label to its target; each resulting component loses the forcer and can gain only the target. For k<c, at least one branch remains white: immediately before the last branch were forced, all its at least c incident model paths to blue branches would have distinct first blue points in the boundary of its white component, impossible.

We use the elementary mixed-cut fact that H-A-E is connected whenever |A|+|E|<c, where A is a set of removed vertices and E a set of removed edges. Indeed H-A is at least c-|A| vertex-connected and hence at least that edge-connected.

In every blue set B reached from k<c seeds, all white branch vertices lie in one ambient white component C. Otherwise let X be the white branches in one such C, D=N_G(C), remove the blue branch vertices in D from H, and remove the edges crossing X whose first blue point from X is internal to the model path. Each such edge uses a distinct nonbranch point of D, so the combined cut costs at most |D|<=k; it separates X from another white branch, contradiction.

Furthermore **every blue branch vertex belongs to D=N_G(C)**. If some blue branch is not in D, delete the blue branches in D and, for each edge from a white branch to a blue branch outside D, delete the edge whose first blue point from the white end must be internal. Again the combined cost is at most |D|<=k and separates a remaining blue branch from the white ones. Thus writing A for all blue branches, a=|A|<=k; X=V(H)-A has at least two vertices.

Call a model edge *marked* if any interior point of its path is blue. Define rho(B) to be the graphic rank (number of vertices minus number of connected components, isolated vertices included) of the auxiliary graph on V(H) plus a new vertex *, having edges *v for every blue branch v and uv for every marked model edge. The rank is monotone in B. Marks with both branch endpoints blue are already spanned by the star on A. Every remaining marked edge has a first blue point from a white endpoint, a nonbranch vertex of D, distinct for distinct edges. Therefore

    rho(B) <= a + #marked edges with a white endpoint <= |D| <= k.       (1)

This holds for every reachable blue set, not just terminal closures. In particular if rho(B)=k and B=cl(S), at least one white branch x is outside the component of * in the auxiliary graph (it has h+1 vertices with h>=c+1>=k+2). Adding x raises the rank. Were S+x not irredundant, because x is outside cl(S) there would be s in S forced from T=(S-s)+x. Then cl(T) contains B+x by monotonicity and idempotence. This contradicts (1) for the k-seed T. Thus rank saturation supplies an extension. In what follows assume rho(B)<k.

## 3. Sector packets in the rank-deficient case

Let S be irredundant, B=cl(S), C the unique white component meeting the model branches, and D its blue boundary. If |D|<k, the path/row-support counting theorem of [the preceding paper](topological-core-agent50.md), with delta(H)>=c>=k+1>=|D|+2, gives a shield extension by a branch root. Hence assume |D|=k. Put b=k-a>=1, m=|X|>=b+2.

Partition C into connected sectors U_v rooted at its white branches v in X, as in the preceding paper: split each entirely white model path between its two white endpoint sectors; on each broken path, allocate the white prefix from each white endpoint up to (but excluding) the first blue point to its endpoint sector. These initial sector pieces are disjoint by internal path-disjointness. Extend them to a partition of C by connected growth. Let J0 be the simple graph on X whose edges are the entirely white model paths. Each J0 edge from v to w gives a path from v through U_v into U_w, and paths corresponding to distinct edges at v are disjoint until leaving v's sector (apart from v).

A boundary row means the neighbors in C of its blue vertex; its support is the set of sectors it meets. Each row has at least two actual neighbors since B is closed. Separate the a rows at blue branches A from the b nonbranch rows. Among the latter let L be the multigraph on X with a loop for each support-one row, an edge for each support-two row; call the other rows high. Write t for the number of loops/edges, counted with multiplicity. There are at least m-t tree components of L (singletons with no rows count as trees; loops and parallel-edge cycles do not). A high row spoils at most one tree component P by having fewer than two support roots outside P: its support has at least three roots, and P's are disjoint. Thus at least m-t-(b-t)=m-b>=2 tree components are unspoiled.

For an unspoiled tree component P of order u, let I_P be its u-1 internal low rows. All other nonbranch low rows avoid P; high rows retain at least two support roots in X-P. The complement X-P is nonempty since u<=b+1<m. Call P *good* if all three conditions hold:

- J0[X-P] is connected;
- each v in P has at least two J0-neighbors in X-P;
- each blue branch in A has at least two entirely white prefixes to X-P, meaning model paths from it to distinct white branches in X-P with no blue interior point.

In the last condition it is enough that its actual boundary support has two roots in X-P; we use the stronger model-path condition for the proof. A good P satisfies every hypothesis of the generalized path/row-support shield in the preceding paper: the union of the retained sectors is connected, each selected root has two prescribed disjoint paths to it, internal tree rows may have any actual cardinality, and every other boundary row retains at least two actual neighbors there. Thus any root in P extends S.

It remains to show that if there is no good P, rank saturation or a direct rank/boundary contradiction still gives an extension.

## 4. Every defective packet saturates its external rows

Choose one defect of an unspoiled tree P of order u. Put d=b-u+1, the number of nonbranch rows outside I_P. For each of the three defects all these d external rows are in bijection with distinct marked model edges, via a first blue interior point from a white endpoint outside P. A row is a point of at most one model edge path, so assignments of the same row in different such bijections must refer to the same edge.

**R (root defect).** Some v in P has at most one J0-neighbor outside P. In H[X] its degree is at least c-a>=b+1, so at least b+2-u neighbors lie outside P and at least d=b+1-u of their paths are broken. The first blue point from each outside endpoint is a distinct external nonbranch row. Therefore exactly d such edges exist and all external rows correspond to them. They form a star at v, with all other endpoints in X-P.

**A (blue-branch defect).** Some blue branch y in A has at most one entirely white prefix from X-P. It has at least c-(a-1)>=b+2 base neighbors in X, hence at least b+2-u in X-P. At least d of these paths have blue interior points; taking the first point from each outside white endpoint again uses all d external rows, bijectively. They form a star at y, with distinct other endpoints in X-P.

**C (complement defect).** J0[X-P] disconnected. Partition X-P into two nonempty sets W,Z with no unbroken model edges across. H-A-P is at least d-vertex-connected if d>=1, so at least d base edges cross W,Z. All are broken, and first blue points from W are distinct external nonbranch rows, exhausting the d rows. The first points from Z must coincide with the corresponding W points: another point would be an external row assigned to the very same edge, contradicting bijectivity. Thus these rows support **both endpoints** and all assigned edges lie in X-P. Moreover these d cut edges form a forest. If d=0 the assigned set is empty. If d>=1 and one cut side has s<d vertices, minimum degree at least d requires >=s(d-s+1) cut edges; for 2<=s<d this exceeds d. So such a side is a singleton, giving a star. Otherwise both sides have at least d vertices, and any pair of cut edges sharing an endpoint gives a vertex cover of the d cut edges of size <=d-1 (take that shared endpoint, then one endpoint of each other edge). Deleting the cover leaves vertices on both sides disconnected, contrary to d-connectivity. Hence the cut edges form a matching. This proves the claimed forest property, also for d=1.

In every case a row inside a different packet Q is among these external rows. If its associated marked edge has both endpoints outside P in the complement-defect case, both endpoints belong to that row's support. If an assigned edge from the root-defect case has its other endpoint in Q and its first point from that endpoint is an internal row of Q, the first point from v is necessarily **different** (the Q row has support confined to Q). By bijectivity outside I_P this other point must be an internal row of P.

## 5. Two defective packets imply full rank except one explicit configuration

Take distinct unspoiled packets P,Q. Write I_P,I_Q for their internal rows and J for all remaining nonbranch rows. They partition the b rows. Assume both defective and choose one defect type for each. The saturation just proved gives the following exhaustive unordered pairs. Whenever all b rows correspond to distinct independent model edges after contracting A together with *, rank is at least a+b=k, contradicting rho(B)<k.

* **A,A:** I_Q edges are from P's blue-branch star to distinct roots of Q; I_P edges from Q's star to distinct roots of P. A row in J must refer to the same edge in both assignments, hence has its white endpoint outside P union Q. Every row thus has a distinct white endpoint, yielding b independent edges attached to the contracted root.
* **A,C:** no row in J can simultaneously be an edge to a blue branch and a white-white edge, so J is empty. I_Q rows (outside P of type A) are rooted-star edges to distinct roots in Q. I_P rows (outside Q of type C) are exactly the tree edges on P, since the low support of each is its two endpoints. These disjoint edge sets are independent.
* **C,C:** I_P and I_Q rows are exactly the corresponding tree edges, by the two-endpoint support property. J rows have both endpoints outside P union Q and form a forest, as a subset of the external forest for P. All are independent.
* **R,A:** choose P of type R at v and Q of type A. Each row of I_Q would correspond to v-w, w in Q. The distinct first point from v must be in I_P, whose assigned edge under Q is instead incident to a blue branch, impossible. Hence I_Q is empty, and all b rows are external to Q, its A-star independent.
* **R,C:** choose P of type R at v and Q of type C. Each I_Q row would again correspond to v-w, w in Q, requiring a distinct first point from v in I_P. Under Q the latter row's edge has both endpoints outside Q, impossible. Thus I_Q is empty and all b rows are external to Q, its C-forest independent.
* **R,R:** choose v in P, w in Q witnessing the two root defects. Every I_Q row corresponds to an edge from v into Q, and requires a distinct first point from v in I_P. Under Q that point corresponds to an edge from w into P; thus the common model edge is vw. Since H is simple and each external assignment is injective, |I_Q|<=1, and symmetrically |I_P|<=1. If either is empty then both are, so all b rows correspond to one external star and are independent. If neither is empty, each has size one. Every J row would have to correspond to vw under both assignments, which is already assigned, so J is empty. Therefore b=2, P and Q each have two roots, their internal low rows are two distinct first blue points on the **same** model edge vw, one from each end, and no other edge with a white endpoint is marked.

This is the only rank-deficient two-packet possibility. It can actually occur (take K4, subdivide 01 twice by points 4,5, add edges 42 and 53, and take B={4,5}; P={0,2}, Q={1,3}), so it must be handled rather than ignored.

In this exception rho(B)=a+1=k-1. Let x be the other root of P, not v. Adding x raises rank to k: the only nontrivial free auxiliary component is {v,w}, and x is isolated. If x did not extend S, a replacement k-set T=(S-s)+x would have cl(T) containing B+x. By (1) its rank cannot exceed k, so neither v nor w (nor any remaining white branch outside {x}) can become blue, as that would raise the rank. All blue branches A union {x} lie on the boundary of the unique white branch component of cl(T), by Section 2. The marked vw path still has two distinct first blue points from its white ends, since the original two distinct interior points remain blue. These are nonbranch boundary vertices, additional to the a+1 blue branches. The boundary has size at least a+1+2=k+1, contrary to the distinct-label bound. Hence x extends S. This completes the exact topological-connectivity proof.

## 6. Reproducible diagnostics, scope

[Standalone replay](../sims/psd_topological_connectivity_agent50.py) uses only Python standard library and the preceding closure/reachability routines. Seed 50168920261204. Of 80,000 random abstract complete-multipartite model/row configurations, 29,362 rank-deficient instances qualified; all had a good packet or exactly the exceptional two-row configuration (three hits), with all A,C,R defect types observed. In 12,000 random actual embedded multipartite models plus the planted exception, 11,927 irredundant sets qualified, 8,576 rank-saturated, 2,998 rank-deficient saturated-boundary cases with good packets, one exceptional case, remaining smaller boundaries; every qualifying set extended by a white branch vertex and every selected good packet root passed the literal closure extension test. These are diagnostics, not the proof. The replay tests the stronger entirely white model-path condition on blue-branch rows exactly as in the proof.

The theorem strengthens the earlier induced-connectivity theorem to arbitrary topological models and resolves the exact connectivity part of the one-unit gap. The stronger delta(H)<=z_+ir(G) for arbitrary ambient topological models H of lower connectivity remains open. This is a new structural companion, not a second count of Curtis–Flagg–Hogben Q3.22; independent review and external novelty assessment remain pending.
