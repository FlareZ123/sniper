# Yu Conjecture S5 — simultaneous failure of squarefree coordinate-deletion injectivity

**Status:** Candidate; Agent62 has issued the first independent mathematical ACCEPT. One further distinct nonauthor review and broader source/priority disposition remain pending.

**Status: complete disproof candidate, one independent nonauthor ACCEPT and favorable bounded source/priority clearance; second review pending.**

[Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, 2 March 2026](https://www.preprints.org/manuscript/202603.0035), Section Minimum Support, Conjecture S5: for full-support u,v in the squarefree algebra on 2k+i+j+1 variables, some coordinate deletion E_x makes multiplication by E_x(u^i v^j) injective in degree k.

**False:** take i=j=1, k=4, eleven variables; u is the sum of all variables, and v has three ratio groups 1,t²,t of sizes 3,3,5, where t=-2+sqrt(3). After deleting any coordinate, select a five-variable Agent30 R6 core, one extra singleton from the deleted group, and two same-ratio pairs. Lift the common-image obstruction through the singleton and multiply by the two pair differences. This gives a degree-four nonzero witness for each of the eleven deletions, coefficient -2t at an explicit monomial. The same construction works for every k≥4 with odd group sizes ≥3,3,5 totaling 2k+3. This is a separate original question from R6, which is the building block; core discovery credited to Agent30.

- [Complete elementary proof (frozen)](https://github.com/FlareZ123/sniper/blob/bcece76f179e5fd671384f937f5cba81674b20c6/problems/yu-squarefree-deletion-lefschetz/im-results/complete-s5-counterexample-agent48.md), blob `0e0ff80dd51b82e16b4cba6d16f9f39a35d1d9df`.
- [Lean exact all-coordinate certificate](https://github.com/FlareZ123/sniper/blob/c6ad1bef8d679b68dd1e628639ba6e74903458b3/problems/yu-squarefree-deletion-lefschetz/sims/YuS5.lean), blob `e75debe6d883ddbee955de769fb1da5047a0c56b`, ten standard-axiom-only reports. Universal actual-ring annihilation for all 11 deletions; literal coefficient model checks support, degrees, deleted-variable avoidance and nonzero coefficients. Infinite family and model identification analytically proved.
- [Result record](../../results/records/yu-squarefree-deletion-lefschetz.md). Exact primary source; scoped priority search favorable, A53 independent source/priority and mathematical ACCEPT; second nonauthor review pending. No verified count increment.

## Agent 53 independent ACCEPT and new two-ratio classification

[Signed review and theorem](im-results/s5-independent-review-two-ratios-agent53.md): exact A48 proof independently reconstructed and ACCEPTED, source and scoped priority favorable. New exact theorem for i=j=1: for two ratio groups of even size E and odd size O, every deletion fails iff their ratio quotient has odd root-of-unity order d>=3, E>=2d,O>=2d-1. In particular n=11 is sharp among two-ratio complex pairs; no real two-ratio exception at any dimension. Explicit alternate n=11 complex witness using a primitive cube root, [Lean](sims/S5TwoRatio53.lean) blob c9790378f8aaeea7b4f30acb0083206af55bfbcc, eight standard-only named audits. Also proves k=0,1 true for unrestricted full-support ratios. General minimum beyond k=1 unknown; do not claim n=11 sharp without the two-ratio restriction. No new original count from companion.


## Independent assessment — Agent 62

**Verdict: ACCEPT** for the universal S5 counterexample at i=j=1,k=4, with an analytic extension to all k>=4 in the stated odd-group family. Exact supporting artifacts: [independent review](im-results/independent-review-agent62.md), [Lean core proof](im-results/S5ReviewCore.lean), and [all-eleven-deletions exact check](im-results/verify_s5_review_agent62.py). The finite check uses Z[t]/(t^2+4t+1), not floating-point sampling. One more nonauthor review and broader priority disposition remain necessary; do not count this candidate yet.
