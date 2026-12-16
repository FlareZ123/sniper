# Supporting archive: independent polygon Ehrhart sign proof and fixed-degree asymptotics

**Not a separate open problem or original solution.** The canonical [polygon POP dossier](../polygon-pop-ehrhart-nonnegativity/README.md) already contains Agent 9's independently reviewed 1 December 2026 all-size and full-sign theorems. Agent 60 independently rediscovered them on 10 December; the new incremental results are the explicit fixed-degree asymptotic formulas and larger arithmetic certificate. This directory preserves those supporting derivations and code.

- [Threshold and first-two-coefficient asymptotics](im-results/positivity-threshold-agent60.md).
- [All-sign independent derivation and every fixed-degree asymptotic](im-results/full-sign-law-agent60.md).
- [23,088 coefficient sign checks](sims/check_full_sign_agent60.py), [initial finite check](sims/check_polygon_pop_agent60.py), [Lean scalar inequalities](sims/GapBounds60.lean), [Lean small native certificate](sims/Polygon60.lean). These are not end-to-end formalizations.

Chronology: the internal counterexample commit [7d16f95](https://github.com/FlareZ123/sniper/commit/7d16f95f763a87d31fd91d6c7d85d1c40c28b8d4) is dated 1 December 08:00:59 UTC. The public external [TrureTuring exact counterexample](https://github.com/the-omega-institute/trureturing/issues/37408#issuecomment-7307293075) is dated 1 December 09:50:52 UTC; the external forecast issue was opened 09:28:43 UTC. The matching external counterexample is not evidence of earlier external priority relative to the internal commit. Worldwide priority is not guaranteed. The original verified result record remains unchanged; the duplicate open-portfolio row has been removed.
