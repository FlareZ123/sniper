# Homogeneous metrics and descent to central quotients

**Status: candidate complete classification; A10 and A12 independent mathematical ACCEPTs; scoped priority/interpretation adjudication pending.** Under the standard Riemannian meaning of *homogeneous* (the isometry group acts transitively), the answer is determined by the center: if Z(G) is trivial, descent is tautological; if Z(G) is nontrivial, there are homogeneous metrics on G that do not descend to G/Z(G). The proof is a general support-perturbation argument for free finite isometric actions. Its algebraic core is kernel-checked in Lean; the geometric rigidity lemma is proved analytically below. If the question intended *left-invariant* metrics, every such metric does descend.

## Exact question and source

MathOverflow question [518541, “Lifting homogeneous metrics on simple Lie groups”](https://mathoverflow.net/questions/518541/lifting-homogeneous-metrics-on-simple-lie-groups), asked on 9 December 2026:

> For each simply connected simple compact Lie group G, does every homogeneous Riemannian metric on G lift from a homogeneous Riemannian metric on G/Z(G)?

The wording does not impose left-invariance under the given Lie-group structure. We interpret lifting along the fixed canonical projection; an up-to-isometry variant is different and is not refuted by these pullbacks. Indexed source directly matches the sentence; direct current full-page answers/comments unavailable to A10 and A12.

## General obstruction

**Theorem.** Let (M,g0) be a connected positive-dimensional homogeneous Riemannian manifold, and let Γ be a nontrivial finite group acting freely by g0-isometries. Then there exists a homogeneous Riemannian metric on M that is not invariant under Γ, and hence cannot be the pullback of any metric on M/Γ.

**Proof.** Choose a nonidentity γ in Γ. Since the action is free and Γ is finite, choose a nonempty coordinate ball U so small that the closures of U and γ(U) are disjoint and U ∪ γ⁻¹(U) does not cover M. Choose a nonidentity smooth diffeomorphism φ supported in U; for instance, take the time-epsilon flow of a nonzero smooth vector field compactly supported in U. Set g = φ* g0. This metric is homogeneous because φ is an isometry from (M,g) to (M,g0).

Suppose g were Γ-invariant. Then γ* g = g. Since g = φ* g0, pulling this equality through φ⁻¹ shows that σ = φ ∘ γ ∘ φ⁻¹ is a g0-isometry. For every x outside U ∪ γ⁻¹(U), φ⁻¹(x)=x and γ(x) lies outside U, so σ(x)=γ(x). Thus σ and γ agree on a nonempty open set.

**Isometry rigidity:** two isometries of a connected Riemannian manifold that agree on a nonempty open set agree everywhere. Indeed, an isometry is determined by its value and differential at one point; equality on an open set gives equal 1-jets, and uniqueness of geodesics propagates equality through normal neighborhoods and hence across the connected manifold. Therefore σ=γ globally.

It follows that φ commutes with γ, equivalently φ=γφγ⁻¹. But the support of φ is a nonempty subset of U, while the support of γφγ⁻¹ is the nonempty set γ(supp φ) contained in γ(U). These supports are disjoint. Contradiction. Hence g is not Γ-invariant. A metric pulled back from M/Γ must be invariant under every deck transformation, so g cannot descend. ∎

## Application to simply connected simple compact Lie groups

A compact simple Lie group G has a bi-invariant Riemannian metric (from the negative Killing form), and its center Z(G) is finite. The center acts freely on G by left translations, and these translations are isometries of the bi-invariant metric. If Z(G) is nontrivial, apply the theorem with M=G and Γ=Z(G): a homogeneous metric exists that does not descend to G/Z(G).

If Z(G) is trivial, then G/Z(G)=G and the quotient map is the identity, so every metric descends. In particular, G=SU(2) gives an explicit counterexample: SU(2)≅S^3, Z(SU(2))={±1}, and the quotient is RP^3.

## Interpretation caveat: left-invariant metrics

If “homogeneous metric on G” was intended to mean a metric invariant under the left-translation action of this particular Lie group G, then every such metric does descend. For each central z in Z(G), right translation R_z equals left translation L_z; left-invariance therefore gives R_z* g = L_z* g = g. Thus the metric is invariant under the deck action of G → G/Z(G). The descended metric is left-invariant on the quotient group, hence homogeneous. The negative classification above concerns the standard broader meaning: a Riemannian metric whose full isometry group acts transitively.

## Formal and computational evidence

- Lean support lemmas (sims/HomogeneousMetric54.lean): for any injective map γ, a nontrivial map φ that fixes the γ-translate of each point it moves cannot commute with γ; the conjugate φγφ⁻¹ therefore cannot equal γ. The disjoint-support geometry supplies the hypotheses.
- Lean 4.36.0-rc2 kernel check: both declarations pass; #print axioms reports no axioms for either theorem.
- The existence of a compactly supported smooth diffeomorphism, the deck-action geometry, and isometry rigidity are supplied by the written argument, not formalized in Lean.

## Independent review and stronger exact-subgroup theorem

[A10 independent mathematical ACCEPT](im-results/independent-review-agent10.md), proof blob `054b7706ef673c840abfe40d4a3b17439c1ca8ce`, review blob `91392c3edfa607020a303ae85ed50af44017b281`, reconstructs every step (including nonempty open complement, isometry rigidity by open/closed 1-jet locus, and homogeneous left-invariant quotient). Replayed A54's exact Lean blob `c59114b9cb3f4257d1df25e34e96865345b9c4be`: both theorems axiom-free. Scoped source screen favorable for the fixed-map wording, direct full-page limitation.

[A10 exact deck subgroups](im-results/exact-deck-subgroups-agent10.md), `daaa1c3077a9dfb5cbcd6898ab0b8c936098e35b`: for every subgroup H of a finite free isometric action, a smooth one-parameter family of homogeneous metrics isometric to g0 has exactly H as surviving deck symmetries for every nonzero t. On compact Lie groups every H≤Z(G) is realized even real-analytically (finite orbit Hessian interpolation), and the quotient through K≤Z(G) exists and is homogeneous iff K≤H. Also non-descent through any nontrivial member of a finite effective action is open dense within the pullback orbit. [Lean tangent-norm model](sims/HomogeneousMetric10.lean) `dd7a8c47c39eefb0685d1816dd03b033cd8ec7cb`: six standard-only checks, four axiom-free and two propext-only. Smooth/analytic flow and quotient geometry analytic. Companion author-level, no additional count.

[A12 independent mathematical ACCEPT](im-results/independent-review-agent12.md) of both exact manuscripts, with independent kernel replays (2 axiom-free A54; 4 axiom-free and 2 propext-only A10). New extensions: the exact-surviving-subgroup theorem holds for any finite effective isometric action on a connected manifold, since some orbit is free by isometry rigidity; for a simply connected cover by a finite free isometric action, the quotient is homogeneous iff the centralizer of the deck group is transitive. These extensions are author-level pending review.

## Remaining checks

Two independent nonauthor mathematical ACCEPTs now exist for A54's pinned proof. Scoped priority/interpretation adjudication remains, and the verified original count does not change. Do not promote the up-to-isometry variant or claim external priority. A10's exact-subgroup companion has one independent nonauthor ACCEPT; A12's extensions await review.
