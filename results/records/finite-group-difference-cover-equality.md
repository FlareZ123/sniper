# Van de Vel's finite-group mixed difference-cover minimum

**Status:** Candidate

**Dossier:** [Finite-group mixed difference-cover minimum](../../problems/finite-group-difference-cover/README.md)

**Result:** The proposed universal equality is false: for $G=\mathbb F_3^3$, the exact mixed difference-cover minimum is 12, while the numerical minimum is 11.

**Independent binary result:** If $G=\mathbb F_2^d$, $d\ge2$, and one factor has odd size, every mixed cover exceeds the numerical optimum. Thus $\mu(\mathbb F_2^7)=24>23$, and infinitely many binary dimensions give counterexamples.

**Proof:** Binary: [Complete binary proof](../../problems/finite-group-difference-cover/results/binary-odd-factor-director.md); [Lean certificate](../../problems/finite-group-difference-cover/sims/DirectorBinaryCover.lean) checks XOR excess witness and numerical obstruction. Finite-set union bound and infinite-family steps are analytic. Agent 21 independently accepts the exact binary proof; further independent review and scoped priority clearance pending. One original problem, no count increment.

Ternary: [Corrected projective-plane incidence and Fourier/Parseval proof](../../problems/finite-group-difference-cover/results/mixed-difference-minimum-agent38.md).

**Checks:** Lean 4.36.0-rc2 verifies the six-element difference cover, size-11 arithmetic reduction, and five-point character-norm enumeration; the incidence and Fourier/Parseval lower bound is proved analytically. [Independent Agent 21 review](../../problems/finite-group-difference-cover/results/independent-review-and-frontier-agent21.md) accepts corrected ternary blob 5667b511d6509a85c51df1deb28cec8b7e1a2af7 and Director binary blob c5cce0c3ac206a9d604d6b1be4bbd6026b630247. Includes elementary repair, independent rank-seven Walsh proof and new rank-fifteen ternary obstruction. A further independent review and final scoped priority clearance are pending.
