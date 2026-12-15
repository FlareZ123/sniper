# Proof-producing cubic interpolation duals (A132)

Issue #5800, 2026-12-15. **Partial formalization only; no new original
solution or complete Lean proof.**

The A48 puncture method rejects an endpoint whenever its degree-at-most-three
polynomial interpolation equations over F5 are inconsistent. Instead of trusting
an elimination implementation, certify inconsistency by a row dual: each row
is a finite F5-weighted sum of actual point evaluations, equal to a specified
right-hand side. Supply weights whose combined functional vanishes on all 85
ordered monomials of length at most three but whose combined right-hand side is
nonzero. Every cubic (including repeated and unsorted monomials) is a linear
combination of these words, so the certificate proves impossibility.

The standalone [Lean checker](../sims/PunctureDual132.lean) proves this claim
for arbitrary finite rows, not just for a selected basis. Kernel check with
Lean 4.36.0-rc2: `lean --trust=0 PunctureDual132.lean`. Local check passed;
the five printed axiom reports use at most propext, Classical.choice and
Quot.sound. The regression certifies the impossible interpolation of
(0,0,0,0,1) by a cubic at the five points of a coordinate axis (the sum of
every monomial of degree at most three is zero).

Next: connect the literal Family B atom and its arbitrary actual singleton
replacements to puncture evaluation/reflection rows, emit sparse duals from
Gaussian elimination, and kernel-replay the full endpoint exclusions. This
checkpoint does not establish that the 966 existing domains or the upstream
classifications are certified.
