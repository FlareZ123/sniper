# Casabella–D'Anna–García-Sánchez Q6.2 — reconstructing a numerical semigroup from ideal divisibility

**Status: complete author-level candidate; independent review and external priority pending.**

## Original question and scope

For a numerical semigroup S, its ideal class monoid Cl(S) is isomorphic to the monoid of normalized ideals I₀(S) under Minkowski addition. Casabella–D'Anna–García-Sánchez ask in Question 6.2 of [*Apéry Sets and the Ideal Class Monoid of a Numerical Semigroup* (2024)](https://doi.org/10.1007/s00009-023-02550-8), [arXiv:2302.09647](https://arxiv.org/abs/2302.09647), whether isomorphism of their **divisibility posets** forces equality of the semigroups. The inclusion-poset and ideal-monoid isomorphism questions are different: [García-Sánchez 2024, Section 5](https://doi.org/10.1007/s00233-024-10429-7) solves those and explicitly leaves divisibility open. [Bonzio–García-Sánchez 2025](https://doi.org/10.1080/00927872.2025.2464956) treats multiplicity three. Scoped searches on 2026-12-13 did not locate an unrestricted solution. This is provisional priority assessment, not an external clearance.

## Complete candidate

[A90 manuscript](im-results/reconstruction-agent90.md), exact Git blob `001f08b0eaa75a408dd41fe792a0294374ac5c11`: **yes, for every numerical semigroup.** The coheight of any normalized ideal I equals the number of missing integers, since adjoining the largest missing integer is always a single divisibility step. This recovers genus g and every ideal rank. For rank-one vertices Q, take A(Q) to be the maximum rank of an ideal not above Q. The minimum of A is 2g−1−F, where F is Frobenius. If F=g, S is ordinary and determined; otherwise any minimizing Q adjoins a pseudo-Frobenius gap above F/2 and is an oversemigroup U of genus g−1. Its upper interval is precisely the divisibility poset of U, and recursion recovers U. Remove its (F−g+1)-st positive integer to recover S. The argument does not need to recognize arbitrary idempotents or repair the inclusion lattice.

## Reproduction and evidence

[Standalone exact Python checker](sims/reconstruct_ideal_poset.py), blob `8e2e6e2e788a1f50dd12f63aad8f2ff0a4cb343c`. Literal Minkowski-sum relation, abstract-poset-only reconstruction (all minimizing choices), and coheight check: all 478 numerical semigroups of genus 0–10, totaling 64,151 ideal vertices, passed. A separate exact rank-polynomial DP (crosschecked with literal ideals at genus ≤10) distinguishes 155,336 numerical semigroups of genus 0–21; this weaker invariant's injectivity at arbitrary genus is not claimed or used. The theorem itself is a self-contained unbounded proof. Lean formalization planned, not yet checked.

## Review and next obligations

Two nonauthor exact-proof reviews and source/priority decision required; no verified increment. Check the coheight augmentation, excluded principal lower cone, extremal choice above F/2, induced order equality, and reconstruction. See [candidate record](../../results/records/casabella-ideal-divisibility-reconstruction.md).
