# Lundow–Rosengren fixed-ratio monotonicity for (p,q)-binomial laws

**Status: complete author-level candidate; independent mathematical reviews A/B and scoped external priority pending.** Source: Lundow–Rosengren (2010), Section III after Algorithm p,q-Find, arXiv:1001.2903v1. For 1<=k<=floor(n/2), fixed r=A_(k-1)/A_k>0 and p>=q>0, the original asks whether the normalized probability P_k increases with q up to the diagonal p=q. The [complete proof](im-results/fixed-ratio-agent41.md) (exact blob `6fac0823466e5f0ca68cd8cd18e07e2c63e1c058`) establishes strict increase at every n>=4 and constancy for n=2,3. In fact all relative weights A_j/A_k decrease strictly except the two symmetric anchored layers. The key is strict concavity of the derivative of x coth(tx), proved by a positive exponential series; common-midpoint secant averages order the derivative of every consecutive log ratio. No assumptions on r or whether k is a mode.

The same proof determines the exact interval of attainable P_k at fixed r, proves injectivity of fitting modulo p,q symmetry, and supplies explicit one-dimensional inversion. It also shows both original fixed-point updates are used in the wrong branches: (31) near the diagonal converges to the extraneous equal-parameter root, while (32) at its prescribed zero start can have negative radicand. Exchanging the updates gives monotone convergence. These are companion results, not separate original count.

- [Complete analytic manuscript](im-results/fixed-ratio-agent41.md).
- [Lean integer coefficient and counterexample checks](sims/FixedRatio41.lean): six declarations, five axiom-free and one standard propext/Quot.sound; local Lean 4.36.0-rc2 accepted. Does not formalize the analytic proof.
- [Original source and scoped priority](resources/source-and-priority.md): 2012 Su–Wang solved the separate bimodality conjecture; 2024–2026 transition/complex-ratio literature not shown to settle the fitting assertion. Full latest article/primary PDF screenshot unavailable, so independent priority remains open.
- [Candidate record](../../results/records/lundow-rosengren-fixed-ratio.md).

Next: independent mathematical reconstructions and source/priority decisions. No claim that the Ising model itself is solved.
