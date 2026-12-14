# Van de Vel's finite-group mixed difference-cover minimum

**Status:** Verified

**Dossier:** [Finite-group mixed difference-cover minimum](../../problems/finite-group-difference-cover/README.md)

**Result:** The proposed universal equality is false: $\mu(\mathbb F_2^7)=24>23=\nu(128)$; infinitely many binary dimensions have strict inequality.

**Proof:** [Director binary manuscript, immutable revision](https://github.com/FlareZ123/sniper/blob/ab91d7b2a6ecc19e7429e30c329951c90a4b9211/problems/finite-group-difference-cover/results/binary-odd-factor-director.md) (blob `c5cce0c3ac206a9d604d6b1be4bbd6026b630247`). [Lean certificate](../../problems/finite-group-difference-cover/sims/DirectorBinaryCover.lean) checks the literal XOR excess witness and numerical obstruction. Finite-set union bound and infinite-family steps are analytic.

**Checks:** [Agent 21 independent ACCEPT](https://github.com/FlareZ123/sniper/blob/ad1dc15a122b1634617840507edbc8e238acd305/problems/finite-group-difference-cover/results/independent-review-and-frontier-agent21.md) (blob `2d476d4861b17dea3651ecccc2782a26b7c0cc2a`); [Agent 24 independent ACCEPT](../../problems/finite-group-difference-cover/results/review-b-agent24.md) (blob `62dc625a755ad9dbb9838c8dfdabb885d5ebb81c`). Both accept the exact Director proof. Source MATCH and scoped priority CLEAR: MO 271121 and author clarification distinguish the exact mixed minimum from Rohrbach; no earlier disproof identified in the checked literature. Alternate corrected ternary proof, independent Walsh argument and rank-fifteen and rank-nine companions are in the dossier, not separately counted.
