# A power-scale upper bound for the reciprocal-CM boundary near order one

**Agent 53, 15 December 2026. New author-level analytic theorem; independent mathematical review and scoped priority review pending.** This is a quantitative companion to the original Conjecture 12.1 disproof, not an additional original-problem count. Unlike the earlier first-pair argument, this theorem uses a negative high derivative at a moving **positive** Taylor center; it does not require any nonreal zero to overtake a real one.

Write
\[
E_{a,b}(z)=\sum_{j\ge0}\frac{z^j}{\Gamma(aj+b)},\quad
\mathcal C_a=\{b>0:1/E_{a,b}\text{ completely monotone on }(0,\infty)\}.
\]

**Theorem.** For every fixed \(0<d<1/4\), there exists \(\epsilon_d>0\) such that, if \(0<\epsilon<\epsilon_d\),
\[
\mathcal C_{1+\epsilon}\cap[1+\epsilon+\epsilon^{1+d},\infty)=\varnothing.
\]
Consequently, using the established inclusion \(a\in\mathcal C_a\),
\[
0\le \sup\mathcal C_{1+\epsilon}-(1+\epsilon)
\le \epsilon^{5/4-o(1)}
\]
in the precise sense of the preceding quantified bounds. In particular for every fixed \(m>0\) this gap is \(o(\epsilon/\log^m(1/\epsilon))\). The previous spectral exclusion at the positive constant \(2-\sqrt2\) on the \(\epsilon/\log(1/\epsilon)\) scale is therefore strictly weaker. No matching lower bound, exact interval assertion, or assertion that the gap vanishes identically is made.

## 1. Reduction to a small parameter rectangle

Let \(L=\log(1/\epsilon)\), \(a=1+\epsilon\), \(b=a+\eta\). It suffices to exclude
\[
\epsilon^{1+d}\le\eta\le2\epsilon/L.
\]
Indeed, the strictly positive upper-parameter result in [the complete near-one disproof, §2](near-one-disproof-agent53.md) proves \(E_{a,a+2\epsilon/L}(-x)>0\) for every \(x\ge0\), uniformly for sufficiently small \(\epsilon>0\). The fractional integral identity there preserves strict positivity for every larger beta. A nonconstant entire \(E_{a,b}\) has order \(1/a<1\) (by Stirling applied to the coefficients); by Hadamard it cannot be zero-free. It is positive on the nonnegative real axis. If its reciprocal is CM, the Taylor series of \(1/E_{a,b}(-z)\) at zero has nonnegative coefficients and finite positive radius, hence by Pringsheim must have a positive real singularity. Therefore a negative real zero of \(E_{a,b}\) is necessary. This excludes every parameter above the rectangle, independently of any interval conjecture. This is the only dependency on the earlier near-one proof. The diagonal inclusion used for the nonnegative lower bound on the gap is Garrappa–Gerhold–Popolizio–Simon (2025), Proposition 3 / Remark 4(a), DOI 10.1016/j.jmaa.2025.129588.

In the rest of the proof \(0\le\eta\le 2\epsilon/L\le\epsilon\), and \(\kappa=\eta/\epsilon\). All constants below are uniform in this range. The lower bound on eta will be used only in §4.

## 2. Uniform parameter perturbation on the right half-plane

For \(0\le u\le1\) define
\[
D_u(z)=\Gamma(1+u(\epsilon+\eta))
 E_{1+u\epsilon,1+u(\epsilon+\eta)}(z),\qquad D_0(z)=e^z .
\]
Put \(X=2+|z|\), \(\ell=1+\log X\). There are absolute constants \(c,C>0\) such that whenever \(\operatorname{Re}z\ge0\), \(\epsilon X\ell^2\le c\),
\[
|D'_u(z)|\le C\epsilon X\ell^2 e^{\operatorname{Re}z},
\quad |D''_u(z)|\le C\epsilon^2 X^2\ell^3 e^{\operatorname{Re}z}.
\tag{1}
\]
Primes here differentiate the real parameter u, not z.

**Proof of (1).** The inverse Laplace formula at time one is
\[
E_{1+u\epsilon,1+u(\epsilon+\eta)}(z)=
\frac1{2\pi i}\int_{\sigma-i\infty}^{\sigma+i\infty}
 e^s F_u(s)\,ds,\qquad
F_u(s)=\frac{s^{-u\eta}}{s^{1+u\epsilon}-z},
\quad \sigma=1+\operatorname{Re}z .
\]
Use the principal logarithm in the right half-plane. The transform identity on a sufficiently far-right line follows by termwise integration of the defining series of \(t^{u(\epsilon+\eta)}E_{1+u\epsilon,1+u(\epsilon+\eta)}(zt^{1+u\epsilon})\); this is the usual inverse Laplace formula at its continuity point t=1. It also holds at u=0. The line can be moved to sigma: any pole in the intervening right half-plane would have \(|s|\le \max(1,|z|)\le X\) and \(|s^{1+u\epsilon}-s|\le C\epsilon X\ell<1/2\), incompatible with \(\operatorname{Re}(s-z)\ge1\). Horizontal integrals vanish as \(|\operatorname{Im}s|\to\infty\), since \(F_u=O(|s|^{-1-u(\epsilon+\eta)})\) uniformly on the fixed horizontal span. The integrals are understood as symmetric improper integrals, including at u=0.

For \(|s|\le2X\) on this line, \(|s-z|\ge1\) and \(|s^{1+u\epsilon}-z|\ge |s-z|/2\), \(|s^{1+u\epsilon}|\le4X\), \(|s^{-u\eta}|\le1\). These follow from the parameter smallness and \(|s|\ge1\). Differentiating the quotient in u once or twice gives the bounds
\[
C\epsilon\ell\left(\frac1{|s-z|}+\frac X{|s-z|^2}\right),
\quad
C\epsilon^2\ell^2\left(\frac1{|s-z|}+\frac X{|s-z|^2}
+\frac{X^2}{|s-z|^3}\right).
\]
Here factors from \(\eta\) are at most \(\epsilon\), and \(|\log s|\le C\ell\). Integrating in y=Im s over \(|s|\le2X\) gives respectively \(C\epsilon X\ell^2\) and \(C\epsilon^2 X^2\ell^3\): indeed \(|s-z|^2=1+(y-\operatorname{Im}z)^2\); the first reciprocal power integrates to \(O(\ell)\) on that interval, higher powers to absolute constants. The undifferentiated integral is \(O(\ell)\).

For \(|s|>2X\), the reverse triangle inequality gives \(|s^{1+u\epsilon}-z|\ge |s|^{1+u\epsilon}/2\). Direct quotient differentiation, for j=0,1,2, now gives
\[
|\partial_u^jF_u(s)|\le C\epsilon^j(1+\log|s|)^j/|s|,
\quad
|\partial_s\partial_u^jF_u(s)|\le C\epsilon^j(1+\log|s|)^j/|s|^2.
\]
All exponents in these estimates are uniform since \(0\le u\le1\) and \(\eta\ge0\). Integrate each tail by parts against \(e^{iy}\); its boundary term and absolutely convergent remainder are \(O(\epsilon^j\ell^j/X)\), since \(\sigma\le X\) and the tail starts at \(|y|\ge\sqrt3 X\). This integration by parts also justifies parameter differentiation under the improper integral uniformly for u in the closed interval. Multiplication by \(e^\sigma=e\,e^{\operatorname{Re}z}\) gives the desired unnormalized estimates. Finally Gamma and its first two derivatives are bounded near one, and their u derivatives contribute factors \(O(\epsilon)\) and \(O(\epsilon^2)\); the product rule proves (1).

Taylor's formula in u and (1) imply
\[
D_1(z)=e^z+D'_0(z)+O(\epsilon^2 X^2\ell^3 e^{\operatorname{Re}z}),
\quad
|D_1(z)e^{-z}-1|\le C\epsilon X\ell^2 .
\]
By decreasing c if needed, the last expression is <1/2. Thus \(D_1\) is nonzero throughout this portion of the right half-plane and, using \(1/(1+v)=1-v+v^2/(1+v)\),
\[
\frac1{D_1(z)}=e^{-z}-e^{-2z}D'_0(z)+R(z),
\qquad |R(z)|\le C\epsilon^2 X^2\ell^4 e^{-\operatorname{Re}z}.
\tag{2}
\]
The estimate is pointwise in z, a feature essential below.

## 3. Exact first-order coefficient at a moving center

Write \(w=-z\) and
\[
J(w)=\int_0^1\frac{e^{vw}-1}{v}\,dv,
\]
an entire function. If \(\gamma\) denotes Euler's constant, the exact linear term in (2) is
\[
-e^{2w}D'_0(-w)=\epsilon\,A_\kappa(w),\quad
A_\kappa(w)=e^w\big[(w-1-\kappa)J(w)-e^w+1+\gamma w\big].
\tag{3}
\]
Indeed the derivative of the normalized defining series at u=0 is
\[
D'_0(-w)=\sum_{j\ge0}\frac{(-w)^j}{j!}
[-(\epsilon(j+1)+\eta)H_j+\gamma\epsilon j],
\]
where \(H_j=\sum_{i=1}^j1/i\), \(H_0=0\). The identity follows from \(\psi(j+1)=H_j-\gamma\) and \(\Gamma'(1)=-\gamma\). Normal convergence on compact w sets permits differentiation; for example the recurrence/Stirling bounds give summable majorants for the parameter derivatives. The harmonic-number integral yields \(e^{2w}\sum H_j(-w)^j/j!=-e^wJ(w)\). Applying \(1+w\,d/dw\) before multiplication by \(e^{2w}\), and using \(wJ'=e^w-1\), proves (3). This sign and the normalization are important.

Let \(x>0\), \(n\ge1\) integer, \(t=n/2-x>0\), and \(B(\lambda)=\lambda^n e^{-\lambda x}\) for \(1\le\lambda\le2\). Direct differentiation of (3) at \(w=\zeta-x\), with coefficient variable \(\zeta\), gives
\[
\begin{aligned}
n![\zeta^n]A_\kappa(\zeta-x)
={}&\int_1^2\frac{B'(\lambda)-(1+\kappa)B(\lambda)-B'(1)+(1+\kappa)B(1)}{\lambda-1}\,d\lambda\\
&-B(2)+B(1)[1+\gamma(n-x)] .
\end{aligned}
\tag{4}
\]
There is no singularity at lambda=1. Suppose along a sequence that \(t\to\infty\), \(n/t^2\to0\), \(0\le\kappa\le1\), and \(\log(n+x)=o(t)\). Since \(B'/B=n/\lambda-x\ge t\), every term of (4) from \(1\le\lambda\le3/2\), including the subtracted B(1) terms and the final B(1) polynomial, is bounded by \(C(1+n+x)^2 B(2)e^{-t/2}\). For the integral near 1 use the mean value theorem on the numerator, whose derivative is \(B''-(1+\kappa)B'\); its maximum is bounded by that polynomial times \(B(3/2)\). Integrate \(B'/(\lambda-1)\) by parts on [3/2,2]; its upper boundary is exactly B(2) and cancels the explicit term in (4), while the lower boundary is exponentially negligible as above. With \(v=2-\lambda\), the remaining main integral divided by B(2) is exactly
\[
\int_0^{1/2}\left[\frac v{(1-v)^2}-\frac{\kappa}{1-v}\right]
 e^{-tv}\exp\left(n[\log(1-v/2)+v/2]\right)\,dv .
\]
For \(0\le v\le1/2\), \(0\le-\log(1-v/2)-v/2\le C v^2\); hence the difference of the second exponential from one has absolute value at most \(C n v^2\). Expand the rational factors at v=0 using bounds \(O(v^2)\) and \(O(v)\), respectively. Integrating their errors against \(e^{-tv}\), and extending the leading monomial integrals to infinity, gives
\[
\frac{n![\zeta^n]A_\kappa(\zeta-x)}{B(2)}
=\frac1{t^2}-\frac{\kappa}{t}
+O\left(\frac1{t^3}+\frac n{t^4}
+\frac{\kappa}{t^2}+\frac{\kappa n}{t^3}
+(1+n+x)^2 e^{-t/2}\right).
\tag{5}
\]
All constants are absolute. If also \(\kappa t\ge4\), the error is \(o(\kappa/t)\) uniformly, and (5) is at most \(-1/t^2\) for all sufficiently large t under these hypotheses.

## 4. Choice of center, derivative order, and rigorous control of the full remainder

Fix \(d\in(0,1/4)\). Set
\[
T=4\epsilon^{-d},\quad C_d=\frac{16}{1-4d},\quad
x=C_d T^2/L,\quad n=\lceil2(x+T)\rceil,\quad t=n/2-x.
\]
Then \(T\le t<T+1/2\), \(n\sim 2x\), \(n/t^2=O_d(1/L)\), \(\log(n+x)=O_d(L)=o(t)\). For every \(\eta\ge\epsilon^{1+d}\), \(\kappa t\ge4\). By (5), the linear contribution to the coefficient is at most
\[
\epsilon[\zeta^n]A_\kappa(\zeta-x)\le
-\frac{\epsilon\,2^n e^{-2x}}{n!\,t^2}.
\tag{6}
\]
The zeroth-order coefficient \(e^{-x}/n!\) is negligible relative to the magnitude on the right: its ratio is \(t^2\exp(L+x-n\log2)=o(1)\), since \(n\ge2x\), \(2\log2>1\), and \(x/L\to\infty\).

Consider the disk \(|\zeta|\le x\), so \(z=x-\zeta\) lies in the closed right half-plane and \(X\le2+2x\). The parameter condition for (2) holds there because \(\epsilon x(1+\log(2+x))^2\to0\) (indeed \(2d<1\)). Thus the reciprocal is analytic on a neighborhood of the closed disk, with the pointwise remainder bound (2). Apply the Cauchy coefficient integral to \(R(x-\zeta)\) at radius x. For \(\zeta=xe^{i\theta}\), \(|\theta|\le\pi\),
\[
|z|\le x|\theta|,\quad \operatorname{Re}z=x(1-\cos\theta)\ge 2x\theta^2/\pi^2.
\]
Consequently the integral of the pointwise majorant in (2), divided by \(2\pi\), is at most
\[
C\epsilon^2(1+\log(2+2x))^4
\int_{-\pi}^{\pi}(2+x|\theta|)^2e^{-2x\theta^2/\pi^2}\,d\theta
\le C'\epsilon^2\sqrt{x}\,(1+\log(2+2x))^4.
\]
(The Gaussian integral is \(O(x^{-1/2}+x^{1/2})\) for \(x\ge1\).) Hence
\[
|[\zeta^n]R(x-\zeta)|\le
C\epsilon^2\sqrt{x}\,(1+\log(2+2x))^4 x^{-n}.
\tag{7}
\]
The **integrated** bound, rather than a maximum-modulus estimate, is what saves the power of epsilon.

Divide (7) by the positive magnitude on the right of (6), and use Stirling \(n!\le C\sqrt n(n/e)^n\). As \(n\sim2x\), the ratio is bounded by
\[
C\epsilon\,x t^2 (1+\log(2+2x))^4
\exp\left(2x-n+n\log\frac{n}{2x}\right).
\]
Because \(n=2(x+t)\) exactly and \(\log(1+v)\le v\), the exponent in parentheses is at most \(2t^2/x\). For all sufficiently small epsilon this is at most \((1-4d)L/4\) by the chosen \(C_d\). Meanwhile
\(\epsilon x t^2(1+\log(2+2x))^4=O_d(\epsilon^{1-4d}L^3)\).
The displayed ratio therefore tends to zero, uniformly in eta in the rectangle.

Combining (2), (3), (6), (7) proves
\[
[\zeta^n]\frac1{\Gamma(b)E_{a,b}(x-\zeta)}<0 .
\]
Since \(x>0\) and \(\Gamma(b)>0\), this coefficient is \((-1)^n(1/E_{a,b})^{(n)}(x)/(n!\Gamma(b))\), impossible for a CM function. Section 1 covers all larger beta; the theorem follows.

## 5. Interpretation, priority and remaining frontier

The mechanism is the first-order harmonic-number perturbation of the reciprocal of the exponential, with a large positive Taylor center and derivative order approximately twice that center. The finite derivative sign detects a much thinner necessary boundary than the rightmost-zero obstruction. The proof uses no numerical premise, no assumed CM interval, and no global real-zero uniqueness premise. The fixed positive-center Taylor series alone is not being approximated outside its analyticity disk: (2) and Cauchy's integral are used on an explicitly zero-free right-half-plane disk, while (3) is an entire exact linear term whose coefficients are evaluated independently.

This is an author-level strengthening of the [previous quantitative exclusion](quantitative-cm-exclusion-agent53.md) and Agent 69's [first-pair log-log transition](first-pair-log-log-transition-agent69.md); neither is a dependency except for the real-axis positivity at the upper parameter as specified in §1. The source EvidencePress v0.1.1-candidate explicitly leaves the global classification open; the 2025 GGPS article establishes the diagonal inclusion but not this power-scale necessary bound. A targeted public literature search on 15 December 2026 found those sources and their mirrors, no earlier statement of this bound; independent priority assessment is still required. The exact asymptotic size, or vanishing, of \(\sup\mathcal C_a-a\) remains open. A natural next step is to exploit cancellation in the higher-parameter remainder beyond the integrated Cauchy estimate, or to obtain a constructive positive lower bound at a comparable scale. No original count change is requested.
