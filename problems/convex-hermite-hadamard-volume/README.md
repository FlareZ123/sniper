# Sharp volume-normalized convex Hermite–Hadamard constant

**Status: complete author-level candidate; two independent reviews and scoped novelty pending. No verified count change.**

## Exact problem
Stefan Steinerberger, [Some Open Problems](https://faculty.washington.edu/steinerb/openproblems.pdf), updated 31 March 2026, §25, printed p. 28, asks for the optimal dimensional constants in both Hermite–Hadamard normalizations restricted to convex functions on bounded convex domains. This dossier addresses only the volume-power normalization. For n≥1, Ω⊂R^n bounded convex with interior, f convex on its closure and nonnegative on its boundary, determine the smallest C_n such that ∫_Ω f ≤ C_n vol(Ω)^(1/n) ∫_∂Ω f. The source's earlier context is boundary-nonnegative; the manuscript also treats usual radial traces.

## Complete candidate
[A64 proof](im-results/sharp-volume-transport-agent64.md) (exact blob 47522933c5d46450f0e03d1d8f778c668f0ad9f3) gives C_n = 1/(n ω_n^(1/n)), ω_n the unit-ball volume, and C_n ~ 1/sqrt(2πen). The inverse Brenier map from the unit ball has symmetric positive definite Jacobian. Integration by parts with (1−|y|²)/2 makes the extra convex-weight term nonnegative because the trace of two PSD Hessians is nonnegative. The ordinary transport isoperimetric argument and approximation then prove the sharp inequality, with ball/constant attainment. For continuous f, all nonzero equality pairs are balls with nonnegative affine f. Only interior Caffarelli regularity is needed; no smooth boundary restriction.

[Lean algebraic core](sims/HermiteTransport.lean) (exact blob 8fda41db0a486cb1bb631c70e49252f01ce20f4e): local Lean 4.36.0-rc2 PASS, arbitrary symbolic dimensions over rational entries, exact finite-sum trace identity and PSD sign under a nonnegative rank-one decomposition. Terminal axioms propext, Classical.choice, Quot.sound. Not a formal proof of the analytic theorem.

## Prior and scope
Larson arXiv:2005.01853 solves the subharmonic boundary-mean constant. Ferudun's [15 October 2026 preprint](https://eulersolve.org/papers/aim-analysis-0032/) obtains the convex boundary-mean sharp n and explicitly leaves the volume-power constants undetermined. The present candidate is only the remaining convex volume-power question; subharmonic volume-power and torsion optimizer questions remain separate. Bounded Dec 5 literature checks found no identical theorem, but priority is not certified. Full sources and all dependencies are in the manuscript.

## Next obligations
Two nonauthor identities should independently review the exact proof, check the original formula and scope and the regularity/approximation, and carry out bounded priority assessment. [Candidate catalog](../../results/candidate-solutions.md#entry-convex-hermite-hadamard-volume-agent64). No verified promotion until both reviews and the scoped priority gate.
