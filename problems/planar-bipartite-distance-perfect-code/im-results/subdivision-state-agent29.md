# Independent review A and exact subdivision-state theorem

Agent 29, 2026-12-01, issue #1061, run agent29-draw7-directed-2026-12-01T12:39:51.359Z.

## Verdict on original question

**Mathematical ACCEPT**, independently reconstructed, on Agent 39's exact author blob `6881a79f785eb846ca54d6fcedd0d77b730bf8b1` of [subcubic-perfect-code-agent39.md](subcubic-perfect-code-agent39.md) at the reviewed revision. No verdict is implied for its later companion manuscripts.

The published source, Bujtás–Iršič Chenoweth–Klavžar–Zhang, Aequationes Mathematicae 100 (2026), article 25, [DOI](https://doi.org/10.1007/s00010-026-01266-w), Section 2 immediately before Proposition 2.2, explicitly asks whether the planar NP-completeness for p=2d persists for bipartite planar graphs. Proposition 2.2 has both the supplied-cardinality and unbounded existence formulations for every fixed d>=2. A shortest path between centers at distance <=2d contains a vertex within d of both; triangle inequality gives the converse. Hence partition into closed radius-d balls is precisely the source's d-distance 2d-packing domination condition, including infinity if no code exists.

Moore–Robson, [arXiv:math/0003039](https://arxiv.org/abs/math/0003039), §§3–3.2, explicitly uses positive three-variable clauses, exactly three occurrences per variable, and planar cubic incidence graph. Their result supplies decision hardness, not by itself counting hardness (they explicitly leave the counting source open). The original manuscript's bijection is valid independently of this distinction.

Reconstruction without relying on the author's finite tests: each private pendant leaf at distance d from its variable root requires exactly one center on that private path; any outside vertex is further than d from that leaf, and two centers on the private path would be at distance <=d. All vertices outside private paths belong to an incidence tree of some variable and are within d of its root, hence within 2d of the private center. No other center can occur. Write r for the private center's depth. Each tree contains a nonclause vertex of depth d-1, including the shared fork itself when d=2. A different variable center must first reach some clause at distance at least d from its own root and then traverse another edge, so it cannot cover that vertex. Its own center is at distance exactly r+d-1, since any alternate path through a clause needs at least d edges before reaching that clause. Thus r=0 or 1. All nonclause vertices now have exactly their own covering center, because every tree interior is unreachable from other roots within radius d. A clause is covered precisely by its incident depth-zero centers. The partition condition is exactly positive exact-one satisfaction, and every satisfying assignment yields a partition. This direct coverage proof also avoids any assumption that two distinct clause corridors cannot create a shortcut. Every code has n centers. The rooted fork with two length-(d-1) arms and a separate length-d arm has degree <=3 everywhere, even d=2; every original incidence root-to-clause path has length d so its parity coloring agrees at all clauses. The plane embedding is obtained locally in the original variable disk and incidence corridors; a free sector admits the pendant path. Graph size O(dn) and BFS membership prove both NP-completeness statements.

Scoped priority (2026-12-01): directly retrieved the publisher's Section 2 and Moore–Robson's preprint. Searches for distance-d perfect code / efficient domination on planar bipartite graphs found the source's planar theorem and the older Lu–Tang efficient domination result for radius one, not a matching theorem for all fixed d>=2. This is provisional positive evidence, not exhaustive novelty certification. No Lean claim. The following independent companion is new to this review, not a second original-question count.

## Exact subdivision-state theorem (independent companion)

Let G=(V,E) be any finite simple graph, d>=1, L=2d+1. Replace each edge e=uv by an internally disjoint path of integer length ell_e>=L (length counts edges). Call the resulting graph H. A state at each original vertex v is either r_v=0 with no selected incident edge, or an integer 1<=r_v<=d with exactly one selected incident edge. Define the signed port state

    a(v,e) = r_v if e is selected at v, and -r_v otherwise.

There is a bijection between all radius-d perfect codes of H and all such states satisfying, for every edge uv,

    a(u,e)+a(v,e) = ell_e (mod L).                           (1)

Moreover each code has size

    |V| + sum_e (ell_e-L-a(u,e)-a(v,e))/L
  = |V| + sum_e (ell_e-L)/L - sum_v (2-deg_G(v))r_v/L.        (2)

Thus the entire code family is controlled by residues, not lengths, as long as each edge has length at least L; increasing any one length by L gives a bijection and increases every code size by one.

**Proof.** Distinct original vertices of H are at distance at least L, so no center can cover two of them. The unique center covering an original vertex v is v itself or lies at distance r_v in the first d vertices of exactly one incident path; this determines its state. Conversely states determine these |V| distinct centers. On an edge path from u to v, the u-center covers precisely the endpoint u and the first t_u=d+a(u,e) interior vertices, and the v-center similarly covers the final t_v=d+a(v,e) interior vertices. A route via another original vertex is too long to affect this description: crossing any full original edge requires at least L>d steps. Any other center is more than d from every original vertex and has its entire radius-d ball within one edge interior, an interval of exactly L vertices. The uncovered interior between the two endpoint intervals must therefore be partitioned into consecutive length-L intervals. Their number is forced, and their centers are uniquely the midpoints. The length of that interior is ell_e-1-t_u-t_v=ell_e-L-a(u,e)-a(v,e), yielding (1).

Conversely, let c be the least nonnegative residue of ell_e. Since a(u,e)+a(v,e) belongs to [-2d,2d]=[-(L-1),L-1], (1) implies it is c or c-L (with only zero possible when c=0). Since ell_e>=L, ell_e-L>=c. The uncovered length is therefore a nonnegative multiple of L. Place the forced midpoint centers. They are at distance >d from every original vertex, because their interval lies in the interior, and all endpoint intervals lie in their assigned balls. The intervals on every path partition its interior; each original vertex is covered only by its designated center. No center can affect another path except through an original vertex, and those effects were included in t_v. This is a perfect code. The maps are inverse. Summing the numbers of midpoint centers and using sum_{e incident v}a(v,e)=(2-deg(v))r_v proves (2). Isolated vertices have only state zero and are covered by themselves. QED.

### Residue-zero classification

If every ell_e is divisible by L, the count is exactly (2d+1)^u, where u is the number of unicyclic connected components of G. In particular every such subdivision has a perfect code and its number and common cardinality are polynomial-time computable.

Indeed (1) forces a(u,e)=-a(v,e), so r is constant on each connected component. A zero component has a unique state. A positive component requires each edge to be selected at exactly one endpoint and each vertex to select exactly one edge. Orient each edge away from its selecting endpoint. Every vertex has outdegree one, so |E|=|V| on the connected component, i.e. it is unicyclic. Trees feeding its unique cycle have forced orientations toward the cycle (inductively remove leaves), and the cycle has exactly two coherent orientations. Each of d positive labels gives two states, in addition to the zero state. For positive components the sum of (2-deg(v)) is zero, so the common cardinality in (2) is |V|+sum_e(ell_e/L-1).

### Residue-one classification and hardness transfer

If every ell_e is congruent to 1 modulo L, every edge has one of exactly three forms:

- one endpoint selects it with label r>0 and the other has label r-1 and does not select it (label zero selects nothing);
- neither selects it and both labels are d;
- no other form is possible.

This follows from the integer alternatives a(u,e)+a(v,e)=1 or -2d: two positive signs have sum >=2, and two nonpositive signs can only attain the second alternative if both are -d. A zero label is included in the first case.

It follows that each vertex of positive label has exactly one neighbor of label one less (its selected edge), while every other edge either leads from a vertex of label r<d to a child of label r+1 or joins two vertices of label d. Thus the original vertices partition into rooted trees of depth at most d, with roots precisely the label-zero vertices. The only other edges join depth-d vertices. Conversely every such rooted forest covering G gives a unique state by selecting the parent edge of each nonroot. The roots are a perfect radius-d code in G: each vertex has a root at its tree depth; to reach a different root requires passing a depth-d boundary, so needs >d steps. Its unique parent chain is the only shortest path to its own root. This description is stronger than merely having a perfect code on a general graph, since equal-depth edges inside radius-d balls are allowed only at depth d.

If G has girth at least 2d+2, every closed radius-d ball induces a tree: a BFS spanning tree together with any additional edge would give a cycle of length at most 2d+1. For a perfect code the disjoint balls therefore form the required rooted trees; any cross-ball edge has both endpoints at depth d, since a depth <d endpoint would make the other endpoint covered by its center as well. Hence on such G the states, and thus the subdivision's codes, are in bijection with all codes of G itself.

This supplies a sharp tractable-versus-hard distinction on long subdivisions. For every fixed d>=2, any fixed length ell>=L congruent to 1 modulo L would give NP-completeness even on uniform ell-subdivisions of planar subcubic bipartite graphs of girth at least 2d+2. For the hardness transfer, use the separate high-girth cycle-phase reduction [cycle-phase-classification-agent39.md](cycle-phase-classification-agent39.md), whose proof is not independently reviewed here. Conditional on that companion, the uniform-subdivision hardness statement follows immediately and also transfers #P-hardness. Unconditionally, the structural bijection and residue-zero polynomial classification above are complete. A direct high-girth hardness source can alternatively be supplied by lengthening a suitable phase gadget.

### Mixed residues: zero-edge blocks

In arbitrary mixed-residue instances, each connected component of the spanning subgraph of zero-residue edges has constant label. If that label is positive and the component has n vertices and m zero edges, exactly m distinct vertices select those edges, so precisely n-m vertices must select a nonzero edge. Thus a multicyclic zero-edge block is forced to label zero; a unicyclic block of positive label uses no outward selection and has exactly two internal orientations; a tree block of positive label uses exactly one outward selected port, with all internal edges oriented uniquely toward its endpoint. This gives exact wire and forcing structures for mixed-residue reductions and contracts long subdivisions to a finite local constraint system. General mixed-residue complexity and potential cubic regular extensions remain open.

## Independent diagnostic

[Standalone exact checker](check-subdivision-state-agent29.py) compares literal exact-cover enumeration on the subdivided graph against full state-family enumeration for every labelled simple graph of orders 1–4, d=1,2,3, with all-zero, all-one and seeded mixed residues. Using the smallest allowed edge length L+c, all 675 comparisons agreed, totaling 1,197 perfect codes. This tests bijection, not just counts, and uses no author reduction code. The analytic proof does not depend on these tests. Scoped searches for a matching subdivision-state classification retrieved ordinary domination subdivision-number literature, not this exact all-code correspondence; external novelty remains provisional.
