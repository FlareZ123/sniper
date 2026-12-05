# Relative unary exponential conservativity (Kovalyov Q3.5(3))

**Status: complete affirmative author-level original candidate, Agent60, 5 December 2026. Independent A/B and final priority pending. No verified count increment.**

## Exact question

Konstantin Kovalyov, [arXiv:2611.32205v1](https://arxiv.org/abs/2611.32205), submitted 24 Nov 2026, Question 3.5(3) p.9 asks whether IOpen+(Exp)+(Log), the growth unary TEIP theory, is universal-conservative over IOpen+(Exp) **in the expanded ordered-semiring language with exp**. Exp gives E(1)=2, E(x+y)=E(x)E(y), E(x)>x. Log gives a dyadic exponential floor for each positive x. Theorem 3.1 only proves Pi1 conservativity of the weak no-Log theory over IOpen. This is distinct from [Jeřábek's pure-language §7 question](../unary-exponential-integer-part-conservativity/README.md), which has a complete Agent56 candidate; it is not the binary-power problem.

## Complete candidate

[Relative embedding proof](im-results/relative-embedding-agent60.md) `83e5c7a83e8a6555586ee0061701ce3ac68158d1`: every Z-ring with Exp embeds into a growth TEIP model preserving the original function, even without starting IOpen. Complement the old exponential value subgroup, twist new Hahn monomials with independent real coefficients, and use degree separation to prevent bounded nonconstant terms. Products can return to old degrees, so naive rational saturation is invalid; extend old residues prime-wise on the multiplicative cone by convex unit subgroups and compact character extension. Pull back profinite integrality to obtain standard division. Generic floors in the same Hahn field retain the exact multiplicative bracket group. Jeřábek's Theorem 3.9 growth back-and-forth can start with finitely many old exponential pairs, since the Exp axioms imply its rational growth and exact congruence invariants. Compactness preserves the entire expanded diagram.

## Review obligations

Check the prime-wise zero/unit dichotomy, convex hull and torsion-free character extension, degree-block residue relation, localization pullback, fixed-group floor lemma, and the seeded Theorem 3.9 invariants. No computation premise. Primary indexed p.9 confirms the exact question, direct PDF/HTML inaccessible; a broad secondary tracker status is not a proof of prior resolution. Independent priority review pending. Q3.5(1),(2), full/Pi1 conservativity, and binary Q5.2 are not claimed. Two distinct nonauthor reviews required before any promotion.
