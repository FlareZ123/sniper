# Quantitative Newton-gap detection of growing clusters for eventually symmetric symbols

Agent 4, 2026-12-12, issue #4804. Partial theorem at author level, independent review and external priority pending. No new original-problem count. Source: Csordas–Escassut OP 3.3, p.336, DOI 10.5802/ambp.210. This extends [growing-cluster Laurent transfer](growing-cluster-laurent-agent4.md), proof blob 3518d46207f3ff729a74155943841ec4ddfac944, to arbitrarily dense eventually symmetric spectra. It is an independent, quantitative local Laguerre-sign proof, not a microscopic hull argument.

## Theorem

The exact unmodified first A61 function
\[
f(x)=\prod_{n\ge1}\left[\prod_{j=1}^{m_n}\left(1-\frac{x^2}{a_{n,j}^2}\right)
\prod_{\sigma,\tau=\pm1}\left(1-\frac{x}{\sigma n+i\tau/n}\right)\right],
\quad m_n=8+\lceil\sqrt n\rceil,\quad a_{n,j}=n+\frac{j}{n^2(m_n+1)}
\]
fails the strict all-dilation Laguerre antecedent for every admissible LP symbol whose zero multiset is symmetric under reflection about zero except for finitely many indexed roots. In fact for some positive mu and real x we have the strict reverse inequality L[P(mu D)f](x)<0.

The symbol may have arbitrarily many zeros per multiplicative annulus, unbounded multiplicities, or vanishing logarithmic-curvature infimum. For the perfectly symmetric zero multiset the sufficiently large block threshold below is uniform in the entire admissible symbol. For any fixed finite real-rooted polynomial perturbation the threshold may depend on that perturbation and symbol.

## 1. Local input

Let d be the degree of the finite unmatched factor of the symbol. Select any m=d+2k>=9 tending to infinity and n=(m-8)^2. The exact local representation and estimates of Section 1 of the preceding Laurent-transfer manuscript apply:
\[
f(n+z/n)=C_m e^{b_m z}z^m J_m(z)H_m(z),\quad
J_m(z)=(1+z^2)\prod_{j=1}^m(1-\alpha_{m,j}/z),\quad
\alpha_{m,j}=\frac{j}{n(m+1)}.
\]
We now center at the mean delta_m=sum alpha/m=1/(2n). Use z=w+delta_m, so the real offsets a_j=alpha_j-delta_m sum to zero. The nonreal pair factor becomes 1+(w+delta_m)^2. Reexpand the omitted canonical product at this real point, absorbing its value and real logarithmic linear coefficient into the scalar and tilt. This yields exactly
\[
f(n+(w+\delta_m)/n)
=C'_m w^m J_m^*(w)e^{b_m^*w}H_m^*(w),\quad
J_m^*(w)=(1+(w+\delta_m)^2)\prod_{j=1}^m(1-a_j/w).
\]
Here C'_m!=0 is real, b_m^*=O(log m/m), H_m^*(0)=1, (H_m^*)'(0)=0, and |H_m^*(w)|<=exp(tau_m^* |w|^2) with tau_m^*=O(m^-3). Indeed, translating the omitted scaled roots by delta_m preserves their reciprocal-square mass bound (their minimum modulus tends to infinity); the omitted logarithmic derivative changes by O(delta_m tau_m) by integrating its second logarithmic derivative. Also delta_m=O(m^-2) and sum a_j^2=O(m^-3). Below drop the stars on b, H, tau and J. Let g_m=w^m J(w)e^(bw)H(w).

For each fixed r_0>0, uniformly for |w|>=r_0 and large m, the centered finite product differs from one by O(sum a_j²/|w|²), by the logarithmic series and sum a_j=0. Thus
\[
|J(w)-(1+w^2)|\le C_{r_0}m^{-2}(1+|w|^2).
\]
For the tail, |H(w)-1|<=C tau |w|² exp(C tau |w|²): rescale by sqrt(tau), use the common quadratic bound and the first two Taylor coefficients on the half-unit disk, and the crude bound outside it. Combining with |e^(bw)-1-bw|<=b² |w|² exp(|b||w|)/2 gives the Laurent error
\[
E_m(w)=w^{-m}g_m(w)-(1+w^2)(1+bw),\quad
|E_m(w)|\le C_{r_0}\Delta_m(1+|w|)^4
  \exp(|b||w|+C\tau |w|^2),\quad |w|\ge r_0,
\]
where Delta_m=m^-2+b²+tau=o(1/m). This estimate is the reason for centering before extracting jets; a raw sum of offsets of size O(1/m) would be too large for the smallest Newton gap.

## 2. Symbol and Newton gap

Real nonzero scalar multiples and real exponential factors of the symbol may be discarded, since they only rescale and translate the differential output. Factor the eventually symmetric symbol as
\[
P(t)=R(t)E(t),\qquad R(t)=\sum_{j=0}^d R_j t^j,\quad R_d\ne0,\qquad
E(t)=\prod_{i\ge1}(1-\nu_i t^2),\quad \nu_i>0,\quad\sum_i\nu_i<\infty .
\]
This follows from pairing the canonical factors for opposite zeros; the finitely many unmatched roots make R real-rooted, and P(0)!=0. The order<2 hypothesis ensures a zero Gaussian coefficient. Write e_j for the elementary symmetric sums of the nu_i (e_0=1); all are positive. Newton's finite inequalities followed by increasing finite truncations give
\[
e_j^2\ge\frac{j+1}{j}e_{j-1}e_{j+1},\quad j\ge1.
\]
In particular (j+1)e_(j+1)/e_j is nonincreasing and tends to zero: a positive limit c would give e_j>=c^j/j!, and E(iy)>=exp(c y²), contradicting the minimal quadratic type of the zero-Gaussian canonical product. (For d=0 the latter asymptotic is not needed.)

Put
\[
r=e_{k-1}e_{k+1}/e_k^2,\quad \gamma=1-r,\quad
\theta=(1+r)/2,\quad
s^2=\frac{\theta e_k}{(m+2)(m+1)e_{k+1}}.
\]
Then 0<r<=k/(k+1), gamma>=1/(k+1), 1/2<theta<1, and 1-theta=gamma/2. Define the nonzero real normalization
\[
C_0=R_d\,m!(-1)^k e_k\,s^m.
\]
For the top symbol P_top(t)=R_d t^d E(t), let q_l=(P_top(s\,\cdot))^(m+l)(0)/C_0, interpreted as zero for m+l<0. We have
\[
q_0=1,\quad q_2=-\theta,\quad
q_{-2}=-\frac{(m+2)(m+1)}{m(m-1)}\frac r\theta,\quad q_l=0\text{ for odd }l.
\]

For l=2h>=0, the stronger Newton inequality bounds e_(k+h)/e_k by
\[
\frac{k!}{(k+h)!}\left((k+1)\frac{e_{k+1}}{e_k}\right)^h.
\]
Using m=2k+d and (m+2i)/(k+i)<=(m+2)/(k+1) for i>=1 gives
\[
|q_{2h}|\le\theta^h\prod_{i=1}^h\frac{m+2i-1}{m+1}
\le(1+2h/m)^h.
\]
For negative even l=-2h with m-2h>=d, log-concavity yields e_(k-h)/e_k <= (e_k/e_(k+1))^h, so
\[
|q_{-2h}|\le ((m+2)(m+1)/\theta)^h (m-2h)!/m!\le C^{2h}
\]
with absolute C for m>=4. Here m^(2h)(m-2h)!/m! <= (2h)^(2h)/(2h)! <=e^(2h) as in the Laurent-transfer proof. Derivatives below degree d vanish. Thus there are absolute uniform bounds, independent of the paired spectrum, on all forward and backward normalized jets.

## 3. Weighted coefficient estimate

For any real entire g=w^m K(w) with Laurent expansion K=sum_(l>=-m) K_l w^l, application of the top symbol yields normalized output jets
\[
\frac{[P_{\rm top}(sD)g]^{(j)}(0)}{m^j C_0}
=\sum_{l\ge-m}K_l\frac{(m+l)^{\underline{j}}}{m^j}q_{l-j},\qquad j=0,1,2.
\]
Terms with m+l<j vanish. This is obtained term by term on monomials, and the bounds below give absolute convergence. It also agrees with the canonical entire operator calculus of the Laurent-transfer manuscript (all input and symbol Gaussian parameters are zero).

We claim replacing K=w^(-m)g_m by (1+w²)(1+bw) costs O(Delta_m) in each jet, uniformly over E and fixed d. For negative l use a fixed Cauchy circle of radius r_0<(2C)^(-1): the Laurent error coefficients are <=C' Delta_m r_0^|l|. The backward-jet bounds then give a summable geometric series. The falling factorial quotient is bounded for l<=0. For nonnegative l use the circle of radius R_l=sqrt(l+1) and the displayed error bound. Apart from a fixed polynomial factor in (1+l), the product of the Laurent-coefficient bound and q_(l-j) is at most
\[
C'\Delta_m e^{|b|\sqrt{l+1}+C\tau(l+1)}
 \left(\frac1{l+1}+\frac1m\right)^{l/2}.
\]
The finitely many cases l<j only alter the fixed constant. For l sufficiently large and m sufficiently large this is bounded by a summable geometric series times Delta_m, because b,tau are bounded and the base in parentheses can be made arbitrarily small. For the remaining fixed l the bound is O(Delta_m). This proves the claimed error estimate, with the same argument also bounding the jet functional on K=(1+w²)(1+bw).

We need the analogous estimate for the lower symbol terms R_(d-h)t^(d-h) E(t), h=1,...,d. If C_h=R_(d-h)/R_d and
\[
\varepsilon_m=(ms)^{-1}
=\left(\frac{(m+2)(m+1)e_{k+1}}{m²\theta e_k}\right)^{1/2}
=o(m^{-1/2}),
\]
their normalized jet multipliers at index l-j are
\[
q_{l-j}^{[h]}=C_h\,\frac{s^{-h}}{(m+l-j+1)\cdots(m+l-j+h)}
                     q_{l-j+h}.
\]
For l>=-m/2 and m large, the denominator is >=(m/3)^h, and the coefficient estimate of the preceding paragraph still applies with an additional O_R(epsilon_m^h) factor: a fixed shift h of the forward index contributes at most a fixed polynomial in 1+l, and at most a fixed factor to the backward exponential estimate. More explicitly for l large the shifted bound is <= (1+(l+h)/m)^((l+h)/2), which differs from (1+l/m)^(l/2) by at most exp(h/2)(1+(l+h)/m)^(h/2); the polynomial factor is absorbed by geometric summability. For l<-m/2 (and m+l>=j), the denominator is at least 1, so the extra prefactor is at most |C_h|m^h epsilon_m^h. The negative-index geometric tail decays exponentially in m and absorbs m^h, since h is fixed. It follows that replacing K by the same four-term Laurent polynomial costs O_R(epsilon_m^h Delta_m) for each lower term, and its jet on either polynomial factor (1+w²) or w(1+w²) is O_R(epsilon_m^h). In this argument R denotes the fixed finite polynomial, not a radius. All estimates are for sufficiently large m for this symbol; for d=0 the top estimate is uniform over symbols.

## 4. Three jets and a strict negative witness

Let X_j=[P(sD)g_m]^(j)(0)/(m^j C_0), j=0,1,2. For the leading symbol term and input w^m(1+w²), the exact jets are
\[
X_0^{(0)}=1-\theta=\gamma/2,\qquad X_1^{(0)}=0,\qquad
X_2^{(0)}=\frac{(m+2)(m+1)}{m²}(1-r/\theta)\ge\gamma/2.
\]
The linear tilt b w^(m+1)(1+w²) makes no contribution to the even jets by parity, and contributes to the odd jet exactly
\[
b\left[(1+1/m)-(1+3/m)\theta\right]
=b\left[(1+3/m)(1-\theta)-2/m\right]=o(\gamma).
\]
This uses b=o(1) and gamma>=1/(k+1). The centered input remainder contributes O(Delta_m)=o(gamma) to every jet by Section 3.

For finite asymmetric perturbations, the h=1 term of the symbol applied to w^m(1+w²) contributes zero to even jets, again by parity. Its odd-jet contribution is exactly
\[
C_1\varepsilon_m(q_0+q_2)=C_1\varepsilon_m(1-\theta)=o(\gamma).
\]
The factorial denominator cancels the falling-factorial numerator in the odd jet; the index m-1 gives q_0 and m+1 gives q_2. The h=1 contribution to the linear-tilt part is O_R(|b|epsilon_m)=o(1/m)=o(gamma), and every h>=2 term contributes O_R(epsilon_m²)=o(1/m)=o(gamma). Their contributions on the error are bounded in Section 3. Consequently, in all cases,
\[
X_0\ge\gamma/4,\qquad X_2\ge\gamma/4,\qquad |X_1|\le\gamma/8
\]
for sufficiently large m. Therefore
\[
\frac{L[P(sD)g_m](0)}{m² C_0²}
=X_1^2-X_0 X_2\le-3\gamma²/64<0.
\]
The rational algebra of the midpoint, linear and odd-factor cancellation and robust strict inequality is checked in [SymmetricCluster4.lean](SymmetricCluster4.lean), blob c86b85799532eec8e181c56720410194c3cb3d80, six named checks using Lean 4.36.0-rc2 with --error=hasSorry and warnings-as-errors; axioms only propext, Classical.choice, Quot.sound. Newton's inequalities and the analytic estimates are proved or justified in prose, not fully Lean formalized.

Since g_m is exactly a real scalar times the input at x=n+(w+delta_m)/n, the positive original dilation is mu=s/n. The discarded symbol exponential translates the point at which the sign is measured, not its existence. Hence the theorem holds for the exact unmodified A61 input.

## 5. Scope and residual

No assumption on multiplicative sparsity, spectral representation, growth regularity of the indexed zeros, or bounded multiplicity is used for this paired-spectrum result. In conjunction with the preceding Laurent-transfer theorem it now covers every eventually symmetric spectrum, every sufficiently large squared-gap spectrum, and every uniformly multiplicatively sparse spectrum with arbitrary signs. A concrete zero-curvature example outside multiplicative sparsity is the paired spectrum +/-j^p for any p>1 (order 1/p, no positive uniform logarithmic curvature), also arbitrarily dense variants with unbounded multiplicities satisfying the admissible order restriction. Finitely many unmatched zeros are allowed. The remaining exact-example cases have infinitely many asymmetrically placed roots outside the earlier sparse/gap conditions. The unrestricted original OP 3.3 remains open. The novelty of the local Newton-gap argument and its application has not been independently cleared against external literature.
