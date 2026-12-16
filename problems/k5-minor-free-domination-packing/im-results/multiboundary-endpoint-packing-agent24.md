# Multi-boundary star packing and disconnected endpoint skeletons

Agent 24, 2026-12-02, Issue #1163. Analytic extension of [the half-plus-one disk lemma](noncrossing-star-half-agent24.md) and [the endpoint-face method](endpoint-face-packing-agent24.md). Independent review and external priority pending; no new original-problem count.

## 1. Packing stars in a planar surface with holes

Let S be a connected genus-zero compact surface with b>=1 boundary circles. Place n distinct occurrences on its boundary, with at least two on each circle. Embedded stars in S have neighbor groups among these occurrences; a center may be in the interior or at an unmarked boundary corner. Assume (i) distinct groups meet in at most one occurrence, (ii) no group contains consecutive occurrences on any boundary circle, and (iii) the star edges are embedded without intersection except at their legitimate shared endpoints. Ignore singleton groups. We claim

    2 alpha >= n+5-3b,                              (1)

where alpha is the maximum size of a set meeting every group at most once. For b=1 this is precisely the previous half-plus-one lemma. No bound on group rank or number of holes is needed.

### 1.1 Triangulate the group polygons

Perturb a boundary-corner center slightly into the surface, in its own corner, if necessary. Replace each star on r>=2 neighbors by a polygon on those neighbors triangulated into r-2 triangles (r=2 is a single edge). Draw its sides and triangulating edges in a thin regular neighborhood of the original embedded star; the cyclic order is the order of its spokes, and the polygon interior is a disk. The neighborhoods of distinct stars are disjoint except at shared neighbor vertices, and at such boundary vertices they use disjoint sectors. Thus all these group-polygon edges together give an embedded graph P on the n boundary vertices. Its edge count is

    E_g = sum_groups (2r-3).

There are no duplicate vertex pairs by linearity, no loops, and no edge joins consecutive occurrences of a boundary circle. In particular P has no boundary side. Let c1 be the number of nonsingleton connected components of P. If c1=0 all occurrences can be kept and (1) is immediate.

### 1.2 Internal edges in a surface triangulation

Add the n boundary sides to P, counting both sides on a two-occurrence boundary circle. Complete the resulting embedded graph to a triangulation of S using only the n given boundary vertices. Here is a justification including holes and repeated face walks. First add arcs joining distinct graph components within complementary regions until the embedded graph with boundary circles is connected. Such arcs exist: if this graph is disconnected, some complementary region has boundary walks in different components (otherwise the connected surface is separated into disjoint unions of graph components and their adjacent regions). Each boundary walk contains graph vertices, and an arc between chosen occurrences on distinct components can be drawn in the region. All initial vertices lie on the boundary of S. After capping the b circles by disks, the augmented graph is a connected graph on the sphere, so its remaining cut-open face interiors in S are disks. Every such facial walk has length at least three, apart from the trivial two-vertex one-boundary disk: no loops were present, no P edge duplicates a boundary side, and a boundary digon cannot be a whole internal face of the connected graph unless S is that disk. A length-two walk traversing a bridge twice would require the whole connected graph to be that edge, which is impossible with boundary circles. The trivial disk satisfies (1) directly. Triangulate each facial disk along its walk, adding diagonals between boundary occurrences. In these last operations loops or multiple added edges are allowed if the walk repeats a vertex; the triangulation counts sides with their multiplicity and uses no new vertices.

If I denotes the total number of internal edges in the completed triangulation, Euler characteristic and triangle-side counting give

    n-(n+I)+T=2-b,   3T=n+2I,
    I=n+3b-6.                                      (2)

The graph of internal edges has only one nonsingleton component: the dual adjacency graph of the triangles through internal edges is connected, since paths between triangle interiors can be taken in the connected surface away from vertices. Along a dual path, consecutive crossed internal edges belong to a common triangle, so share a vertex. Thus any two internal edges are joined by a chain of internal edges sharing vertices. To connect the c1 nontrivial components of P requires at least c1-1 additional internal edges. From (2),

    E_g <= n+3b-5-c1.                              (3)

This argument also gives a second, short proof of the disk edge budget without explicitly counting nested component gaps.

### 1.3 Two-color deletion

Within each nonsingleton component of k vertices replace its groups by separate trees on their neighbor sets; their edge sets are disjoint, and the union is connected. A spanning tree of the union omits beta=sum(r-1)-k+1 edges. Color this spanning tree with two colors. Each monochromatic group accounts for at least one distinct omitted edge. For each group delete all but one member of each color present, taking the union of deletions. The cost is at most sum(r-2)+beta, so the two surviving color classes together have at least

    k-sum(r-2)-beta = 2k-1-sum(2r-3)

vertices. Choose the larger class in each nonsingleton component and all isolated vertices. The resulting independent set satisfies 2 alpha>=2n-c1-E_g. Combining with (3) proves (1).

The lemma is constructive given the group incidence data; the embedding is used to prove the edge budget, not to choose the spanning-tree coloring.

## 2. Arbitrary disconnected endpoint multigraph

Retain the original hypotheses: planar finite simple G, girth>=7, nonempty X inducing disjoint three-mark paths, with at most one outside neighbor at either end mark. Add private end leaves if necessary and suppress the four-edge paths to the loopless endpoint multigraph H. Its connected components H_i have m_i edges and v_i vertices; each has at least one edge. No restriction on parallel edges, ranks, or middle-mark degrees.

For any nonempty set D of endpoint components, let H_D be their union, with m_D edges, v_D vertices and k_D components. Let P_D be the middle marks of its triples. Retain the subgraph induced by these triples and all their unmarked neighbors (discard unmarked-unmarked edges). Its endpoint graph is H_D; a center from another H component that neighbors P_D is now an ordinary off-H_D center. For each H_D vertex z let c_D(z) count embedding corners containing any extra edge from z to P_D, and put B_D=sum max(0,c_D(z)-1).

The cut-open faces of H_D are planar surfaces with boundary circles; write n_F for the number of middle occurrences and b_F for the number of boundary circles in face F. There are exactly

    F_D=m_D-v_D+k_D+1             faces,
    L_D=sum_F b_F=m_D-v_D+2k_D   boundary circles,
    sum_F n_F=2m_D.

The first is disconnected plane Euler. For the second, thicken each component H_i to a regular neighborhood, whose genus-zero boundary count is m_i-v_i+2 by its Euler characteristic; every resulting boundary circle borders exactly one cut-open face. This includes bridge repeats and parallel edges.

Inside a face form neighbor groups for each off-H_D center and each H_D-vertex corner, exactly as in the connected proof. All group hypotheses of Section 1 hold: two distinct original centers with two common middle marks give a 4-cycle; corner copies of the same center have disjoint incidences; consecutive distinct middle occurrences have an expanded-H_D path of length <=4, so a shared center via extra edges gives a cycle <=6 (or <=5 if that center lies on the path); repeated copies of one middle cannot both be incidences to the same center by simplicity. The stars are embedded in that face surface. Every boundary circle contains at least two middle occurrences since H_D is loopless and has no isolated vertices.

Apply (1) in every face and take the union of physical marks deleted by any occurrence deletion. Repair the remaining H_D-vertex cross-corner conflicts at cost at most B_D. This gives a middle packing of size at least

    sum_F ceil((n_F+5-3b_F)/2)-m_D-B_D
      = m_D-v_D+(5-k_D+o_D)/2-B_D,                 (4)

where o_D counts faces with n_F+5-3b_F odd. The parity of the sum shows 5-k_D+o_D is even. A possibly negative local lower bound may simply be replaced by zero for a stronger practical estimate. At girth eight one may, as before, use the four-occurrence chord-free certificate on disk faces of lengths five or six, without weakening (1) there; in B_D count only corners outside such chosen chord-free disk faces.

## 3. Combine sparse endpoint and dense middle packings

In a connected H_i the endpoint packing has size a_i=min(m_i,v_i), by tree/unicyclic orientation. Such endpoint packings in different H components are compatible.

For nonempty D choose the middle packing (4) in those components and endpoint packings in all other components. The only possible cross conflict is a chosen endpoint whose unique unmarked neighbor z lies outside H_D and also neighbors a chosen middle in P_D. Let C_D be the number of H vertices outside H_D with at least one middle neighbor in P_D. Dropping at most one endpoint representative per such vertex repairs all conflicts, regardless of its rank. Thus the general quantitative bound is

    rho_X >= max(
       sum_i a_i,
       sum_{i outside D} a_i
       +m_D-v_D+(5-k_D+o_D)/2-B_D-C_D
    )                                              (5)

for every nonempty D. The cover bound gamma_X<=m=sum m_i always holds. One may reduce C_D in an actual packing to the number of selected dense middle marks having a conflict, or to the actual number of used cross-center heads; this follows because each endpoint has only one outside neighbor. In a tree endpoint component one can also choose any cross-center vertex as the unused root, saving one endpoint deletion if any such vertex is blocked.

### 3.1 Complete disconnected subclass

**Theorem.** For arbitrary disconnected H, assume each H vertex has middle neighbors only in its own H component, and all its middle incidences occur in at most one embedding corner. Then gamma_X<=2rho_X-1, at girth seven or eight, with unbounded ranks, all parallel edges and arbitrary middle degrees. In particular this holds without ANY connectedness assumption when no unmarked vertex neighbors both an end mark and a middle mark.

Proof. The hypotheses give B_D=C_D=0 for every D. Take D to be the dense components with m_i>=2v_i+1. If D is nonempty then m_D>=2v_D+k_D, so (4) is at least m_D/2+(5+o_D)/2. Each remaining component's endpoint packing is at least m_i/2. Combine to get rho_X>=m/2+5/2, i.e. gamma_X<=2rho_X-5.

If there are no dense components, every endpoint component has a_i>=m_i/2. A strict inequality in any component gives 2rho_X>=m+1 by integrality. Otherwise all components have m_i=2v_i (trees are always strict). Choose any one as D. It is connected and cyclic; (4) gives a middle packing >=m_i/2+2+o_D/2. Combining with the other endpoints gives 2rho_X>=m+4+o_D, proving the stronger gamma_X<=2rho_X-4.

No assumption about the number or relative nesting of the H components was used.

### 3.2 Penalty frontier for general mixed centers

In the dense case define sparse slack eps=sum_{i outside D}(a_i-m_i/2)>=0. Formula (5) gives

    2rho_X >= m+5+o_D+2eps-2(B_D+C_D).

Hence 2(B_D+C_D)<=4+o_D+2eps suffices for additive factor two, including B_D+C_D<=2 with arbitrary numbers of endpoint components. If all components satisfy m_i=2v_i, any singleton D with 2(B_D+C_D)<=3+o_D suffices. Strictly sparse components may already settle the inequality by the endpoint-only term. These are sufficient conditions, not claims that cross-component/cross-corner penalties are always small.

## 4. Limits and reproduction

This completes the previously missing arbitrary-disconnected, arbitrary-digon endpoint skeleton case under component-local single-corner mixed centers. The proof does not assume the connected-H result for an annulus: it explicitly handles multiple boundary circles by triangulation and the dense/sparse selection. The remaining major gaps are general mixed centers crossing many corners/components, endpoints with multiple outside neighbors, and larger or branching marked components. The original arbitrary-target planar girth-seven/eight problem and least K5-free constant remain open; the present subclass is not hereditary under arbitrary target deletion.

[Surface triangulation replay](../sims/multiboundary_star_agent24.js) generates disk/holed-surface triangulations by inserting triangular holes in faces and subdividing boundary edges. It checks Euler's internal-edge count, connectivity, legal group polygons, the component edge budget and the explicit spanning-tree packing, with small exact alpha comparisons. This is a diagnostic independent of the analytic proof.


**Subsequent advance:** [Universal midpoint peeling](universal-midpoint-peeling-agent24.md) now establishes 2rho_X>=min(2m,m+4) for arbitrary disconnected H and unrestricted mixed centers, eliminating B_D/C_D for the full unique-leaf-port star-forest class. The multi-boundary star packing lemma and quantitative subset bound above remain valid in their own right.
