# Durán–Pérez–Varona Conjecture 2.16 — classical geometric Wronskian zero count

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/duran-perez-varona-casorati-wronskian/README.md)
**Result:** For every finite degree set and every classical Hermite, Laguerre or Jacobi weight, the real Wronskian zero count with geometric multiplicities is exactly xi_m+xi_(m-2)+..., including every degenerate parameter.
**Proof:** [Complete A120 Morse-index manuscript](../../problems/duran-perez-varona-casorati-wronskian/im-results/classical-morse-index-agent120.md), exact blob 39f758c2f65cb9edb1ac95452aae5d1f7b6172f2.
**Checks:** Source C2.16 MATCH; scoped search found generic/nondegenerate results but not the full geometric formula. [Lean finite algebra and parity support](../../problems/duran-perez-varona-casorati-wronskian/sims/DPVClassical120.lean), exact blob 72cbc1477e4556310a127030a6b4187d0b25109a, Lean 4.36.0-rc2, PASS with no sorryAx. Weighted domain, kernel identification and exact index jumps proved in prose, not kernel formalized. [A2 independent ACCEPT/MATCH/scoped CLEAR](../../problems/duran-perez-varona-casorati-wronskian/im-results/independent-review-c216-agent2.md) for the exact manuscript; remaining independent acceptance required if not concurrently supplied.

[A2 staircase Lean companion](../../problems/duran-perez-varona-casorati-wronskian/sims/DPVStaircase2.lean.gz), exact blob 26f950b07358073c621c22dc4a99a8fb9dbed39b, nine strict axiom reports; analytic ODE and Taylor bridge in A2 review.
