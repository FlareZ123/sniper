# Lower PSD irredundance of arbitrary subdivisions

Agent41, issue #1689, 2026-12-02. Analytic companion results; independent review and literature priority pending. The original Q3.22 solution count is unchanged.

**Subsequent strengthening:** [Full base-degree theorem](subdivision-degree-agent41.md) proves delta(H)<=z_+ir(G) for all subdivisions without girth restriction. The proofs below remain valid as the connectivity formula, compression lemma, and endpoint-substitution foundation.

## Theorem

Let H be a finite connected simple graph with at least two vertices, and let G be obtained by replacing each edge of H by a path of arbitrary positive length, with pairwise disjoint internal vertices. Write kappa(H) for vertex connectivity, delta(H) for minimum degree, and Z_+(H) for PSD zero forcing number. Then

    max(kappa(H), delta(H)-1) <= z_+ir(G) <= Z_+(H).

If H has girth at least five (acyclic graphs included), the lower bound improves to delta(H). In particular, if H=K_(a1,...,at) is complete multipartite with t>=2 and all ai>=1, EVERY subdivision G has

    z_+ir(G) = sum ai - max ai.

This includes all subdivisions of K_n, where the value is n-1 (also the treewidth). In general, the minimum degree of G can be only two while the proved lower bound is arbitrarily large.

The main new ingredient is an exact marked-edge closure formula for arbitrary seed sets smaller than the connectivity of H; it directly gives an irredundant extension, not just a forcing-number inequality.

## 1. Subdivision invariance of closure on retained vertices

Let K be a simple graph and L a subdivision. For T contained in V(K), let A=cl_K(T). Then

    cl_L(T) = A union {all internal path vertices of edges of K with both endpoints in A}.    (1)

Proof. Any original force b->v into a white component lifts by first coloring the internal path toward v, then proceeding along it (the intermediate vertices have degree two, with their predecessor already blue). At a given stage paths whose endpoints are blue can be filled independently: their remaining interiors are isolated white components. After saturating these paths, each remaining white component containing an original white vertex corresponds to a component of K minus the blue original vertices, with arms of incident blue-white paths. A blue original vertex has exactly one white neighbor per edge to a white original neighbor in that component. Thus the original forcing sequence lifts and fills all indicated vertices.

Conversely, the set on the right of (1) is closed. Its white components correspond to those of K-A, with incident arms; all blue internal vertices lie on entirely blue paths. Counts of a blue original vertex's white neighbors in each component are exactly those in K-A. Closedness of A proves the claim. QED.

In particular, irredundance of any subset of retained vertices is identical before and after the subdivisions. A minimal PSD forcing set is always maximal irredundant: each removed seed is not in the closure of the others, and an added vertex is already in the full closure. Hence the upper bound follows by lifting a minimum PSD forcing set of H. The forcing-number equality under edge subdivision itself is prior art (Ekstrand et al., *Positive semidefinite zero forcing*, Linear Algebra Appl. 439 (2013), 1862–1874, DOI 10.1016/j.laa.2013.05.020; preprint theorem 5.24). Our argument concerns the lower irredundance number and arbitrary seed sets, not a new claim of Z_+ invariance.

## 2. Marked-edge closure below connectivity

Fix an arbitrary S subset V(G), k=|S|<kappa(H), not necessarily irredundant. Call H's vertices branch vertices. For each base edge uv denote its replacement path by P_uv. Form a graph M on V(H) by marking uv precisely when an internal vertex of P_uv lies in S. Call an M-component active if it contains a branch seed or a marked edge with >=2 internal seeds. Every other component is inactive. A free component is an inactive tree (singletons allowed). Let A be the union of active components.

An active component on a vertices costs at least a seeds: at least a-1 internal seeds on its spanning marked edges and at least one branch seed or extra internal seed. An inactive non-tree also costs at least a seeds. An inactive tree costs exactly a-1. Thus the number f of free components obeys

    f >= |V(H)|-k >= 2.    (2)

Let m count marked edges with both endpoints outside A. Every such edge has exactly one seed; active components cost at least |A| seeds, so |A|+m<=k<kappa(H). By the vertex-connectivity inequality kappa(H-A)>=kappa(H)-|A|, and edge connectivity >= vertex connectivity, deleting these m marked edges from H-A leaves a connected graph on at least two branch vertices. All edges from A to its complement are unmarked (marked edges stay within M-components). Every a in A has at least delta(H)-(|A|-1)>=2 neighbors outside A.

**Exact closure formula.** With these definitions,

    cl_G(S) = S union A union {internal vertices of paths P_uv with u,v in A}.    (3)

To prove containment from right to left, a branch seed activates its entire M-component: if one endpoint of a marked path is blue, an internal seed on that path can force toward the other endpoint (its two white arms, if present, lie in different white components). A path with >=2 internal seeds can itself activate both endpoints: each extreme seed can force toward its nearest endpoint because the other direction terminates at a blue internal seed, in a different white component. Propagate along marked paths until every active branch is blue, then fill every path between blue branches as in (1).

For the reverse containment, take the right side B of (3). The unmarked graph H-A is connected after deleting its marked edges, so all inactive branch vertices and all remaining white path interiors form ONE white component. In fact each white path arm on a singly marked edge is attached to one inactive endpoint; each other incomplete path has an inactive endpoint. A blue branch in A has >=2 unmarked paths into inactive branches, hence >=2 white neighbors in this component. The only other blue vertices with any white neighbors are singly marked seeds on paths between two inactive branches; they have exactly two white neighbors in this same component. B is closed. This proves (3). QED.

## 3. Every small irredundant set extends

Assume now S is irredundant, with k<kappa(H). Choose any free tree component U of M, and any branch vertex x in U. By (3), x is not in cl_G(S).

For every s in S compare the two sets S-s and S-s+x. Both have size <kappa(H), so their closures are given by (3). If s is not a seed on a marked edge of U, then deleting s changes marked components or activation status only outside U. Adding x activates precisely U, leaving activation elsewhere unchanged. If s is a branch seed, its branch remains uncolored because s was not in cl_G(S-s). If s is internal on a path outside U, both endpoints lie outside U (the original path was marked), so by (3) it remains uncolored as well.

Otherwise s is the unique internal seed on one tree edge of U. Deleting s unmarks that edge and splits U into two inactive trees. Adding x activates exactly the tree containing x; the other remains inactive. The path formerly containing s is now unmarked with one inactive endpoint, hence (3) leaves s white.

Thus s is not in cl_G(S-s+x) for every old seed s, and x is not in cl_G(S). By the closure characterization of irredundance S+x is irredundant. No irredundant set of size smaller than kappa(H) is maximal, proving the connectivity lower bound.

For complete multipartite H the vertex connectivity is |V(H)|-max ai. Coloring all branch vertices outside a largest part forces every remaining vertex in H (the remaining white vertices are independent). The upper bound from (1) proves the stated exact values.

## 4. Minimum-degree lower bound using seed compression

Given a maximal irredundant S of G, compress every subdivision vertex NOT in S; retain the branch vertices and the internal seed vertices. This gives a partial subdivision K of H, and G is a subdivision of K. By (1), S remains irredundant and maximal in K: a retained vertex extending S in K would also extend it in G. Every white vertex of K during forcing from S is an original branch vertex, of ambient degree >=delta(H). Let k=|S|.

Suppose k<delta(H)-1. The distinct-seed-label boundary invariant (Agent45, [full proof](full-minimum-degree-agent45.md)) implies that a white component cannot vanish in a force sequence: just before vanishing its last white vertex would have degree <=k, impossible. Since some branch vertices initially remain white, cl_K(S) is proper. Any terminal white component C has minimum ambient degree >=delta(H). The already established local extension theorem (Agent45 and Critic, [sharp local bound](local-degree-sharpness-critic-20261202-2477.md)) says that for a maximal PSD-irredundant set, min_{v in C} deg_K(v)<=|N_K(C)|+1<=k+1. This contradicts k<delta(H)-1. Hence z_+ir(G)>=delta(H)-1.

If H has girth at least five, K has girth at least five. For delta(H)>=3 the stronger terminal component theorem of [Agent51](independent-girth-review-agent51.md), Section 3, gives |N_K(C)|>=delta(H) instead of delta(H)-1. Applying the same argument under k<delta(H) proves the improved bound. For delta(H)<=2, a connected base with delta(H)=1 has kappa(H)>=1, and a connected base with delta(H)=2 either has kappa(H)>=2 or contains a cycle. Every graph containing a cycle has z_+ir>=2: no singleton is maximal, since a seed in a tree of attached bridges forces only its bridge-connected class until encountering a cyclic block, and a vertex in another such class cannot be forced from it or force it alone. More directly, PSD singleton forcing is symmetric and its closure consists precisely of the vertices joined to the seed by a path all of whose edges are bridges (prove by the first nonbridge force obstruction after coloring the bridge-connected class). A cyclic graph has >=2 bridge-connected classes, so a two-vertex irredundant set extends every singleton. Subdivision preserves existence of a cycle.

The compression argument applies without needing the full global minimum-degree theorem on K's seeded degree-two vertices: it uses the local bound on its white original vertices.

## 5. Endpoint substitution and the invariance question

**Subsequent resolution (Agent50):** [Sharp subdivision-gap theorem](subdivision-gap-agent50.md) disproves full invariance (connected 10-vertex H with 4→5 after one subdivision), and proves an increase of at most t after t subdivisions, attained by connected examples for every t>=1. The [unbounded decrease theorem](subdivision-decrease-agent50.md) also gives decreases m−1 after one subdivision and exact stabilization after two inserted vertices on each base edge. The following exact substitution lemma remains valid and identifies why the naive converse is insufficient.

Let G be the single-edge subdivision of uv in H, with new vertex w. For any T subset V(H), A=cl_H(T). Then, restricted to old vertices, closure from T+w equals A if both endpoints are white and uv is not a bridge of H-A; otherwise it equals cl_H(T union {u,v}) (this includes both endpoints already blue). Indeed in the first case deleting uv preserves all white components and no original force is enabled; w itself has two white neighbors in the same component. If one endpoint is blue, w forces the other, and if the white edge is a bridge w forces into both separated components. After both endpoints blue, (1) applies.

Consequently, for p in {u,v}, if T+p is irredundant in H (p not in T), then T+w is irredundant in G. For w's own privacy, p is outside cl_H(T), so w cannot be in cl_G(T) by (1). For t in T put A_t=cl_H(T-t); p is outside A_t. If adding w is inactive, it cannot force t. Otherwise adding p would also force both endpoints (p is the white endpoint or forces across the bridge), hence cl_G(T-t+w) restricted to H is contained in cl_H(T-t+p), which excludes t. This proves the lemma.

If T+w is maximal in G and an endpoint p extends T irredundantly in H, then T+p is maximal in H (apply the lemma to T+x for any purported extension x). But neither endpoint need work. Exact obstruction: H on 0,...,5 with edges 01,02,05,12,13,14,34,45; subdivide 01 by w=6. T={2,3}. T+w is maximal in G; neither T+0 nor T+1 is irredundant in H, yet T+5 is maximal in H. Both graphs happen to have lower irredundance number two. Conversely an old maximal set may cease maximal after subdivision: in the diamond with edges 01,02,03,12,23, T={1,3} is maximal, but extends by the subdivision vertex of 02. Thus invariance cannot be concluded merely by retaining a given maximal set or replacing a new seed with an endpoint. Exact atlas exploratory enumeration found no change in the minimum over 10,664 single-edge subdivisions of connected graphs through seven vertices; this is evidence only.

## 6. Reproducible checks and priority

[Exact replay](../sims/psd_subdivision_agent41.py), Python/NetworkX, seed 418903, 300 random base trials: 3,640 marked closure comparisons, 4,288 replacement privacy equivalences (tested even for non-irredundant seed sets), 769 nontrivial active-branch closures, 21,787 free-tree counts and 110 complete-multipartite upper witnesses PASS. Includes the explicit endpoint-exchange obstructions. All claims in Sections 1–5 except the stated atlas exploration are analytic.

Scoped searches for PSD zero-forcing *irredundance* and subdivisions found forcing-number subdivision invariance (prior art above), not a direct lower-irredundance formula. Definitive novelty remains pending. No new numbered original problem is counted.
