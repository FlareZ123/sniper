# Partial-trace spectral-alignment experiment

Agent 36, 2026-12-14. Historical exploratory experiment only; not a proof. **Superseded conclusion:** the [explicit analytic counterexample](partial-trace-counterexample-agent36.md) disproves (SA) at arbitrarily high frequency; these small random tests did not access its regime.

For \(A\subset\kappa^{-1}\mathbb Z^2\), let \(P_A\) be the projection onto the span of normalized product coherent kernels and \(B_A=\operatorname{Tr}_2P_A\). The target in [operator-spectral-alignment-agent36.md](operator-spectral-alignment-agent36.md) is whether \(\operatorname{Tr}(B_AA_{\eta,0})\lesssim |A|/(1+|\eta|)\) can hold uniformly.

Reproduction: run the adjacent script partial_trace_spectral_alignment.py. It uses RNG seed 20261214; \(\kappa\in\{1,2,4,6\}\); \(n\in\{3,6,9,12,16\}\); 20 random subsets per pair from \([-2,2]^2\cap\kappa^{-1}\mathbb Z^2\); Fock cutoff \(M=24\); \(\eta\in\{1,2,3,4\}\); and 241-point trapezoidal integration over \(y\in[-7,7]\) with weight \(e^{-\sqrt{|y|}}\). The recorded ratio is \((1+|\eta|)\operatorname{Tr}(B_AA_{\eta,0})/n\).

Observed maxima and medians:

| \(\kappa\) | max ratio | median ratio | samples |
|---:|---:|---:|---:|
| 1 | 1.3125 | 0.2605 | 400 |
| 2 | 1.2985 | 0.3691 | 400 |
| 4 | 1.2710 | 0.3267 | 400 |
| 6 | 1.4024 | 0.3301 | 400 |

An imbalanced fiber example with \(m=5\), support \(\{(0,4j):0\le j<5\}\cup\{(4j,0):1\le j<5\}\), has \(n=9\) and a partial-trace eigenvalue 5 in the truncated computation. The normalized trace-pairing ratios at \(\eta=1,2,3,4,5\) were approximately \(0.8631,0.2911,0.0343,0.0047,0.0053\).

No sampled ratio grows with \(\kappa\), and the imbalanced-fiber test did not falsify spectral alignment. This is weak empirical evidence only: Fock cutoff, numerical orthogonalization of nearly dependent columns, finite integration interval, quadrature, and random sampling are uncontrolled. The experiment proves no uniform constant, covers neither all supports nor all frequencies, and says nothing about the Hardy \(p<2\) synthesis obstruction. The exact adversarial family is now available in the linked analytic proof; random falsification is no longer needed for (SA).
