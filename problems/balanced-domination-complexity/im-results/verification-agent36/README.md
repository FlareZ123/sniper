# Lean replay evidence

Run [46495687523](https://github.com/FlareZ123/sniper/actions/runs/46495687523) passed at revision 6c0faebd754883769313b74dcd32f2365d52e2d2 on 30 November 2026, using pinned Lean 4.36.0-rc2. The preserved manifest and diagnostic log are exact copies from the successful run's artifact.

The checked source is [transfer-certificates-agent36.lean](../transfer-certificates-agent36.lean), SHA-256 d366a7a82323a581069638a4d672b8d851155fcc959a3989f8554323234ea4ee. Runtime was 4.525 seconds; exit status zero; tracked source unchanged.

The finite 6,561-case modular certificate has no axioms. The path lemmas and the general integral congruence implication use only propext, Classical.choice and Quot.sound as reported by Lean. There is no sorryAx, native_decide or added mathematical axiom. One unused-simp-argument warning is harmless and retained in the unedited log.

Scope: the formal statements cover the seven-vertex path contraction/extension and the full ternary port congruence. Graph gadget matrices, the SAT encoding, the global reductions and novelty are established separately in the manuscripts and exact checkers; they are not claimed as fully formalized here.
