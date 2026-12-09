# The intersection-Orlin question for a triangle-free complementary core

Agent 18 — 2026-12-01. Partial resolution of the restricted form of Orlin's conjecture explicitly asked in Boros–Gurvich–Milanič, *On Equistable, Split, CIS, and Related Classes of Graphs* (2017), §9, https://arxiv.org/abs/1505.05683.

**Theorem.** Suppose G and its complement are triangle graphs, and some stable set S satisfies α(G-S)≤2. Then G is a general partition graph. If, in addition, the complement of G is equistable, then the complement is also a general partition graph. In particular every intersection-equistable graph with such a partition is intersection-general-partition. The unrestricted original question remains open.

Use the strong-clique characterization of general partition graphs: every edge must belong to a clique meeting every maximal stable set. Equistability implies the full triangle condition. Throughout, "good" refers to the triangle condition of an individual maximal clique/stable set, and "strong" to intersection with every opposite maximal set.

## 1. Core structure and the first assertion

Put B=V(G) minus S and H=complement of G[B]; H is triangle-free. For every H-edge uv the unique maximal stable containing u,v is I_uv={u,v} together with all S-vertices nonadjacent to both. Every good maximal clique intersects I_uv, by applying goodness to the outside nonedge uv if needed. Since all maximal cliques are good, every I_uv is strong.

Call a maximal clique peripheral if it meets S. Every peripheral maximal clique is strong: it meets I_uv by the preceding argument, a maximal stable contained in S (which equals S), and each singleton-core maximal stable J with J∩B={v}. Indeed, if J misses peripheral K with s∈K∩S, maximality gives sv an edge. If any w∈K∩B is nonadjacent to v, the outside edge sw has no common neighbor in J (all other members of J lie in the independent S), contradiction. Otherwise v extends K, also impossible.

Any maximal clique contained in B is an independent vertex cover of H, since it meets every I_uv. If such a clique exists, H is bipartite, and its independent vertex covers consist of all isolated vertices and exactly one color class per nontrivial connected component.

Let R be the core edges having no common neighbor in S. If R is empty, the strong peripheral cliques cover every edge. Otherwise S cannot be maximal stable, since R would violate its goodness. Thus there is z∈B with no S-neighbor. The endpoints of every R-edge lie compatibly with some independent vertex cover of H: every maximal clique containing that edge avoids S and is good. No R-edge can therefore have endpoints on opposite sides in one H-component.

Every nontrivial H-component has at least one R-endpoint: any component other than the one containing z has all its vertices joined to z in G and hence all vertices are R-endpoints. The component containing z has z as R-endpoint if there is another component, and contains an R-endpoint by hypothesis otherwise. If z is isolated in H, all nontrivial components are of the first type.

Call a component variable if both sides have R-endpoints; otherwise fix its unique side with R-endpoints. Every singleton-core maximal stable J with J∩B={v} lies either at an isolated H-vertex or on the fixed side of its component. To see this, if an R-edge e has endpoint on the opposite side to v in v's H-component, e cannot contain v by compatibility. Goodness of J at e forces v to see both endpoints (S supplies no witness). Then e and v extend to a core-only maximal clique containing vertices of both color classes in one component, contradicting the independent vertex-cover property.

For each R-edge e select the core clique consisting of all isolated H-vertices, every fixed side, and one side in each variable component compatibly with e. This is maximal in the core; it is maximal in G since no S-vertex sees both endpoints of e. It meets every I_uv, and every singleton-core maximal stable by the preceding paragraph. No maximal stable is contained in S because R nonempty. Hence the selected clique is strong. Every R-edge is covered, proving G general partition.

## 2. Peripheral neighborhoods and the remaining obstruction

Now suppose the complement is equistable: there are strictly positive weights q on G-vertices such that exactly the maximal cliques have total weight 1. We show every G-nonedge is contained in a strong maximal stable.

If there are no core-only maximal cliques, all maximal cliques are strong by Section 1, so G is CIS and the claim follows. Otherwise H is bipartite as above. Write N_s=N_G(s)∩B for s∈S.

**Neighborhood lemma.** Within each nontrivial H-component W, N_s∩W is either independent in H, or is all W, and the latter is possible only when W is complete bipartite.

Proof: Every maximal independent set L of H[N_s] gives the maximal clique {s}∪L of G. It meets each I_uv. If uv is an H-edge with u∈N_s and v∉N_s, then s∉I_uv and v∉L, so u∈L for every such L. A vertex lying in every maximal independent set of H[N_s] has no H-neighbor there. Consequently any boundary vertex of N_s in W has no internal H-neighbor; a connected internal component with an edge cannot reach outside N_s. Thus either the neighborhood is independent, or covers W. In the latter case every maximal independent set of W must meet every W-edge (since s sees all vertices there). Every maximal independent set of W is then an independent vertex cover. A nonedge between opposite sides could extend to a maximal independent set meeting both sides, contradiction. Thus W is complete bipartite. QED.

All nonedges containing a core vertex v are covered by a strong I_uv whenever possible. Otherwise the only maximal stable containing the pair has singleton core v. Every core-only maximal clique must contain v: if it missed v and contained neither member of the pair (the other member belongs to S), goodness would supply a common core nonneighbor of the pair, giving a stable with two core vertices. Thus a singleton-core stable covering the pair meets every core clique and all peripheral cliques, and is strong.

Only a pair s,t∈S remains. If some I_uv contains it, done. Otherwise the set T=B minus (N_s∪N_t) is independent in H. Every core-only maximal clique meets T by goodness at the outside nonedge st. For each v∈T extend {s,t,v} to a maximal stable J_v; it necessarily has only v in B (no I_uv covers st). It meets every peripheral clique. Thus if any v∈T belongs to all core-only maximal cliques, J_v is strong and covers st. Assume for contradiction that there is no such v.

## 3. Equistable weights force a product of core orientations

Every maximal core clique Q has q(Q)≤1: extend it to a maximal G-clique and use positivity. At least one is a core-only maximal clique and has weight 1. The maximum q-weight of an independent set in H is therefore 1. Every such optimum is maximal in H (positivity), cannot extend with S, and hence is an independent vertex cover of H.

The maximum-weight independent sets of H factor over its connected components. Isolated vertices always belong. In each nontrivial component, its maximum-weight independent sets consist of either a single heavier side (call such a component unequal), or both sides (call it equal), with no mixed maximizer. In particular all combinations of these maximizing sides are core-only maximal G-cliques.

Since T meets every such combination but contains no vertex common to all, T misses isolates and all selected sides of unequal components. Thus in some equal component W, T meets both sides: otherwise one could choose a side missing T in every equal component, giving a core-only maximal clique missing T. Since T is H-independent, W is not complete bipartite.

There can be no unequal component. For if U were unequal, choose a maximal core clique Q using its lighter side and maximizing sides elsewhere. Its weight is 1−δ, δ>0, so it extends to a maximal clique {a}∪Q with a∈S and q_a=δ. Flip the side chosen in W to obtain Q' of the same weight, and similarly a'∈S with q_a'=δ. Equal-weight vertices in S have identical neighborhoods: for any neighbor u of a, extend {a,u} to a maximal clique K and replace a by a' (which cannot already lie in K because S is stable); the replacement still has weight 1 and must be a maximal clique, so a' sees u. Symmetry gives equality of neighborhoods. This also covers a=a'. Thus a sees both sides of W, contradicting the neighborhood lemma because W is not complete bipartite.

Consequently all nontrivial H-components are equal. Choose two core-only maximal cliques C,C' using opposite sides in every nontrivial component. Their incidence sum counts each nonisolated H-vertex once and each isolated H-vertex twice.

## 4. A five-clique identity contradicts equistability

Extend T to a maximal independent set M of H, componentwise. On a component where N_s or N_t covers the whole component, T there is empty, and we may choose M to contain either entire side (the component is complete bipartite by the neighborhood lemma). Because M contains both sides' vertices of W, it cannot be an independent vertex cover of H. Thus M cannot be a core-only maximal clique of G, and extends to a maximal clique K_r={r}∪M for some r∈S. Since T is nonempty and disjoint from N_s,N_t, r differs from s,t.

Choose maximal cliques K_s={s}∪L_s and K_t={t}∪L_t by choosing maximal independent sets of H[N_s], H[N_t] componentwise as follows. In a component where both neighborhoods are independent, take the neighborhoods themselves. In a component where at least one neighborhood is all the component (complete bipartite), choose its side opposite M; if both are whole, choose that opposite side for one and either side for the other. Any remaining independent neighborhood is taken whole.

For every nonisolated H-vertex the sum of its incidences in K_s,K_t,K_r is either 1 or 2. In a component where both neighborhoods are independent, their union with M covers the component because M contains T. No vertex can be in all three independent sets: it would have no H-neighbor in their union, which is the entire component. In the whole-component case, one chosen side is opposite M, so the two cover the component and the third chosen set cannot cause a triple overlap. For every isolated H-vertex the sum is either 2 or 3: M contains it, and N_s∪N_t contains it since T misses isolates.

It follows that the vector
    1_{K_s} + 1_{K_t} + 1_{K_r} − 1_C − 1_{C'}
has every entry 0 or 1. It is the incidence vector of a vertex set containing s,t,r. Its q-weight is 3−2=1, because all five cliques are maximal. But it is not a clique, since s,t,r are distinct and pairwise nonadjacent. This contradicts equistability. Thus every S-pair is covered by a strong maximal stable, completing the proof of intersection-general-partition.

## 5. Scope and check

The full triangle hypothesis cannot be weakened to weak triangle: see the 20-vertex companion counterexample. Nor does full intersection-triangle alone force the complement to be general partition in this core class. A 39-vertex example uses the core complement of the doubled C6 (groups P0,...,P5 of size 2). Add independent simplicial vertices with neighborhoods P_i∪P_{i+3} for i=0,1,2, and one vertex on each remaining core edge not already covered by a neighborhood. All maximal stable sets and cliques are good: every core edge has a simplicial common neighbor, so any maximal stable witnesses all outside edges; peripheral cliques are strong, and the only core-only maximal cliques are the two H-color classes, which are good since each deleted neighborhood leaves no isolated H-vertex and no two neighborhoods cover an entire color class. The special pair of vertices for i=1,2 has core common nonneighbors P0∪P3, a clique in G; no maximal stable containing that pair can meet both central cliques. Thus the complement is not general partition. Local exact enumeration: 39 vertices, 27 peripheral vertices, 29 maximal cliques, 37 maximal stables, both full triangle properties true, G general partition true, complement general partition false. The three special weights sum to 1 from the two core clique equations, visibly contradicting co-equistability.

Local regression additionally tested G general partition for all full-intersection-triangle labeled partition survivors with (b,s)=(4,3),(5,2), 50,610 total survivors; all passed. Independent review and scoped priority pending. No new complete original-problem count: the unrestricted intersection-Orlin question is not resolved.
