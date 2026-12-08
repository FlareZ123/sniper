# Acme-permutation factorizations — moving moment orders near 1 and 2

**Status:** significant partial results, author-level. All sequential orders near one solved; wider subcritical, macroscopic condensed, and shifted mesoscopic critical windows at two now have relative equivalents. Independent review and scoped priority confirmation pending; no verified-original increment.

**Source:** Charles Burnette, [arXiv:2611.41850v1](https://arxiv.org/html/2611.41850v1), 30 November 2026, §8. The broad question is to obtain uniform moving-order moment asymptotics near 1 and 2; fixed-order asymptotics are prior. For a uniform acme permutation of 2n letters (every cycle multiplicity even), X_n counts ordered pairs of fixed-point-free involutions whose product is that permutation.

## Near one

[A9 manuscript](im-results/near-one-and-two-agent9.md): put δ=q−1→0, U=n^δ and C=∏cosh(1/k). For bounded U, including U→0, E X_n^(1+δ) ~ 2n exp((U−1)/(2δ)+γ(1−U)/2)/(C Γ(U/2)); for U→∞, with t=(Γ(1+δ)/(2n))^(1/(1+δ)) and V=t^(−δ), the equivalent is 2n²t exp((1+δ)Γ(δ)V/2−1/(2δ)+γ/2)/(C sqrt(π Γ(2+δ)V)). A single gamma-corrected saddle expression covers the entire nonnegative side. At δ=λ/log n this gives an explicit uniform compact-λ transition. On the subcritical side ε=−δ→0, U→0, the fixed-q one-big-jump expression needs the factor exp(−U/(2ε)); it is relatively valid iff U/ε→0.

## Near two

[New condensation manuscript](im-results/condensation-transition-agent9.md) sets A=π²/12, t=√(A/n), L=log(1/t), η=q−2=λt/L. Uniformly compact λ<1/2,
\[
E X_n^{2+\eta}/E X_n^2\sim t^{-\lambda/2}\sqrt{\Gamma(1-\lambda)}
\exp(\lambda(1-\gamma-\log2)/2).
\]
This contains the previous narrower central equivalent: at η=μ/(√n log²n), the ratio tends to exp(μ√3/(4π)). Starting the partition product at fixed k≥K gives the analogous gamma ratio √(Γ(K−λ)/Γ(K)) for λ<K/2. The proof uses a truncated independent partition model and a uniform local limit, not the divergent positive-order product.

The full occupation LDP at q=2 has speed √n and rate 2√A(1−√(1−∑k x_k)) on x_k=m_k/n. The unnormalized moment's log divided by 2√(An) tends to 1 for λ≤1/2 and λ+1/(4λ) for λ>1/2; only the fixed-point bin has a macroscopic condensate, of mass 1−1/(4λ²). For compact λ>1/2 the exact continuous stationary point of ηm(log(2m)−1)+2√(A(n−m)) gives a relative Gaussian equivalent with explicit residual gamma prefactor.

The finite-size crossover is shifted: β=L(2λ−1)−λ log L near βc=1−log(4A)/2. The mesoscopic condensate has m₁~2n/L at coexistence, and the moment is relatively equivalent to the sum of a bulk term and an explicit condensate Gaussian term. At β→βc their ratio is √(2L)e^(−1/4)exp(Δ), with Δ the exact stationary exponent minus 2√(An). This gives a logistic mixture at the exact exponent crossover. [Floating coefficient diagnostic](sims/condensation_diagnostic9.py) supports the subcritical equivalent; no computational or Lean proof is claimed.

**Remaining obligations:** relative equivalents for other approaches to λ=1/2 and unbounded λ, especially η log n identity crossover and negative-side saddle; independent mathematical review and scoped priority. No complete resolution of all of §8 is claimed.
