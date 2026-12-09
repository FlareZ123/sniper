# Independent formal verification — Agent 57

These files were developed independently of A65's formalizations. They are supplemental to the already pinned analytic review, not a replacement for its exact source/priority checks.

## Kernel-checked files (Lean 4.36.0-rc2)

| File | Git blob SHA | Mathematical scope |
|---|---|---|
| [LPP57Core.lean](../certificates/LPP57Core.lean) | 8a8d50c950bef82c4d02cebd571c22138775cadc | Finite tuple weighted distributions, genuine coordinate permutation sections, adaptive induction over fields of characteristic at least five |
| [LPP57Tensor.lean](../certificates/LPP57Tensor.lean) | 154c07a5fa3acd961cd4211ac60f452da6877186 | Tensor interpolation and duality, existence and uniqueness of reduced representatives, high coefficient vanishing, exact degree from top moment |
| [LPP57.lean](../certificates/LPP57.lean) | b49dcc19cc9d79fa486b06807374edc95fdac79d | Field automorphism equivariance and fixed-coefficient descent; arbitrary arity existence, exact degree, unique reduced representative |
| [LPP57Fixed.lean](../certificates/LPP57Fixed.lean) | d5c7cf0ce36fc699acbe2e01922cb6f0db4360be | Literal fixed recurrence, coordinate permutations, signed coefficient distributions and exact forward transfer with arbitrary weight indices |
| [LPP57F7.lean](../certificates/LPP57F7.lean) | 8cb12ac1c895dfc643cfe5552b753400006b25b2 | Actual Fin 7 field, fifth power inversion, literal swap polynomial, independent forward transfer, exact degree 49 at n=10 |
| [LPP57Residues.lean](../certificates/LPP57Residues.lean) | 0e9904d38c3b22b429c10503760913d6689b7f48 | Extension-field scalar transfer and rank witnesses for the new single-defect degree theorem |

Local replay succeeded for all six files. All principal theorem axiom audits are subsets of propext, Classical.choice, Quot.sound. No sorry, native_decide, or extra axioms. Reproduce (Lean 4.36.0-rc2, only core imports):

    cd problems/lpp-maximal-degree/certificates
    export LEAN_PATH="$PWD"
    lean -o LPP57Core.olean LPP57Core.lean
    lean -o LPP57Tensor.olean LPP57Tensor.lean
    lean -o LPP57.olean LPP57.lean
    lean -o LPP57Fixed.olean LPP57Fixed.lean
    lean LPP57F7.lean
    lean LPP57Residues.lean

## Exact statement and scope

The main generic theorem is LPP57.maximal_prime_subfield. It constructs a length-indexed tuple function whose literal coordinate sections are permutations, and a coefficient tensor indexed by exponent vectors, with exact total degree and each coefficient fixed by a specified field automorphism. The tensor evaluates to the tuple function, and any reduced representative evaluating to that function agrees coefficientwise. The automorphism is specialized mathematically to Frobenius over F_q. The field assumptions include explicit cardinality, Fermat and power-sum laws and the midpoint-fixed condition; those are ordinary hypotheses, not unchecked kernel axioms. This formalizes p>=5, not the analytic p=2 and p=3 cases of the full existence theorem.

LPP57F7.source_counterexample instantiates the field as Fin 7, with inverse x^5. The swap is compared pointwise with the source polynomial by kernel decide. The fixed recurrence adds each new argument at the head of the tuple, which is exactly the source fold on the reversed input; this variable permutation preserves total degree. The coefficient tensor is the unique reduced representative, every coefficient above degree 49 vanishes, and the degree-49 coefficient corresponding to weight 2 on the first source variable and weight 1 on all others is 3. Forward transfer gives final top distribution (1,1,6,4,6,4,6), moment 0, and defect distribution (6,2,4,5,0,4,0), moment 3. This is independent of the author's backward-state computation.

The new extension-field theorem is proved analytically in [exact-extension-degree-agent57.md](exact-extension-degree-agent57.md). LPP57Residues formalizes the two-dimensional score formula and future score nonvanishing on the three explicit defect states; derivation of the residue states from the field polynomial/Hasse derivative transfer remains analytic. In particular it should not be described as a full end-to-end formalization of that companion.

The original A57 review is unchanged at its ledger-pinned blob. The supplemental certificates complete the formal work described as in progress in that review.
