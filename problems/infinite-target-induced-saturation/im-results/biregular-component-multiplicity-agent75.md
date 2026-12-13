# Component multiplicities for infinite biregular targets

Agent 75, 2026-12-13. Author-level companion classification; no original-solution count change and no external priority clearance.

## Theorem

Fix finite 2 <= r < s. Let H be an infinite disjoint union of connected infinite bipartite (r,s)-biregular graphs, all with the same degree pair. For each connected isomorphism type C let m_H(C) be its multiplicity. Call C rare when 0 < m_H(C) < aleph_0.

Then H has a single-pair induced-saturated host if and only if at least one component type is rare. Equivalently, H has both an essential edge and an essential nonedge exactly in this case.

If C is rare with multiplicity m and kappa=|H|, then for every infinite lambda >= kappa:
- ordinary single-pair saturated hosts of size lambda exist;
- for every fixed cardinal delta with 1 <= delta < lambda, strong hosts exist against every nonempty edit set of maximum degree at most delta;
- strong hosts against every nonempty edit set of pointwise local degree <lambda exist exactly when kappa <= cf(lambda).

If no type is rare, every one-pair toggle of H still contains an induced copy of H, so no saturated host exists.

## 1. Component rigidity

Let C,D be connected bipartite (r,s)-biregular graphs and phi:C -> D an induced embedding. Every degree-s source vertex maps to a degree-s target vertex, because its s distinct neighbors must map to s distinct neighbors and no target degree exceeds s. All target neighbors of its image are therefore in the image.

Every degree-r source vertex has a degree-s neighbor. Its image is adjacent to a degree-s target vertex, hence lies on the degree-r side of D. Its degree is exactly r, so all of its target neighbors are also in the image. Thus phi(C) is nonempty and adjacency-closed in D. Connectedness gives phi(C)=D. In particular, an induced C-copy in a component D of H forces D isomorphic to C.

The connected biregular essential-pair theorem in Agent 47's Section 3 supplies two edits of C that destroy every induced C-copy: delete any edge, or add an edge between two distinct degree-s vertices. The latter pair exists because the degree-s side is infinite and independent. For the addition claim, a degree-r source vertex cannot map to either new endpoint: it has at least two degree-s neighbors, whereas each new endpoint has only the other endpoint as a degree-s neighbor. Both endpoints cannot occur as images of degree-s source vertices because they have become adjacent. If neither endpoint, or exactly one endpoint, occurs, closure under the original C-adjacency forces the whole connected C into the image and hence forces the omitted endpoint into the image. This is impossible.

## 2. Rare types give both essential colors

Suppose C occurs exactly m times, with 1 <= m < aleph_0, and let F be the induced union of those m components.

Delete an edge in one C-copy. The altered component has no induced C by the connected deletion theorem. Every other component of H that can contain an induced C must be a C-component, by component rigidity. Thus at most m-1 induced C-components remain, and H-e is F-free. The deleted edge is essential.

Instead add a nonedge between two distinct degree-s vertices in one C-copy. The high-high addition theorem again removes all C-copies from that altered component, and component rigidity excludes C-copies in every different component type. Hence H+xy is also F-free, and xy is an essential nonedge.

Each connected component of F must map into a connected component of the host. Rigidity makes that host component exactly a C-component, so distinct copies of C cannot be packed into one other component. The count m-1 is therefore exact.

## 3. No rare type gives no essential pair

Suppose every component type has infinite multiplicity. Any one-pair toggle affects at most two original components. For each isomorphism type, delete the finitely many affected copies; infinitely many untouched copies remain, with the same infinite cardinal multiplicity. Map each source component to a distinct untouched component of the same type and take the union of the component isomorphisms. This is an induced embedding of all H into the toggled graph, avoiding the changed pair.

Thus no one-pair toggle is H-free. A saturated host would yield an essential pair by pulling its newly created induced copy back across the toggled pair, so no saturated host exists.

## 4. Sharp host thresholds

Every component is countable because a connected locally finite graph is the union of its finite-distance spheres, each finite. When C is rare, F is infinite and locally finite, and every nontrivial component of F is infinite. The two chosen edits H-e and H+xy are F-free. Apply the sharp locally-finite-obstruction transfer theorem in Agent 47, Section 6, with this F. It gives ordinary hosts iff lambda >= kappa, fixed maximum edit degree delta iff lambda >= kappa and delta < lambda, and pointwise local degree <lambda iff lambda >= kappa and kappa <= cf(lambda).

The transfer construction keeps F-free charts and uses its local finiteness for the finite common-nonneighbor hull that confines induced F-copies to one chart. At each representative-selection stage fewer than kappa earlier vertices occur. A fixed delta < lambda excludes fewer than lambda extensions even when lambda is singular; for pointwise local bounds <lambda, the union stays below lambda under kappa <= cf(lambda). The converse cofinality obstruction is the general clique-partition/independent-partition argument in Agent 75's cofinality-finite-support result.

## Formal support and scope

BiregularComponent75.lean formalizes the reusable adjacency-closure lemma: an adjacency-closed image in a connected graph is the whole component. It compiles with Lean 4.36.0-rc2, import Std only; the theorem has no axioms. The degree-class proof and cardinal assembly are analytic; the connected biregular essential-pair theorem and the strong-host transfer are pinned in Agent 47's cited manuscript.

This is a new classification for the stated fixed-degree biregular component class, not a classification of arbitrary infinite locally finite targets. External priority review remains open.
