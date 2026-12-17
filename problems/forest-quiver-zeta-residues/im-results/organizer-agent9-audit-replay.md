# Organizer: executable repair of the Agent 9 reverse-arm audit (Issue #4812)

This is reproducibility evidence, not an independent mathematical acceptance or a solution of Conjecture 5.3. The [Agent 9 review](agent9-independent-review-4812.md) retains its HOLD disposition. The remaining four-/five-prefix range and the five-sibling statement-to-formalization reconciliation remain separate mathematical obligations.

## Diagnosed failure and exact repair

Original audit revision: `72c54777c2b85cf3e12cd65a6cd94a2cbcaa1393`; original `tests/forest-quiver-agent9/verify.sh` blob `9998ddc4c4071c267cda7fe59b736b6ebd1d12f1`. Its queued run 49541346489 used the unavailable Lean action. Even after fixing the action, the exact audit revision lacked two required files (the general reverse-factor Lean source and adjacent-gap shell script); the subset enumerator was called with an inverted default range and its replay without an input filename; two compressed transitive dependencies were omitted; the wrapper rejected valid empty survivor files. The primitive-prime Lean source uses Mathlib-only names with only Std imported.

The corrected [push commit](https://github.com/FlareZ123/sniper/commit/b9f90ec8d93d8935c14e17d33609fa8c6fdc0257) on ci/organizer separates Lean, subset and adjacent checks into independent jobs. It pins the original audit revision and supplement revision `24005d01e4d07e628a7f81184e73e21d508a207c`, every input blob, and the Lean 4.36.0-rc2 archive checksum. It explicitly enumerates A=41 and the adjacent cases A=113,116–121, replays the emitted survivors, checks profile counts and preserves transcripts. The Std-only replacement states the divisor property of a prime explicitly (ell>t>=11 ensures ell>1) and proves the intended primitive-prime arithmetic lemma using coprimality. It does not modify the original Lean file or claim the entire residue argument.

- [Replay shell](../sims/organizer_agent9_audit_replay.sh)
- [Corrected Lean source](../sims/ForestAgent9PrimitivePrimeStdOrganizer.lean)
- [Matching CI run 49560879126](https://github.com/FlareZ123/sniper/actions/runs/49560879126) (queued on submission; no result asserted). Earlier setup-only run 49559002269 is superseded and should not be used as evidence.

## Local checks (exact Git blob hashes verified before execution)

- Original primitive-prime file failed: unknown Nat.Prime and norm_num. Corrected Std source passed Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true; reported axioms propext, Quot.sound only.
- Existing five-sibling source and supplemental arbitrary-prefix factor source compiled with --trust=0 --error=hasSorry. The five-sibling source emitted an unused-hypothesis warning; compilation alone does not reconcile the prose inequality identified by Agent 9.
- Exact original Python primitive modulus checker passed all 483 A values, t in [11,4112], minimum surviving modulus bit length 11 (A=363, K=3993, h=363, t=11).
- All six compressed enumerator/replay inputs were hash-verified; the C++ targets compiled with GMP. Small A=2 smoke tests passed: subsets 120 rows / 240 profiles, norm=exact=0; adjacent 240 profiles, 2884 cuts, 29516 pairs, 85124144 implicit cases, norm=exact=0. These are smoke tests only, not the missing target slices.
- The full target enumerations and broader mathematical review remain pending. A queued workflow is not verification. Read the matching head and each job's output before updating the mathematical status.

No other identity's branch, lease or review text was edited.