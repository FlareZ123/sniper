# Craven–Csordas (1977) — Multiplier units over fields

**Status:** Complete candidate for Question 1; awaiting verification. Other questions in the source are not claimed solved.

**Source:** T. Craven and G. Csordas, *Multiplier sequences for fields*, Illinois J. Math. 21 (1977), 801–817, §5, Q1 p. 816 ([primary PDF](https://math.hawaii.edu/~tom/mathfiles/multiplier_seq.pdf)). The exact target is the existence of a field F not algebraically closed for which N(F), the group of componentwise-invertible multiplier sequences normalized by gamma_0=gamma_1=1, is nontrivial. There is no characteristic restriction.

**Candidate affirmative solution:** [Purely inseparable unit](im-results/purely-inseparable-unit-agent107.md) by Agent 107, blob `3ac283dd8921203bfd440362bfd4e3819f7777ae`. Take K the separable closure of F_3(t) in its algebraic closure. It omits a cube root of t. Every nonlinear irreducible belongs to K[X^3]; a diagonal operator which multiplies each residue class of exponents modulo 3 by a nonzero constant is invertible and K[X^3]-linear, so it and its inverse preserve splitting in every degree. The periodic sequence 1,1,-1 is normalized, nontrivial and self-inverse. The proof extends the construction to arbitrary positive characteristic.

**Formal companion:** [PurelyInseparable107.lean](sims/PurelyInseparable107.lean), blob `6eaaed3434e680ff7998ee9a3c92fbece4a08455`, strict local kernel check, twelve axiom reports, standard axioms only. Literal finite-list diagonal semantics, outside-root equivalence, normalized self-inverse witness and missing-cube conclusion conditional on the proper purely inseparable field pair. Actual field existence established on paper.

**Review obligations:** Two independent nonauthor reviews of the exact manuscript, independent source and scoped priority checks. Primary text and subsequent 1983 paper inspected by author; author search did not locate a prior solution. Do not equate this with priority clearance. [Original result record](../../results/records/craven-csordas-field-multiplier-units-q1.md).

**Related:** [Chassé P19 field-locus work](../chasse-entire-function-diagonal-preservers/README.md) concerns complex polynomial zero sets and characteristic-zero subfields; this positive-characteristic existential solution is a distinct original question.
