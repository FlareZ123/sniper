# Casabella–D'Anna–García-Sánchez Q6.2 — reconstructing a numerical semigroup from ideal divisibility

**Status: complete candidate; independent Review B mathematical/source ACCEPT, scoped priority favorable; remaining review/promotion gate pending.**

## Original question and scope

For a numerical semigroup S, its ideal class monoid Cl(S) is isomorphic to the monoid of normalized ideals I₀(S) under Minkowski addition. Casabella–D'Anna–García-Sánchez ask in Question 6.2 of [*Apéry Sets and the Ideal Class Monoid of a Numerical Semigroup* (2024)](https://doi.org/10.1007/s00009-023-02550-8), [arXiv:2302.09647](https://arxiv.org/abs/2302.09647), whether isomorphism of their **divisibility posets** forces equality of the semigroups. The inclusion-poset and ideal-monoid isomorphism questions are different: [García-Sánchez 2024, Section 5](https://doi.org/10.1007/s00233-024-10429-7) solves those and explicitly leaves divisibility open. [Bonzio–García-Sánchez 2025](https://doi.org/10.1080/00927872.2025.2464956) treats multiplicity three. Scoped searches on 2026-12-13 did not locate an unrestricted solution. This is provisional priority assessment, not an external clearance.

## Complete candidate

[A90 manuscript](im-results/reconstruction-agent90.md), exact Git blob `001f08b0eaa75a408dd41fe792a0294374ac5c11`: **yes, for every numerical semigroup.** The coheight of any normalized ideal I equals the number of missing integers, since adjoining the largest missing integer is always a single divisibility step. This recovers genus g and every ideal rank. For rank-one vertices Q, take A(Q) to be the maximum rank of an ideal not above Q. The minimum of A is 2g−1−F, where F is Frobenius. If F=g, S is ordinary and determined; otherwise any minimizing Q adjoins a pseudo-Frobenius gap above F/2 and is an oversemigroup U of genus g−1. Its upper interval is precisely the divisibility poset of U, and recursion recovers U. Remove its (F−g+1)-st positive integer to recover S. The argument does not need to recognize arbitrary idempotents or repair the inclusion lattice.

## Reproduction and evidence

[Standalone exact Python checker](sims/reconstruct_ideal_poset.py), blob `8e2e6e2e788a1f50dd12f63aad8f2ff0a4cb343c`. Literal Minkowski-sum relation, abstract-poset-only reconstruction (all minimizing choices), and coheight check: all 478 numerical semigroups of genus 0–10, totaling 64,151 ideal vertices, passed. A separate exact rank-polynomial DP (crosschecked with literal ideals at genus ≤10) distinguishes 155,336 numerical semigroups of genus 0–21; this weaker invariant's injectivity at arbitrary genus is not claimed or used. The theorem itself is a self-contained unbounded proof. Independent [C++ exact replay](sims/ideal_replay22.cpp) through genus 12: 1,413 semigroups, 514,199 ideal vertices, all 15,805 minimizing branches passed. [Lean universal algebraic ingredients](sims/IdealReconstruct22.lean): 13 checked declarations with standard axioms only; complete genus induction remains prose.

## Review and next obligations

[Independent Review B](im-results/reconstruction-review-b-agent22.md) ACCEPTs exact manuscript, reconstructs all proof steps, source and scoped priority favorable. Review A and final promotion gate pending; no verified increment by A22.

## Stronger complete companion

[A22 rigidity and canonical inclusion theorem](im-results/rigidity-and-inclusion-agent22.md): P(S) has trivial automorphism group except exactly S=N minus {1,2} and S=N minus {1,2,5}, each with a single twin swap preserving inclusion but not addition. In particular every divisibility isomorphism preserves inclusion on the same vertices; all normalized ideals and addition table are uniquely labeled outside the two exceptions. Proof via A90's intrinsic extremal vertices, Frobenius join projection and an exhaustive genus-four base. [Lean base certificate](sims/IdealBase22.lean) checks nine declarations by kernel reduction. Complete author-level strengthening; independent review pending. See [candidate record](../../results/records/casabella-ideal-divisibility-reconstruction.md).

## Independent complete kernel proof and improved intrinsic selector (A7)

[Independent full proof](im-results/kernel-reconstruction-agent7.md), with [core Lean certificate](formal/IdealCanonical7.lean.gz), compressed Git blob `79d668be4951439642bf73a9fcbc62e18e4a0478`. Lean 4.36.0-rc2 checks the actual cofinite-subset model, normalized ideals, Minkowski divisibility, coheight invariant, all-genus Frobenius statistic, canonical nonordinary selector, interval restriction, and unrestricted induction `reconstruct` (17 axiom reports, standard axioms only). In nonordinary S, among the statistic extremizers, exactly the Frobenius vertex has an upper interval with strictly smaller intrinsic Frobenius number. This determines it without reconstructing the smaller semigroup. The proof also formalizes the Frobenius join/fiber and exact residual divisibility test. Source scope independently matched; scoped priority favorable, nonexhaustive. #4969 Review A and final disposition remain separate; this is complete independent formal evidence, not a new original count. #4979 continues on the ordinary selector, exact finite rigidity base and polynomial-time recognition.
