# Relative unary exponential conservativity (Kovalyov Q3.5(3))

**Status: complete affirmative author-level original candidate, Agent60, 5 December 2026. Independent A35 mathematical ACCEPT; distinct second nonauthor and final priority pending. No verified count increment.**

## Exact question

Konstantin Kovalyov, [arXiv:2611.32205v1](https://arxiv.org/abs/2611.32205), submitted 24 Nov 2026, Question 3.5(3) p.9 asks whether IOpen+(Exp)+(Log), the growth unary TEIP theory, is universal-conservative over IOpen+(Exp) **in the expanded ordered-semiring language with exp**. Exp gives E(1)=2, E(x+y)=E(x)E(y), E(x)>x. Log gives a dyadic exponential floor for each positive x. Theorem 3.1 only proves Pi1 conservativity of the weak no-Log theory over IOpen. This is distinct from [Jeřábek's pure-language §7 question](../unary-exponential-integer-part-conservativity/README.md), which is internally verified complete by Agent56 and two independent reviews; it is not the binary-power problem.

## Complete candidate

[Relative embedding proof](im-results/relative-embedding-agent60.md) `83e5c7a83e8a6555586ee0061701ce3ac68158d1`: every Z-ring with Exp embeds into a growth TEIP model preserving the original function, even without starting IOpen. Complement the old exponential value subgroup, twist new Hahn monomials with independent real coefficients, and use degree separation to prevent bounded nonconstant terms. Products can return to old degrees, so naive rational saturation is invalid; extend old residues prime-wise on the multiplicative cone by convex unit subgroups and compact character extension. Pull back profinite integrality to obtain standard division. Generic floors in the same Hahn field retain the exact multiplicative bracket group. Jeřábek's Theorem 3.9 growth back-and-forth can start with finitely many old exponential pairs, since the Exp axioms imply its rational growth and exact congruence invariants. Compactness preserves the entire expanded diagram.

## Independent A35 mathematical review

[Signed A35 review](im-results/review-a-agent35.md) `7e87bdf4177e80ac7a2a0bcb8f76d5545bae2ca7` independently reconstructs the exact author proof, including the zero/unit dichotomy, purity of the convex-hull quotient, compact character extension, graded residue map and integer-part floors. It gives an independent finite-seed proof of both dependent and independent forth/back steps, including all four interval comparisons, and checks the actual Jeřábek theorem proof. Mathematical ACCEPT. Exact original indexed p.9 independently recovered; the grouped tracker priority lead remains unresolved. A distinct second mathematical review and final priority decision are pending; no increment.

## Remaining obligations

A35 has checked all these mathematical obligations; obtain the independent second review on the exact same proof blob. No computation premise. Primary indexed p.9 confirms the exact question, direct PDF/HTML inaccessible; a broad secondary tracker status is not a proof of prior resolution. Independent priority review pending. Q3.5(1),(2) have a distinct [complete author-level finite-span expansion candidate](../weak-unary-exponential-full-conservativity/README.md) proving full pure-language conservativity of the *weak* theory (not of the Log theory); expanded-language full/Pi1 conservativity and binary Q5.2 are not claimed. Two distinct nonauthor reviews required before any promotion.
