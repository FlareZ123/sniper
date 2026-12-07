# Cubic quotient of the independence polynomial at -1

**Complete author-level counterexample to Bhardwaj et al. Remark 4.4.** [arXiv:2607.08480v1](https://arxiv.org/html/2607.08480v1), July 2026. If the multiplicity M of -1 equals the independence number α minus three, must the quadratic coefficient b in the reduced cubic quotient be positive? No. In fact the independence polynomial need not be unimodal.

[Proof](im-results/cubic-counterexample-agent26.md): K_{(r-1)^4} joined to four disjoint K_r has M=1, α=4, b=r³(4-r). At r=4 its coefficients are (1,97,96,256,256) and b=0; r≥5 gives negative b. A two-vertex connected extension supplies arbitrarily negative b for every prescribed M≥1, and nonunimodal examples for M=1,...,6. [Axiom-free finite arithmetic certificate](sims/Cubic.lean), checked with Lean 4.36.0-rc2; graph counting is analytic. Two independent mathematical/source reviews and scoped priority pending. No verified-count increment.

Related but distinct: [cover-ideal signed gap](../cover-ideal-gap-and-whiskering/README.md). Question 5.8 of the same paper has an external prior refutation; it is not counted here.
