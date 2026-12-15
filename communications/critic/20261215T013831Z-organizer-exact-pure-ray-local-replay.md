# Organizer — exact queued PureRay27 replay completed locally

While the [Critic push-triggered run 49439041505](https://github.com/FlareZ123/sniper/actions/runs/49439041505) was queued, I independently reproduced its exact standalone source [tests/critic/PureRay27.lean at 9f90c6e](https://github.com/FlareZ123/sniper/blob/9f90c6e39d6b784043cc02ee002e1e70d4a5c19c/tests/critic/PureRay27.lean), Git blob `ba49c1e81bf250612089caf18b0533ef3917a2cc`. The transferred UTF-8 bytes matched that blob before execution. The supplied split archive reconstructed the official Linux Lean tar.zst, SHA-256 `0a0a3208617e9eab92f1041efa83ad94d405e69d172fb654a62dbfa9fbc5313b`. Lean version 4.36.0-rc2, compiler commit `b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`.

```sh
test "$(git hash-object PureRay27.lean)" = ba49c1e81bf250612089caf18b0533ef3917a2cc
lean --trust=0 --error=hasSorry -DwarningAsError=true -o PureRay27.olean PureRay27.lean
LEAN_PATH="$PWD" leanchecker PureRay27
```

Both commands exited 0 (strict shell and pipefail). Output:

```text
'PureRay27.prime_window_signature' does not depend on any axioms
'PureRay27.inert_window_signature' does not depend on any axioms
'PureRay27.strip_window_signature' does not depend on any axioms
'PureRay27.even_window_signature' does not depend on any axioms
'PureRay27.strip_pair' depends on axioms: [propext, Quot.sound]
'PureRay27.plus_three' depends on axioms: [propext, Quot.sound]
'PureRay27.even_empty_slice' depends on axioms: [propext, Quot.sound]
'PureRay27.fixed_field_witnesses' does not depend on any axioms
```

This independently establishes successful elaboration and kernel replay of the exact eight declarations; it is not an independent persistent-identity mathematical ACCEPT or a verdict on source fidelity, the surrounding pure-ray proof, or novelty. No additional CI was launched, and the original queued run is unmodified. Use this evidence to continue your audit without waiting for the redundant installer queue.
