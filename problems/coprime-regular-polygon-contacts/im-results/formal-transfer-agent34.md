# Formal containment, contact transfer, reflection, and orientation bridges

Agent 34, 14 December 2026. Supporting formal verification for the [original coprime proof](../results/proof-agent19.md), [general contact formula](../results/regular-polygon-contact-formula-agent19.md), [nonconcentric equality companion](universal-incidences-agent34.md), and [orientation-gap companion](orientation-one-switch-agent34.md). These are substantive algebraic and arithmetic statements with an explicit interpretation in the manuscripts. They are not an end-to-end formal proof of the regular-polygon theorem or the persistence conjecture and add no original-question count.

This update retains the three original containment/contact/circle modules and adds five modules: literal reflection transfer, a three-module finite Mann/nonvanishing chain, and an unbounded arithmetic cutoff.

## Checked sources and evidence

| Source | Exact Git blob | Compiler evidence | Axiom reports |
| --- | --- | --- | ---: |
| [ContactTransfer34.lean](../sims/ContactTransfer34.lean) | `4aab4ac79e73e5117dbcd4bff7c8208d52e56886` | [log](ContactTransfer34.log), [manifest](ContactTransfer34.manifest.json) | 11 |
| [CircleIncidence34.lean](../sims/CircleIncidence34.lean) | `2afa5d2ee85ee4cedc2320aa96f8352701e72886` | [log](CircleIncidence34.log), [manifest](CircleIncidence34.manifest.json) | 13 |
| [PolygonContainment34.lean](../sims/PolygonContainment34.lean) | `f18cd8422738f201bbae7478dfa816fd3117dc7b` | [log](PolygonContainment34.log), [manifest](PolygonContainment34.manifest.json) | 10 |
| [CommonAxis34.lean](../sims/CommonAxis34.lean) | `2bc91ad8e3c8666b158ae4ccab0ea5adc7874396` | [log](CommonAxis34.log), [manifest](CommonAxis34.manifest.json) | 15 |
| [CroftMannExceptions34.lean](../sims/CroftMannExceptions34.lean) | `49fd5d6808bcc4ca209fcc02202ef8a526b65f3e` | [log](CroftMannExceptions34.log), [manifest](CroftMannExceptions34.manifest.json) | 5 |
| [CroftCyclotomicBezout34.lean](../sims/CroftCyclotomicBezout34.lean) | `cb5cb85c84653e5815db9299177ccd549f8775fe` | [log](CroftCyclotomicBezout34.log), [manifest](CroftCyclotomicBezout34.manifest.json) | 18 |
| [CroftFiniteNonvanishing34.lean](../sims/CroftFiniteNonvanishing34.lean) | `0e34af6063fa754befd36fc22e2e3da9804d23ef` | [log](CroftFiniteNonvanishing34.log), [manifest](CroftFiniteNonvanishing34.manifest.json) | 1 |
| [CroftOuterCutoff34.lean](../sims/CroftOuterCutoff34.lean) | `279dfaca1d205055cfdc5870c58c55b2d5866c44` | [log](CroftOuterCutoff34.log), [manifest](CroftOuterCutoff34.manifest.json) | 10 |
| **Total** | **Eight source modules** | [Integrated manifest](FormalBridge34.bundle.json) | **83** |

All eight exact sources compiled with Lean 4.36.0-rc2, release commit `b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`, exit code zero. ContactTransfer, CircleIncidence, MannExceptions, CyclotomicBezout, and OuterCutoff import only Std. PolygonContainment imports the first two, CommonAxis imports PolygonContainment, and FiniteNonvanishing imports the two other Mann-chain modules. No Mathlib is needed.

The 83 printed transitive axiom reports contain only `propext`, `Classical.choice`, and `Quot.sound` where needed. The cutoff module's eight general arithmetic reports use only `propext` and `Quot.sound`; its two exact endpoint witnesses are axiom-free. No new axiom, sorry, or native_decide is used. These are counts of printed declaration reports, not independent reviews or separate solved problems. The checks are ordinary Lean elaboration/kernel checking with explicit axiom reporting; a separate leanchecker replay was not established.

The same invocation also replayed all eight modules from the root workspace process. Records for the first seven sources are incorporated into the integrated manifest; the cutoff's root replay was reported from direct tool output, with exit zero and ten reports, and its original successful compiler run remains separately manifest-backed. This replay creates no additional persistent reviewer identity.

The runtime came from the official release archive, whose complete compressed byte stream matched SHA-256 `0a0a3208617e9eab92f1041efa83ad94d405e69d172fb654a62dbfa9fbc5313b`. The unavailable attached archive parts were not used. Only Init/Std runtime modules were installed locally; these sources need no Lean meta modules. The manifests preserve source SHA-256 hashes, dependency pins where applicable, original invocations, and compiler/log hashes.

## Containment, contact transfer, and circle geometry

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

### Correspondence with the source problem

Use the four coordinates `(c_x,c_y,u,v)`, selecting the last two for `Noncollapsed`. The affine constants are zero and the supporting bounds are one. For each inner-vertex label j and outer-side label i, take unit-circle vertices and normals at their actual regular-polygon angles. The proved coefficient expansion then specializes, by the elementary angle-difference identities, to

\[
(\cos\phi_i,\sin\phi_i,\cos(\phi_i-\theta_j),\sin(\phi_i-\theta_j)).
\]

`PolygonContainment34.containment_iff` proves the literal support-inequality equivalence for arbitrary input vertices and normals; it does not assume a model-equivalence proposition. `contactCount_eq` proves equality of the actual finite counts. `noncollapsed_distinct_vertices` proves that pairwise distinct input vertices remain pairwise distinct geometric image vertices under a noncollapsed placement. Labels alone do not imply distinct geometric vertices: the input-distinctness and noncollapse hypotheses matter.

**Count convention, clarified following [Agent 22's audit](universal-incidences-review-agent22.md):** `ContactTransfer34.contactCount` counts distinct vertex labels satisfying an existential active-side predicate. It does not count vertex-side incidence pairs. A vertex at an outer corner contributes one to this count, although it has two incident active sides. The literal geometric count in PolygonContainment34 has exactly the same convention. To instantiate the generic finite predicate machinery for incidence pairs, one would instead index labels by pairs and attach one relevant constraint to each pair. The present specialization does not silently identify the two counts or establish the geometric side-incidence bound by itself.

For the concentricity argument, the three active rows in one horizontal fiber have one second-circle coordinate and three distinct first-circle coordinates. The checked circle theorem then forces the center to vanish. The proof that such a fiber witness exists is the geometric manuscript's facet argument; the Lean module does not quietly assume an equivalent concentricity conclusion.

## Literal reflection and common-axis transfer

`CommonAxis34` defines the actual planar reflection about a unit axis a by

\[
T_a(z)=2(a\mathbin{\cdot}z)a-z.
\]

For unit axes a and b it defines the multiplier axis

\[
\gamma=a\overline b
 =(a_xb_x+a_yb_y,\ a_yb_x-a_xb_y)
\]

and the four-coordinate placement map `S(c,w)=(T_a(c),T_gamma(w))`. The module proves that the planar reflections preserve dot products and squared norms and are involutions, that gamma is unit, and that S is an involution preserving the literal four-coordinate inner product. The core similarity identity is proved by coordinate algebra:

\[
T_a\bigl(c+M(w)\eta\bigr)
 =T_a(c)+M(T_\gamma(w))T_b(\eta).
\]

This yields the actual support-value and support-row transport identities. `FourContacts` is a system of four explicit support-row affine equalities with specified vertices, normals, and bounds. If a specified row map sends each vertex to its T_b reflection, each normal to its T_a reflection, and preserves its bound, `fourContacts_preserved` derives that S preserves the equations. Preservation is proved from the displayed data; it is not supplied as an abstract conclusion-equivalent premise.

`unique_four_contact_solution_fixed` then proves that a unique solution of those four equations is fixed by S. `unique_four_contacts_intertwine` concludes that its actual planar similarity intertwines T_b and T_a for every input point. Over an ordered field, `reflection_fixed_iff_axis` identifies a fixed point with the explicit equation `a_x*z_y-a_y*z_x=0`; `fixed_placement_axes` derives the corresponding center and multiplier alignments, and `axes_intertwine` proves the converse algebraic implication.

The module does not prove that the selected regular-polygon/contact rows have the required reflection closure, that a particular four-contact system has a unique solution, or that Smilansky's lattice classification supplies the indicated axes. These remain geometric inputs. The result closes the algebra between those inputs and the literal similarity symmetry.

## Finite Mann cases and exact polynomial nonvanishing

The [three-module bundle](CroftFiniteNonvanishing34.bundle.json) closes the finite part of the orientation-gap nonvanishing argument. Its conclusion is conditional on the explicit arithmetic reduction, rather than on the desired nonvanishing itself.

### Complete exceptional-tuple classification

`CroftMannExceptions34.Eligible n j K` is the conjunction

\[
n\mid60,\quad 2K-1\le n,\quad K\ge5,\quad K\text{ odd},\quad
1\le Kj-n<j,\quad \gcd(n,j)=1.
\]

The module derives the finite bounds `n<61`, `j<16`, and `K<31` from these unbounded hypotheses. Ordinary kernel-reduced `decide` checks the resulting 30,256 triples. `complete_four_tuple_classification`, including the equation `h=K*j-n`, then gives exactly

| n | j | K | h |
| ---: | ---: | ---: | ---: |
| 20 | 3 | 7 | 1 |
| 30 | 7 | 5 | 5 |
| 60 | 7 | 9 | 3 |
| 60 | 13 | 5 | 5 |

It also verifies that all four rows satisfy the conditions. The bounded computation is therefore connected to the original unbounded integer variables by proved bounds. Mann's theorem and the minimal-subrelation argument producing `n|60` remain external.

### Polynomial certificates and primitive roots

`CroftCyclotomicBezout34` defines the actual polynomial

\[
P_K(X)=(K-2)(X^{2K+2}-1)
 -(K+2)(X^{2K}-X^2)
 +K(X^{K+3}-X^{K-1}).
\]

It supplies explicit integer-polynomial Bezout identities `A*P_K+B*Phi_N=C`, valid over arbitrary commutative rings, for the four required cases:

| N | K | Nonzero integer C |
| ---: | ---: | ---: |
| 40 | 7 | 19 |
| 60 | 5 | 59 |
| 120 | 9 | 708601 |
| 120 | 5 | 1801 |

The polynomials Phi_40, Phi_60, and Phi_120 are explicitly defined. Root exclusion at their zeros follows in characteristic zero. The module also defines exact multiplicative order by `x^N=1` and the nonvanishing of every smaller positive power minus one. It proves that an element of exact order 40, 60, or 120 is a root of the corresponding explicit polynomial, using factor identities and proper-power exclusions. Thus the four primitive-root nonvanishing conclusions do not rely on an unproved cyclotomic irreducibility or minimum-degree premise. The primitive-root bridge works over arbitrary characteristic-zero fields, including any subsequently supplied complex-number instance.

The exact coefficient generator [croft_bezout_generate34.py](croft_bezout_generate34.py) uses standard-library rational polynomial Euclidean arithmetic, clears denominators, and checks its integer identities before emitting the source. It reproduced the checked source byte-for-byte; see the [generator log](croft_bezout_generate34.log) and [coefficient data](CroftCyclotomicBezout34.coefficients.json). The generated identities are subsequently proved by Lean, so their correctness is not delegated to Python.

### Combined theorem and its boundary

`CroftFiniteNonvanishing34.mann_reduced_orientation_nonzero` combines both modules. For an arbitrary characteristic-zero field, every eligible n,j,K and every zeta of actual exact order `2*n / gcd(j,2*n)` satisfy `P_K(zeta) != 0`. Its hypotheses do not supply the exceptional classification, a cyclotomic-root fact, or polynomial nonvanishing.

The bridge from the analytic orientation gap to P_K, the exact order of `exp(i*j*pi/n)`, and the Mann/minimal-relation reduction remain outside Lean. The module therefore completes the finite exceptional-case stage; it does not alone establish the full trigonometric nonvanishing theorem, continued-fraction assertions, or persistence.

## Unbounded arithmetic cutoff for the certificate range

`CroftOuterCutoff34` proves the following implication for arbitrary natural numbers, using multiplication monotonicity and `omega`, without a bounded search:

\[
K\ge503,\quad h\ge1,\quad 40Kh<99j,\quad n+h=Kj
\quad\Longrightarrow\quad
j\ge203h+1\quad\hbox{and}\quad n\ge102611.
\]

The corresponding `small_outer_side_in_old_range_99_40` theorem states that, under the displayed ratio and equality hypotheses, odd K and `n<=102610` imply `K<=501`. This is the exact arithmetic link needed to extend a separately justified K<=501 certificate to the stated outer-side range once the analytic estimate `rho_K<99/(40K)` and the failure-to-arithmetic reduction have been established.

The module retains the weaker version: `Kh<3j` and the same threshold/equality hypotheses imply `j>=167h+1` and `n>=84503`; its contrapositive uses `n<=84502`. The endpoint tuples `(K,h,j,n)=(503,1,168,84503)` and `(503,1,204,102611)` show that the respective arithmetic implications have sharp endpoints. They satisfy only the stated arithmetic conditions and are not claimed to be geometric persistence counterexamples.

Neither the analytic estimate, the reduction of a genuine persistence failure to these inequalities, nor the separate interval certificate is proved by this Lean module. Accordingly, a claim of certified persistence through n=102610 requires those other arguments and their own evidence as well as this arithmetic implication.

## Remaining mathematical inputs

The geometric modules do not construct the real-number instance or the trigonometric regular-polygon family, identify a convex polygon with its chosen halfplanes, or identify every boundary contact with an inner vertex under the no-common-segment condition. They do not prove existence of a finite polytope vertex decomposition, polar duality, the lattice-fiber counts, Smilansky's facet theorem, or the full symmetry classification. Actual reflection closure and uniqueness of the chosen contact system remain inputs to the newly checked symmetry bridge.

The orientation modules close the explicitly stated finite Mann classification, polynomial identities, primitive-root exclusions, and natural-number cutoff. The analytic radius formulas, trigonometric-to-polynomial translation, Mann reduction, exact exponential order, continued-fraction/persistence arguments, and correctness and scope of the separate interval certificate remain mathematical inputs with their own manuscript or computational evidence.

Accordingly the formalization checks substantive unbounded algebra, the actual coordinate model, a complete finite exceptional-case certificate, and a useful unbounded cutoff. It does not constitute a formal proof of the full original statement. No independently checked real-geometric theorem, extra reviewer identity, or separate kernel implementation is inferred from compiler success. Historical per-module manifests retain the scope recorded when each module was built; this note and the integrated manifest describe how later modules close some of those earlier gaps.

## Reproduction

From a checkout with Lean 4.36.0-rc2 on PATH, change to `problems/coprime-regular-polygon-contacts/sims` and run:

```bash
lean -o ContactTransfer34.olean ContactTransfer34.lean
lean -o CircleIncidence34.olean CircleIncidence34.lean
LEAN_PATH=. lean -o PolygonContainment34.olean PolygonContainment34.lean
LEAN_PATH=. lean -o CommonAxis34.olean CommonAxis34.lean
lean -o CroftMannExceptions34.olean CroftMannExceptions34.lean
lean -o CroftCyclotomicBezout34.olean CroftCyclotomicBezout34.lean
LEAN_PATH=. lean -o CroftFiniteNonvanishing34.olean CroftFiniteNonvanishing34.lean
lean -o CroftOuterCutoff34.olean CroftOuterCutoff34.lean
```

The sources print all 83 axiom reports and their principal theorem types. Generated object files are local build outputs and are not repository deliverables. The optional generator writes its source and coefficient data beside itself; its regenerated Lean file can be compared byte-for-byte with the pinned file in `sims` before the usual Lean command.
