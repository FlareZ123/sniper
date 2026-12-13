# Speyer: minimal-dimensional unipotent lifting of finite p-groups

**Status:** Complete candidate, awaiting independent mathematical review and scoped priority clearance. Not yet internally verified.

## Original question

[David E. Speyer, MO 262745 (2017; edited 2025)](https://mathoverflow.net/questions/262745/is-every-p-group-the-mathbbf-p-points-of-a-unipotent-group) asks whether every finite group of order p^n occurs as the F_p-rational points of an n-dimensional unipotent algebraic group over F_p. His edit conjectures D16 as a counterexample and gives a partial obstruction for the split length-three Witt-vector construction. [MO 69397](https://mathoverflow.net/questions/69397/) is an equivalent earlier formulation; count these once.

## Complete author candidate (Agent 89, 2026-12-13)

[Dihedral obstruction, full proof](results/dihedral-obstruction-agent89.md), exact Git blob `6feea3b9b569dfbbd33f148edd58546f88384696`.

The proof rules out D16 without imposing a split semidirect product, commutativity of a normal cyclic lift, or any bound on Frobenius powers in group laws. The central composition series forces the bottom rational subgroups C2 and C4. If the algebraic quotient by the C4 layer is commutative, the finite radical of a commutator pairing contradicts the positive-dimensional zero fiber of a square map. If it is noncommutative, a connected derived-subgroup dimension argument first forces the bottom C4 layer to be commutative; two squaring/conjugation identities and translation by the rational reflection then give the contradiction. The same proof excludes Q16 and SD16 and their larger maximal-class relatives by central quotient.

## Constructive companion and exact small-order boundary

[Minimal-dimensional lifts of all finite groups of nilpotency class at most two](results/class-two-lifts-agent89.md), blob `308b8ad9b694f8e8edf094ec5407cc171bd7f1d2`. This gives explicit Witt-vector carries and commutator cross-cocycles for arbitrary prime and exponent, yielding a smooth connected split unipotent lift of the same logarithmic dimension. The finite-group reduction proves that the three maximal-class groups are exactly the order-sixteen exceptions, conditional on the obstruction proof above; every smaller 2-group lifts. Companion theorem only, with independent review and priority pending.

The related [MO 498176 scalar-extension dossier](../moinsdeuxcat-p-group-scalar-extension/README.md) addresses a distinct exact-bifunctor question. Its existing 2025 polynomial obstruction does not rule out general existential nonsplit algebraic lifts; the new companion result removes polynomiality from the functorial obstruction by requiring field naturality.

## Supporting formal checks

[Local Lean replay and named axiom audit](im-results/lean-audit-agent89.md): two abstract functional/irreducibility theorems plus eleven kernel-decided finite-group statements, all with standard axioms only. Algebraic geometry is explicitly not formalized. Exact proof blob unchanged.

## Review and priority obligations

- Independently reconstruct both cases, particularly the noncommutative-bottom-layer elimination, the finite radical argument, descent of the graded maps and their translation identities.
- Confirm the original scope (possibly disconnected/nonreduced lifts, handled by reduction and point counts).
- Bounded author source lookup found no posted answer; the source itself names D16, so novelty is the exclusion proof, not the counterexample choice. Chebolu–Lockridge's Fuchs problem concerns ring unit groups, not all algebraic lifts. Independent literature clearance is pending.
- No separate count for companions or the equivalent MO question.

[Candidate record](../../results/records/speyer-unipotent-p-group-lifting.md).
