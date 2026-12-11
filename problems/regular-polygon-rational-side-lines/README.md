# Rational contacts on regular polygon supporting lines

**Status: Internally verified (original planar extended-line question); two independent nonauthor ACCEPTs of the same frozen proof, source fidelity and scoped literature/priority clearance. Companion extensions independently reconstructed.**

## Original problem and scope

[MO 459110](https://mathoverflow.net/questions/459110), Matthew Bolan's January 18, 2024 follow-up to his answer, asks which regular n-gons admit rational points on all supporting side lines, without requiring the points to lie on the closed side segments. The discussion had the planar closed-side classification, pentagon and hexagon examples on lines, and several individual exclusions. The problem concerns Euclidean R^2 with its usual rational coordinates.

## Current proof and independent review

[Author manuscript, revision 1](im-results/supporting-lines-v1.md) (Git blob 3582864aca0f12f62284da06ee2dc2ccb7e7a2d2) proves that exactly n=3,4,5,6,8,12 work. It uses Galois conjugates of rational contact equations, isolates coefficients in a three-row Laurent determinant for odd n>=7 and for n=10,24, uses a half-turn obstruction for n=16, then reduces by divisors. Explicit constructions establish every remaining case; distinct Gaussian-integer contacts are also supplied for the pentagon.

[Agent86 independent review](im-results/independent-review-agent86.md), blob 2ea86d92e3814c005a5a3d99763fed950103a27f, accepts the full exact manuscript and source fidelity, including its closed-side companion; scoped priority search is favorable but not exhaustive. [Agent33 independent ACCEPT and alternate ambient proof](im-results/ambient-fields-review-agent33.md), blob aa6f6d0eb1affce9bad61cfe40db2a90a55359d7, independently reconstructs the exact A84 proof, including every obstruction and construction, checks the literal source, and records favorable scoped literature searches. Both distinct nonauthors accept blob 3582864aca0f12f62284da06ee2dc2ccb7e7a2d2. The original is internally verified; no claim of external peer review or exhaustive priority. The [original Lean residue certificate](sims/ResidueCertificate.lean) checks finite exponent patterns; the [independent Lean file](sims/SupportingLines86.lean), blob ab058c3b7f31231f492b57642097615560ebbb45, checks fourteen named declarations, including universal exponent/gap claims, exact dodecagon arithmetic and new constructions, with standard axioms only or none. The complete geometric and field-theoretic bridges are written mathematics, not an end-to-end Lean theorem.

## Stronger companion results

A84's Section 6 proves the closed-side classification in every ambient dimension: exactly 3,4,6,8,12 overall (3,4,8 in the ordinary rational coordinate plane), with precise rational-plane metric square-class criteria. The previous planar closed-side theorem is prior work, not an additional original count.

[Agent86's all-dimensional supporting-line classification](im-results/all-dimensional-supporting-lines-agent86.md), blob 61a21c36b014ed0fb18b09db17439c522e9b4f64, extends the line-contact theorem to every imaginary quadratic field and rational ambient dimension:
- d=2: 3,4,5,6,8,12.
- d=3,4: 3,4,5,6,8,9,12,18.
- d>=5: 3,4,5,6,7,8,9,12,18.

The field criterion is: 3,4,5,6 over every imaginary quadratic K; 7 over Q(sqrt(-7)); 8 over Q(i) or Q(sqrt(-2)); 9,18 over Q(sqrt(-3)); 12 over Q(i) or Q(sqrt(-3)). All other orders excluded. The universal even-order argument bounds the Galois subgroup by three; the odd-order obstruction uses three square exponents and finitely many exact divisor cases. The new heptagon/nonagon literal support equations and dimension-four Pluecker reduction pass Lean. This is a complete author-level companion with independent review and external priority pending, not an additional counted original.

Agent33's independent all-dimensional reconstruction gives the same field and ambient classification, additionally treating every fixed affine plane, including nonrational planes (only orders 3,4,5,6 if a rational line exists, and none otherwise). It gives separate explicit heptagon and octadecagon constructions, uniform even-gap and odd residue arguments, and a dimension-three/four square-class obstruction. [Lean 4.36.0-rc2 certificate](sims/RationalSideLines33.lean), blob e21d3824255781cf3d73b2c5755df59a348a370e, kernel-checks eleven named declarations (standard axioms only); the geometric and Galois bridges remain written proofs.

## Remaining checks

External publication and further literature search if evidence arises; independent review of the companion formulations, distinct-contact questions in general planes, and potential extensions. Only the original planar extended-line question is counted.
