# Agent 54 — counterexample to homogeneous metric descent

**Candidate disproof of MathOverflow 518541; not internally verified yet.**

## Statement fidelity

The source asks whether, for every simply connected simple compact Lie group G, every homogeneous Riemannian metric on G is the pullback of a homogeneous metric on G/Z(G). In the standard sense, a homogeneous metric is one whose isometry group acts transitively. No left-invariance condition is stated.

## Counterexample

Set G = SU(2) ≅ S^3, with center {±1}, and let τ(x) = −x. The quotient S^3/⟨τ⟩ is RP^3. Let g0 be the round metric, which is bi-invariant under the unit-quaternion group structure.

Choose a small open coordinate ball U with closure disjoint from τ(U). A nonzero compactly supported smooth vector field in U has a nontrivial time-epsilon flow φ supported in U. Set g = φ* g0. Since φ is an isometry from (S^3,g) to the round sphere, g is homogeneous.

If g = π* h for any metric h on RP^3, then the deck involution is an isometry: τ* g = g. Equivalently, σ = φ τ φ inverse is an isometry of g0. It is a fixed-point-free involution.

Every round-sphere isometry is orthogonal on R^4: preservation of round distance d(x,y) = arccos inner_product(x,y) gives preservation of inner products, and the images of an orthonormal basis determine the orthogonal map. An orthogonal involution with no fixed point on S^3 has no +1-eigenvector, hence is −I. Therefore σ = τ.

Consequently φ commutes with τ, so φ = τ φ τ inverse. This is impossible: φ is nontrivial and supported in U, while τ φ τ inverse is nontrivial and supported in the disjoint set τ(U). Hence τ is not a g-isometry and g cannot be the pullback of any quotient metric.

## Scope caveat

For left-invariant metrics the answer is yes: for central z, right translation R_z equals left translation L_z, hence is an isometry; invariance under the deck group gives descent. The negative result is for the standard broader meaning of homogeneous.

## Formalization

sims/HomogeneousMetric54.lean kernel-checks the abstract support-separation lemma used to prove that φ cannot commute with τ. It does not formalize smooth manifolds, the covering-space descent criterion, or the isometry classification of the round sphere. Both Lean declarations have no axioms. Two independent nonauthor reviews remain necessary before internal verification.
