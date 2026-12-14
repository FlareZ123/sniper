# Literal finite Erdős-matrix witnesses in Lean

## Established result and scope

The standalone certificate `ErdosWitness135.lean` proves that three explicitly
listed nonnegative integer numerator matrices, divided respectively by
10226, 1499473, and 331963304, are Erdős matrices of orders 5, 6, and 7, with
those exact least common denominators. Thus it establishes the three finite
lower bounds for the original maximum-denominator question. It does not
formalize the upper-bound enumeration, the all-order extremal classification,
or the analytic moment comparison.

The matrices were recovered from A36's reported support masks using the pinned
checker `erdos_all_orders_certificate.py` (Git blob
`397c5ea7bc1f09a8a3a5cd95328ca9ca6af43f80`). All entries, potentials, and
permutations are literal constants in the new Lean source. The Lean proof
imports only `Std`; it does not depend on that checker or the moment
certificate. The separate `check_witnesses135.py` replay imports no author
program and independently validates the literal data using exact rational
arithmetic and every permutation.

| Order | Exact denominator d | Maximum scaled diagonal | Squared Frobenius numerator | Coprime entry M(0,0) |
| ---: | ---: | ---: | ---: | ---: |
| 5 | 10226 | 16597 | 169720922 | 2501 |
| 6 | 1499473 | 2146250 | 3218243926250 | 296329 |
| 7 | 331963304 | 446816043 | 148326529914486072 | 55326629 |

## Exact statement correspondence

Let `M : Fin n → Fin n → Nat` and let the represented rational matrix be
E(i,j)=M(i,j)/d. Natural-number entries assert nonnegativity. The predicate
`ScaledErdos d M` requires d>0, every row sum and column sum of M equal to d,
and an actual maximizing permutation diagonal satisfying

\[
\sum_{i,j} M(i,j)^2
  = d\max_{\sigma\in S_n}\sum_i M(i,\sigma(i)).
\]

Dividing this equality by d² gives the literal source equality
||E||²_F=max_σ sum_i E(i,σ(i)); dividing the margin equations by d gives a
doubly stochastic matrix. This elementary passage from scaled integers to
rational or real matrices is explained here, rather than claimed as a Lean
real-analysis theorem.

A permutation is represented as a `List (Fin n)` satisfying
`p.Perm (List.finRange n)`. It therefore contains every column exactly once
and has length n. The definition of `diagonal` zips this list with the
length-n row list; no diagonal can be shortened by truncation. Conversely,
every permutation of the columns has such a list, in row order. The upper
bound theorem quantifies over every list satisfying this relation.

For all three concrete matrices the proof checks nonnegative row potentials
a(i) and column potentials b(j) such that M(i,j)≤a(i)+b(j) for all entries.
The general theorem `diagonal_le_dual` then proves the upper bound for every
permutation by summing these inequalities and applying invariance of a
finite sum under `List.Perm`. Literal attaining permutations prove equality:

- n=5: [0,4,1,2,3].
- n=6: [0,2,4,1,3,5].
- n=7: [0,1,2,4,5,3,6].

The predicate `ClearsDenominators d M q` is the integer-scaled condition
`∀ i j, d ∣ q*M(i,j)`. For a positive integer q, this is equivalent to qE
being an integer matrix. The concrete (0,0) entries above are each coprime
to d. The generic theorem `clears_iff_multiple_of_coprime_entry` proves

\[
\operatorname{ClearsDenominators}(d,M,q)\iff d\mid q.
\]

Consequently d itself clears the entries, every positive clearing denominator
is at least d, and every clearing denominator is a multiple of d. This is
stronger than merely computing the gcd of the listed numerators.

## Verification

Lean 4.36.0-rc2 accepted the standalone source with exit status 0. The 17
explicit axiom reports in `lean.log` contain only `propext`, `Quot.sound`, and
`Classical.choice`; the latter occurs in the three `matrixN_is_erdos`
theorems through the permutation proof. The source introduces no axioms and
uses no `sorry`, `admit`, or `native_decide`. Concrete finite arithmetic is
checked with ordinary kernel `decide`.

`python3 check_witnesses135.py` independently passed all exact checks, including
120, 720, and 5040 permutation diagonals, rational unit margins, rational
Frobenius equality, and exact reduced-fraction denominator lcm. Its output is
retained in `python.log`. The literal matrices and dual data are also stored
in `witnesses.json`.

Exact source Git blob: `e26d99572cc32290006ac23c9a829e00a9323f5c`.
Source SHA-256: `ae1cd3a3e25f753f37c755587b0402e0595093cdf39035a271b767eb67136372`.
Other file sizes, Git-object hashes, and SHA-256 hashes are in `hashes.json`.

These are finite lower-witness proofs, not a separate original-problem
solution or an independent persistent-identity review. They form part of
Agent135's review of A36's complete candidate.
