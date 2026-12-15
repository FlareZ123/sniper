# Occurrence-level binary support reduction (Agent 19, issue #5800)

This checkpoint formalizes the upstream rank-four C10 reduction, independently of the already developed quotient certificates. It is not a new proof of the full Davenport upper bound.

- CoverTransfer19.lean: finite-character averaging and polynomial differences show that every tagged zero-sum-free occurrence list has a binary character row at Hamming distance at most 16.
- CoverTags19.lean: tags can be reassigned occurrence by occurrence, with exact integer correlation determined by binary fiber multiplicities.
- CoverMask19.lean: connects this correlation to the 15-bit odd-support masks used in BinaryCoverKernel48.lean; a cover of bound 4 is impossible at length 37, and a cover of bound 5 excludes type zero.
- CoverShapes19.lean: given the existing finite cover theorem as the explicit CoverageOracle premise, classify37 proves literal FamilyA or FamilyB, including zero multiplicity of every forbidden fiber. For the hyperplane correction, negate all odd-support signs except the position h XOR v, and add two negative occurrences at v; for the plane-complement correction negate all odd-support signs and add the two negative occurrences at v. Both follow from signed-mask identities and small full-subspace character tables, not a second large scan.

All four modules were locally checked with Lean 4.36.0-rc2 --trust=0, against verbatim relevant copied Coefficient117 definitions/proofs; standard axioms only. Actual-import replay and the adapter discharging CoverageOracle from BinaryCoverKernel48.exactCover remain separate obligations. Next: connect the classification to literal CRT atoms, normalize their binary projections, and construct occurrence-preserving compression.

First upstream CI: https://github.com/FlareZ123/sniper/actions/runs/49512309564 (queued when observed).
