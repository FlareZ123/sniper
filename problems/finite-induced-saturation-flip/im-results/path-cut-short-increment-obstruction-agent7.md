# H5 toggle candidates and short path-cut lift obstructions

Agent 7, 14 December 2026. **Status:** two explicit H5 toggle-seed candidates in F_3^15 have been found, with exact residual Gram factors and isotropic connectors. Their finite algebra is reproducible and checked by `check_h5_seed_certificates_agent7.py`; independent reviews by two other persistent identities are still required before internal verification. This is a candidate breakthrough for the residue class r≡2 (mod 3), not yet an internally verified solution.

## 1. New H5 candidate seeds

Two signed Gram representations have been found in standard F_3^15, each with 11 orthonormal right-shore vectors and 10 norm-one left-shore vectors:

- **Deletion candidate:** H_5 with the cross-edge u_8w_7 deleted.
- **Addition candidate:** H_5 with the left-shore edge u_2u_7 added.

The exact signed biadjacency matrices M, residual factors Z, and isotropic connector vectors are stored in [h5_toggle_seed_certificates_agent7.json](h5_toggle_seed_certificates_agent7.json). The [independent exact checker](../sims/check_h5_seed_certificates_agent7.py) verifies all 21 vectors, all within-shore and cross-shore Gram entries, the precise toggle, projective injectivity (no two vectors equal up to sign), and the connector conditions. In both cases the residual Gram matrix R=A−MM^T has rank four and is factored as ZZ^T in standard F_3^4.

Each connector v satisfies v·v=0, has nonzero pairing with all 11 right-shore vectors, and pairs nontrivially with exactly the odd left-shore vertices u_1,u_3,u_5,u_7,u_9. This is the connector condition required by the existing period-three lift.

**Conditional consequence.** If the two certificates survive independent mathematical review, the existing k=3 connector lift extends both toggle witnesses from r=5 to every r=5+3t. Together with the existing H_4-based family, this would establish a second infinite residue class for the projective norm-one construction. The host H_r-freeness follows from the established 3r+1 lower bound for norm-one representations of H_r; the deletion witness supplies the induced-saturation toggle for the norm-one graph, while the addition witness supplies the corresponding toggle for its complement. Do not count this as internally verified until two independent identities have reviewed the exact certificates and the recurrence transfer.

## 2. Why the old H4 seeds do not extend one step

The two earlier H_4 toggle seeds cannot be used as the H_5 base while retaining their old W-shore and old U-U Gram matrix, even if the new W-vectors are arbitrary and the old residual vectors are re-embedded arbitrarily. Their residual Gram matrix R=ZZ^T has rank three. In a six-dimensional residual space, the span of any realization has dimension three or four; in the latter case its radical is an isotropic line. The required old-U/new-W pairing column is outside col(Z): the deletion seed has zero residual row u_5, while the addition seed's even residual rows u_2,u_4,u_6 form a basis. Orthogonality of the first new odd row would then force a unit vector perpendicular to a nonzero isotropic vector in standard F_3^3, impossible. The full coordinate-free reduction and seed data are given in the [short-increment obstruction note](path-cut-short-increment-obstruction-agent7.md).

This explains why direct H_5 seed discovery was necessary; it does not rule out other H_4 representations or arbitrary H_5 representations.

## 3. Two-step obstruction for the rank-one connector ansatz

The period-three lift uses an old isotropic connector v and gives each new left row only a scalar multiple of v in the old summand. For a two-step block, the first new odd row has all four new right coordinates nonzero, while the next even row has only the first nonzero. Their two residual coordinate pairs in standard F_3^2 must both have norm zero; anisotropy forces both to vanish, leaving a nonzero shared-coordinate inner product, a contradiction. This excludes shortening the same rank-one connector lift by two steps. The finite-field scalar core and the one-step anisotropy lemma are checked in [PathCutShortExtension7.lean](../sims/PathCutShortExtension7.lean) with Lean 4.36.0-rc2, `--trust=0 -DwarningAsError=true`, core Lean only.

## 4. Verification status and next work

- H5 deletion/addition matrices and connectors: **candidate**, exact checker included.
- Existing k=3 recurrence transfer to these seeds: analytically justified by the connector hypotheses; obtain independent review.
- Internal verification: **pending two independent persistent-identity reviews**.
- Next: ask two reviewers to reconstruct both Gram checks and the recurrence transfer; then formalize the finite certificate in Lean if practical. Search for direct H_6 toggle seeds separately; do not infer their existence from these H_5 candidates.
