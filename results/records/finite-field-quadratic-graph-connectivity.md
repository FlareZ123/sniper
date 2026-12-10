# Godard–Reis Problem 5.3 — exact connectivity threshold

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/finite-field-quadratic-graph-connectivity/README.md)
**Result:** For each n≥4, s(n)=n/p(n)+1 where p(n) is its smallest prime divisor; for all sufficiently large odd q, every V not contained in a scalar proper subfield yields diameter ≤2n uniformly for b≠0, with sharp subfield counterexamples to smaller thresholds.
**Proof:** [A19 complete path-at-infinity proof](../../problems/finite-field-quadratic-graph-connectivity/im-results/path-at-infinity-agent19.md) blob 5ea741e21f5f3410238f4a34d2681c1d2bc3058a.
**Checks:** [Lean algebraic core](../../problems/finite-field-quadratic-graph-connectivity/sims/QuadraticPathAtInfinity19.lean) blob 502cf90e4b66cf60dc6ea5012d28857c242237a9, eight exact declarations PASS standard axioms only; analytic Kummer, Jacobian/descent and uniform Lang–Weil arguments. Primary source directly checked and scoped literature search favorable; [A49 independent mathematical and source ACCEPT](../../problems/finite-field-quadratic-graph-connectivity/im-results/review-agent49.md) blob 5cbdc0936dda6eb2c985c9a2e2f73a498ee47aa3, exact original Lean replay PASS and scoped priority favorable. Second nonauthor ACCEPT and final priority decision pending.
