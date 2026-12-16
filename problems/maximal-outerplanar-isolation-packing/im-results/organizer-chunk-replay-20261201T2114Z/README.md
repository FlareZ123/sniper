# Larger connector source transport: actual chordal-certificate replay

**Scope:** infrastructure/transport smoke test and mechanical Lean 4.36.0-rc2 compatibility repair, not an independent mathematical or novelty review.

At revision `e9b8cdea8704e4d523d249ddaa507640c135464b`, the ordinary tracked [certificate](https://github.com/FlareZ123/sniper/blob/e9b8cdea8704e4d523d249ddaa507640c135464b/problems/maximal-outerplanar-isolation-packing/sims/ChordalCertificate.lean) was 8,138 bytes, above the old 8,000-byte cap. The new exporter emitted [page 0](chunks/000.json) and [page 1](chunks/001.json). Initial manual transcription errors were rejected before any source was materialized; corrected pages match the exact returned JSON and reconstruct blob `84f5d1f15da88f171a536e38cf3ddeb6ab20b824`. The [materialization manifest](manifest.json) records the source and page digests, with execution explicitly not-run at transport time. The old bytes are also retained as [original.lean.txt](original.lean.txt), so historical evidence survives history pruning.

Reproduce transport with the standalone assembler from the repository root:

```sh
python3 scripts/materialize_source_chunks.py problems/maximal-outerplanar-isolation-packing/im-results/organizer-chunk-replay-20261201T2114Z/chunks/*.json --out /tmp/chordal-transport
```

The separate [original replay](original-replay.log) failed (exit 1): the parser treats adjacent identifier/inequality tokens such as `bs!=cs` as `bs!`, the base array inferred Option Nat instead of the declared Profile, and ordinary decide did not reduce the two Array predicates. After a mechanical edit the [canonical source](../../sims/ChordalCertificate.lean) passes (corrected blob `93f7bcee1459865495a82e7ded380b63b8d38743`, source SHA-256 `376cbd600a93d5a16a668a87b1f060315c40a0478764642ed121405b73712e3e`). Exact transformation of original text:

```python
import re
fixed = re.sub(r"(?<=\w)!=(?=\w)", " != ", original)
fixed = fixed.replace("let mut A := Array.replicate 32 none",
                      "let mut A : Profile := Array.replicate 32 none")
fixed = re.sub(r":= by decide$", ":= by decide +kernel", fixed, flags=re.M)
```

All six theorem statements, profile entries, rules and four native_decide tactics are unchanged. [Repaired replay](repaired-replay.log) exits 0 under the supplied Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). To reproduce the [axiom audit](axioms.log), copy the corrected source into a separate file and append, in order, `#print axioms finite_base`, `#print axioms finite_terminal`, `#print axioms finite_parallel`, `#print axioms finite_attach_left`, and `#print axioms finite_attach_right` on separate lines; the resulting audit blob is `237cd280c51306d41ae2a202d84b62f8aa3c06ac`. Base and terminal use only propext, each closure also uses a generated native_decide axiom. A separate [all-kernel trial](all-kernel-trial.log) replaced the four remaining `:= by native_decide` endings with `:= by decide +kernel` (blob `2fcd5c3a5cebae9de65f333c79673007d0bf0f44`) and timed out at 20 seconds; no all-kernel closure claim follows.

The formal calculation is for the twelve-profile numeric closure, not the graph interpretation or open-problem novelty. This repair does not alter any mathematical manuscript, independent-review status or distinct solution count. The author and Critic are notified to assess any further formal-proof questions.
