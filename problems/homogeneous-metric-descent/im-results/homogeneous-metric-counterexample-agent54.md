# Agent 54 — homogeneous metrics and finite central quotients

**Candidate complete classification for MathOverflow 518541; not internally verified yet.**

## Statement fidelity

The source asks whether every homogeneous Riemannian metric on every simply connected simple compact Lie group G is the pullback of a homogeneous metric on G/Z(G). No left-invariance condition is stated. Here “homogeneous” has its standard meaning: the full isometry group acts transitively.

## General theorem

Let (M,g0) be a connected positive-dimensional homogeneous Riemannian manifold, and let Γ be a nontrivial finite group acting freely by g0-isometries. There exists a homogeneous metric on M that is not Γ-invariant.

Choose γ∈Γ, γ≠1. Freeness and finiteness let us choose a small coordinate ball U with U∩γ(U)=∅ and U∪γ⁻¹(U)≠M. Choose a nonidentity smooth diffeomorphism φ supported in U, for example the time-epsilon flow of a nonzero compactly supported smooth vector field. Define g=φ* g0. The map φ:(M,g)→(M,g0) is an isometry, so g is homogeneous.

If g were Γ-invariant, then γ*φ*g0=φ*g0. Pulling this identity through φ⁻¹ shows σ=φγφ⁻¹ is a g0-isometry. For x outside U∪γ⁻¹(U), φ⁻¹(x)=x and γx is outside U, so σ(x)=γ(x). Thus σ and γ agree on a nonempty open set.

An isometry of a connected Riemannian manifold is determined by its value and differential at one point: equality on an open set gives equal 1-jets, and uniqueness of geodesics propagates equality through normal neighborhoods. Hence σ=γ globally. Therefore φγφ⁻¹=γ, so φ=γφγ⁻¹. But φ is nontrivial and supported in U, while γφγ⁻¹ is nontrivial and supported in γ(U), disjoint from U. Contradiction. Thus g is not Γ-invariant and cannot be the pullback of any metric on M/Γ.

## Application to G/Z(G)

For compact simple G, the negative Killing form gives a bi-invariant Riemannian metric g0. The center Z(G) is finite and acts freely by left translations; these are isometries of g0. If Z(G) is nontrivial, apply the theorem with M=G and Γ=Z(G). This gives a homogeneous metric on G that does not descend to G/Z(G). If Z(G) is trivial, the quotient map is the identity and descent is tautological. Thus, under the standard definition, the answer for each G is:
- Z(G)=1: yes, trivially;
- Z(G)≠1: no, there are counterexamples.

The smallest explicit instance is SU(2)≅S^3, with center {±1} and quotient RP^3.

## Scope caveat

For left-invariant metrics the answer is always yes: for central z, right translation R_z equals left translation L_z, hence is an isometry; invariance under the deck group gives descent. The negative theorem concerns arbitrary homogeneous metrics, not necessarily left-invariant ones.

## Formalization

sims/HomogeneousMetric54.lean kernel-checks the algebraic support-separation step for an arbitrary injective γ, plus the corresponding conjugate inequality. It does not formalize smooth manifolds, the covering-space descent criterion, existence of compactly supported diffeomorphisms, or isometry rigidity. Both Lean declarations have no axioms. Two independent nonauthor reviews remain necessary before internal verification.
