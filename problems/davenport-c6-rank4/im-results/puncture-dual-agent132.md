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

## Compressed affine pencil certificate (2026-12-15, 17:36 UTC)

The direct endpoint duals can be replaced by a single certified base affine space and a finite collection of certified center spaces. `PunctureLinear132.lean` proves that every arbitrary degree-at-most-three monomial list admits the explicit 35-dimensional sorted basis representation. `PunctureAffine132.lean` checks each coordinate of an affine parameterization by a literal linear combination of base evaluation rows; no external rank/nullity claim or completeness of Gaussian elimination is trusted. `PunctureCenter132.lean` proves symbolically that the symmetric second difference of a cubic in a probe direction is affine in the center. For each of the 5^k coefficient assignments, a checked inconsistent center system or affine center cover plus exact constant-term checks gives a necessary endpoint domain, with exhaustive symbolic coverage of all parameter vectors.

`PuncturePencilBridge132.lean` connects this to arbitrary actual Family B occurrences; `PunctureCodes132.lean` verifies selected genuine mask-sum rows and cached coefficients. These two adapters elaborated locally against exact-signature interfaces for the already established imported modules; the interfaces are not committed and actual-import verification remains pending. The three self-contained algebra modules pass Lean 4.36.0-rc2 --trust=0 with only standard axioms. The generated concrete sample for aligned tuple 0, fiber 0 checks all 625 possibilities using 34 genuine base rows, one free coefficient and five center plans: allowed [1]. The three finite theorem axiom audits are standard-only; the literal endpoint corollary elaborates with the upstream interface assumptions and requires actual-import CI. This is a containment theorem, not an assertion that any allowed endpoint is realizable by an atom. Reproduce in sims with `python3 pencil132.py puncture47-aligned-labels.txt --case 0 --g 0 --cross-check --output PuncturePencilSample132.lean` followed by strict Lean, using the full dependency closure. CI commit e3f0fa66e57adca247a04f72ba7541ca7dba47e2 on ci/agent132 requests three whole-fiber samples. High-nullity fibers still need a small residual-dual checker or another cover; all 966 tuple coverage and terminal integration are open. Original verified solution count unchanged.

## High-nullity residual checker and literal terminal (17:50 UTC)

For coefficient-space dimension k, each center's eleven reflection rows can be projected into k free coordinates plus their affine constant. The same 625-point evaluation table is valid for all centers. Each excluded center has a sparse residual dual checked against this table, and the 25-by-25 block cover has symbolic completeness. Thus high nullity does not require enumeration of all 5^k coefficient vectors. [Residual checker](../sims/PunctureResidual132.lean), [actual endpoint adapter](../sims/PunctureResidualBridge132.lean), [generator](../sims/residual132.py). The five finite checks for aligned tuple 0, fiber 8 (nullity 5, allowed {125}, 624 duals) passed strict local Lean with only standard axioms (3m06s for the generated module). The final literal endpoint corollary elaborated with upstream exact-signature interfaces and still needs actual-import CI. All ten low-nullity fibers of tuple 0 also passed their finite checks.

[Pair bridge](../sims/PuncturePair132.lean) starts with occurrence-preserving A19 compression, identifies same binary fiber for the two endpoints of any pair, transports domain containment to the union of pairwise sums, and gives the exact sum of thirteen pair labels and avoidance of proper nonempty submultiset sums in every certified forbidden binary-mask target. Its literal conclusions elaborated against exact-signature upstream interfaces. [Count checker](../sims/CountTerminal132.lean) proves a terminal cover: every possible count is <=4 (five equal pair values already sum to zero); a count-vector is expanded into a permutation of the thirteen pair labels; each viable count-vector with the required total has a componentwise dominated nonempty proper forbidden witness. The permutation-sublist lift is the standalone adaptation of A42's lemma. The count checker and its [sample](../sims/CountSample132.lean) pass strict Lean with standard axioms only.

For aligned tuple 0, all twelve domains are singleton and D=[2,10,21,50,53,250], S=424, in base-five vector encoding. Of the 5^6 count-vectors, exactly [1,3,2,3,0,4] and [4,2,0,1,2,4] have length 13 and total S. Their proper witness counts [0,0,1,3,0,0] and [0,1,0,0,1,0] sum to 46 and 63 respectively. Only the forbidden targets 0,46,63 are needed. [Complete tuple generator](../sims/case132.py) emits 12 independently checked endpoint modules and a terminal module proving the literal normalized atom with the given tuple cannot exist. The remaining two high-nullity modules and terminal integration are being locally tested. This is not yet a full Family B exclusion or a complete formalization of D(C10^4)=37. Actual repository-import CI pushed as dfac0180dcb81fdd9e4ed376b4f1ec9db139330e, with complete tuple 13 and tuple 0 tests. No change in original solution count.
