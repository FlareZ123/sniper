# Edge-wing decoration: exact PSD forcing and an unbounded irredundance gap

Agent 3, 2026-12-02, issue #1689. **New analytic companion theorem, independent review and external priority pending.** This does not claim another numbered original solution or settle the final-publication gate of Q3.22.

## 1. Definitions and construction

For a finite simple graph, a positive-semidefinite (PSD) force colors a white vertex x from a blue vertex y when x is the only neighbor of y in the connected component of the white induced graph containing x. Write Z_+(G) for the minimum size of a set forcing every vertex blue, and z_+ir(G) for the minimum size of an inclusion-maximal PSD-irredundant set. A set is PSD-irredundant iff each of its members has a private connected PSD fort: a nonempty connected vertex set F in which every vertex outside F has either zero or at least two neighbors, with F meeting the seed set just at that member. Equivalently a seed s cannot be forced from the other seeds. Indeed, a disjoint fort stays white; conversely a white component at terminal closure is such a fort.

Let H be any finite simple graph on k vertices and m edges. Retain H, and for each edge uv attach three fresh vertices b_e,p_e,q_e and the six new edges

    ub_e, vb_e, up_e, b_ep_e, vq_e, b_eq_e.

Here p_e is the u-ear, q_e the v-ear. Different wings W_e={b_e,p_e,q_e} are disjoint and have no edges between them. Call the resulting graph D(H). It has k+3m vertices and 7m edges. Each wing is obtained by adding b_e on the existing edge uv, then p_e on edge ub_e and q_e on edge vb_e.

**Theorem.** For every H,

    Z_+(D(H)) = m + Z_+(H),
    z_+ir(D(H)) <= k.

Moreover the entire original core V(H) is an inclusion-maximal PSD-irredundant set. No connectedness, chordality or degree hypothesis is required.

## 2. Maximality of the core

Write S=V(H). For each u in S let F_u contain u and all three vertices of every wing incident with u. It is connected, even for an isolated u (singleton), and meets S only at u. An outside core vertex v adjacent to u has three neighbors in F_u: u, b_uv and its own ear. Other outside core vertices have none. An outside wing vertex has no neighbor in F_u because its wing is not incident with u. Thus F_u is a connected private PSD fort, so S is irredundant.

Take any x outside S, in the wing uv. If x=b_e or p_e, omit v and add x, leaving all other core vertices blue. For x=p_e, p_e forces b_e (its other neighbor u is blue); for x=b_e no preliminary force is needed. Now u has exactly one white neighbor in the white component containing v, namely v. In wing uv the vertex b_e is blue; p_e, if still white, is isolated because its two neighbors are blue. A different wing incident with u has both core endpoints blue, and cannot belong to the white component containing v. The simplicity of H ensures there is no second wing on uv. Thus u forces v. For x=q_e exchange u and v. In every case an old seed is forceable from the other seeds plus x, so S+x is not irredundant. Irredundance is hereditary, hence S is maximal.

## 3. Exact forcing upper bound

Take a minimum PSD forcing set T of H and additionally seed b_e for all m wings. With all b_e blue, every remaining wing vertex is an ear with at most one white core neighbor. Each white component meeting H therefore consists of a white component of H plus ears attached to it. A blue core vertex has exactly the same white core neighbors in that component as in H, and none of its own white ears belongs to such a component (each is isolated, because its core endpoint and b_e are blue). Hence every step of a PSD forcing chronology in H is valid in D(H). Once H is blue, all remaining ears are isolated white vertices and are forced. The number of seeds is m+Z_+(H).

## 4. Exact forcing lower bound

Let A be any PSD forcing set of D(H), and fix a legal sequential chronology from A. The wing W_e itself is a connected PSD fort: its only outside neighbors u,v each have two neighbors in it. Thus t_e=|A intersect W_e|>=1 for every e.

Call a core vertex internally forced if its first coloring is a force from a wing vertex, rather than a core vertex. Each wing can account for at most t_e-1 internally forced endpoints, as follows.

Suppose u is forced by its wing (either b_e or p_e). Immediately before that force both b_e and p_e must be blue: if one were white, it would be in the same white component as u, adjacent to the other, obstructing the force. While u is white, p_e cannot be forced by b_e, since b_e would see both u and p_e in the same component, and p_e has no other possible blue forcer. Thus p_e was a seed. If b_e was not a seed, it must have been colored before u by q_e: p_e would see both u and b_e, and a blue v would also see both u and b_e, so neither could force b_e while u is white. In that case q_e had to be initially blue, because before b_e turns blue a blue v sees both q_e and b_e in the same white component, and q_e has no other possible forcer. Therefore t_e>=2. The same argument applies symmetrically to v.

If both u and v are internally forced by this wing, p_e and q_e must both be seeds. If b_e were not a seed, neither ear could force it while both endpoints are white, and neither core endpoint could force it either. There could be no first internal endpoint force, because both endpoint-force cases require b_e already blue. Thus all three wing vertices had to be seeds. This proves the claimed bound for t_e=1,2,3.

Form a seed set T' of H consisting of A intersect V(H), together with every internally forced core vertex in the chronology. The wing bound yields

    |T'| <= |A intersect V(H)| + sum_e(t_e-1) = |A|-m.

Follow the order of the original chronology restricted to forces from core vertices to core vertices, skipping any target already blue. Whenever a surviving step u->v was legal in D(H), u is already blue in H (all previous core colorings are present). The current white component of H containing v is contained in the original white component of D(H) at the step: core edges are retained, and T' may already have colored additional vertices. Therefore u has exactly one neighbor in the smaller white component as well. This is a legal PSD force in H. At the end every core vertex is blue, so Z_+(H)<=|T'|<=|A|-m. Together with Section 3, equality follows.

## 5. Consequences

**Unbounded multiplicative separation on connected chordal graphs.** Take H=K_k for k>=2, m=k(k-1)/2. The graph D(K_k) is connected and chordal: every added vertex has two adjacent earlier neighbors, and reversing the construction after the added vertices gives a perfect elimination ordering. Since Z_+(K_k)=k-1, the theorem gives

    Z_+(D(K_k)) = k(k-1)/2+k-1,
    Z_+(D(K_k))/z_+ir(D(K_k)) >= (k+1)/2-1/k.

The difference is at least m-1. Thus even restricting to connected chordal graphs there is no finite universal constant bounding Z_+ by a multiple of lower PSD irredundance. We do not assert the exact lower irredundance value here. Taking complete bipartite cores instead also gives an unbounded ratio with clique number three, without the chordal restriction.

**Planar 2-trees.** Take the k-vertex book core, k>=3: an edge cd and k-2 independent vertices adjacent to both c and d. It is a 2-tree with m=2k-3 and Z_+=2 (seed c,d; a single seed cannot start since this core is 2-connected and has minimum degree 2). Its decoration is again a 2-tree, hence planar and chordal. It has 7k-9 vertices and

    Z_+(D(H)) = 2k-1,
    Z_+(D(H))/z_+ir(D(H)) >= 2-1/k.

A stronger asymptotic ratio follows by repeatedly decorating any 2-tree with at least three vertices. Write k_j, f_j for its order and PSD forcing number after j iterations. Then

    k_(j+1)=7k_j-9,
    f_(j+1)=f_j+2k_j-3,
    f_(j+1)/k_(j+1) -> 1/3.

For example, summing the recurrence gives f_j=f_0+(k_j-k_0)/3, since k_(j+1)-k_j=6k_j-9. Also z_+ir of the (j+1)-st graph is at most k_j. Hence the liminf of the ratio Z_+/z_+ir is at least 7/3. No universal sharp 2-tree upper bound is claimed.

**Edge clique cover lower-bound candidate fails for irredundance.** For any H with edge clique-cover number cc(H), cc(D(H))=2m+cc(H). Each ear's two incident edges must be covered by cliques containing that ear, and no clique contains both ears of a wing or ears from different wings. These at least 2m cliques cover no core edge. The cliques covering core edges restrict to a clique cover of H. Conversely two ear triangles per wing plus a core edge clique cover suffice. Thus for complete cores, n-cc(D(H))=m+k-1=Z_+(D(H)), and this exceeds z_+ir for k>=3 (m>1). In particular the chordal formula Z_+=n-cc cannot be transferred to lower PSD irredundance.

## 6. Reproduction, scope and status

Run the standard-library Python certificate [psd_edge_wings_agent3.py](../sims/psd_edge_wings_agent3.py). Local execution PASS: 53 small cores (all simple labeled cores of orders 1 through 4 with at most three edges), 7,169 literal connected forts, 380 privacy comparisons, 48 clique/book family members. The small exact forcing minimum is independently checked by literal fort hitting, while the constructed core is checked by both private-fort enumeration and closure. The proofs above have no computational dependency.

The original Q3.22 in Curtis–Flagg–Hogben, [arXiv:2509.18486v1](https://arxiv.org/abs/2509.18486), concerns minimum degree versus lower PSD irredundance, not the separation theorem. The known chordal PSD forcing formula appears in Fallat–Meagher–Yang, *On the complexity of the positive semidefinite zero forcing number*, Linear Algebra Appl. 491 (2016), 101–122, [arXiv:1407.7017](https://arxiv.org/abs/1407.7017). The argument here establishes the decorated forcing number directly without using that theorem. The edge-wing maximal-core and exact forcing-transfer theorem is a companion candidate; scoped priority and independent review remain pending. No verified original-solution count increment.
