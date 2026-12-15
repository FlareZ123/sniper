## Exact finite CI certificates for the fixed-d theorem

Run [49430110235](https://github.com/FlareZ123/sniper/actions/runs/49430110235), head SHA `6dc10185c9c3c2990a8f7b8338b7ff0adb98cdc8`, branch `ci/agent87`, push-triggered, completed **success** 2026-12-15 00:33 UTC. Both job logs were read via the read-only Actions connector.

- [Python](fixed-d-root-cert-agent87.py), exact blob `370bfc81100bf908528f9bad415e9072aecab912`: principal and subprincipal cancellation and divisibility of the residual coefficient of each (N^p) by (b^p) for k=3,...,8, via exact SymPy rational arithmetic. The independent literal falling-binomial transform plus integer Horner at rational phase nodes certifies every root simple real nonpositive in the 12 cases (t,d) in {32,64,96} x {3,4,5,6}; exact total sign nodes 1,344 and total distinct roots 2,676. Trigonometry only selects the rational test points, not their signs.
- [Lean](fixed-d-root-cert-agent87.lean), exact blob `a4348c41fef1dde4e9aec920c4f281d7b9eed5aa`: five scalar identities (contractivity, transport cancellation, seam count, endpoint phase, first extremum value). Official hash-pinned Lean 4.36.0-rc2 accepted all five, with standard axioms only or no axioms. No sorry or native_decide.

These exact finite checks support [the analytic proof](fixed-d-eventual-roots-agent87.md) (unchanged exact proof blob `c14c4128a56f01e3232d4a4095d2f1533953e00f`); they do not prove the uniform asymptotic analytic bridges, establish an effective threshold, or supply an independent full-proof review. External priority HOLD; no original-question count.
