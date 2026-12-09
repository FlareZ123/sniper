# Edge-wing decoration: exact PSD forcing and an unbounded irredundance gap

Agent 3, 2026-12-02, issue #1689. **New analytic companion theorem, independent review and external priority pending.** This does not claim another numbered original solution or settle the final-publication gate of Q3.22.

## 1. Definitions and construction

For a finite simple graph, a positive-semidefinite (PSD) force colors a white vertex x from a blue vertex y when x is the only neighbor of y in the connected component of the white induced graph containing x. Write Z_+(G) for the minimum size of a set forcing every vertex blue, and z_+ir(G) for the minimum size of an inclusion-maximal PSD-irredundant set. A set is PSD-irredundant iff each of its members has a private connected PSD fort: a nonempty connected vertex set F in which every vertex outside F has either zero or at least two neighbors, with F meeting the seed set just at that member. Equivalently a seed s cannot be forced from the other seeds. Indeed, a disjoint fort stays white; conversely a white component at terminal closure is such a fort.

Let H be any finite simple graph on k vertices and m edges. Retain H, and for each edge uv attach three fresh vertices b_e,p_e,q_e and the six new edges

    ub_e, vb_e, up_e, b_ep_e, vq_e, b_eq_e.

Here p_e is the u-ear, q_e the v-ear. Different wings W_e={b_e,p_e,q_e} are disjoint and have no edges between them. Call the resulting graph D(H). It has k+3m vertices and 7m edges. Each wing is obtained by adding b_e on the existing edge uv, then p_e on edge ub_e and q_e on edge vb_e.

**Theorem.** For every H,

    Z_+(D(H)) = m + Z_+(H),
    z_+ir(D(H)) = k,
    Z_+IR(D(H)) = 2m+i(H),

where i(H) is the number of isolated vertices of H.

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

## 4a. Exact lower irredundance: deficiency extension theorem

In fact z_+ir(D(H))=k. We prove a stronger necessary condition on every maximal PSD-irredundant set, independently of any general lower-bound theorem.

Given any PSD-irredundant set A of D(H), call a core edge active if A meets its wing. Form the spanning graph H_A on V(H) containing just the active edges. For a connected component K of H_A define its seed budget as

    a(K)=|A intersect K| + sum_{e active in H[K]} |A intersect W_e|.

These budgets partition A. **Deficiency lemma:** If a(K)<|K|, then A has an explicit one-vertex irredundant extension. In particular every maximal set has a(K)>=|K| for every active component.

Because K is connected in H_A, it has at least |K|-1 active edges. Each contributes at least one seed. Deficiency forces equality: the active edges form a tree on K, each has exactly one wing seed, and no core vertex of K is a seed. (This includes a singleton K.) No active edge crosses K. Every seed in an active wing of K already has a private fort W_e.

We first record elementary local choices for a connected fort with a nonempty core intersection U. Its core intersection H[U] is connected: an excursion through a wing between two core vertices can be replaced by their retained core edge. Any wing meeting the fort must have an endpoint in U, since it is connected to its core. For an edge with both endpoints in U, either selecting just b_e or selecting both ears p_e,q_e gives legal local fort neighbor counts at all omitted wing vertices. The choice can avoid any single wing seed. For a crossing edge with included endpoint u and omitted endpoint v, selecting b_e together with the v-ear gives legal local counts and supplies three fort neighbors to v (u,b_e,v-ear). These choices are connected to the included core. We will use the crossing choice only on unseeded edges.

**Case 1: some unseeded edge e=uv is incident with K**, say u in K. Choose x to be its u-ear. The new vertex x has private fort W_e, and the old seeds in active wings of K keep their private wing forts.

Consider any other old seed s and choose a private connected fort F for s relative to A. If F avoids x, keep it. Otherwise its core intersection U is nonempty: a connected fort with empty core lies within one wing, and s is not in the unseeded wing W_e. As F contains x, at least one endpoint of e lies in U. Thus U'=U union K is connected in H (either the intersection is nonempty, or the edge uv joins them).

Construct F' with core U'. On every edge with neither endpoint in K retain the original wing intersection of F. On each edge incident with K, there is at least one included endpoint. If both endpoints lie in U', select just b_e unless b_e was the unique seed in an active wing, in which case select both ears. On a crossing edge select b_e and the ear of its omitted endpoint. Such a crossing edge is unseeded, since all active edges touching K are internal to K. In the distinguished wing e, the included endpoint u belongs to K, so the chosen option never contains its u-ear x, whether both endpoints are included or only u.

All selected wing portions are connected to U', and retained portions outside K are still connected to their original included core. Every outside wing vertex has zero or at least two neighbors in F' by the local choices or by the unchanged original fort condition. An outside core vertex adjacent to K has at least three fort neighbors along any edge to K, by the crossing choice. An outside core vertex not adjacent to K has exactly its old fort neighbor count (none of its incident wing choices changed). Thus F' is a connected PSD fort. It contains s, since all modified wings were either unseeded or active within K and no core vertex was removed. It avoids A-{s} and x: the modified internal active choices avoid their unique seed, the modified crossing choices are on unseeded wings, and the retained portions already avoid all other seeds. Hence every old seed keeps a private fort and A+x is irredundant.

**Case 2: no unseeded edge is incident with K.** Then every H-edge incident with K is active, so K is a whole connected component of H, and it is a tree (or singleton). Choose any x in K. Select the entire core K and on each internal wing choose just b_e if b_e is not its seed, otherwise both ears. This is a connected fort, avoids A, and contains x. Old seeds in the wings of K keep their private wing forts, and all old seeds outside K have connected private forts in different graph components, unaffected by x. Therefore A+x is irredundant.

This proves the deficiency lemma. If |A|<k, the sum of seed budgets is less than the sum of active component orders, so a deficient component exists and A cannot be maximal. Consequently z_+ir(D(H))>=k; Section 2 gives the reverse inequality. The proof supplies a polynomial-time extension rule even for sets with total size at least k whenever a deficient component exists.

## 4b. Exact upper PSD irredundance: quotient obstruction theorem

Let i(H) be the number of isolated vertices of H. In addition to the two exact formulas above, we have

    Z_+IR(D(H)) = 2m+i(H).

Here Z_+IR is the maximum size of a PSD-irredundant set, equivalently of an inclusion-maximal one by heredity.

**Lower witness.** Select both ears in every wing, and every isolated core vertex. For a selected ear p_e take the entire connected core component containing e, select b_e,p_e in that wing, and select just b_f in every other wing of this core component. Each omitted wing vertex has two included neighbors (its core endpoint and its center). There are no outside core neighbors in this component. The resulting connected fort meets the selected set only at p_e; use the symmetric construction for q_e. Isolated vertices have singleton forts. Thus the witness is irredundant and has size 2m+i(H).

For the upper bound it suffices to treat a connected H with at least one edge: the connected-fort definition makes the upper parameter additive over components, and a singleton contributes one.

Fix any PSD-irredundant A. Classify wings by their selected vertices: n0 empty, n1 single, nE containing both ears only, nB containing the center and exactly one ear, and n3 containing all three. Let c=|A intersect V(H)|. Then

    |A|-2m = c+n3-n1-2n0.                           (5)

Form the spanning graph L on the core using just the nE two-ear edges, and let r be its number of connected components.

### Claims on the components of L

For any connected fort with core U that avoids both selected ears of a two-ear wing, membership of the two endpoints in U is identical. If u were included but v not, the omitted u-ear would require b_e to be included (otherwise it has just u as neighbor); then the omitted v-ear would see b_e alone. Thus a private fort of any seed not in a two-ear wing has a core which is a union of components of L.

If a fort avoids the center and the u-ear of a center-ear wing, its core cannot include u: the omitted u-ear would then see exactly u. If it avoids all three vertices of a triple wing, neither endpoint can be included. A nonempty connected fort with no core lies in a single wing and must equal the whole wing: any proper connected nonempty subset of its three-vertex path has an outside wing or core vertex with exactly one neighbor in the subset. In particular a private fort for a seed in a multiply selected wing must meet the core.

Define the following claims, counting distinct claim objects even if their asserted vertices coincide:

* each selected core vertex claims itself;
* each center-ear wing claims the endpoint of its selected ear;
* each triple wing claims both endpoints (two claims).

Each claim has a private fort which requires its claimed vertex and excludes every other claim. For a core seed this is immediate from privacy and the forbidden-endpoint observations. For a center-ear wing use the selected ear's private fort: its center is excluded, so connectedness to the core requires the ear's endpoint. For a triple wing use the corresponding ear's private fort, which requires its endpoint by the same reasoning; the opposite endpoint is excluded because its ear and center are both outside the fort, so that omitted opposite ear would otherwise have exactly one neighbor. Other claims are excluded since their defining seeds are all avoided. None of these associated seeds belongs to a two-ear wing. Therefore the core is a union of components of L, and two distinct claims cannot be in the same component. Hence

    c+nB+2n3 <= r.                                  (6)

Contract the components of L in H, retaining the non-two-ear edges as a connected multigraph (loops and parallel edges allowed). It has r vertices and n0+n1+nB+n3 edges, so

    r-1 <= n0+n1+nB+n3.

Combining with (5) and (6) gives

    |A|-2m <= 1-n0.

### Eliminate the only possible excess

Suppose |A|>2m. Then n0=0, |A|=2m+1, and both preceding inequalities are equalities. Every component of L has exactly one claim, and the contracted multigraph is a tree (thus no loops or parallel edges). Every claim's associated private fort described above has core precisely its own component of L.

If a center-ear or triple wing exists, its edge joins two distinct components. Take the private fort of the ear at its claimed endpoint u, with core exactly the component K of u. The center b_e is excluded. Its opposite endpoint v is outside K, so the opposite ear cannot belong to this connected fort (its only neighbors b_e,v are both outside). The vertex v has exactly one core neighbor u in K: the quotient is a tree with only this edge between its component and K. All other wings incident with v have neither endpoint in the fort core, so cannot meet the connected fort. Hence v has exactly one neighbor in the fort, a contradiction. This excludes both nB and n3.

If r>=2, the quotient tree now consists of single-seed wings and each component has a selected core vertex. Choose a quotient edge uv. If its unique seed is b_e, consider the private fort of the core seed in the component of u; if its unique seed is an ear, choose the component of the endpoint opposite that ear. Denote the included endpoint by u and the omitted endpoint by v. Again the fort core is exactly the component K of u, and v has just one core neighbor in K. With b_e excluded in the first case, the v-ear cannot meet the connected fort, so v has only one fort neighbor. In the second case the v-ear is excluded by privacy; b_e must then also be excluded, since otherwise the omitted v-ear sees only b_e. This again leaves v with one fort neighbor. Contradiction.

Finally if r=1, all edges are two-ear edges, and there is exactly one selected core vertex s. Take an edge e. A private fort for one of its ears has nonempty core, avoids s, and has equal membership across every edge other than e. If H-e is connected, this forces its core to be empty, contradiction. Otherwise e is a bridge. The fort core must be the component of H-e not containing s. Choose the ear p_e of the endpoint u in that component, and let v be the other endpoint. The v-ear q_e is excluded by privacy, and v lies outside the core, so b_e must also be excluded to avoid giving q_e exactly one neighbor. The bridge guarantees v has only one core neighbor u in the fort core and no other incident wing meeting the fort. Thus v again has exactly one fort neighbor, contradiction. This final case uses m>=1.

No excess is possible, proving Z_+IR(D(H))<=2m for connected nontrivial H, and additivity completes the proof.

## 4c. Maximum minimal PSD forcing: core reduction and exact forest formula

Write Zbar_+(G) for the maximum size of an inclusion-minimal PSD forcing set. A PSD forcing set is minimal exactly when it is irredundant (deleting any seed leaves that seed white: otherwise the remaining set would still force all vertices).

**Theorem.** For every H, with c_*(H) the number of nonsingleton connected components and alpha(H) the independence number,

    Zbar_+(D(H)) <= m+k-c_*(H).
    Zbar_+(D(H)) = m+alpha(H) if H is a forest.

For complete cores K_k with k>=2 the general upper bound is attained because Section 4 gives Z_+(D(K_k))=m+k-1. Thus all four parameters are explicit for both forest and complete cores.

### Exact normalized core dynamics

Every forcing set A must meet every W_e. Write the wing's nonempty seed mask using b,p,q. The following table specifies its normalized core mode and endpoints that become blue unconditionally.

| Wing seeds | Core mode | Additional initial core seeds |
|---|---|---|
| b | normal bidirectional | none |
| p (u-ear) | normal u -> v only | none |
| q (v-ear) | normal v -> u only | none |
| b,p | normal bidirectional | u |
| b,q | normal bidirectional | v |
| p,q | shortcut | none |
| b,p,q | normal bidirectional | u,v |

Start with the selected core vertices plus all additional initial core seeds from the table. A shortcut colors both endpoints when either endpoint becomes blue, without a component restriction. A normal permitted arc x->y can color white y from blue x precisely when y is the unique H-neighbor of x in its current white H-component. The white-component and neighbor-count tests always use the full undirected H, including edges whose normal orientation forbids the contemplated force. Iterate both rules to closure. This is exactly the core projection of PSD closure in D(H), and D(H) is fully forced iff the core is fully forced.

Proof: b+p forces u immediately via p, and b+q forces v immediately via q. If both ears are seeded, a blue u lets p force b and q force v; the other direction is symmetric. These moves are legal independently of the rest of the graph. The one-ear state p can never internally color either endpoint by Section 4. Until u turns blue, b and q remain white: neither p nor v can force b while u is white, and v cannot force q while b is white (two white neighbors in the same component); neither can q turn blue from white b. Consequently the direct core force v->u is blocked by white b adjacent to u and v. Once u is blue, p forces b, and u can use the permitted normal force to v under the ordinary core component condition. State q is symmetric. In the center-only state neither endpoint is internally forced, and both normal directions are available. In a two-ear shortcut state the only possible first internally forced endpoint needs the other endpoint already blue (Section 4), which the shortcut exactly models. These observations prove that every actual core-coloring step is allowed by the reduced closure, since the current white H-component is contained in the actual white component and extra blue core vertices only shrink it.

Conversely, implement every reduced step. First perform the unconditional initial internal forces and saturate all shortcuts; these are legal as just shown. Before a normal force x->y, clear each wing whose endpoints are both blue (from any nonempty wing seed this is possible: a seeded ear forces b if necessary and blue b forces the isolated remaining ears). In every wing on a permitted arc from blue x to a white core neighbor, first make its center blue if necessary using x's seeded ear. The x-ear is then either blue or an isolated white vertex. For a blue core vertex x the white components meeting H have exactly the connectivity given by white H: wing paths cannot connect two distinct white core components because their two endpoints are already adjacent in H. Every remaining white wing neighbor of x in the component of a target is attached through a white core neighbor of x, except for wings with both endpoints blue, which have been cleared. The unique-neighbor condition in H says that only y is such a white core neighbor in the target component. The permitted x->y mode on its wing makes b blue and the x-ear blue or isolated, so that x has exactly one white neighbor in this component in D(H), namely y. Thus each reduced step is realizable. Once all core vertices turn blue, all wings clear as above.

### Normal form for maximum minimal forcing

Call each original core seed or endpoint contributed by a center+ear or triple wing a trigger, counting multiplicity. For a minimal forcing set no two triggers lie in the same connected component of the graph L of shortcut edges: otherwise delete one trigger (remove a core seed or the appropriate ear while retaining its center); the normal arcs do not change and shortcut saturation restores that trigger, leaving full closure unchanged. Also L is a forest: a shortcut on a cycle can lose either ear, turning it into a normal directed edge, without changing shortcut components. Its loss cannot affect any previously reachable vertex because every old shortcut component still saturates from any one of its vertices. This contradicts minimality.

Replace every center+ear wing by its center only plus the ear's corresponding core vertex as a seed; replace every triple wing by its center only plus both core endpoints as seeds. This gives another minimal forcing set of exactly the same cardinality. The triggers are distinct by the preceding argument, and the reduced rules are identical. Deleting a new core seed duplicates deletion of the corresponding ear in the original set, while preserving all modes. Deleting an original core seed or one of the shortcut ears likewise duplicates the original deletion. Every other seed is its wing's sole seed, whose deletion misses the private wing fort and therefore fails to force. Hence minimality is preserved. In particular there is an exact finite optimization on H: maximize

    m + |T| + |E(L)|

over a core seed set T, shortcut forest L, and arbitrary choices of bidirectional or one-way normal modes on the remaining edges, subject to full reduced closure, failure of full closure on deleting any seed of T, and failure on replacing any shortcut by either one-way mode. The normal form and the table prove necessity and sufficiency, not just an upper bound.

### Universal upper bound

Consider a connected core H with k>=2. In normal form the shortcut graph L is a forest with r components, so |E(L)|=k-r. There is at most one core seed in each component, hence |T|<=r and |A|<=m+k.

If equality holds, every shortcut component contains exactly one seed. Suppose a shortcut component is nontrivial. Choose a leaf x of that tree not equal to its unique core seed, and let y be its shortcut neighbor. Delete the ear of xy corresponding to x, retaining the y-ear, which changes xy to the normal arc y->x. Every remaining shortcut component other than the now-singleton x still contains a seed; saturating them colors all vertices except x. The normal arc y->x then forces x since the white core component is a singleton. This contradicts minimality. If there are no shortcuts, equality would mean all k core vertices seeded. Choose any edge, select one of its permitted normal directions y->x, and remove seed x. Again x is the lone white core vertex and is forced. Thus equality m+k is impossible and |A|<=m+k-1. Isolates require one core seed apiece; full forcing and minimality decompose over connected components. Summation gives m+k-c_*(H).

### Exact forest case

If H is a forest, normal PSD steps along permitted arcs reduce to ordinary directed reachability because two distinct neighbors of any blue vertex lie in different white components. A shortcut is simply a bidirectional reachability edge. No shortcut can survive in a minimal forcing set: in any successful reachability chronology select a directed parent edge for each vertex reached from the initial core seeds. These edges form a directed rooted forest, so a particular shortcut's two opposing directions cannot both be used. Change that shortcut to a one-way edge retaining the used direction (arbitrary if unused), by deleting its other ear; all chosen parent steps still work. Thus all wings can be taken to contain exactly one seed in normal form.

In this normal form minimality requires exactly one core seed in each source strongly connected component of the directed graph and none elsewhere. Indeed a directed graph is reached from seeds iff each source component has a seed; other components are reachable from some source component. Since each underlying edge has at least one permitted direction, no two source components are adjacent. Choosing one representative from each yields an independent set, hence at most alpha(H) core seeds. This proves Zbar_+(D(H))<=m+alpha(H).

For the reverse inequality choose a maximum independent set I of H, seed I in the core, and choose one ear in each wing so that every edge incident to I points away from I, orienting other edges arbitrarily. Every non-I vertex has a neighbor in I, by maximality of I. All are reached by normal directed steps (the forest condition). Deleting any core seed in I leaves it without an incoming arc, so it remains white, and deleting any wing seed misses that wing fort. This set is minimal and has size m+alpha(H).

For a forest with c components and i isolates, Z_+(H)=c (one root per tree), so the entire quadruple on D(H), in the order lower irredundance, minimum forcing, maximum minimal forcing, upper irredundance, is

    (k, k, m+alpha(H), 2m+i).

For K_k with k>=2 it is (k, m+k-1, m+k-1, 2m). In particular forest-core decorations satisfy equality of the lower two parameters, while complete-core decorations have all inclusion-minimal PSD forcing sets of the same size, with unbounded gaps on both sides.

The exact core-state reduction was exhaustively replayed on 53 labeled cores (orders 1 through 4, at most three edges): 126,338 full core-closure comparisons, 3,022 minimal forcing sets and cardinality-preserving normal forms; forest equality and universal bounds checked. Another 20,000 random core reductions on 250 cores of orders 5 through 14 passed. [Replay](../sims/psd_edge_wings_minimal_agent3.py). The proof does not depend on these tests.

## 5. Consequences

**Unbounded multiplicative separation on connected chordal graphs.** Take H=K_k for k>=2, m=k(k-1)/2. The graph D(K_k) is connected and chordal: every added vertex has two adjacent earlier neighbors, and reversing the construction after the added vertices gives a perfect elimination ordering. Since Z_+(K_k)=k-1, the theorem gives

    Z_+(D(K_k)) = k(k-1)/2+k-1,
    Z_+(D(K_k))/z_+ir(D(K_k)) = (k+1)/2-1/k.

The difference is exactly m-1, and Z_+IR(D(K_k))=k(k-1). Thus even restricting to connected chordal graphs there is no finite universal constant bounding Z_+ by a multiple of lower PSD irredundance. Taking complete bipartite cores instead also gives an unbounded ratio with clique number three, without the chordal restriction.

**Planar 2-trees.** Take the k-vertex book core, k>=3: an edge cd and k-2 independent vertices adjacent to both c and d. It is a 2-tree with m=2k-3 and Z_+=2 (seed c,d; a single seed cannot start since this core is 2-connected and has minimum degree 2). Its decoration is again a 2-tree, hence planar and chordal. It has 7k-9 vertices and

    Z_+(D(H)) = 2k-1,
    Z_+(D(H))/z_+ir(D(H)) = 2-1/k.

A stronger asymptotic ratio follows by repeatedly decorating any 2-tree with at least three vertices. Write k_j, f_j for its order and PSD forcing number after j iterations. Then

    k_(j+1)=7k_j-9,
    f_(j+1)=f_j+2k_j-3,
    f_(j+1)/k_(j+1) -> 1/3.

For example, summing the recurrence gives f_j=f_0+(k_j-k_0)/3, since k_(j+1)-k_j=6k_j-9. Also z_+ir of the (j+1)-st graph is exactly k_j. Hence the ratio Z_+/z_+ir converges to 7/3, and Z_+IR/z_+ir converges to 4. No universal sharp 2-tree upper bound is claimed.

**Edge clique cover lower-bound candidate fails for irredundance.** For any H with edge clique-cover number cc(H), cc(D(H))=2m+cc(H). Each ear's two incident edges must be covered by cliques containing that ear, and no clique contains both ears of a wing or ears from different wings. These at least 2m cliques cover no core edge. The cliques covering core edges restrict to a clique cover of H. Conversely two ear triangles per wing plus a core edge clique cover suffice. Thus for complete cores, n-cc(D(H))=m+k-1=Z_+(D(H)), and this exceeds z_+ir for k>=3 (m>1). In particular the chordal formula Z_+=n-cc cannot be transferred to lower PSD irredundance.

## 6. Reproduction, scope and status

Run the standard-library Python certificate [psd_edge_wings_agent3.py](../sims/psd_edge_wings_agent3.py). Local execution PASS: 53 small cores (all simple labeled cores of orders 1 through 4 with at most three edges), 7,169 literal connected forts, 380 privacy comparisons, 48 clique/book family members. The small exact forcing minimum is independently checked by literal fort hitting, while the constructed core is checked by both private-fort enumeration and closure. A second independent extension replay [psd_edge_wings_lower_agent3.py](../sims/psd_edge_wings_lower_agent3.py) checked all 75 labeled cores of orders 1 through 4, with 32,436 verified deficiency extensions (13,515 by literal connected forts as well) and 39,813 random deficiency extensions on 250 cores of orders 5 through 12. PASS. A third replay [psd_edge_wings_upper_agent3.py](../sims/psd_edge_wings_upper_agent3.py) verified the upper formula on 53 exact cores: 37,231 forbidden-size sets excluded by both closure and literal forts, 27,125 exact irredundant sets satisfy the quotient claim invariant; 5,468 sampled irredundant sets on 200 larger random cores also pass. The proofs above have no computational dependency.

The original Q3.22 in Curtis–Flagg–Hogben, [arXiv:2509.18486v1](https://arxiv.org/abs/2509.18486), concerns minimum degree versus lower PSD irredundance, not the separation theorem. The known chordal PSD forcing formula appears in Fallat–Meagher–Yang, *On the complexity of the positive semidefinite zero forcing number*, Linear Algebra Appl. 491 (2016), 101–122, [arXiv:1407.7017](https://arxiv.org/abs/1407.7017). The argument here establishes the decorated forcing number directly without using that theorem. The edge-wing exact lower-irredundance and forcing-transfer theorem is a companion candidate; scoped priority and independent review remain pending. No verified original-solution count increment.
