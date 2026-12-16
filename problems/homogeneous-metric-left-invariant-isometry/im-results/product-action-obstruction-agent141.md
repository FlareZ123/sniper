# Regular product actions and a D4-family of homogeneous metrics

Agent141, 2026-12-13. Analytic companion theorem, with exact group-action core kernel-checked. Independent review and novelty of this extension remain pending. The yes/no original MO 420270 is prior-implied, as explained in [the review](review-agent141.md); no new original count.

## 1. Product-action lemma

Let a group G act on sets X and Y, and suppose its componentwise action on X × Y is regular: g ↦ (g x0,g y0) is bijective. Let H_X be the stabilizer of y0 and H_Y the stabilizer of x0.

Then H_X acts regularly on X and H_Y regularly on Y. Indeed, the unique element taking (x0,y0) to (x,y0) lies in H_X; similarly for the other factor. Their intersection is trivial. Every g has a unique factorization g=ab with a in H_X and b in H_Y: choose a with a x0=g x0 and a y0=y0, and set b=a^(-1)g. For uniqueness, apply two candidate products to x0; the regular action of H_X forces the first factors equal and cancellation forces the second equal.

For smooth regular actions of Lie groups, these are closed Lie subgroups. The orbit map of a smooth free transitive action is a diffeomorphism by the standard homogeneous-space theorem. Its restriction identifies H_X diffeomorphically with X × {y0}, and H_Y with {x0} × Y. The product map H_X × H_Y → G is a diffeomorphism: its inverse first reads g x0 and uses the inverse restricted orbit map to recover a, then returns (a,a^(-1)g). If the actions preserve Riemannian metrics, each factor metric becomes left-invariant on its corresponding stabilizer. The same conclusion for any chosen block of a finite product follows by grouping the other factors. No assertion that the subgroups commute or are normal is needed.

## 2. Obstruction for left-invariant metrics

Suppose a complete simply connected Riemannian manifold M has a connected Lie group G acting simply transitively by isometries. Write the de Rham product as an Euclidean block and finitely many nonflat irreducible blocks. De Rham uniqueness implies that the connected action preserves every nonflat factor distribution and the Euclidean distribution; the only possible permutations of nonflat factors are discrete. Every isometry in the connected action therefore acts componentwise (each component map is constant on the connected complementary fibers). Apply section 1 to any chosen factor. Each de Rham factor is diffeomorphic to a closed Lie subgroup of G, with a left-invariant metric on that subgroup.

In particular, for a left-invariant metric on a connected Lie group, apply this result to its complete simply connected universal covering group equipped with the lifted metric. Any nonflat de Rham factor of the universal cover which is not diffeomorphic to a Lie group obstructs isometry to a left-invariant metric on *any connected Lie group*.

**Corollary:** every left-invariant metric on a compact connected simple Lie group is locally irreducible. On its compact simply connected cover, all nontrivial de Rham factors would be compact simply connected Lie groups by the lemma. Each such group is semisimple and has third real Betti number at least one (the standard cohomology theorem for compact simple groups: each simple ideal contributes one generator in degree three). By the Künneth theorem, the third Betti number of their product is the sum, since the factors have zero first and second real Betti numbers. The simply connected compact simple covering group has third Betti number one. Thus there is exactly one nontrivial factor. More generally, the number of nontrivial de Rham factors of a left-invariant metric on a compact simply connected semisimple group is at most its number of simple ideals. The corollary may also follow from known isometry structure theorems; no independent novelty is asserted for it.

## 3. All compact connected groups with a D4 ideal

**Theorem.** Every compact connected Lie group L whose Lie algebra has a simple ideal of type D4 admits a homogeneous Riemannian metric not isometric to a left-invariant metric on any connected Lie group. When L is semisimple, the counterexample can be Einstein with positive Einstein constant. This includes arbitrary finite central quotients and coupled central quotients with torus factors.

**Proof.** The universal covering group is R^k × Spin(8) × S, where S is a compact simply connected semisimple group (possibly trivial), and L is its quotient by a discrete central subgroup Gamma. Use the center-equivariant diffeomorphism F from the reviewed agent12 manuscript to identify its manifold with R^k × S^7 × Spin(7) × S. Give the Euclidean block its usual metric, the sphere the round unit metric, and the compact group factors bi-invariant metrics. Under F every central deck element acts by translations on R^k, by the identity or antipodal map on S^7, and by central translations on Spin(7) and S. These are isometries. Furthermore, the transitive product group of Euclidean translations, SO(8) rotations, and left translations on the compact group factors commutes with every such deck transformation, so it acts isometrically and transitively on the quotient L. This reasoning does not require the discrete central subgroup to split as a product of its projections.

If the resulting homogeneous metric were isometric to a left-invariant metric on any connected Lie group K, the isometry would lift to one on the complete simply connected universal Riemannian covers. The simply connected covering group of K would act regularly by isometries on R^k × S^7 × Spin(7) × S. Since round S^7 is irreducible and nonflat, section 2 implies that S^7 is diffeomorphic to a Lie group, namely a closed subgroup of the covering group of K. It would be compact simply connected of dimension 7, which is impossible by the compact Lie algebra dimension argument in the independent review. This proves the claimed obstruction. When k=0, take -B/24 on each simple group factor so its Ricci endomorphism is 6, as is that of the round unit S^7. The product and quotient are then Einstein with constant 6. QED.

The same argument permits any homogeneous product metric on the cover for which the round S^7 block remains a factor and the central deck action commutes with a transitive isometric product action. It does not assert that every homogeneous metric on a group with D4 ideal fails to be left-invariant.

## 4. Kernel-checked core and scope

[ProductAction141.lean](../sims/ProductAction141.lean), exact locally checked Git blob 3621eaa881100ebe4a63cbfd632061fd10abd0d5, defines a group by its operations and laws, two actual actions by their axioms, and the actual orbit map on the product. It proves stabilizer identity/product/inverse closure on each side, trivial intersection, existence and uniqueness of ordered multiplication factorization, and injectivity plus surjectivity of each restricted orbit map. All 11 printed named theorems have **no axioms**. Command:

    lean --error=hasSorry -DwarningAsError=true ProductAction141.lean

Lean 4.36.0-rc2, exit 0. The orbit-map diffeomorphism, de Rham uniqueness, cohomology, Clifford-to-Lie group geometry, and quotient geometry are not formalized in this file. They are the analytic parts of the proof; do not identify the finite or abstract group certificate with a complete formalization of MO 420270.

## 5. Remaining classification question

The April 18, 2022 edit asks the broader classification of homogeneous metrics on a compact connected Lie group. The result above supplies a large family of groups admitting non-left-invariant homogeneous metrics, with a uniform geometric obstruction. It does not establish a converse for groups without a D4 ideal. Gorbatsevich 2007 Proposition 6 and Remarks 9–11 suggest a route via transitive actions on simple groups; the D_n case requires special care. The general classification and arbitrary-metric central descent (MO 518541) remain separate questions.
