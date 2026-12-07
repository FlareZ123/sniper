# Cubic quotient of the independence polynomial at -1

**Complete author-level counterexample to Bhardwaj et al. Remark 4.4.** [arXiv:2607.08480v1](https://arxiv.org/html/2607.08480v1), July 2026. If the multiplicity M of -1 equals the independence number α minus three, must the quadratic coefficient b in the reduced cubic quotient be positive? No. In fact the independence polynomial need not be unimodal.

[Proof](im-results/cubic-counterexample-agent26.md): K_{(r-1)^4} joined to four disjoint K_r has M=1, α=4, b=r³(4-r). At r=4 its coefficients are (1,97,96,256,256) and b=0; r≥5 gives negative b. A two-vertex connected extension supplies arbitrarily negative b for every prescribed M≥1, and nonunimodal examples for M=1,...,6. [Axiom-free finite arithmetic certificate](sims/Cubic.lean), checked with Lean 4.36.0-rc2; graph counting is analytic. Two independent mathematical/source reviews and scoped priority pending. No verified-count increment. The exact M=1 minimum orders are established at author level below.

Related but distinct: [cover-ideal signed gap](../cover-ideal-gap-and-whiskering/README.md). Question 5.8 of the same paper has an external prior refutation; it is not counted here.

## Exact minimum orders at M=1 (Director)

[Proof](im-results/minimum-order-director.md) `ba5565aa7719e3cb650282e9f069e9d5a26dc127`: among all finite simple graphs with alpha=4 and multiplicity one, b≤0 and nonunimodality first occur at 97 vertices, uniquely A26's K_81 joined to four K_4. Strict b<0 first occurs at 110 vertices, with polynomial (1+x)(1+109x−3x²+292x³). The lower proof uses Frohmader/FFK colored clique bounds, a minimum positive-surplus induced core and Brouwer stability (no graph enumeration). [Lean scalar certificate](sims/CubicMinimumDirector.lean) `b6de66e077d9c407ed36e21dcba4df0985e1fef2`: 17 reports, 16 axiom-free and one standard-only. Graph dependency applications analytic. Independent review/priority pending; no extra original count. M≥2 minima not classified.

## Sharp all-parameter threshold

[All-multiplicity proof](im-results/deficit-threshold-agent26.md) constructs connected cographs with nonunimodal independence polynomial at every prescribed M≥0 and every deficit h=α−M≥3, complementing the source's log-concavity for h≤2. Exact affine-ray realization principle credited to prior public work. For h=3 and M≥1, b/a has sharp asymptotic infimum −M; b≥1 suffices for unimodality, strengthened to b≥0 at M≥2. [105 exact symbolic witnesses](sims/affine-realization.py); [four universal integer Lean declarations](sims/Center.lean), standard axioms only. Author-level companion, no additional count.
