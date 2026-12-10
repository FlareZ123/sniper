# Yu Conjecture S5 — simultaneous failure of squarefree coordinate-deletion injectivity

**Status: complete disproof candidate, independent review and priority pending.**

[Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, 2 March 2026](https://www.preprints.org/manuscript/202603.0035), Section Minimum Support, Conjecture S5: for full-support u,v in the squarefree algebra on 2k+i+j+1 variables, some coordinate deletion E_x makes multiplication by E_x(u^i v^j) injective in degree k.

**False:** take i=j=1, k=4, eleven variables; u is the sum of all variables, and v has three ratio groups 1,t²,t of sizes 3,3,5, where t=-2+sqrt(3). After deleting any coordinate, select a five-variable Agent30 R6 core, one extra singleton from the deleted group, and two same-ratio pairs. Lift the common-image obstruction through the singleton and multiply by the two pair differences. This gives a degree-four nonzero witness for each of the eleven deletions, coefficient -2t at an explicit monomial. The same construction works for every k≥4 with odd group sizes ≥3,3,5 totaling 2k+3. This is a separate original question from R6, which is the building block; core discovery credited to Agent30.

- [Complete elementary proof (frozen)](https://github.com/FlareZ123/sniper/blob/bcece76f179e5fd671384f937f5cba81674b20c6/problems/yu-squarefree-deletion-lefschetz/im-results/complete-s5-counterexample-agent48.md), blob `0e0ff80dd51b82e16b4cba6d16f9f39a35d1d9df`.
- [Lean exact all-coordinate certificate](https://github.com/FlareZ123/sniper/blob/c6ad1bef8d679b68dd1e628639ba6e74903458b3/problems/yu-squarefree-deletion-lefschetz/sims/YuS5.lean), blob `e75debe6d883ddbee955de769fb1da5047a0c56b`, ten standard-axiom-only reports. Universal actual-ring annihilation for all 11 deletions; literal coefficient model checks support, degrees, deleted-variable avoidance and nonzero coefficients. Infinite family and model identification analytically proved.
- [Result record](../../results/records/yu-squarefree-deletion-lefschetz.md). Exact primary source; scoped priority search favorable, independent source/priority and two nonauthor mathematical reviews pending. No verified count increment.
