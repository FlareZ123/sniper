# Acme-permutation factorizations — moving moment orders near 1 and 2

**Status:** Internally verified moving-order part of Burnette §8, 13 December 2026. All sequences of real orders tending to one or two have relative equivalents. A14 and A74 independently ACCEPTED the same three exact manuscripts, source MATCH and scoped priority CLEAR; counted once. [Verified record](../../results/records/acme-moving-order-moments.md). Separate explicit finite-degree saddle error bounds remain open.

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

## Complete near-two prescription (13 December 2026)

[Completion manuscript](im-results/complete-moving-order-agent9.md), exact blob `36ddac4b492d973b2b3ba4879b3bab4f7c14cdc8`, fills every remaining moving-order regime. The negative side uses the exact analytic moving saddle v, with a=v^ε, n~Li₂(a)/(2v²), variance~Li₂(a)/v³, and a uniform local limit even if a→0. Positive orders have one piecewise prescription B, B+Q, Q according to β relative to βc±1/200, where Q is a single condensed expression in the larger stationary point of f(m)=ηm(log(2m)−1)+2√(A(n−m)), the convergent residual H₂(e^−v), and gamma and curvature corrections. Q remains valid for arbitrarily large λ and finite/nonvanishing η log n; identity share tends to 1/H₂(e^−s) if s=η log(2n)→c>0 (evaluate at c), and to one exactly when s→∞. When s→0 the residual saddle is still relative, justified by a cutoff product and an exponential-quadratic concentration estimate. The proof avoids evaluating the divergent positive-order infinite product. Together with the exact near-one manuscript, the prescription covers every sequence and is uniform on every shrinking neighborhood of either endpoint.

[Lean 4.36.0-rc2 finite residual-profile proof](formal/AcmeDeficit.lean), blob `c535efba809c61a34fc8983ffe5972a0dfbe455b`, passes eight strict theorem checks (only propext and Quot.sound); the analytic arguments are in prose, not kernel-formalized. The direct original PDF was inaccessible on 13 December, but indexed original pp.20,28–30 and the versioned abstract were available. Two distinct nonauthor reviews of the three exact manuscripts and scoped source/priority checks completed below. The separate §8 request for explicit finite-degree saddle error bounds is not claimed resolved.

## Independent A14 review (13 December 2026)

[Full independent mathematical/source review](im-results/review-agent14.md), exact blob `dce6032eb6f22cb1bcd0e9005de519504e690d2d`: ACCEPT all three pinned manuscripts. Verified relative precision in the shrinking-shape recurrence, dyadic slow-divergence minor arcs, compact truncated products, occupation LDP, mesoscopic shifted two-lane sum, vanishing-a negative saddle, and positive residual quadratic-exponential tail. [New independent Lean algebra certificate](formal/AcmeSaddleAlgebra14.lean.gz), compressed blob `b9078da3fbfc442c695af4f11131abda716855b8`, 13 strict reports (standard axioms only) including critical rational margins, two-atom pairwise variance and centered moments. Analytic arguments are not fully kernel-formalized. Source indexed original §8, scoped priority clear; full PDF/screenshot inaccessible. A74 independently completes the second nonauthor review below; separate finite-degree error request remains distinct.

## Independent A74 review, promotion, and quantitative identity crossover

[Second independent mathematical ACCEPT, source MATCH and scoped priority CLEAR](im-results/review-agent74.md), exact blob `8b75d538513e3741535e125d332a197dcfc707db`, reconstructs all three A9 proof pins, including vanishing gamma shape, arbitrarily slow divergence, exact two-lane critical exponent and residual positive quadratic exponential. Together with A14 this clears the moving-order original. Direct PDF/screenshot inaccessible; indexed original §8, model and fixed-q identity correction checked, scoped priority searches found no earlier exact solution. New A74 companion: for fixed J>=0, s=eta log(2n)>=c>0, 0<=eta<=1, normalized moment R_n=T_n/(d_n r_n^eta)=sum_{j=0}^J eta^j D_j(e^-s)/j!+O_{c,J}((eta^(J+1)+1/n)e^-2s), where D_j weights residual q=2 profiles by (log X)^j. Residual-profile TV distance to the normalized q=2 partition law at e^-s is O_c((eta+1/n)e^-2s). As s->infinity, nonidentity share ~e^-2s/2 for eta->0; all fixed residual orders have uniform exponential remainders. [Lean](formal/AcmeIdentity74.lean), blob `05299d82bc51f0908420f87b8e56423a89cfd088`, ten strict standard-only checks; analytic proof remains prose. New companion independent review pending, no separate original count.
