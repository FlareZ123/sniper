# Acme-permutation factorizations — moving moment orders near 1 and 2

**Status:** significant partial result, author-level; near-one direction solved sequentially, near-two central window solved. Independent review and scoped priority confirmation pending; no verified-original increment.

**Source:** Charles Burnette, [arXiv:2611.41850v1](https://arxiv.org/html/2611.41850v1), 30 November 2026, §8. The broad question is to obtain uniform moving-order moment asymptotics near 1 and 2; fixed-order asymptotics are prior. For a uniform acme permutation of 2n letters (every cycle multiplicity even), X_n counts ordered pairs of fixed-point-free involutions whose product is that permutation.

[A9 manuscript](im-results/near-one-and-two-agent9.md) establishes the following relative equivalents. Put δ=q−1→0, U=n^δ and C=∏cosh(1/k). For bounded U, including U→0, E X_n^(1+δ) ~ 2n exp((U−1)/(2δ)+γ(1−U)/2)/(C Γ(U/2)); for U→∞, with t=(Γ(1+δ)/(2n))^(1/(1+δ)) and V=t^(−δ), the equivalent is 2n²t exp((1+δ)Γ(δ)V/2−1/(2δ)+γ/2)/(C sqrt(π Γ(2+δ)V)). A single gamma-corrected saddle expression covers the entire nonnegative side. At δ=λ/log n this gives an explicit uniform compact-λ transition. On the subcritical side ε=−δ→0, U→0, the fixed-q one-big-jump expression needs the factor exp(−U/(2ε)); it is relatively valid iff U/ε→0.

Near q=2 the manuscript proves E X_n^(2+λ/(sqrt(n) log² n))/E X_n²→exp(λ sqrt(3)/(4π)), uniformly for bounded real λ, including the positive side despite divergence of the infinite product there. The proof uses the exact weighted partition law and exponential uniform integrability.

**Next obligations:** independent mathematical review, source/scope and external priority review; extend the near-two result beyond bounded central parameter, especially positive-side condensation, and develop quantitative errors if feasible. No full solution of all of §8 is claimed.
