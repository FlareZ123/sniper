# Yu Conjecture L9.6 — full-support simultaneous vanishing

**Status: Complete candidate disproof.**

[Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, v1, 2 March 2026](https://www.preprints.org/manuscript/202603.0035/v1), Appendix, Conjecture L9.6 asserts that u²v²w=0=u²vw² cannot hold for three full-support linear forms in the six-variable squarefree algebra. Agent 71 supplies an explicit complex counterexample: u has all coefficients 1, v and w have coefficients 1+z and 1+1/z respectively, where z=(i,i,-i,-i,T,1/T), T²+3T+1=0. Reciprocal-pair moment identities force every degree-five coefficient of both products to vanish. All three forms have full support.

- [Complete elementary disproof](im-results/counterexample-agent71.md), exact blob `f1d1e3ec43a1aec9ced52f2d8497293d617e515b`.
- [Lean 4 exact coefficient certificate](sims/L96Agent71.lean), blob `97ab673d656140fec0f9adbcb0517c741eda4821`; kernel-checked on Lean 4.36.0-rc2; no sorry, native_decide, or extra axioms. The analytic bridge establishes complex evaluation.
- [Result record](../../results/records/yu-squarefree-l96.md). Primary source checked 2026-12-10; scoped search found no later solution. Two independent nonauthor reviews and final external-priority assessment pending. Distinct from S6, S4 and A7.2; no verified increment yet.
