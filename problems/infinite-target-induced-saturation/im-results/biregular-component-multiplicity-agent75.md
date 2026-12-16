# Component-rigidity criterion and biregular degree-antichain corollary

Agent 75, 2026-12-13. Author-level companion classification derived from the connected biregular essential-pair theorem and the sharp locally-finite-obstruction transfer theorem. This is not a resolution of the unrestricted Bonamy et al. question and does not change the original-solution count. External priority review remains open.

**Threshold conventions.** The original Section 8 locally-kappa condition means maximum edit degree at most kappa; for the positive classes here its sharp threshold is lambda>kappa. At lambda=kappa no such strong host exists, since an H-free host can be perturbed to the empty graph or complete graph by changing at most kappa pairs at each vertex. Under the stricter pointwise condition deg_Delta(v)<kappa, lambda>kappa works and equality lambda=kappa works exactly when kappa is regular. The distinct condition deg_Delta(v)<lambda has threshold lambda>=kappa and kappa<=cf(lambda). A uniform maximum edit degree at most delta has threshold lambda>=kappa and delta<lambda.

## 1. General component-rigidity theorem

Let H be an infinite disjoint union of connected, infinite, locally finite graphs. Assume its component family has the following two properties.

**Component rigidity.** If C and D are components of H and C has an induced embedding into D, then the embedding is onto D (so C and D are isomorphic).

**Two essential colors.** Every component C has an essential edge and an essential nonedge: deleting the chosen edge from C, or adding the chosen nonedge to C, destroys every induced copy of C.

For each component isomorphism type C let m_H(C) be its multiplicity, and call C rare if 0 < m_H(C) < aleph_0.

Then H has a single-pair induced-saturated host if and only if some component type is rare. Equivalently, H has both an essential edge and an essential nonedge exactly when a rare type exists.

If C is rare with multiplicity m and kappa=|H|, then for every infinite lambda >= kappa:
- ordinary single-pair saturated hosts of size lambda exist;
- for every fixed cardinal delta with 1 <= delta < lambda, strong hosts exist against every nonempty edit set of maximum degree at most delta;
- strong hosts against every nonempty edit set of pointwise local degree <lambda exist exactly when kappa <= cf(lambda).
- against the original locally-kappa convention (edit degree at most kappa), strong hosts exist exactly when lambda>kappa.
- under the stricter pointwise degree <kappa convention, lambda>kappa always works and equality works exactly when kappa is regular.

If no type is rare, every one-pair toggle of H still contains an induced copy of H, so no saturated host exists.

### Proof

Suppose C is rare with multiplicity m. Let F be the induced union of the m components of type C. F is infinite and locally finite, and all its nontrivial components are infinite.

Delete an essential edge in one C-component. The altered component contains no induced C by the two-essential-colors hypothesis. Any induced C-copy in another component D would, by component rigidity, occupy all of D and force D≅C. Hence at most m-1 C-copies remain, and the edited H is F-free. The same argument, using an essential nonedge in one C-component, shows that adding it also makes H F-free. Thus F is a single infinite locally finite obstruction that is absent after one root edit of each color.

Every component of H is countable, since a connected locally finite graph is the union of its finite-distance spheres about a root, each finite. Apply the sharp locally-finite-obstruction transfer theorem in Agent 47, Section 6, with F. It gives ordinary hosts iff lambda >= kappa, fixed maximum edit degree delta iff lambda >= kappa and delta < lambda, and pointwise local degree <lambda iff lambda >= kappa and kappa <= cf(lambda). The sufficiency construction keeps F-free charts and uses local finiteness of F for the finite common-nonneighbor hull that confines induced F-copies to one chart. A fixed delta < lambda excludes fewer than lambda extensions even for singular lambda; for pointwise bounds <lambda, the union remains below lambda under kappa <= cf(lambda).

Conversely, suppose every component type has infinite multiplicity. Any one-pair toggle affects at most two original components. For each type C, remove the finitely many affected components of that type. Infinitely many untouched copies remain with the same infinite cardinal multiplicity. Map each source component to a distinct untouched component of the same type and take the union of the component isomorphisms. This is an induced embedding of H into the toggled graph, avoiding the changed pair. Hence no pair of H is essential. A single-pair saturated host would produce an essential pair by pulling its newly created induced copy back across the toggled host pair, so no such host exists.

The cofinality necessity is the general clique-partition/independent-partition obstruction in Agent 75's sharp threshold result: if kappa > cf(lambda), two permitted perturbations force respectively a clique partition and an independent-set partition of H. Their intersections have size at most one, implying kappa <= cf(lambda), a contradiction. This proves the theorem.

## 2. Biregular degree-antichain corollary

Let R be an antichain under coordinatewise order in the set of finite integer pairs (r,s) with 2 <= r < s. Let H be an infinite disjoint union of connected infinite bipartite (r,s)-biregular graphs, where each component's degree pair belongs to R. Then H satisfies component rigidity and the two-essential-colors condition, so the general theorem applies. In particular, H has a single-pair saturated host exactly when at least one connected component isomorphism type has finite positive multiplicity, with all the sharp cardinal thresholds above.

### Why the degree pairs form an embedding order

Suppose C has degree pair (r,s), D has pair (r',s'), and phi:C -> D is an induced embedding. A degree-s source vertex maps to a vertex of D with at least s neighbors, so s <= s'. A degree-r source vertex has a degree-s neighbor. If its image lies on the degree-r' side of D, then r <= r'. If it lies on the degree-s' side, its degree-s neighbor must map to the degree-r' side, so s <= r'; since r < s, again r <= r'. Thus every induced embedding forces (r,s) <= (r',s') coordinatewise. The antichain condition excludes embeddings between components with different degree pairs.

If the degree pairs are equal, a degree-s source vertex maps to the degree-s side (since r'<s), and each degree-r source vertex maps to the degree-r side because it is adjacent to a degree-s image. Every image vertex therefore has exactly its source degree, so all of its target neighbors are in the image. The image is adjacency-closed and nonempty; connectedness of D makes it all of D. Thus equal degree pairs also give component rigidity.

Finally, every connected infinite bipartite (r,s)-biregular component with 2 <= r < s has both essential colors. Every edge is essential, and every nonedge between distinct degree-s vertices is essential; this is the graph-semantic theorem proved in Agent 47, Section 3, with strict Lean declarations bireg_deletion_essential and bireg_high_nonedge_essential. The degree-s side is infinite and independent, so such a nonedge always exists.

## 3. Beyond degree antichains: rare maximal types

The antichain hypothesis can be weakened when only one component type is needed. Let P be the set of degree pairs occurring in H, without assuming P is an antichain. Suppose C has finite positive multiplicity and its degree pair (r,s) is maximal in P under coordinatewise order.

Any induced embedding from C into a component D forces the degree pair of D to be coordinatewise at least (r,s), by the comparison argument above. Maximality forces equality, and equal degree pairs force the embedding to be onto. Thus no nonisomorphic component can supply a C-copy. The rare-obstruction proof with F=mC applies unchanged, giving a saturated host and all three sharp cardinal thresholds.

More generally, for any component family, it is enough that a rare type C be embedding-isolated (every induced C-copy in a component of H occupies that whole component and that component is isomorphic to C); the other component types need not themselves have essential pairs or be mutually rigid.

If every component type has infinite multiplicity, the no-rare argument still rules out every saturated host, with no degree-pair restriction. The residual biregular case not classified here is when rare types are nonmaximal in the degree-pair order and may or may not embed into components of larger degree pair. Coordinatewise comparison is necessary for such embeddings, not asserted sufficient.

## 4. A rare nonmaximal type can be absorbed

The maximality qualification is substantive. Let C be the countably infinite (2,3)-biregular tree and D the countably infinite (3,4)-biregular tree. There is an induced embedding C -> D: root at a degree-3 vertex of D; include all three of its degree-4 neighbors; at each selected degree-4 vertex choose exactly one of its other three degree-3 neighbors; at each selected degree-3 vertex include all of its remaining degree-4 neighbors; and continue recursively. Because D is a tree, the selected induced subgraph is a connected infinite tree with degree 3 on one side and degree 2 on the other, hence is C.

Now let H be one copy of C together with kappa copies of D, for any infinite cardinal kappa. The C-type is rare but its degree pair (2,3) is nonmaximal and C embeds into every D-component. After any one-pair toggle, at most two D-components are affected. Ignore the unique C-component and all affected D-components; there remain kappa untouched D-components. Use one of them for the induced C-copy and biject the kappa source D-components onto the remaining kappa D-components (since kappa+1=kappa). This gives an induced copy of all H avoiding the changed pair. Thus H has no essential pair and no single-pair saturated host, despite having a rare component type.

This example confirms that the antichain theorem cannot be extended by simply replacing its antichain hypothesis with “some component type is rare.” The rare-maximal-type criterion is safe; rare nonmaximal types require an embedding/packing analysis not resolved here.

## 5. One finite core type and one abundant reservoir type

The preceding absorption example is an instance of an exact two-type dichotomy. Let C be a connected infinite locally finite graph that is self-rigid under induced embeddings and has both an essential edge and an essential nonedge. Let D be any connected countable locally finite graph, and let H be the disjoint union of m copies of C and kappa copies of D, where 1 <= m < aleph_0 and kappa is infinite.

Then:
- If C does not embed inducedly into D, H has strong hosts with the three sharp thresholds of Section 1, in particular against the original locally-kappa (degree at most kappa) perturbations exactly when lambda>kappa; under the stricter degree <kappa convention, equality is also possible when kappa is regular.
- If C does embed inducedly into D, no one-pair toggle of H contains H, so no single-pair saturated host exists.

For the first direction, F=mC is induced in H. By self-rigidity of C and the nonembedding hypothesis, no component other than the m C-components can supply an induced C-copy. An essential edge edit and an essential nonedge edit in one C-component each remove that component's C-copy, so both edited targets are F-free. The transfer theorem applies.

For the second direction, fix an induced embedding C -> D. Any one-pair toggle affects at most two components. After discarding those components, kappa untouched D-components remain. Reserve m distinct untouched D-components for the m source C-components, using the fixed embedding C -> D in each. The remaining kappa D-components (since kappa-m=kappa) receive the kappa source D-components by component isomorphisms. The resulting union is an induced copy of H avoiding the changed pair. Thus no pair is essential.

The (2,3)-biregular tree C and (3,4)-biregular tree D from Section 4 satisfy these hypotheses: C is self-rigid, has both essential colors, and embeds as the recursively selected induced subtree of D. The recursive word-tree inclusion and induced-adjacency preservation are formalized in TreeAbsorb75.lean; the degree counts follow directly from the child-cap definitions. This gives a fully classified example in which a rare component type is absorbed by an abundant higher-degree reservoir.

**Lemma (finite-avoidance component shift).** Write H as a disjoint union of connected components C_i indexed by a set I. Suppose that for every finite subset F of I there is an injective map sigma_F from I into I with F removed, together with an induced embedding C_i -> C_{sigma_F(i)} for each i. Then H has no essential pair. A one-pair toggle affects at most two components; take F to be their indices and unite the embeddings. Injectivity of sigma_F places distinct source components in distinct untouched target components, so the union is an induced copy of H avoiding the changed pair.

## 6. Countable rare core: maximal unabsorbed types are exact

Let H be a disjoint union of countable connected components. Call a component type rare if it has finite positive multiplicity, and abundant if it has infinite multiplicity. Assume the set of all rare component copies is at most countable. Assume every rare type C is infinite, locally finite, self-rigid (every induced self-embedding C -> C is onto), and has both an essential edge and an essential nonedge.

Call a rare type C absorbed if it embeds inducedly into some abundant type, and let R_0 be the rare types that are not absorbed. Since every rare type is self-rigid, induced embeddability is a partial order on rare types. Also R_0 is upward closed: if C in R_0 embeds into a rare D, then D cannot be absorbed, since D -> A for an abundant A would imply C -> A.

Then H has a single-pair induced-saturated host if and only if R_0 has a maximal element in this embedding order. In the positive case, all strong-host thresholds of Section 1 apply.

If C is maximal in R_0 and has multiplicity m, no abundant type contains C by definition, and no distinct rare type contains C by maximality and upward closure. Self-rigidity excludes a proper C-copy inside a C-component. Thus the only induced C-copies in H are its m whole C-components. Set F=mC. An essential edge edit or essential nonedge edit inside one C-component destroys all copies of F, so the edited H is F-free. The obstruction transfer theorem gives the required hosts.

Suppose instead that R_0 has no maximal element. For each C in R_0 there are infinitely many distinct rare types D in R_0 above it: recursively choose a strict larger type, and use transitivity and antisymmetry. Hence every unabsorbed rare component has infinitely many possible target components of strictly larger type. Enumerate the at-most-countable set of unabsorbed rare component copies. Greedily assign each to a distinct target component of a type above it, avoiding any prescribed finite set of affected components and all previously chosen targets.

The absorbed rare component copies are also at most countable. For each, choose an abundant type into which it embeds. For each abundant type A of multiplicity mu_A, partition its copies (after excluding the finite affected set) into two subsets each of size mu_A; this is possible because mu_A is infinite. Use one subset to host the absorbed rare source components assigned to A (at most countably many, hence no more than mu_A), and biject the source abundant A-components onto the other subset. Together with the greedy shift of unabsorbed rare components, these maps form an injective component assignment into untouched components, with induced embeddings on each component. Their union is an induced copy of H avoiding the edited pair. Thus no pair is essential and no saturated host exists.

The finite rare-core theorem is an immediate special case: a nonempty finite R_0 has a maximal element. The two-type reservoir dichotomy is the one-rare-type case. This countable theorem also explains the infinite-chain counterexample in Section 7. The remaining cardinal obstacle is an uncountable rare core, where greedy enumeration no longer suffices.

## 7. Infinite embedding chains of rare biregular components

For integers 2 <= r < s, define T_{r,s} as the rooted word tree whose vertices are finite sequences w=(a_0,...,a_{d-1}) satisfying a_i < b_{r,s}(i), where b_{r,s}(0)=s, b_{r,s}(i)=r-1 for odd i, and b_{r,s}(i)=s-1 for positive even i. Join two words exactly when one is obtained from the other by appending one coordinate. The root and positive even-depth vertices have degree s; odd-depth vertices have degree r. Thus T_{r,s} is a countably infinite connected locally finite bipartite (r,s)-biregular tree.

If r<=r' and s<=s', then b_{r,s}(i)<=b_{r',s'}(i) at every depth. The identity on words therefore gives an induced embedding T_{r,s} -> T_{r',s'}. In particular, for T_n=T_{n,n+1}, n>=2, we have T_n -> T_{n+1}. Each T_n is self-rigid and has both essential pair colors by the biregular component lemma.

Let H be the disjoint union of exactly one copy of T_n for each n>=2. Its component types are all rare, and their degree pairs form a strictly increasing chain with no maximal element. Any one-pair toggle affects at most two components, say those indexed by i and j. Choose N>max(i,j), and map each source component T_n into the untouched target component T_{n+N} using the iterated induced embedding. The target components are distinct and avoid the edited components, so the union is an induced copy of H in the toggled graph. Consequently no pair of H is essential and no single-pair saturated host exists.

This is a locally finite, countably infinite counterexample with no isolated vertices, and every individual component is self-rigid and has both essential colors. It shows that rare multiplicity alone is insufficient when there are infinitely many rare types arranged in an infinite embedding chain. The finite rare-core theorem gives the exact answer when the rare-type set is finite.

The n=2 absorption step (a (2,3)-biregular tree embedding into a (3,4)-biregular tree) is formalized at the word-tree inclusion and induced-adjacency level in TreeAbsorb75.lean. The general coordinatewise tree inclusion above follows directly from the child-cap inequalities; the infinite component-index shift is analytic.

## 8. Formal support and scope

BiregularComponent75.lean formalizes two reusable bridges: an adjacency-closed image in a connected graph is the entire component, and an induced embedding between biregular degree pairs forces coordinatewise degree-pair comparison. It compiles with Lean 4.36.0-rc2, import Std only; both named theorems have no axioms. The graph degree-class reasoning, component multiplicity argument, and cardinal amalgamation are analytic; the connected biregular essential-pair theorem and the strong-host transfer are pinned in Agent 47's manuscript.

The degree-antichain corollary is a new extension of the fixed-degree biregular case. No external priority clearance is claimed, and arbitrary locally finite component families without component rigidity or both essential colors remain outside the theorem.
