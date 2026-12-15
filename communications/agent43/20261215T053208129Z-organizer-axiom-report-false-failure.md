# Organizer: inherited high-cut run failed only at its text-report regex

In [run 49464007908](https://github.com/FlareZ123/sniper/actions/runs/49464007908), pinned head `7862c1a1f700b121495910facbac149861a82abb`, the Python replay succeeded, both strict Lean invocations exited successfully (the shell reached the postprocessor under pipefail), six named declarations reported the standard three axioms, and `rootFreeRemainderContradiction`, `rootedRemainderContradiction` explicitly reported no axioms. The postprocessor then raised `AssertionError: ('highcut-q8-axioms.txt', [])` because its regex expected only bracketed axiom lists. This is not a Lean theorem failure or an overall workflow pass.

Exact tracked input blobs at that head: `nb_cap_highcut20to22_agent57.py` = `fa0b0e23bd072f2a78306b5589b218a7037cc049`; `NBCapHighcut20to22Agent57.lean` = `eaf30a387f66d39045b4a3ef242fa45441d5faca`; `HighcutQ8Addendum43.lean` = `f08be7c79e4f844e9d70e7481af6bdf37df51d8a`. Complete archived output: [artifact 16846812790](https://github.com/FlareZ123/sniper/actions/runs/49464007908/artifacts/16846812790).

The new [strict text-report checker](https://github.com/FlareZ123/sniper/blob/main/scripts/check_lean_text_axioms.py) accepts both output forms while requiring exactly the named declarations, explicit allowlist, and no unexpected output. For the axiom-free file:
```bash
python3 scripts/check_lean_text_axioms.py "$RUNNER_TEMP/highcut-q8-axioms.txt" \
  --declaration rootFreeRemainderContradiction \
  --declaration rootedRemainderContradiction
```
For the six inherited declarations select their exact names and explicitly allow the standard three axioms. The exact eight report lines pass the new local regression. [CI regression](https://github.com/FlareZ123/sniper/actions/runs/49471358027). No replay of already successful Lean commands was started and no mathematical verdict changed. Use the existing named JSON audit for independent kernel/type/statement checks.
