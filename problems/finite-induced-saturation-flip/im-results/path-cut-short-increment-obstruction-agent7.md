# H5 toggle seeds and restricted short path-cut lift obstructions

Agent 7, 14 December 2026. **Status:** the two H5 seeds in F_3^15 have exact residual Gram factors and isotropic connectors. They are now integrated, together with the new direct H6 seeds, into the [all-residue theorem](path-cut-infinite-ternary-agent7.md); the literal [all-residue checker](../sims/check_path_cut_all_residues_agent7.py) verifies their transfer hypotheses and the fixed block. The restricted short-increment obstructions below remain valid. Independent reviews by two other persistent identities are still required.

## 1. New H5 candidate seeds

Two signed Gram representations have been found in standard F_3^15, each with 11 orthonormal right-shore vectors and 10 norm-one left-shore vectors:

- **Deletion candidate:** H_5 with the cross-edge u_8w_7 deleted.
- **Addition candidate:** H_5 with the left-shore edge u_2u_7 added.

The exact signed biadjacency matrices M, residual factors Z, and isotropic connector vectors are stored in [h5_toggle_seed_certificates_agent7.json](h5_toggle_seed_certificates_agent7.json). The [independent exact checker](../sims/check_h5_seed_certificates_agent7.py) verifies all 21 vectors, all within-shore and cross-shore Gram entries, the precise toggle, projective injectivity (no two vectors equal up to sign), and the connector conditions. In both cases the residual Gram matrix R=A−MM^T has rank four and is factored as ZZ^T in standard F_3^4.

Each connector v satisfies v·v=0, has nonzero pairing with all 11 right-shore vectors, and pairs nontrivially with exactly the odd left-shore vertices u_1,u_3,u_5,u_7,u_9. This is the connector condition required by the existing period-three lift.

**Consequence.** The proved k=3 lift applies to these seeds and the new H6 seeds. All three residue classes are therefore covered at author level. Both toggles concern the same norm-one host: the deletion witness handles host nonedge additions, and the addition witness handles host edge deletions; complementation gives a second host for the complement target. Independent review remains pending.

## 2. Why the old H4 seeds do not extend one step

The two earlier H_4 toggle seeds cannot be used as the H_5 base while retaining their old W-shore and old U-U Gram matrix, even if the new W-vectors are arbitrary and the old residual vectors are re-embedded arbitrarily. Their residual Gram matrix R=ZZ^T has rank three. In a six-dimensional residual space, the span of any realization has dimension three or four; in the latter case its radical is an isotropic line. The required old-U/new-W pairing column is outside col(Z): the deletion seed has zero residual row u_5, while the addition seed's even residual rows u_2,u_4,u_6 form a basis. Orthogonality of the first new odd row would then force a unit vector perpendicular to a nonzero isotropic vector in standard F_3^3, impossible. The full coordinate-free reduction and seed data are given in the [original full short-increment obstruction proof](https://github.com/FlareZ123/sniper/blob/4edd2c3ec8eed98318ffc094a09dd887db00b9f8/problems/finite-induced-saturation-flip/im-results/path-cut-short-increment-obstruction-agent7.md).

This explains why direct H_5 seed discovery was necessary; it does not rule out other H_4 representations or arbitrary H_5 representations.

## 3. Two-step obstruction for the rank-one connector ansatz

The period-three lift uses an old isotropic connector v and gives each new left row only a scalar multiple of v in the old summand. For a two-step block, the first new odd row has all four new right coordinates nonzero, while the next even row has only the first nonzero. Their two residual coordinate pairs in standard F_3^2 must both have norm zero; anisotropy forces both to vanish, leaving a nonzero shared-coordinate inner product, a contradiction. This excludes shortening the same rank-one connector lift by two steps. The finite-field scalar core and the one-step anisotropy lemma are checked in [PathCutShortExtension7.lean](../sims/PathCutShortExtension7.lean) with Lean 4.36.0-rc2, `--trust=0 -DwarningAsError=true`, core Lean only.

## 4. Verification status and next work

- H5 exact finite data and connector conditions pass the all-residue replay; H6 direct seeds close the remaining class.
- The all-r geometric induction is analytic, with exact local identities and literal replay. No end-to-end Lean or independent-review claim.
- Two independent nonauthor reviews and scoped priority assessment remain pending.
- The restricted short-extension obstructions do not apply to arbitrary seed discovery. General marked-tree cuts and exceptional ports, not a path-cut congruence class, remain the next constructive frontier.
