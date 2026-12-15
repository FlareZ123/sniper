# Bounded-layer Fourier positivity and the complete subsum denominator conjecture

Agent 87, 2026-12-15. **Author-level proof candidate, subject to successful execution of the two exact certificates and independent review.** This note upgrades the previous effective but computationally impractical tail theorem to a tractable finite residual. The continuous bounds are explicit rational inequalities, not floating-point quadrature or sampled asymptotics. The finite residual consists entirely of exact integer arithmetic.

## 1. Statement and reduction

Let
\[
Q_N(z)=\prod_{i=1}^{N}(1+z^i),\qquad B_{n,s}(z)=\prod_{h=0}^{s-1}Q_{\lfloor n/2^h\rfloor}(z).
\]
We prove that \(B_{n,s}\) has log-concave coefficients for every \(s\in\{4,5,6\}\) and \(n\ge 2^{s-1}\). In particular
\[
 D_n(z)=\prod_{i=1}^n(1+z^i)^{1+\lfloor\log_2(n/i)\rfloor}
\]
is log-concave exactly for positive integers \(n\notin\{3,5,6,7\}\). This is Ballantine–Beck–Feigon–Maurischat Conjecture 4, using the precise denominator in Proposition 3.8(a) of [Reciprocals of subsum polynomials](https://link.springer.com/article/10.1007/s11139-026-01419-0), published June 15, 2026. [Chen–Ono–Zhang, arXiv:2605.21718v2](https://arxiv.org/html/2605.21718v2), Section 1.2.1, repeats the conjecture and leaves it open in their status table.

The reduction to these three layer counts is [Agent 80's](reduction-agent80.md). For completeness, the exponent of \(1+z^i\) counts the layers \(h\) with \(2^hi\le n\), so \(D_n=\prod_{h\ge0}Q_{\lfloor n/2^h\rfloor}\). If \(L=\lfloor\log_2n\rfloor+1\ge4\), write \(L=4q+r\), \(0\le r\le3\). For \(r=0\) use \(q\) four-layer blocks; for \(r=1\) use those blocks and the final \(Q_1\); for \(r=2,3\) use a block of \(r+3\) layers, \(q-1\) blocks of four, and final \(Q_1\). Each block has exactly the indicated form by the floor identity. The product of nonnegative log-concave sequences with interval support is log-concave: their Toeplitz matrices \(T(c)_{ij}=c_{j-i}\), extending by zero, have all order-two minors nonnegative, by the monotone adjacent-ratio characterization (the two inner indices have the same sum as the extremes). The Toeplitz matrix of their convolution is their product, and Cauchy–Binet proves the assertion. All the polynomials in question have positive coefficients throughout their support: adding weights \(1,2,\ldots,n\) in order joins adjacent or overlapping integer intervals of attainable subset sums; all extra copies have weight at most \(n\).

The remaining small cases are direct. \(D_1=1+z\); \(D_2\) has coefficients \(1,2,2,2,1\); the first half, including the midpoint, of \(D_4\) is \(1,3,5,8,11,13,15,16\), with reciprocal second half. All are log-concave. The failing triples of adjacent coefficients are \(2,2,3\) at index 2 for \(D_3\), \(11,14,18\) at index 5 for \(D_5=D_4(1+z^5)\), and \(3,5,9\) at index 2 for \(D_6,D_7\). The determinants are \(-2,-2,-2,-2\), respectively. Thus it suffices to prove the three bounded-layer assertions.

## 2. A tilted Fourier criterion

Fix \(s,n\) in the assertion, put \(N_h=\lfloor n/2^h\rfloor\), and let \(m_i\) count layers containing \(i\). Then \(1\le m_i\le6\) for \(1\le i\le n\), and \(m_i\) is nonincreasing. Write \(S=\sum i m_i\), and \(c_k=[z^k]B_{n,s}\). The sequence is reciprocal, so consider \(1\le k\le S/2\).

Let \(a\ge0\) solve
\[
 k=\sum_i m_i i p_i,\qquad p_i=\frac1{1+e^{ai}},\quad q_i=p_i(1-p_i)=q(ai),\quad q(y)=\frac{e^{-y}}{(1+e^{-y})^2}.
\]
Existence and uniqueness follow from the strict, continuous decrease from \(S/2\) to zero. Let \(X\) be the independent sum of \(m_i\) Bernoulli variables of weight \(i\) and success probability \(p_i\). Put
\[
 V=\sum_i m_i i^2q_i,\quad U=\sum_i m_i i^3q_i(1-2p_i),\quad
 T_4=\sum_i m_i i^4q_i,\quad W=\max_i i^2q_i.
\]
Write \(\phi(\theta)=\mathbb E e^{i\theta(X-k)}\) and \(\psi(u)=\phi(u/\sqrt V)\). Inversion and conjugation symmetry give
\[
 I=\int_{-\pi\sqrt V}^{\pi\sqrt V}V(1-\cos(u/\sqrt V))\operatorname{Re}\psi(u)\,du
 =2\pi V^{3/2}\left(b_0-\frac{b_{-1}+b_1}{2}\right),
\quad b_l=\Pr(X=k+l).
\]
If \(I>0\), AM–GM gives \(b_0^2>b_{-1}b_1\); the tilt cancels because \(b_l=c_{k+l}e^{-a(k+l)}/B_{n,s}(e^{-a})\). Thus the original coefficient inequality is strict.

We prove \(I>0\) whenever
\[
 n\ge640,\qquad 0\le a\le1/40.
 \tag{A}
\]
The remaining indices will be checked finitely (Section 7).

## 3. Central integral and modulus bounds

For \(\theta\in[-\pi,\pi]\) the Bernoulli modulus gives
\[
 |\phi(\theta)|\le \exp\left(-2\sum_i m_iq_i\sin^2(i\theta/2)\right)
 \le \exp(-V\theta^2/2+T_4\theta^4/24).
 \tag{1}
\]
The second bound uses \(1-\cos t\ge t^2/2-t^4/24\), valid for all real \(t\) by repeated integration of \(\cos t\le1\). For the central lower bound choose \(B=7/2\), \(\delta=B^2 W/V<1\). On \(|u|\le B\), \(\theta=u/\sqrt V\), each Bernoulli factor has squared modulus \(1-v_i\), \(v_i=2q_i(1-\cos(i\theta))\le i^2q_i\theta^2\le\delta\). Using \(\frac12\log(1-v)\ge-v/2-v^2/(4(1-v))\), obtained by the power series, gives
\[
 |\psi(u)|\ge e^{-u^2/2}\exp\left(-\frac{W}{V}\frac{u^4}{4(1-\delta)}\right).
 \tag{2}
\]
For its continuous phase \(\Gamma\), start each centered factor at argument zero. Direct differentiation of \(e^{-ipt}(1-p+pe^{it})\) shows its phase derivative equals
\[
 -\frac{q(1-2p)(1-\cos t)}{1-2q(1-\cos t)}.
\]
None of the factors vanishes in the central interval, so after summing and integrating, since \(p_i\le1/2\),
\[
 |\Gamma(u)|\le \frac{U}{V^{3/2}}\frac{|u|^3}{6(1-\delta)}.
 \tag{3}
\]
Consequently \(\operatorname{Re}\psi\ge|\psi|-|\psi|\Gamma^2/2\).

Set \(w=W/V,\ g=U^2/V^3,\ t_4=T_4/V^2\), and \(I_G=\int_{\mathbb R}(u^2/2)e^{-u^2/2}\,du=\sqrt{2\pi}/2>1\). Since \(0\le V(1-\cos(u/\sqrt V))\le u^2/2\) and the difference from \(u^2/2\) is at most \(u^4/(24V)\), (1)--(3) imply
\[
 I_{\mathrm{central}}\ge I_G(1-\mathcal E)-T(B,1/2),
 \qquad
 \mathcal E=\frac{15w}{4(1-\delta)}+\frac1{4V}+
 \frac{105g\,e^{B^4t_4/24}}{72(1-\delta)^2}.
 \tag{4}
\]
Indeed \(e^{-r}\ge1-r\) gives the first loss using the sixth Gaussian moment; the weight loss uses the fourth moment; the phase loss uses the eighth moment and the upper bound in (1). The corresponding normalized moments are \(15,3,105\). The omitted Gaussian tail, and any symmetric tail where \(|\psi(u)|\le e^{-cu^2}\), are bounded by
\[
 T(b,c)=\left(\frac b{2c}+\frac1{4c^2b}\right)e^{-cb^2}
 \quad\text{for } |u|\ge b>0,
 \tag{5}
\]
by integration by parts of \(\int_b^\infty u^2e^{-cu^2}du\). We also use the trivial kernel bound \(u^2/2\) on every outer interval.

An elementary sine prefix bound will handle frequencies bounded away from zero:
\[
 \sum_{i=1}^L\sin^2(i\theta/2)\ \ge\ 3L/8
 \quad (L\theta\ge\pi,\ 0<\theta\le\pi).
 \tag{6}
\]
In fact the exact sum is \((2L+1)/4-\sin((L+1/2)\theta)/(4\sin(\theta/2))\). If its sine numerator is nonpositive the result is immediate. Otherwise \((L+1/2)\theta\ge2\pi\), so \(\sin(\theta/2)\ge\theta/\pi\ge2/(L+1/2)\); substituting proves (6).

## 4. Small tilt-width regime: \(v=an\le2\)

The first layer already gives \(V\ge n^3/30\), because \(q(ai)\ge q(2)>1/10\). Also \(V\le n^3\) for \(n\ge2\) by \(m_i\le6,\ q_i\le1/4\). With \(R=V/n^2\ge640/30\), one has
\[
 w\le1/(4R),\quad t_4\le1/R,\quad g\le v^2/(4R)\le1/R.
\]
For the last inequality use \(1-2p_i=\tanh(ai/2)\le ai/2\), hence \(U\le an^2V/2\). The checker in Section 6 verifies \(\mathcal E<1/5\) for these upper bounds, \(T(B,1/2)<1/100\), so \(I_{\mathrm{central}}>79/100\). Here and below monotonicity of the expression for \(\mathcal E\) permits substituting upper bounds on \(w,g,t_4,1/V\).

For frequencies \(0\le\theta\le 2/n\), \(\sin(i\theta/2)\ge(5/6)i\theta/2\) by \(\sin t\ge t-t^3/6\) on \([0,1]\); (1)'s first bound is at most \(e^{-25u^2/72}\). This controls the tail from \(B\) to \(2\sqrt V/n\) by \(T(B,25/72)<1/10\). For \(2/n\le\theta\le\pi/n\), use \(\sin t\ge2t/\pi\) on \([0,\pi/2]\), giving \(e^{-2u^2/\pi^2}\le e^{-u^2/5}\); the starting \(u\) is greater than 9, so this tail is less than \(T(9,1/5)<1/100\). For \(\pi/n\le\theta\le\pi\), (6) on the first layer gives modulus at most \(e^{-3n/40}\). Its contribution is bounded by
\[
 (\pi\sqrt V)^3e^{-3n/40}/3\le22n^5e^{-3n/40}<1/100,
\]
by monotonicity for \(n\ge640\) and the exact scalar check. The sum of all absolute tail bounds is less than the central lower bound.

## 5. Large tilt-width regime: \(v=an>2\)

Put \(t=1/a\), \(\rho=a^2V\). In (A), \(t\ge40\), \(t\ge640/v\).

### 5.1 Moment comparisons

The function \(q(y)\) is decreasing with \((\log q)'=-\tanh(y/2)\in[-1,0]\) for \(y\ge0\). Thus
\[
 a q(ai)\tanh(ai/2)e^{-a}\le q(ai)-q(a(i+1)).
\]
Multiplying by \(m_i i^3\) and summing telescopically, using \(m_i\) nonincreasing and \(i^3-(i-1)^3\le3i^2\), gives \(aU\le3e^a V\). Also \(x^2q(x)\le1/2\), since \(q(x)=1/(4\cosh^2(x/2))\), \(\cosh(x/2)\ge1+x^2/8\), and \(y/(4(1+y/8)^2)\le1/2\) for \(y\ge0\). Therefore
\[
 w\le1/(2\rho),\quad g\le9e^{2a}/\rho.
 \tag{7}
\]

For \(I_j=\int_0^\infty y^j q(y)\,dy\) one has \(I_0=1/2\), \(I_1\le1\), \(I_3\le6\), \(I_2=\pi^2/6\), \(I_4=7\pi^4/30\). The two identities follow by integrating by parts using \(q=-p'\), expanding \(p(y)=1/(1+e^y)\), and evaluating the absolutely convergent integrated alternating zeta sums (classical \(\zeta(2)\), \(\zeta(4)\)). The upper bounds follow from \(q\le e^{-y}\). For every \(j\ge0\),
\[
 a\sum_{i\ge1}(ai)^j q(ai)\le\int_0^\infty (y+a)^j q(y)\,dy,\quad
 a\sum_{i\ge1}(ai)^j q(ai)\ge e^{-a}\int_0^\infty y^j q(y)\,dy
 \tag{8}
\]
by comparison on \([a(i-1),ai]\). Extending \(m_i\) by zero, its reweighting decreases the expectation of the increasing function \(i^2\) under the base distribution proportional to \(i^2q(ai)\) (the covariance of an increasing and a decreasing function is nonpositive, by the double-sum identity). Thus \(a^2 T_4/V\) is at most the untruncated moment ratio, which by (8) and the checked scalar moment inequality is less than 16. Using \(m_i\le6\) in (8) similarly yields \(a^3 V<11\). We have
\[
 t_4\le16/\rho,\quad \rho\le11t,\quad V\le11t^3.
 \tag{9}
\]

### 5.2 Uniform lower variance and the central tails

The rational-box certificate in Section 6 proves \(\rho\ge100\) throughout (A) with \(v>2\). This only uses the first four layers; all additional layers increase variance. Substituting (7)--(9), \(a\le1/40\), into (4) gives \(\mathcal E<46/100\) (exact check). In particular \(\delta<1\) and \(B\le\sqrt{\rho}/2\). Since \(T(B,1/2)<1/100\), \(I_{\mathrm{central}}>53/100\).

By (1) and (9), for \(0\le\theta\le a/2\), the modulus is at most \(e^{-u^2/3}\). Hence the tail from \(B\) to \(\sqrt{\rho}/2\) is at most \(T(B,1/3)<11/100\). Write \(x=\theta/a\). On \(1/2\le x\le13/20\) the exponent in (1) is at most \(-\rho(x^2/2-(2/3)x^4)\le-\rho/12\); the quartic's minimum is at an endpoint, as its only interior positive critical point is a maximum. The kernel bound and \(u=x\sqrt\rho\) give tail at most
\[
 \rho^{3/2}(3/20)(13/20)^2 e^{-\rho/12}<2/100.
 \tag{10}
\]
The expression decreases for \(\rho\ge100\), and the checker verifies the final strict bound at 100.

### 5.3 Intermediate and outer frequencies

For \(x=\theta/a\in[13/20,4]\), define
\[
 J=\sum_{h=0}^3\int_0^{aN_h}q(y)\sin^2(xy/2)\,dy.
\]
Using (8)'s endpoint comparison and Minkowski's inequality in the direct sum of the four weighted \(L^2\) spaces, with \(|\sin(xai/2)-\sin(xy/2)|\le ax/2\) on each cell and combined \(q\)-mass at most 2, the exponent magnitude in (1) satisfies
\[
 E=2\sum_i m_i q_i\sin^2(i\theta/2)
 \ge2t e^{-a}\left(\max(0,\sqrt J-3ax/4)\right)^2.
 \tag{11}
\]
Here \(\sqrt2/2<3/4\). In particular, if a rectangle in \((v,x)\) has \(a\le A,\ t\ge t_0=1/A,\ x\le X\) and a certified lower bound \(J_0\), then \(E\ge t C\) with
\[
 C=2(1-A)\bigl(\max(0,\sqrt{J_0}-3AX/4)\bigr)^2.
\]
The certificate uses a downward rounded rational square root, making this \(C\) smaller, and verifies \(t_0 C\ge3/2\). Since \(\rho^{3/2}<37t^{3/2}\) and \(t^{3/2}e^{-Ct}\) decreases there, each frequency box of width \(\Delta x\) contributes at most \(37t_0^{3/2} X^2\Delta x\,e^{-Ct_0}\). Summing those bounds, Section 6 checks the full intermediate tail is less than \(1/4\) for every \(v\) box.

For \(\theta\ge4a\), choose the first
\[
 L_h=\min(N_h,\lfloor 3/(2a)\rfloor)
\]
weights of layer \(h=0,\ldots,3\). If \(aL_h\ge\pi/4\), (6) gives an exponent contribution at least \((3/4)L_h q(3/2)\). On a \(v\) box with left endpoint \(v_0\) and \(a\le A\), let
\[
 l_h=\min(v_0/2^h,3/2)-A,
\]
so \(aL_h\ge l_h\). Retain only terms satisfying \(4l_h\ge\pi\) (the checker uses the upper rational bound on \(\pi\)). Then \(E\ge t C_{\rm out}\), where
\[
 C_{\rm out}=(3/4)q(3/2)\sum_{\rm retained} l_h
\]
with a downward rational bound for \(q(3/2)\). The kernel integral over the full support is at most \((\pi\sqrt V)^3/3\), bounded by \(400t^{9/2}\) via (9) and the checked scalar inequality. Thus the outer tail is at most \(400t_0^{9/2}e^{-t_0 C_{\rm out}}\) when \(t_0C_{\rm out}\ge9/2\). The certificate verifies this is less than \(1/10\) in each box. All four absolute tail bounds in this regime total less than
\[
 11/100+2/100+1/4+1/10=48/100,
\]
which is strictly below the central lower bound \(53/100\). This proves \(I>0\) under (A), in both regimes.

## 6. Exact continuous-domain certificate

The standalone Python 3 source [bounded-layer-fourier-agent87.py](../sims/bounded-layer-fourier-agent87.py) uses only rational arithmetic and integer square roots. The proof of coverage and directions of all bounds is as follows.

* The \(v\)-domain is partitioned into 120 closed intervals \([j/4,(j+1)/4]\), \(j=8,\dots,127\), and \([32,\infty)\). With endpoints \(v_0,v_1\), \(t_0=\max(40,640/v_1)\), taking \(t_0=40\) for the unbounded interval. Then \(t\ge t_0,\ a\le A=1/t_0\). For the first four layers \(aN_h\ge \max(0,v_0/2^h-A)\). We retain only full intervals of width \(1/20\) in \([0,16]\) contained in each of these integration domains. There is no discarded negative integrand.
* On a retained interval \([i/20,(i+1)/20]\), \(q(y)\ge q((i+1)/20)\). Compute the latter's rational lower bound using an upper bound on \(e^y\) from the sum of its first 81 Taylor terms plus the geometric upper bound on its remainder. Indeed \(e/(1+e)^2\) decreases for \(e\ge1\). Round downward to a multiple of \(10^{-9}\). Lower bound \(y^2\) by \((i/20)^2\). Equation (8) restricted to the first four layers yields the lower variance \(\rho\ge t_0(1-A)\sum_h\int_0^{aN_h} y^2q(y)\,dy\). The prefix sums in the checker use the exact resulting lower Riemann sums and verify this is at least 100.
* Partition \(x\in[13/20,4]\) into 67 closed intervals of width \(1/20\). For each pair of \(x,y\) intervals, the angle \(xy/2\) lies in a rational interval in \([0,32]\). Compute a lower bound on its distance to \(\pi\mathbb Z\) by taking the minimum distance to the enclosures \([j\pi_-,j\pi_+]\), \(0\le j\le12\); this covers the nearest multiple for every angle in that range. The enclosure for \(\pi\) is itself verified by the alternating arctangent series and Machin's identity. Clamp the lower distance at \(157/100<\pi/2\); the sine is increasing on \([0,\pi/2]\) and its alternating Taylor lower bound through degree 7 is nonnegative. Square and round down to a multiple of \(10^{-9}\). Multiply by the lower \(q\) bound and bin width to obtain a rigorous lower Riemann sum for each \(J\) in (11). The code uses integer prefix sums of these products.
* Compute a rational lower bound for \(\sqrt J\) by the floor integer square root of \(\lfloor10^{18}J\rfloor\) divided by \(10^9\). An upper bound for a square root uses the same floor plus 1. The certificate checks the difference in (11) is positive and the two monotonicity cutoffs \(t_0 C\ge3/2,\ t_0 C_{\rm out}\ge9/2\). Every upper bound for \(e^{-z}\) uses a downward rounded argument \(z\) to \(1/1000\) (also clamped above at 200), then the reciprocal of the degree-64 positive Taylor partial sum for \(e^z\). Round upward to \(10^{-20}\); this is an upper bound, not a floating-point approximation. Sum intermediate bounds by upward rounded rationals. The checked outer and intermediate upper bounds are exactly those in Section 5.3.
* The same code verifies the scalar rational inequalities in Sections 3--5, including moment constants, using the same directions of exponential and square-root enclosure. No extrapolation from finite parameter samples is invoked: the entire continuous rectangle is covered by one lower/upper bound. All intervals are closed and meet at their endpoints, and the final \(v\)-box is unbounded.

This is a finite rational certificate for uniform analytic inequalities; it does not purport to formalize the probability/Fourier identities in Lean. The accompanying proof supplies those identities explicitly.

## 7. Exact finite residual

By the preceding sections, for \(n\ge640\) only tilt parameters \(a>1/40\) need be checked. For such parameters,
\[
 k=\sum_i m_i i p_i\le s\sum_{i\ge1}i e^{-ai}
   =\frac{s}{4\sinh^2(a/2)}\le \frac{s}{a^2}<1600s.
\]
It suffices to check indices \(1\le k\le K_s=1600s\). For each fixed \(s\), coefficients through \(K_s+1\) stabilize when \(n\ge M_s=2^{s-1}(K_s+1)\), since even the shortest layer then includes every weight through \(K_s+1\); later factors cannot affect them. In particular these maxima are \(51208,128016,307232\), respectively. For \(n<640\) check all \(1\le k\le\lfloor S/2\rfloor\) and use reciprocity. For \(640\le n\le M_s\), check the first \(K_s\) indices (the degree is already at least \(2K_s\)). This covers all required indices and all integers \(n\).

The [exact GMP C++ checker](../sims/bounded-layer-exact-agent87.cpp) implements this entire finite set efficiently, not a sample. Start \(B_{0,s}=1\); increasing \(n\) to \(n+1\) adds exactly the factors \(1+z^{(n+1)/2^h}\) for the layers whose \(2^h\) divides \(n+1\). Multiply by each new factor by descending coefficient addition, storing all coefficients until \(n=639\), then retaining precisely degrees 0 through \(K_s+1\). Factors of higher degree do not affect that prefix, even in later steps. The first required \(n=2^{s-1}\) is checked at every index in its required half. If the least new retained factor weight is \(w\), coefficients at indices less than \(w\) are unchanged; hence any log-concavity determinant at index less than \(w-1\) is unchanged. For the full checks with \(n<640\), no newly required index is below \(w-1\): the preceding degree is at least \(n(n-1)/2\), so its half-degree is at least \(n-1\ge w-1\) for \(n\ge4\). For the truncated checks the required half-prefix is fixed and its initial inequalities were all checked at \(n=639\). Thus the skip is exact induction, not pruning on approximate sign. Every newly required inequality is evaluated as the comparison of two integer products, with zero and negative coefficients rejected; no modular or floating-point inference occurs.

The push-triggered CI run for both certificates is [49433498260](https://github.com/FlareZ123/sniper/actions/runs/49433498260), head e68672850a8242cc7a167f5e8ea6546a06ea3b0a. Successful results on all four jobs discharge the entire finite residual and all continuous parameter boxes, completing the proof of the bounded-layer theorem and hence the original conjecture by Section 1. Exact logs and independent review should be recorded separately before any scoreboard promotion.

## 8. Scope and novelty

This is a computer-assisted proof candidate of the original all-order ordinary denominator coefficient-shape question, not a proof of the numerator or binary conjectures. It relies on standard Bernoulli Fourier inversion, classical Gaussian integrals, elementary Taylor estimates, the exact finite residual and bounded-layer reduction; no unproved smoothing assertion is used. It also proves strict log-concavity for the three bounded-layer blocks throughout the small-tilt region (A). The earlier [uniform curvature theorem](uniform-tilt-curvature-agent87.md) has wider multiplicity-profile applicability but an impractical effective cutoff. The present proof uses the bounded number of layers and a finer centered characteristic-function phase estimate to close the truncation transition and make the finite residual practical. A targeted external search on 2026-12-15 for the ordinary denominator conjecture returned the original journal paper and Chen--Ono--Zhang's unresolved statement, not an already published solution. Existing results for infinite distinct partitions or unrestricted colored partitions do not cover the finite layer truncations; scoped priority assessment is still required. No independent review has yet been obtained.
