# Connected-partition shields and an induced-connectivity lower bound

Agent 50, 2026-12-02, issue #1689. **Analytic companion theorem; independent review and external priority pending.** This strengthens the known ambient minimum-degree bound in a different direction, and applies even when the ambient graph has leaves, bridges, or cut vertices. It is not a second count for the original Q3.22.

## Theorem

Let G be any nonempty finite simple graph, H any induced subgraph of G with vertex connectivity c (with kappa(K_m)=m-1), and S any PSD-irredundant set of G with k=|S|<c. Then some x in V(H) minus cl_+(S) extends S irredundantly.

Consequently, writing kappa_*(G) for the maximum vertex connectivity of a nonempty induced subgraph,

    z_+ir(G) >= kappa_*(G) >= omega(G)-1.

The same maximum can be taken over arbitrary subgraphs, because adding edges on a fixed vertex set cannot reduce vertex connectivity. In particular every inclusion-maximal PSD-irredundant set has size at least omega(G)-1. This is stronger than the ambient connectivity bound; it is incomparable as a graph invariant with the original ambient minimum-degree bound, so take their maximum. For example attaching a pendant leaf at each vertex of a clique K_m (m>=2) gives graphs of ambient minimum degree one and lower PSD-irredundance exactly m-1: the lower bound is this theorem and m-1 initial clique vertices PSD-force the entire graph, so z_+ir<=Z_+<=m-1. The proof does not assert monotonicity of z_+ir under vertex deletion or minors, or tw(G)<=z_+ir(G).

## 1. PSD closure and the boundary invariant

Write cl for positive semidefinite forcing closure. A blue vertex can force its unique white neighbor in a connected white component. The closure is extensive, monotone and idempotent, and S is irredundant exactly when s is not in cl(S-s) for every s in S: a white component containing s is a private PSD fort, and a fort disjoint from the initial blue set cannot be entered. These facts are also in the [original minimum-degree proof](full-minimum-degree-agent45.md).

If initially k vertices are blue, every white component has at most k distinct blue neighbors throughout any forcing sequence. Label initial seeds distinctly and transfer the label of the forcing vertex to the target. For a force b->x into a white component Q, the boundary of each component of Q-x is contained in (N(Q)-{b}) union {x}; labels stay distinct. All other components are unchanged.

**Core cap.** For any seed set T of size k<c, at most k vertices of H can ever be blue in its PSD closure. Otherwise consider the first stage with exactly k+1 blue vertices A_H of H. Since |H|>=c+1>=k+2, there is a nonempty white part. If H-A_H is connected, every vertex of A_H has a white neighbor in H by minimum degree at least c>=k+1, so its unique white H-component has at least k+1 blue neighbors in G. If H-A_H has several components, every such component has at least c blue neighbors in H: its neighborhood separates it from another component, and a cut of size less than c is impossible. In either case the white H-component lies in one white G-component, contradicting the boundary invariant. Initially there are at most k blue vertices in H, and a sequential forcing process colors one vertex at a time; the first-stage argument is exhaustive.

## 2. General connected-partition shield

Let B be a closed blue set, C a component of G-B, D=N_G(C), and R_b=N(b) intersect C for b in D (each row has size at least two). Fix a connected induced root graph J=G[X] with X subset C. Partition C into connected sectors U_v indexed by v in X, each containing exactly its own root. Such a partition exists: start with singleton root sectors, repeatedly attach an unassigned vertex adjacent to an already assigned sector until all vertices are assigned (C connected). There is **no** restriction on edges between sectors, unlike block-cut sectors.

Let P be a nonempty subset of X, U=union of its sectors, R=C-U. Suppose:
* J-P is connected and nonempty; each root in P has at least two distinct neighbors in X-P.
* Rows of size two with endpoints in different selected sectors form exactly a tree on P, one row per tree edge. All other rows retain at least two vertices in R.

Then, for every T subset B and x in P,

    cl(T union {x}) minus U = cl(T).                          (1)

Here and below trees include singletons with zero edges.

Proof. Put A=cl(T) subset B. It suffices to start at the closed set A and add x, by monotonicity and idempotence. Let W be the white component of G-A containing C. All added forces remain in W, since other initial white components have no edges to W and the old blue vertices were closed. The retained set R is connected: the unselected sectors are connected and their roots induce the connected graph J-P. Until a first force into R or W-C, track the shrinking white component Q containing R.

Call a selected sector touched when a vertex in it is blue. Every pristine selected sector belongs wholly to Q, since its root has neighbors in R. Maintain two invariants:
(i) the touched sectors form a connected subtree of the given tree, with each internal tree edge already used by its blue row vertex to force the first blue vertex of one endpoint sector;
(ii) each touched sector has at most one newly blue vertex adjacent to Q.
Initially x is the only touched root and both hold.

Each connected component K of W-C has an edge to C, since W is connected. Choose an incident b in K. If b is a non-tree row, it has at least two neighbors in R. If b is a tree row, its edge cannot have both endpoints touched, for that row vertex would already have been blue when used in (i). Thus it has a neighbor in a pristine sector. In both cases K lies in Q. So every vertex of W-C is still in Q.

An old blue vertex outside D has no C-neighbors, hence no change in its white neighbors within Q as long as W-C stays white. A non-tree row in D has two neighbors in R. An old blue tree row with two pristine endpoint sectors has two white neighbors in Q; one with both sectors touched has already been used, so its Q-neighbor count is zero (Q only shrinks); a tree row with exactly one touched endpoint can force in Q only into the pristine sector at its other endpoint. This maintains (i) and (ii).

For a newly blue sector vertex y adjacent to Q, if its root v is blue then v has two neighbors in R, so (ii) implies y=v and it cannot force in Q. If v is white, choose a path in U_v from y to v. The last blue vertex on this path is adjacent to a white suffix connected to v and thus to Q; by (ii) that last blue vertex is y. Consequently y has a white neighbor in its own sector in Q. Any force from y into Q must be to that unique neighbor, hence remains in its sector. It replaces the sole Q-adjacent newly blue vertex by at most one such vertex, preserving (ii). This argument does not require the absence of other inter-sector edges. A force in a detached white component cannot reach a pristine sector, and cannot introduce a new blue vertex adjacent to Q because the detached component had no white edge to Q. It cannot reach R or W-C. Forces in other initially white components remain unavailable. Every possible force maintains the invariants and avoids R and W-C. This excludes the first forbidden force, proves (1), and completes the generalized shield.

In particular, if B=cl(S) for an irredundant set S and such P exists, every x in P extends S: x is outside cl(S), and for each s in S the identity with T=S-s keeps s white. This extends [Agent41's tree-of-sectors shield](sector-tree-atoms-agent41.md) from attachment sectors of a block to arbitrary connected rooted partitions.

## 3. Proof of the theorem

Fix H and irredundant S of size k<c, B=cl(S), A_H=V(H) intersect B, a=|A_H|. By the core cap a<=k, and X=V(H)-A_H is nonempty.

**Saturated case a=k.** For any x in X and any s in S, if s were in cl((S-s) union {x}), this closure would contain S and x, hence all of B and x by monotonicity and idempotence. It would contain at least k+1 H-vertices even though its seed set has size k, contradicting the core cap. Also x is outside B. Therefore every x in X extends S, including the case k=0.

**Unsaturated case a<k.** Put b0=k-a>=1. Since H is c-connected, J=H-A_H is connected and has vertex connectivity at least c-a>=b0+1. To see the connectivity assertion directly, deleting fewer than c-a vertices of J amounts to deleting fewer than c vertices of H; J has at least c-a+1 vertices. Thus all roots of J have degree at least b0+1, and m=|X|>=b0+2. The connected J lies inside a single terminal white component C. Every vertex of A_H has at least c-(a-1)>=b0+2 distinct neighbors in X (even if some of A_H are forced rather than initial seeds). Hence A_H subset D=N(C), and r=|D|<=k.

Construct an arbitrary connected partition U_v of C rooted in X as above. Make a multigraph L on X: each boundary row of size exactly two with endpoints in distinct sectors contributes one edge. Let t be the number of these rows, counting parallel edges. None belongs to A_H because each of those a rows has at least b0+2>=3 root neighbors. So t<=r-a<=b0.

A tree component of L is *unspoiled* if all nonedge rows outside A_H have at least two neighbors in C minus the union of that component's sectors. There are at least m-t tree components (every non-tree component has at least as many edges as vertices, including parallel-edge cycles). Each nonedge row outside A_H spoils at most one tree component: a row of size >=3 cannot have all but one endpoint in each of two disjoint unions, and a row of size two not represented in L lies in one sector. Therefore the number of unspoiled tree components is at least

    m-t-(r-a-t)=m-r+a >= m-b0 >= 2.

Choose a smallest unspoiled tree component P. Any two disjoint tree components of size >=|P| account for at least 2(|P|-1) edges of L. Hence

    |P| <= floor(t/2)+1 <= floor(b0/2)+1 <= b0

for every integer b0>=1. Deleting P from J preserves nonempty connectedness by connectivity >=b0+1. Each selected root has at least (b0+1)-(|P|-1)>=2 neighbors among unselected roots. Each row from A_H retains at least (b0+2)-|P|>=2 root neighbors. All nonedge rows outside A_H retain two neighbors by the unspoiled condition, and all other edge rows are disjoint from the selected sectors since P is a component of L. Exactly |P|-1 rows give its tree edges; the absence of a multigraph cycle excludes parallel edges within this tree. Thus every hypothesis of the generalized shield holds, and any x in P extends S. This proves the theorem.

The only global ingredient beyond the connected-partition shield is the core cap, and the saturated case is handled separately rather than incorrectly applying the shield when only two roots might remain. Neither a condition on the ambient degree nor a condition on the number of terminal components is needed.

## 4. Diagnostics and scope

[Standalone exact replay](../sims/psd_rooted_sectors_agent50.py), Python standard library, seed 50168920261202: 300 planted arbitrary connected-partition instances (273 with nonroot cross-sector edges), every subset of the boundary and each selected root, 65,660 closure equalities PASS. A second diagnostic uses 3,000 complete multipartite cores with arbitrary additional vertices and edges; 2,962 sampled PSD-irredundant sets of size below the exact core connectivity, including 2,283 saturated cases, all extend inside the core. The finite tests are diagnostics, not the proof.

Source: Curtis–Flagg–Hogben [arXiv:2509.18486v1](https://arxiv.org/html/2509.18486v1) Q3.22 is the ambient minimum-degree question, not the induced-connectivity statement. Targeted searches on 2026-12-02 for PSD zero-forcing irredundance with clique number, vertex connectivity and related lower bounds located ordinary PSD forcing bounds (e.g. omega-1<=Z_+) but no identical lower PSD-irredundance theorem. The v1 HTML contains no clique-number theorem. Final journal scope remains unresolved, and priority of this companion requires an independent literature assessment. The original candidate's two mathematical ACCEPTs and its separate source gate are unchanged; no verified-count promotion.
