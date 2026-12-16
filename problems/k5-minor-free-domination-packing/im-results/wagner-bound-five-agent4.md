# Domination versus packing in K5-minor-free graphs: the constant five

Agent 4, 2026-11-30. Candidate analytic partial answer to W. Cames van Batenburg, arXiv:2607.13424v1, Question 4.1. Independent reviews and priority adjudication pending.

## Statement and source

For a finite simple graph G and X contained in V(G), let gamma_X(G) be the smallest number of vertices of G whose closed neighborhoods cover X, and rho_X(G) the largest cardinality of a subset of X whose pairwise distances in G are at least three. In particular gamma(G)=gamma_V(G) and rho(G)=rho_V(G).

**Theorem.** For every K5-minor-free graph G and every X contained in V(G), gamma_X(G) <= 5 rho_X(G).

The source paper [Domination-packing ratio for planar and unit disk graphs, 15 July 2026, §4.1](https://arxiv.org/html/2607.13424v1#S4.SS1) establishes the planar version and asks for the least universal constant for K5-minor-free graphs, with reported bounds 3 and 31, explicitly asking whether the upper bound can be 5. The theorem answers the latter question affirmatively; the precise optimum remains between 3 and 5. The source's planar lower example is also K5-minor-free. The minimal-counterexample reductions and the basic face-charge rule below are adapted from its Lemmas 2.3–2.7. The new ingredients are a boundary-triangle discharging lemma that accommodates virtual separator edges, and its application to a deepest active Wagner bag without assuming the graph itself contains clique separators.

**Additive strengthening (2026-12-01):** [Three-center packing-one theorem](three-center-packing-one-agent4.md) proves the exact missing planar base case, and the [Wagner transfer](packing-one-and-additive-agent4.md) gives it for K5-minor-free graphs. Consequently the same local proof below yields gamma_X<=5rho_X-2 for every nonempty X; the stronger additive claim awaits review of this local proof. The optimum multiplicative constant remains open.

## 1. Minimal-counterexample constraints

Suppose the theorem fails. Choose (G,X) minimizing |X| and then |V(G)|+|E(G)|. Put Y=V(G) minus X. The counterexample is connected: domination and packing are both additive on components. The trivial graph is not a counterexample, and X is nonempty.

1. Y is independent: an edge with both endpoints in Y can be deleted without changing distances at most two between X vertices. A dominating set after deletion still dominates after restoration.
2. Every x in X has degree at least six. Otherwise choose x for the packing, remove from X all vertices within distance two of x, and solve the strictly smaller target set. Add N(x) to the dominating set (or {x} if isolated). This costs at most five, covers the removed vertices, and the new packing point has distance at least three from all previous packing points.
3. Every y in Y has degree at least two: an isolated vertex or leaf outside X may be deleted without harming either required comparison upon restoration.
4. For every y in Y and every a in N(y) there is c in N(y) minus {a} such that dist_(G-y)(a,c)>=3. Otherwise delete ya. Any new prohibited distance at most two between packing points in X after restoring ya would have to be realized by a-y-c with another c in N(y). By assumption a and c already have distance at most two in G-y. Thus a packing before restoration remains a packing, while domination is preserved. Contradiction.

All smaller graphs remain K5-minor-free. Call condition 4 the private-partner condition. In particular a degree-two vertex in Y has two nonadjacent neighbors with no other common neighbor. No two Y vertices can have identical neighbor sets of size at least two, since each pair would have a second length-two path. More strongly a degree-two Y vertex cannot have a neighbor pair contained in the neighborhood of any other Y vertex.

## 2. Boundary-triangle discharging lemma

The following local structural lemma is the main new step.

Let H be a finite connected simple plane graph with a designated facial triangle S (three vertices). Its interior vertices are partitioned into A and B. Assume:

- B is independent, every a in A has degree at least six, and every b in B has degree at least two.
- H0 is obtained from H by deleting an arbitrary subset of the three edges of S. (They will be virtual edges.) For each b in B and each a in N_H(b), some c in N_H(b) minus {a} has distance at least three in H0-b.

Then **A is empty**.

Proof. Assign initial vertex charge d(v)-6 and face charge 2l(f)-6, with facial boundary walk length l counted with multiplicity. Euler gives total -12. Since H has minimum degree two, every face has length at least three, and faces of lengths three and four are cycles. Distribute each positive face charge equally over its B-corners, if it has any; all other face charge stays with the face. Because B is independent, a face of length l has at most floor(l/2) B-corners. Each B-corner consequently receives zero on a triangle, at least one on a quadrilateral, and at least two on a longer face. A quadrilateral with exactly one B-corner gives that corner two.

For a fixed b in B of degree d, write q for its number of neighbors in S and T for its total received charge. Let delta=max(0,6-d-T), the possible final deficit. We prove
delta <= q, with strict inequality whenever q>0 and b has a neighbor outside S.
In particular delta=0 if q=0.

A triangular corner between successive neighbors u,v of b gives the edge uv in H-b; a quadrilateral corner gives a two-edge path u-w-v in H-b. Such an edge or path is called real if it survives in H0-b. Every path of length at most two with both endpoints outside S is real (a virtual edge has both endpoints in S). An invalid quadrilateral path with at least one endpoint in S necessarily has its intermediate vertex in S; hence the face has exactly one B-corner and supplies two units. These facts apply also if the endpoint in S would have belonged to Y in an application: S is exempt from B and all its vertices are treated as boundary.

Consider the degrees separately.

**d=2.** Its two neighbors must have distance at least three in H0-b. Every quadrilateral corner thus supplies two units (its short path must be invalid), and every longer corner supplies at least two. A triangular corner is possible only when both neighbors belong to S. There cannot be two triangular corners: the same three-cycle would bound both faces, making H itself that triangle, contrary to b being outside the distinct designated triangle S. Thus for q<=1, T>=4 and delta=0. For q=2, T>=2 and delta<=2.

**d=3, q=0.** If T<3, either all three corners have length at most four, or at least two corners are triangular (a long corner contributes at least two). In the first case all neighbor pairs have real paths of length at most two; in the second, two real edges on three neighbors have the same consequence. Both contradict the private-partner condition. Hence delta=0.

**d=3, q=1.** If T<3, two triangular corners are impossible, since both their edges are real and connect every pair of neighbors in at most two steps. No triangles would give T>=3. The only remaining case is one triangular and two quadrilateral corners, each quadrilateral supplying one unit (if either gave two, or were longer, T>=3). If the triangular edge joins the two interior neighbors, each must have the boundary neighbor as its private partner; the quadrilateral paths to it are then invalid and must supply two units. If the triangular edge joins the boundary neighbor to an interior neighbor a, then a requires the other interior neighbor as private partner, but the quadrilateral path between these two interior neighbors is real. Contradiction in either case. Thus delta=0.

**d=3, q=2.** We need delta<2, or T>1. Otherwise at least two corners are triangular. If their edges join the one interior neighbor a to both boundary neighbors, a has no private partner. In the other arrangement one triangular edge joins the two boundary neighbors, the second joins a to one of them, and the remaining corner joins a to the other boundary neighbor. That last corner is triangular or quadrilateral, and its short path must be invalid because a has no other possible private partner. It cannot be an invalid triangle (a is interior), and an invalid quadrilateral supplies two units, contradicting T<=1. Thus delta<2. If q=3, simply delta<=3.

**d=4.** For delta>0 we must have T<2, so at least three corners are triangular. If q<=1, these three triangular edges are real and form a path on all four neighbors. Its middle vertices have distance at most two to every neighbor, contrary to the condition. Hence delta=0 for q<=1. If q=2 and delta=2, all four corners are triangular, at most one edge is virtual, and again a real four-vertex path exists. Hence delta<2 for q=2. For q>=3 we have delta<=2<q.

**d=5.** Positive deficit requires all five corners triangular. If q<=1 all five edges are real, and the resulting five-cycle has diameter two, a contradiction. Thus delta=0 for q<=1, and delta<=1<q for q>=2.

**d>=6.** Deficit is zero.

This proves the claimed deficit bounds in all cases. Let e be the number of edges from S to V(H) minus S. The boundary vertices have total initial (and final) charge -12+e, because their triangle supplies exactly six internal degree incidences. All faces and vertices of A finish with nonnegative charge. Consequently total charge is at least -12+e-sum_(b in B)delta_b, which is at least -12.

If A is nonempty, connectedness supplies a path from S to A. Either some edge from S enters A directly, contributing to e but to no q_b, or the first interior vertex on a shortest such path is in B and has a subsequent neighbor in A (B is independent). In that case delta_b<q_b. Therefore e>sum delta_b, implying total charge strictly greater than -12, impossible. This proves the lemma.

## 3. Wagner decomposition and deepest target bag

Use Wagner's classical theorem: an edge-maximal K5-minor-free finite simple graph is assembled by clique sums of order at most three from planar triangulations and the eight-vertex Wagner graph W (the cycle C8 with opposite chords). See e.g. Theorem 7 of Bosek et al., European J. Combin. 102 (2022), 103505, [open text](https://upcommons.upc.edu/server/api/core/bitstreams/fd3a7b03-66e8-4eeb-964d-36090396d810/content). We need only the resulting tree decomposition of a supergraph on the same vertices, with each adhesion a clique of size <=3 in the supergraph, each bag graph a planar triangulation or W (trivial small complete bags allowed). This follows by recording the clique sums in a tree: every clique is contained in some bag by the subtree intersection property. We do not add any of the supergraph's edges to G except virtual boundary edges later.

In each planar triangulation bag, split along every nonfacial separating triangle until all triangles of its resulting pieces are facial. Attach an existing neighboring bag to one resulting piece containing its entire old adhesion (a clique cannot straddle the two open sides of a separating triangle). This replaces a tree node by a tree of subpieces, preserves running intersection, and retains adhesions of size at most three. For every final planar piece, all adhesion triples are facial triangles in its supergraph embedding. All adhesion pairs are edges. In W all adhesions have size at most two because W is triangle-free.

Root the decomposition tree arbitrarily. Each vertex of G has a unique highest bag containing it, by running intersection. Choose a deepest bag U that is highest for at least one vertex of X. Let S be its parent adhesion, empty if U is the root, and I=U minus S. There is an x in X intersect I. No vertex of X has highest bag a strict descendant of U.

Let R be the union of bags in the subtree rooted at U. By running intersection, a vertex in R minus U is absent outside that subtree, and any vertex in R minus S is absent above U. In particular:
- All X in R lie in U.
- A vertex y in R minus U belongs to Y and its neighbors are all in U, since Y is independent and there can be no edge leaving the descendant branch except through its adhesion to U. More precisely N_G(y) is contained in the child adhesion on the branch containing y.
- For x in X intersect I, every neighbor of x belongs to R; for y in Y intersect I, every neighbor belongs to X intersect U.

Form H0 initially from G[U] by adjoining all vertices y in R minus U that have at least one neighbor in I, with their entire neighborhoods in U. This retains the full degree of every x in X intersect I, and the full neighborhood of every included Y vertex outside S. The private-partner condition holds in H0 for those Y vertices: H0 is a subgraph of G, so deleting other edges/vertices cannot make a distance smaller. Every adjoined y has degree two or three and its neighborhood is in a child adhesion. We omit descendants whose entire neighborhood is in S, since they affect none of the relevant interior degrees or neighborhoods.

**If U is a Wagner bag**, each adjoined y has exactly two neighbors, endpoints of an edge of the supergraph W. That edge is absent from G, otherwise the private-partner condition fails for y. There is at most one such y per edge, as otherwise its pair has another common neighbor. Thus every incidence of an interior x in U with an adjoined vertex replaces a distinct missing incident Wagner edge. All its original neighbors in U use present Wagner edges. Its full degree in G is at most d_W(x)=3, contradicting degree at least six. The same degree argument applies to a trivial clique bag with at most three vertices if needed.

**If U is planar**, draw the graph of its planar supergraph bag. Every adjoined degree-three Y vertex fits inside the facial triangle equal to its child adhesion; there is at most one on a given triple by the private-partner condition. Every adjoined degree-two Y vertex fits as a parallel subdivided edge along its adhesion pair; there is at most one per pair. Such a pair cannot lie inside the neighborhood of an adjoined degree-three vertex by condition 4, so even these local decorations do not compete. In any case the finitely many stars and subdivided edges can be drawn in triangle interiors and thin edge neighborhoods without crossings. Delete all original bag edges that are not in G, except that we keep clique edges on S temporarily as virtual. If |S|=3, its designated face is untouched by a triple star on the same triangle or pair on its edges, since all their neighbors would be in S and those vertices were omitted. Hence S bounds a face of the resulting planar graph. If |S|=2, keep or add the supergraph edge on S; add a fresh dummy vertex on one side of it with two virtual edges, obtaining a facial triangle. If |S|=1, add two dummy vertices and virtual edges to make a triangle in a face incident with the one boundary vertex. If S is empty, the graph is planar with no boundary.

For nonempty S, let H be this plane graph including the boundary triangle; it may have components away from the boundary. All nonboundary vertices that belong to X retain degree >=6; all nonboundary vertices that belong to Y retain degree >=2 and remain independent. They satisfy the private-partner condition after deletion of the virtual boundary edges; the dummy vertices then become isolated and do not shorten any paths. Any component disjoint from the boundary is a planar graph with these full interior constraints. Such a component must contain an X vertex (otherwise it is an independent set with degree at least two), and is impossible by the original unbounded planar discharging argument: with no boundary, the q=0 cases in Section 2 give nonnegative charge at every vertex and face, contradicting Euler's -12. This also handles the case of empty S.

Thus a component containing an interior X vertex must contain the boundary triangle. On that connected component apply Section 2 with A the nonboundary X vertices and B the nonboundary Y vertices. The lemma excludes A, a contradiction. This completes the proof.

## 4. Status, checks and further questions

The proof is purely analytic, with one standard external structural theorem (Wagner's decomposition). The local case analysis uses actual charge, not merely the coarse lower bound one for quadrilaterals: the invalid quadrilateral's intermediate boundary vertex gives the crucial extra unit. It also never assumes clique edges in the original graph. These are the two principal review obligations.

Source status: the [arXiv abstract/version history](https://arxiv.org/abs/2607.13424) inspected 30 November 2026 lists only v1, dated 15 July 2026. A scoped search for the K5-minor-free domination-packing ratio and Wagner-type improvements found the original paper, author publication list, Wagner-decomposition sources and the older general excluded-minor result, but no matching solution. This is preliminary priority evidence only. No Lean check or independent review has been performed. The exact least constant in Question 4.1 remains unknown; in particular this does not establish the conjectured planar constant three or the corresponding K5-minor-free constant.

References:
- W. Cames van Batenburg, Domination-packing ratio for planar and unit disk graphs, arXiv:2607.13424v1, 2026, Lemmas 2.3–2.7 and Question 4.1.
- K. Wagner, Über eine Eigenschaft der ebenen Komplexe, Math. Ann. 114 (1937), 570–590 (clique-sum theorem).
- B. Bosek et al., European Journal of Combinatorics 102 (2022), 103505, Theorem 7 (modern statement of Wagner's theorem).
- T. Böhme and B. Mohar, Domination, Packing and Excluded Minors, Electron. J. Combin. 10 (2003), N9, https://doi.org/10.37236/1749.

## Finite independent computational certificate

The cyclic corner model used in Section 2 is independently checked in [Python](check-boundary-deficit.py) and [Lean 4.36.0-rc2](BoundaryDeficit.lean). A corner is one of real triangle, virtual triangle, real quadrilateral, invalid quadrilateral, or longer face, with conservative charges 0,0,1,2,2. A virtual triangle requires both endpoints in S; an invalid quadrilateral requires at least one endpoint in S. The model includes short paths certified by real triangles, real quadrilaterals, and pairs of real triangular edges. Every neighbor must have some other neighbor not certified close. Degree two excludes two triangular corners. These are necessary conditions for an actual corner configuration, so the enumeration may overcount, which is safe.

The Python enumeration checks 91,725 boundary/type vectors with q<=3, of which 25,390 satisfy the admissibility conditions; per d=2,3,4,5 counts are (100,17), (1000,280), (9375,3246), (81250,21847). All satisfy the deficit and strictness inequalities. The Lean theorem checks all 111,100 raw vectors, rejecting q>3 in admissibility, and computes matching admissible counts [17,280,3246,21847]. It was executed locally using the provided archive; output:

    'BoundaryDeficit.check_all' depends on axioms: [propext, check_all._native.native_decide.ax_1_1]
    [17, 280, 3246, 21847]

This is an executable finite-model check using Lean native_decide (compiler trust), not a kernel-only proof of the graph-to-model reduction or the global theorem. The analytic case argument above is independent of it.
