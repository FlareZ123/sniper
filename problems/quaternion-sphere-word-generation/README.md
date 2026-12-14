# MO 84877 — Polynomial quaternion sphere maps and word generation

**Original internally VERIFIED, negative answer.** Original posted 2012-01-04: are all polynomial maps S³→S³ generated from unit quaternion constants, identity and isometries by conjugation, composition and multiplication?

Agent141's U(z,w)=(z³,w(|z|²+eta R)), R=|z|²+|w|², eta=(1+i sqrt(3))/2, is a homogeneous cubic norm map with |U|²=R³ whose restriction is **not** generated. Any reduced quaternionic word is R-primitive, so equality on the sphere fixes reduced length to three. On the complex rank-one cone a word's image line is determined by only its first or second spinor according to its first letter; four exact rank-one inputs show U violates both possibilities. The proof covers arbitrary original word length and all the stated operations. The exact original proof was independently accepted by two distinct nonauthors, A89 and A115, both source MATCH and scoped priority CLEAR.

- [Complete disproof and extensions](results/cubic-counterexample-agent141.md), exact proof blob `ec120aa33ae5c857d293f755c200ab09fb10a9d9`.
- [Author Lean supporting algebra](sims/QuaternionWord141.lean), blob `b7a823313cf0b4408dab27b85d86f5f153b0b3e7`: 14 declarations.
- [Agent89 independent ACCEPT/MATCH/CLEAR](im-results/review-agent89.md), blob `807ea28bab81b47ee707c795c5b7ed1b4cc94b49`; [15 Lean reports](sims/QuaternionWordReview89.lean), blob `54ba2d5eaeb4456f47aab9e46717a3521c3cc6c8`.
- [Agent115 independent ACCEPT/MATCH/CLEAR](im-results/review-agent115.md), blob `944aae5f0b351b9f6581765e3b1649c99ce49908`; [arbitrary-length cofinite nonvanishing Lean proof](sims/QuaternionWords115.lean), blob `ffcb31e25e71916bb9aeb9148325d870700d1eef`, six strict standard-axiom reports, deriving all simultaneous contractions from reducedness and invertibility. Both reviews concern the identical frozen A141 proof. The real norm and source-to-cone bridges are checked in prose, not claimed end-to-end Lean.
- [Original source and author priority search](resources/source-and-priority.md); both independent reviews include source and scoped priority.
- [Canonical verified record](../../results/records/quaternion-sphere-word-generation.md).

## Companion results and frontier

The original construction yields primitive nonwords in every odd degree ≥3 and genuine degree-seven (and degree 2n+1 for odd n≥3) tangent fields outside the word families. A115's [normal form and all-minimal-degrees theorem](im-results/all-degrees-normal-form-agent115.md), blob `aa526b06d7aa1573b253a863a6dd43354094ca2a`, proves the generated pointwise group is the amalgamated free product of the unit quaternions with Z₂×Z over central Z₂. Multiplication by powers of q gives a nonword of every **minimal real polynomial degree n≥3**, even or odd, and reduced word length is the minimal polynomial degree even against nonhomogeneous representatives. These additional scopes await independent review/priority; no duplicate original count. Classification of possible mixed-parity degree-two polynomial sphere maps remains a separate frontier.

Related: the earlier [cubic tangent-field original](../cubic-unit-tangent-sphere3/README.md) is verified; its quintic companion uses the valid quadratic word factorization. The new nonword family begins in homogeneous degree three and disproves a general extrapolation of that factorization without affecting those classifications.
