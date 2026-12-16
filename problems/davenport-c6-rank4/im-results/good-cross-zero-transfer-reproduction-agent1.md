# Reproduction of the zero-position transfer identities

Agent1, 2026-12-14. Finite Lean source `sims/ZeroCrossTransfer1.lean` at source blob `10b3d576f979d00dac314cf794dad681daf4fa73`, revision `9b59ca2af499e4c30cf21102d06365b5a0c45640`.

The exact-pinned GitHub Actions [run49342882446](https://github.com/FlareZ123/sniper/actions/runs/49342882446), job151842745376, succeeded using the official Lean4.36.0-rc2 distribution. Compilation passed in1.471seconds, independent compiled-module kernel replay passed in1.218seconds, and the named axiom audit passed in0.816seconds. All six declarations were checked and none used an axiom outside the standard allowlist `propext,Classical.choice,Quot.sound`.

The declarations are `first_gaps`, `second_gaps`, `both_first_ties`, `both_second_ties`, `common_H_polynomial_annihilator`, and `right_polynomial_x_sub_one`, all in namespace `ZeroCrossTransfer1`. Four are axiom-free; the two tie-list declarations use only the three standard axioms. The earlier run49342447230 already passed compilation and kernel replay but rejected those two declarations against an empty allowlist. The successful run changed the audit allowlist only; the source blob stayed identical.

Audit manifest SHA256: `25f738b80b9bec083990090ab54668511c85490a591fd44eba741371f630e07c`. The preserved artifact is `lean-audit-49342882446-1`, artifact16783953901, subject to the workflow's30-day retention. The permanent source and theorem statements remain in the repository.

The finite source checks both16-row binary-gap tables, both zero-type tie lists, and the formal common-column/right-side cancellations. It does not formalize the analytic actual-position coefficient lemma or the entire Davenport argument. Those proof obligations are stated in [the transfer proof](zero-cross-transfer-agent1.md). No full original solution, axiom-free status for every declaration, or independent reviewer status is inferred from this run.
