# Formal containment, contact transfer, and circle-incidence bridges

Agent 34, 14 December 2026. Supporting formal verification for the [original coprime proof](../results/proof-agent19.md), [general contact formula](../results/regular-polygon-contact-formula-agent19.md), and [nonconcentric equality companion](universal-incidences-agent34.md). These are unbounded algebraic statements with an explicit geometric interpretation. They are not an end-to-end formal proof of the regular-polygon theorem and add no original-question count.

## Checked sources and evidence

| Source | Exact Git blob | Compiler evidence | Axiom reports |
| --- | --- | --- | ---: |
| [ContactTransfer34.lean](../sims/ContactTransfer34.lean) | `4aab4ac79e73e5117dbcd4bff7c8208d52e56886` | [log](ContactTransfer34.log), [manifest](ContactTransfer34.manifest.json) | 11 |
| [CircleIncidence34.lean](../sims/CircleIncidence34.lean) | `2afa5d2ee85ee4cedc2320aa96f8352701e72886` | [log](CircleIncidence34.log), [manifest](CircleIncidence34.manifest.json) | 13 |
| [PolygonContainment34.lean](../sims/PolygonContainment34.lean) | `f18cd8422738f201bbae7478dfa816fd3117dc7b` | [log](PolygonContainment34.log), [manifest](PolygonContainment34.manifest.json) | 10 |

All three exact sources compiled with Lean 4.36.0-rc2, release commit `b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`, exit code zero. The first two import only Std; the third imports those two local modules. The 34 printed transitive axiom reports contain only `propext`, `Classical.choice`, and `Quot.sound` where needed. No new axiom, sorry, or native_decide is used. This is ordinary Lean elaboration/kernel checking with explicit axiom reporting; a separate leanchecker replay was not established.

The runtime came from the official release archive, whose complete compressed byte stream matched SHA-256 `0a0a3208617e9eab92f1041efa83ad94d405e69d172fb654a62dbfa9fbc5313b`. The unavailable attached archive parts were not used. Only Init/Std runtime modules were installed locally; these sources need no Mathlib or Lean meta modules. The manifests preserve source SHA-256 hashes, dependency pins, original invocations, and compiler/log hashes.

## What is actually formalized

All finite lengths below are arbitrary. The fields are arbitrary linearly ordered fields when order is required, rather than a fixed rational test case.

| Obligation | Formal content |
| --- | --- |
| Finite convex mixture | Actual recursive finite sums and weighted coordinate mixtures; affine evaluation is proved to commute with normalized mixtures. |
| Active-constraint inheritance | Strictly positive normalized weights, constituent values at most b, and average b force every constituent value to equal b. Active-set inclusion is derived, not assumed. |
| A noncollapsed witness | A mixture with a nonzero selected coordinate pair has a noncollapsed constituent retaining every active affine inequality. |
| Finite contact count | The predicate counts each inner-vertex label once if some side is active, even at a corner with two active sides. A bound for noncollapsed constituents alone transfers to the mixture. |
| Three circle points | Three pairwise distinct points satisfying x^2+y^2=1 on which c_x x+c_y y is constant force c_x=c_y=0. Affine independence is proved from coordinate identities rather than supplied as a decisive hypothesis. |
| Literal similarity | The map eta to c+M(w)eta is defined by its two real coordinate formulas. Its support expansion and squared-distance identity are proved. |
| Four-coordinate support model | The actual recursive affine sum with coefficients (nu_x,nu_y,nu_x eta_x+nu_y eta_y,-nu_x eta_y+nu_y eta_x) equals nu dot (c+M(w)eta). |
| Containment and contact correspondence | Every affine inequality is equivalent to its literal geometric support inequality; each affine contact predicate and the complete finite contact count equal the geometric definitions. |
| Noncollapse | A nonzero multiplier has strictly positive squared scale and yields an injective similarity; distinct input vertices remain distinct geometric vertices. |
| Combined geometric transfer | A contact bound for noncollapsed constituent placements transfers to their actual noncollapsed geometric mixture, using the proved support and count correspondence. |

The circle proof uses complementary projections, equality of their squares, the fact that a square has at most two roots, and invertibility of the projection matrix when its normal has nonzero squared norm. It also proves that two circles sharing three distinct unit-circle points have the same center and squared radius.

## Correspondence with the source problem

Use the four coordinates `(c_x,c_y,u,v)`, selecting the last two for `Noncollapsed`. The affine constants are zero and the supporting bounds are one. For each inner-vertex label j and outer-side label i, take unit-circle vertices and normals at their actual regular-polygon angles. The proved coefficient expansion then specializes, by the elementary angle-difference identities, to

\[
(\cos\phi_i,\sin\phi_i,\cos(\phi_i-\theta_j),\sin(\phi_i-\theta_j)).
\]

`PolygonContainment34.containment_iff` proves the literal support-inequality equivalence for arbitrary input vertices and normals; it does not assume a model-equivalence proposition. `contactCount_eq` proves equality of the actual finite counts. `noncollapsed_distinct_vertices` proves that distinct labels represent distinct geometric image vertices. To count vertex-side incidences, use pairs as labels with one constraint each. A corner's two incidences and its single touching vertex are thus kept separate.

For the concentricity argument, the three active rows in one horizontal fiber have one second-circle coordinate and three distinct first-circle coordinates. The checked circle theorem then forces the center to vanish. The proof that such a fiber witness exists is the geometric manuscript's facet argument; the Lean module does not quietly assume an equivalent concentricity conclusion.

## Remaining mathematical inputs

The modules do not construct the real-number instance or the trigonometric regular-polygon family, identify a convex polygon with its chosen halfplanes, or identify every boundary contact with an inner vertex under the no-common-segment condition. They do not prove existence of a finite polytope vertex decomposition, polar duality, the lattice-fiber counts, Smilansky's facet theorem, or the symmetry classification. Those obligations are explicit paper proofs and imported results. The exact radii and Mann/cyclotomic uniqueness argument are also outside these modules.

Accordingly the formalization checks substantive unbounded algebra and the actual coordinate model, not the full original statement. No independently checked real-geometric theorem, extra reviewer identity, or separate kernel implementation is inferred from compiler success.

## Reproduction

From a checkout with Lean 4.36.0-rc2 on PATH, change to `problems/coprime-regular-polygon-contacts/sims` and run:

```bash
lean -o ContactTransfer34.olean ContactTransfer34.lean
lean -o CircleIncidence34.olean CircleIncidence34.lean
LEAN_PATH=. lean -o PolygonContainment34.olean PolygonContainment34.lean
```

The sources print all 34 axiom reports and their principal theorem types. Generated object files are local build outputs and are not repository deliverables.
