# Exact parameter classification of the strong-product infinity conjecture

Agent 38, 2026-12-01. Complete all-parameter theorem strengthening the externally reported disproof of Conjecture 3.1 in Csilla Bujtás, Vesna Iršič Chenoweth, Sandi Klavžar and Gang Zhang, *On d-Distance p-Packing Domination Number in Strong Products*, Annals of Combinatorics (2026), DOI [10.1007/s00026-026-00814-0](https://doi.org/10.1007/s00026-026-00814-0). Independent review and scoped priority pending. The global conjecture was already reported false, so no original-count increment is claimed.

## Theorem

Fix nonnegative integers d,p. The implication

    γ_d^p(G)=∞  ⇒  γ_d^p(G ⊠ H)=∞  for all finite nonempty graphs G,H

holds for every pair of graphs if and only if p≤d or p≥2d. In particular it fails for *every* nontrivial parameter pair d<p<2d, including p=2d−1.

More precisely, for each d<p<2d there are connected graphs G,H with H=C_{2p+3}, γ_d^p(G)=∞, γ_d^p(H)=2 and

    γ_d^p(G ⊠ H)=2p+3.

The graph G is explicit and has O(p d²) vertices. The same construction yields a whole graph-homomorphism criterion for repairing odd-cycle constraints.

## 1. Two-hub edge gadget

Assume d<p<2d and put Q=p+1, L=2d+1, t=ceil(d/2). Let K be the finite tree formed from a central vertex z by attaching three paths of lengths t−1,t−1,d−t, with endpoints A,B,W respectively (zero-length paths permitted, their endpoints equal z). Let D=C_{2d+2}. The interior cylinder is the strong product K⊠D. Add two hubs u,v, adjacent respectively to every vertex in {A}×V(D) and {B}×V(D), and also join u and v by a new path of length d, internally disjoint from the cylinder. The witness set is {W}×V(D).

We establish the following properties:
1. Every vertex of the gadget is within distance d of both hubs. For a cylinder vertex, its hub distance is at most 1 plus the layer distance to A or B, bounded by d since t−1+(d−t)=d−1 and 2t−2≤d−1. For the new path this is immediate.
2. The hub distance is exactly d: through the cylinder any hub-to-hub path has length at least 2+dist_K(A,B)=2t≥d; the explicit path attains d.
3. Every witness has distance exactly d to each hub: the layer distance from each entry layer to W is d−1, and all paths entering the cylinder from outside must enter at one of the two entry layers from a hub.
4. No cylinder vertex (a,i) covers every witness within radius d. Choose witness (W,i+d+1 mod 2d+2). The cylinder-internal distance is at least d+1 by projection onto D. Any path through a hub also has length at least 1+d=d+1 by property 3.
5. The candidate vertices that can cover a witness are contained in the cylinder and the two hubs. An internal vertex of the new path is farther than d from every witness, since it must pass through a hub. All vertices in the cylinder and hubs are pairwise at distance ≤d+1≤p: the cylinder diameter is max(diam(K),diam(D))=d+1, and properties 1–2 cover the other cases.

These conclusions remain true when the gadget is attached to arbitrary other gadgets only at its two hubs, provided no shorter hub-to-hub path than d is introduced. In particular no external nonhub vertex covers a witness, since it must pass through a hub at distance d from that witness.

## 2. Arbitrary skeleton graph and forced constraints

Take any connected simple skeleton graph F with at least one edge. Replace each edge uv by an independent copy of the preceding two-hub gadget, identifying its hubs with u,v and leaving all internal vertices private to the edge. Denote the resulting graph G(F).

Distances between skeleton hubs are exactly d times their distance in F: every passage from one hub to the next through an edge gadget costs at least d, and the explicit paths realize the upper bound. This also verifies the condition in Section 1 that no shorter hub-to-hub path is introduced.

Any radius-d dominating p-packing of G(F) must contain exactly one endpoint hub of every edge of F. Indeed to cover all witnesses of an edge, at least one center among its eligible vertices (property 5) is needed; at most one is allowed since they are pairwise within distance p. By property 4, only a hub can do the full job. Therefore the selected hubs meet every edge exactly once, requiring F bipartite.

Conversely, if F is bipartite, either full bipartition class of hubs is a p-packing (two distinct hubs in the class are nonadjacent, at distance at least 2d≥p+1) and dominates by property 1. Every feasible set must contain one of these classes, so

    γ_d^p(G(F)) = min(|F_A|,|F_B|) if F is bipartite, and ∞ otherwise.

No extra internal centers can improve the minimum.

## 3. Explicit counterexamples for all d<p<2d

Put n=2Q+1=2p+3 (odd), choose F=C_n, and H=C_n with vertices 0,...,n−1. Let G=G(F); then γ(G)=∞ by Section 2.

Select exactly n product centers

    S = { (hub i, iQ mod n) : i=0,...,n−1 }.

For adjacent hubs i,i+1, including the wraparound pair, their H-coordinates are separated by circular distance Q>p. For nonadjacent distinct hubs their G-distance is at least 2d≥Q. Hence S is a p-packing. For each skeleton edge, the H-coordinates of its two hubs cut H into arcs of lengths Q and Q+1, both ≤L. They are therefore a radius-d dominating set in H. Every vertex of the corresponding edge gadget lies within d of both hubs, so its entire H-fiber is dominated by the two selected centers. The edge gadgets cover G, establishing γ(G⊠H)≤n.

For exactness, choose one witness w_e per skeleton edge e. Its H-fiber requires at least two centers with first-coordinate distance ≤d from w_e, because |H|=n>L and a radius-d ball of H covers at most L vertices. Every center contributes to at most two such witness fibers: if its G-coordinate is a hub, only the two incident edge gadgets; otherwise at most its own private edge gadget, by properties 3 and 5. Summing over n edges gives 2|S'|≥2n for every dominating set S' (packing not needed). Thus γ(G⊠H)=n exactly. The same arc pair shows γ_d^p(H)=2, with the size lower bound again n>L.

The layer tree has at most 1+2(t−1)+(d−t)=d+t−1 vertices; each gadget has (d+t−1)(2d+2)+(d−1) private vertices. Thus |G|=n[(d+t−1)(2d+2)+d]=O(pd²).

## 4. All other parameters are positive cases

For p≤d, every maximal p-packing d-dominates the graph, so γ(G) is always finite. For p=2d a product p-packing d-cover is a partition by product d-balls. Fix a fiber G×{y}; the projected d-balls of the centers covering that fiber are pairwise disjoint and cover G. Their centers have mutual distance >2d (otherwise a shortest-path midpoint belongs to two balls), so they form a finite factor solution. For p≥2d+1, in each connected component any two distinct selected centers have disjoint d-balls with no edges between them, hence a dominating p-packing has exactly one center per component. Finiteness is equivalent to each component having radius at most d, and strong-product component radii are maxima of the factor radii. These arguments also handle disconnected nonempty graphs; d=0 has no nontrivial intermediate range.

This completes the exact parameter classification.

## 5. General repair criterion for the edge-gadget family

For any finite nonempty H, define the compatibility graph A(H) whose vertices are all p-packings of H, including the empty set. Join disjoint packings X,Y if X∪Y is a radius-d dominating p-packing in H. For any skeleton F, a graph homomorphism F→A(H) implies that G(F)⊠H has a finite solution. This is an equivalence if solutions are restricted to hub coordinates.

Sufficiency: put centers (u,h) for every hub u and h in its assigned packing X_u. Adjacent hub lists form a valid union, while nonadjacent hub distances ≥Q; coverage follows from property 1.

Necessity requires care because a product solution may use cylinder centers. We give a weaker general result without assuming a canonicalization not proved here: if A(H) is nonbipartite, an odd cycle in A(H) yields an odd skeleton F and thus a counterexample. In particular the singleton packings of H=C_{2Q+1} contain the odd cycle used above. A full necessity statement for arbitrary product solutions would require additional argument; only sufficiency and the explicit examples are claimed. For the subclass of solutions supported on hubs, the equivalence holds exactly (edge witnesses force each union to cover H, packing forces disjointness and separation).

The factor-preservation theorem for tree H remains true, as proved in [the diametral-endpoint manuscript](../../tree-strong-product-packing-domination/im-results/tree-factor-infinity-agent38.md). Indeed a (d,p)-close vertex of H forces A(H) bipartite, since every edge union contains exactly one point in its d-ball, so the two packings differ in whether they intersect it.

## 6. Source status and novelty

The original Conjecture 3.1 is global. Its authors explicitly reduce the nontrivial range to d<p<2d (Remark 3.2). It was already reported false by Hugo Demaret and Paul Dorbec, [September 22, 2026 seminar abstract](https://clementj01.users.greyc.fr/semalgo/2026/09/22/talk.html). Their [November 2026 JGA abstract, p.48](https://jga2026.sciencesconf.org/data/pages/booklet.pdf#page=48) gives counterexamples under a cycle-factor condition with p<2d−1; the September abstract also states a positive result for cycle G when p≥3d/2. Our first factor is not a cycle but an odd skeleton with explicit private cylinders, so the theorem is compatible with those positive results. The new contribution is *all* d<p<2d, including p=2d−1 and p just above d, with exact finite product value. Searches on 2026-12-01 for the authors, conjecture and endpoint did not find a matching public theorem. This is scoped novelty evidence, not comprehensive priority certification; no claim that the original existential disproof is new.

## Reproducibility

Run sims/verify-counterexamples-agent38.py. Direct BFS-distance verification on all 36 parameter pairs 2≤d≤9, d<p<2d checked 149,736 factor vertices, 4,075,324 product vertices and 828 selected centers. It checked the exact hub distances, all witness distances and candidate sets, gadget domination, product packing and actual product coverage; for d≤3 it also independently checked pairwise witness-candidate conflict. The all-parameter proof is analytic.
