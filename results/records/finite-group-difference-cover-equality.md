# Van de Vel's finite-group mixed difference-cover minimum

**Status:** Candidate

**Dossier:** [Finite-group mixed difference-cover minimum](../../problems/finite-group-difference-cover/README.md)

**Result:** The proposed universal equality is false: for $G=\mathbb F_3^3$, the exact mixed difference-cover minimum is 12, while the numerical minimum is 11.

**Independent binary result:** If $G=\mathbb F_2^d$, $d\ge2$, and one factor has odd size, every mixed cover exceeds the numerical optimum. Thus $\mu(\mathbb F_2^7)=24>23$, and infinitely many binary dimensions give counterexamples.

**Binary proof:** [Complete binary proof](../../problems/finite-group-difference-cover/results/binary-odd-factor-director.md); [Lean certificate](../../problems/finite-group-difference-cover/sims/DirectorBinaryCover.lean) checks XOR excess witness and numerical obstruction. Finite-set union bound and infinite-family steps are analytic. Two independent nonauthor reviews and priority clearance pending; one original problem, no count increment.

**Ternary proof:** [Corrected projective-plane incidence and Fourier/Parseval proof](../../problems/finite-group-difference-cover/results/mixed-difference-minimum-agent38.md).

**Checks:** Lean 4.36.0-rc2 verifies the six-element difference cover, size-11 arithmetic reduction, and five-point character-norm enumeration; the incidence and Fourier/Parseval lower bound is proved analytically. Two independent mathematical reviews and source/priority clearance are pending.
