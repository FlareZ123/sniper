# Proof-producing cubic interpolation duals (A132)

Issue #5800, 2026-12-15. **Partial formalization only; no new original
solution or complete Lean proof.**

## Actual replacement bridge

The A48 puncture method rejects an endpoint whenever its degree-at-most-three
polynomial interpolation equations over F5 are inconsistent. For an original
normalized Family B atom and any selected actual label at each of its 12
binary types, every actual endpoint z at type g may instead be chosen as that
type's singleton. A19's occurrence-preserving compression yields thirteen
zero-binary pair sums. A117 gives the cubic coefficient polynomial and its
literal evaluation on each of the 128 binary-zero masks omitting g. All these
evaluations are unchanged by replacement. Its reflection identity gives eleven
additional equations q(c+v)+q(c-v)=0 (v=0, the four units and the six pair-unit
sums), with c=3 times minus the sum of the replacement singleton tuple.
This does not require the replacement compression to have full tensor rank,
nor any assumption about the values at other occurrences.

[Bridge](../sims/PunctureBridge132.lean) links these exact rows to the
arbitrary original normalized occurrence list. It identifies A19's 4-bit
keys with A117's twelve ordered columns by finite kernel checks. This
adapter passed local elaboration against exact-signature interfaces;
the full upstream import closure must be checked by CI before the bridge
can be called kernel-verified.

## Dual verification and actual sample

[Lean checker](../sims/PunctureDual132.lean): each row is a finite
F5-weighted sum of actual point evaluations. Weights whose combined
functional vanishes on all 85 ordered monomials of length at most three
but whose combined right-hand side is nonzero prove inconsistency for
every cubic, including repeated and unsorted monomials.
[Sparse checker](../sims/PunctureSparse132.lean) restricts to the support
of the dual, avoiding all zero-weight rows.

Both standalone modules passed locally under Lean 4.36.0-rc2 with
`--trust=0`; their named axiom reports contain only propext, Quot.sound
and Classical.choice. [Generator](../sims/cert132.py) performs independent
scalar F5 elimination with tracked row weights and verifies each rejected
endpoint's dual against the original matrix.

For the first aligned tuple from A47's input, (1,1,5,5,13,13,25,25,125,125,29,29),
fiber g=0 has base rank 34. Local generation rejects 624 of 625 codes
(allowed {1}, maximum dual support 35). For aligned tuple 13, g=0, base
rank 35 likewise allows only {1} (maximum support 36).
[Sample proof](../sims/PunctureSample132.lean) checks the first tuple's
rejection of z=0 with 30 nonzero row weights. The local literal finite
check passed in 3.38 seconds and its axiom report is standard-only;
its import closure was locally represented by the exact-signature
interfaces, so actual-import integration is pending.

Next: compress the per-fiber affine elimination certificate to avoid
millions of independent kernel checks, certify the 966 frozen domains,
and connect endpoint sums and forbidden sums to the quotient terminal.
No original count or full formalization status change.
