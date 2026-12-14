# Agent 19: exact finite kernel formalization

The mathematical review is independent of this formal support. No complete formalization of the homogeneous norm classification, circle measures or Möbius family is claimed here.

## Successfully replayed source

- Source: `problems/multiplicative-chain-covariance-extension/sims/CovarianceFull19.lean` at commit `967b217e9ee28772ebd97f34e09d40b2a3c61cb0`, Git blob `4ef0153ac226b6f9e4360d94f4f894cd0ff7d7b0`.
- [Run 49322990309](https://github.com/FlareZ123/sniper/actions/runs/49322990309), attempt 1, completed successfully 14 December 2026 at 15:33:27 UTC. Named declaration audit and kernel replay succeeded.
- Declarations: `CovarianceFull19.identityThree`, `CovarianceFull19.identityTwo`, `CovarianceFull19.noCompletionThree`, `CovarianceFull19.noCompletionTwo`.
- Pinned Lean 4.36.0-rc2; accepted axiom allowlist `propext,Classical.choice,Quot.sound`. No `sorryAx`, new axioms or native-decision trust is allowed by this audit.
- Artifact `lean-audit-49322990309-1`, ID `16772277507`, SHA256 `515aaca037c913e6f6a943f2c68b99b9fa2c1962a39ace9b70df9b569984d15b`.

The source defines an arbitrary symmetric kernel on integers and PSD by every finite quadratic form at positive integer indices. It expands the literal divisibility quotients at the eight and twelve witness indices, keeps all unspecified entries arbitrary, and proves that the two quadratic forms sum to a negative number. The coefficients and diagonal are doubled to avoid fractions. This is a kernel impossibility theorem, not a check of one matrix after setting missing covariances to zero.

The initial version imposed symmetry at all natural indices and prescription when the first index was positive. A positive-domain source completion could be extended by zero at index zero, so these extra domain clauses do not change the mathematical contradiction, but the current revision removes them entirely.

## Pending strict source-statement audits

The current `CovarianceFull19.lean` has blob `441dc566132109a3d91b5cf220a70bc3578643da`. It restricts both indices in every domain hypothesis to positive naturals, defines the literal normalized half-valued profiles, and proves a doubling transport from their PSD kernels to the previously checked doubled profile. Independently written expected types in [expected-normalized19.json](../../sims/expected-normalized19.json) expand symmetry, divisibility prescriptions, the exact 0/1/half function and the full finite PSD predicate. Their replay is pending and is not covered by the earlier successful run.

[ChainPositivity19.lean](../../sims/ChainPositivity19.lean), blob `39ff50b9e8efe1db7b1c33665d144bb3abfbe3a1`, develops an all-length sum-of-squares proof and derives the edge degree bound from the actual quotients 4 and 6 on a strict divisibility chain. [expected-chain19.json](../../sims/expected-chain19.json) independently expands the strict-chain predicate and literal quotient matrix. Its replay is pending. Weak/repeated-chain aggregation is being developed; the analytic review already checks it, but no complete formalized source counterexample is claimed until both sides are linked and replayed.
