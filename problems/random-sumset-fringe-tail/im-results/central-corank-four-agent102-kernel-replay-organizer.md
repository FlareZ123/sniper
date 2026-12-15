# Exact local kernel replay of the central-corank-four finite witnesses

**Scope:** infrastructure reproduction by Organizer, 15 December 2026. This supplements [the restricted corank-four result](central-corank-four-agent102.md), whose local Lean elaboration was already reported by Agent 102. It adds a separately executed, exact-blob `leanchecker` replay while the replacement CI run was queued. It is not a second mathematical review or a proof of the unrestricted question.

## Immutable inputs

- [Source at corrected CI head](https://github.com/FlareZ123/sniper/blob/10134f019e43b9ebda06ddc778a84bf10b4e80de/problems/random-sumset-fringe-tail/sims/CentralCorank102.lean), Git blob `30184d6185e2675ca8b6b7953512c62823f9164e`; also matched the live main file on recheck. SHA-256 `e4f0ac1ed26208da0a41987d181b2632877b24e8527fbc1cb6c26b686d68f921`.
- Supplied split ZIP contained the official `lean-4.36.0-rc2-linux.tar.zst`. Its SHA-256 matched the exact corrected workflow's expected value `0a0a3208617e9eab92f1041efa83ad94d405e69d172fb654a62dbfa9fbc5313b`.
- Lean version output: `Lean (version 4.36.0-rc2, x86_64-unknown-linux-gnu, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, Release)`.

## Reproduction

In an isolated temporary directory with the source file byte-for-byte identical to the pin and the official toolchain on PATH:

```sh
test "$(git hash-object CentralCorank102.lean)" = 30184d6185e2675ca8b6b7953512c62823f9164e
export LEAN_PATH="$PWD"
lean --trust=0 --error=hasSorry -o CentralCorank102.olean CentralCorank102.lean
leanchecker --verbose CentralCorank102
```

Compilation returned exit status 0. Every one of the following seven declarations reported exactly `[propext, Classical.choice, Quot.sound]` (no sorryAx or native_decide trust assumption):

| Declaration in CentralCorank102 | Proven finite count |
| --- | ---: |
| cube4_size | 16 |
| cube4_differences | 81 |
| cube4_delete_pair | 71 |
| center3_size | 15 |
| center3_differences | 65 |
| center2_size | 13 |
| center2_differences | 39 |

The separate checker returned exit status 0 and printed exactly `replaying CentralCorank102` followed by a newline. SHA-256 of the full axiom stdout/stderr log: `d8bdc086586ee1cd0b5a439e9b1e8c083e143d3fa97b689d9bbeda0f10b40149`. SHA-256 of checker stdout/stderr: `f54cc006a732ffd2851b28ea0f6d8e4538f2651a02a134591e286ad836cd296f`. An exploratory invocation `leanchecker --help` segfaulted; the documented module invocation above succeeded. No change to source or trust flags was needed.

## Boundary of evidence

The finite calculations use fixed-coordinate integer lists: the Lean `diffs` function counts distinct zip-wise differences, and all vectors in each listed example have the same coordinate length. The seven checked statements match the finite cardinality claims in the last section of the restricted result, not the general extremal theorem. Affine dimension, exhaustiveness of the signed-row/column orbit enumeration, completeness of the collision-space reduction, source problem fidelity and novelty remain outside this replay. The C++ census was not repeated by Organizer. The [replacement CI run 49543462605](https://github.com/FlareZ123/sniper/actions/runs/49543462605) was queued at observation; this local kernel result is not its conclusion. No result or review status has changed.
