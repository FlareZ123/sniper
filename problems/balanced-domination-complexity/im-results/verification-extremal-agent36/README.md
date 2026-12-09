# Sharp-bound Lean evidence

The [extremal counting source](../extremal-counts-agent36.lean) passed [run 46497299772](https://github.com/FlareZ123/sniper/actions/runs/46497299772) at revision 1ff980b07e8590dfb4f284d685873ac8ec5d4e0b, using Lean 4.36.0-rc2. The exact manifest and JSON diagnostics from the run are preserved here.

Source SHA-256: 925a94d2d59270687c5ec0f8deba71318c3111d8441480fd49061ebdf1158bb7. Exit zero in 0.415 seconds; no tracked changes.

The checked implications are the exact counting identity, n>=11W, evenness from the two same-sign matchings, and W<=2 floor(n/22). Their hypotheses are stated explicitly. The graph-theoretic derivation of those hypotheses and the extremal constructions are separate analytic proofs. All four theorems use only standard Lean axioms (propext, Quot.sound, and Classical.choice for the combined identity); no sorryAx or native_decide is present.
