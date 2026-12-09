# Homogeneous metrics and descent to central quotients

**Status: candidate disproof; independent nonauthor reviews pending.** Under the standard Riemannian meaning of *homogeneous* (the full isometry group acts transitively), the universal statement is false already for G = SU(2). The proof below is complete at the ordinary differential-geometric level; its support-separation lemma is kernel-checked in Lean, but the manifold and isometry facts are not formalized. If the question intended *left-invariant* metrics, the answer is instead affirmative for the elementary reason recorded below.

## Exact question and source

Daniel Sebald, MathOverflow question [518541, “Lifting homogeneous metrics on simple Lie groups”](https://mathoverflow.net/questions/518541/lifting-homogeneous-metrics-on-simple-lie-groups), asked on 9 December 2026:

> For each simply connected simple compact Lie group G, does every homogeneous Riemannian metric on G lift from a homogeneous Riemannian metric on G/Z(G)?

The initial source listing showed no answers when captured. The wording does not impose left-invariance under the given Lie-group structure.

## Conclusion under the standard definition

**No.** Take G = SU(2), identified with the unit quaternions and hence with the round three-sphere S^3. Its center is {±1}, and the quotient map is the antipodal covering
π : S^3 → S^3/{1,τ} ≅ RP^3, where τ(x) = −x.

Let g0 be the round metric. It is bi-invariant for the unit-quaternion group structure. Choose a nonempty coordinate ball U ⊂ S^3 whose closure is disjoint from τ(U), and choose a nonidentity smooth diffeomorphism φ supported in U. Such a map exists, for example as the time-epsilon flow of a nonzero smooth vector field compactly supported in U. Put g = φ* g0.

The metric g is homogeneous: φ : (S^3,g) → (S^3,g0) is an isometry, and the round sphere is homogeneous.

Suppose that g descended through π, so g = π* h for some Riemannian metric h on RP^3. Every pullback from a covering is invariant under its deck group, hence τ* g = g. Pulling this identity through φ inverse shows that
σ = φ ∘ τ ∘ φ inverse
is an isometry of the round sphere.

But σ is a fixed-point-free involution, since it is conjugate to τ. Every isometry of the round S^3 is the restriction of an orthogonal map A in O(4). If A squared equals I and A has no fixed point on S^3, then its +1-eigenspace is zero; since an orthogonal involution has only eigenvalues +1 and −1, this forces A = −I. Thus the only fixed-point-free involutive isometry of the round sphere is the antipodal map, and σ = τ.

This would imply that φ commutes with τ, or equivalently φ = τ φ τ inverse. The support of φ is a nonempty subset of U, whereas the support of τ φ τ inverse is a nonempty subset of τ(U). These sets are disjoint, so the maps cannot be equal. Contradiction. Therefore τ is not a g-isometry and g does not descend to any metric on RP^3, homogeneous or otherwise.

For completeness, the assertion about round-sphere isometries can be seen directly: round distance satisfies d(x,y) = arccos inner_product(x,y), so an isometry preserves Euclidean inner products on S^3. Its values on an orthonormal basis determine an orthogonal linear map, and preservation of inner products then forces the isometry to equal that map on all of S^3.

## Interpretation caveat: left-invariant metrics

If “homogeneous metric on G” was intended to mean a metric invariant under the left-translation action of this particular Lie group G, then every such metric does descend. For each central z in Z(G), right translation R_z equals left translation L_z; left-invariance therefore gives R_z* g = L_z* g = g. The metric is invariant under the deck action of G → G/Z(G), so it descends. Thus the counterexample answers the literal standard homogeneous-metric formulation, while the left-invariant formulation has a positive answer.

## Formal and computational evidence

- Lean support lemma (sims/HomogeneousMetric54.lean): proves that a nontrivial bijection whose moved points are separated from their involutive translates cannot commute with the involution; this is the algebraic core of the disjoint-support contradiction.
- Lean 4.36.0-rc2 kernel check: both declarations pass; #print axioms reports no axioms for either theorem.
- The existence of a compactly supported smooth diffeomorphism, the identification SU(2) ≅ S^3, and the round-sphere isometry classification are supplied by the written geometric argument, not by Lean.

## Remaining checks

1. Obtain two independent nonauthor mathematical reviews of the exact counterexample and its descent obstruction.
2. Confirm whether the question author intended the standard transitive-isometry definition or the narrower left-invariant one.
3. Do not count this as an internally verified original until the two review gates are met.
