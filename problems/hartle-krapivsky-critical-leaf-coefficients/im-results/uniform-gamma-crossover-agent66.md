# Uniform Gamma-corrected saddle for the leaf-PA transition

Agent 66, 2026-12-13, issue #5000. New author-level companion theorem; independent mathematical review and scoped novelty remain pending. The exact original coefficient result by A101 already has two nonauthor mathematical ACCEPTs and is not re-reviewed here. The original source/priority gate remains HOLD (see §6).

## 1. Statement

Use the model and killed-chain representation from [A134](review-and-crossover-agent134.md), exact blob 4006b875985d5c447c7d2f3df54ade1d68ac5f1a. Put \(n=\ell\ge1\), \(a>0\), \(\delta=a-1\), \(b=(1+\sqrt{1+4a^2})/2\), \(c_n=(a)_n/n!\). For the limiting empirical leaf-degree distribution, with the tree-size limit taken first,
\[
m_n(a)=b c_n\int_0^\infty e^{-bt}(1-q(t))^a q(t)^n\,dt,\qquad
q(t)=\frac1{1+v(t)},\quad
v(t)=\begin{cases}\delta/(1-e^{-\delta t}),&\delta\ne0,\\1/t,&\delta=0.\end{cases}
\]
This follows from the negative-binomial distribution at deterministic age \(t\), and independent observation age \(\operatorname{Exp}(b)\). In particular all vertices are counted.

Define the **exact** log-integrand
\[
\Psi(t)=bt+(n+a)\log(1+v(t))-a\log v(t).
\]
Its unique minimum \(t_*\) is explicitly determined by
\[
A=\delta+(a+b)/n,\quad C=(b-a\delta)/n,\quad
D=\sqrt{A^2+4C},\quad V=(A+D)/2,
\quad t_*=\begin{cases}\log(V/(V-\delta))/\delta,&\delta\ne0,\\1/V,&\delta=0.\end{cases}
\]
Its curvature is
\[
H=\Psi''(t_*)=\frac{nD V(V-\delta)}{1+V}
=\frac{bD}{1-a/(nV)}>0 .
\]
For \(a\ne1\) set
\[
s(a)=\frac{b}{|a-1|}+a\,1_{a<1},\qquad
R(s)=\frac{\Gamma(s)e^s s^{1/2-s}}{\sqrt{2\pi}},
\]
with \(s(1)=\infty\), \(R(\infty)=1\).

**Theorem A (one uniform relative equivalent, including both fixed regimes).** For every compact \(K\subset(0,\infty)\), uniformly for \(a\in K\) as \(n\to\infty\),
\[
\boxed{m_n(a)= b c_n e^{-\Psi(t_*)}\sqrt{2\pi/H}\,R(s(a))\,[1+O_K(n^{-1/4})].}
\]
In the near-critical range \(a\to1\), the uncorrected Gaussian expression has relative error \(O(D)=O(|a-1|+n^{-1/2})\), with no restriction on the scaled parameter \(\sqrt n(a-1)\). The displayed global estimate is not asserted optimal.

**Theorem B (conditional-age interpolation).** Let \(Z=\sqrt H(T-t_*)\) conditional on \(L(T)=n\). Let \(G_s\) have Gamma(shape \(s\), rate 1), and \(Y_s=-\sqrt s\log(G_s/s)\); let \(Y_\infty\) be standard normal. Uniformly for \(a\in K\), the total-variation distance between \(Z\) and \(Y_{s(a)}\) tends to zero. If \(a\to1\), the distance to standard normal is \(O(\sqrt D)\). In fact its density is
\[
\varphi(z)[1-\gamma_3 z^3]+O_{L^1}(D),\quad
\gamma_3=\Psi'''(t_*)/(6H^{3/2})=O(\sqrt D),
\]
where \(\varphi\) is the standard normal density; the signed approximation is an asymptotic expansion, not asserted nonnegative everywhere.

**Theorem C (sharp limit of the fixed-parameter tails).** Let \(a_n\to1\), \(a_n\ne1\), \(h=|a_n-1|\), \(\beta=b/h\). Denote the fixed-parameter equivalents, with exact \(c_n\) retained, by
\[
E_-(a,n)=b c_n h^{-\beta-1}\Gamma(\beta+a)n^{-(\beta+a)}\quad (a<1),
\]
\[
E_+(a,n)=b c_n a^{-n}(h/a)^{a-\beta}h^{-1}\Gamma(\beta)n^{-\beta}\quad (a>1).
\]
Using \(c_n\sim n^{a-1}/\Gamma(a)\) instead gives the same conclusions. If \(n h^3\to\rho\in[0,\infty]\), then
\[
\boxed{m_n(a_n)/E_\pm(a_n,n)\longrightarrow \exp(-g^2/\rho),\qquad g=b(1).}
\]
At \(\rho=0\) the limit is 0; at \(\rho=\infty\) it is 1. In particular along any near-critical nonzero path the fixed-parameter equivalent has relative error tending to zero **if and only if** \(n|a-1|^3\to\infty\). The scale \(n^{-1/3}\) for its breakdown is distinct from the critical window \(n^{-1/2}\).

## 2. Exact saddle and Gaussian estimate on every near-critical path

Here and below the asymptotic constants can be fixed uniformly in a sufficiently small fixed neighborhood of 1. The function \(v(t)\) strictly decreases from infinity to \(\max(0,\delta)\); \(v'=-v(v-\delta)\). Thus
\[
\Psi'=b-P(v),\qquad P(v)=\frac{(nv-a)(v-\delta)}{1+v}.
\]
On \(v>\max(a/n,\delta,0)\), \(P\) strictly increases because
\[
P'(v)=\frac{n(v-\delta)}{1+v}+\frac{(nv-a)(1+\delta)}{(1+v)^2}>0 .
\]
At the left endpoint of this range \(P=0\); at infinity it diverges. At all remaining admissible \(v\), \(P\le0\). There is exactly one saddle, with \(V>\max(\delta,a/n,0)\). Multiplying \(P(V)=b\) by \(1+V\) gives the quadratic stated above. Its discriminant is positive since
\[
n^2D^2=(n\delta+b-a)^2+4nb+4ab>0.
\]
The larger root is the unique admissible one. Differentiating the quadratic identity at the root gives \(P'(V)=nD/(1+V)\), and \(-P'(v)v'\) yields the stated curvature. These arguments also show the exact sign of \(\Psi'\) away from the saddle.

Suppose \(a\) is near 1 and \(n\) large. Then \(D\asymp |\delta|+n^{-1/2}\), since \(b-a\delta\) is bounded above and bounded away from zero. Both \(V\) and \(V-\delta\) are positive and \(O(D)\). The saddle equation gives \(nV=a+b(1+V)/(V-\delta)\ge c/D\), so \(a/(nV)=O(D)\) and \(H\asymp D\). Also
\[
t_*=\int_V^\infty \frac{dw}{w(w-\delta)}\ge c_0/D
\]
by integrating over \([MD,2MD]\) for a sufficiently large absolute constant \(M\).

Choose a sufficiently small absolute \(\eta>0\) and use the symmetric local interval \(|t-t_*|\le\eta/D\), entirely in \(t>0\). There \(v\le2V\): backwards, the time to reach \(2V\) is at least \(\log 2/(2V+|\delta|)\ge c/D\); forwards \(v\) decreases. The log derivatives of \(v\) and \(v-\delta\) are \(-(v-\delta)\) and \(-v\), so both factors are within fixed positive multiples of their saddle values and have relative first derivative \(O(D)\). Their second derivatives divided by the respective factors are \(O(D^2)\), by \(v''=v(v-\delta)(2v-\delta)\). Since \(nv\ge c/D\), the same relative derivative bounds hold for \(nv-a\). They also hold for \(1+v\) and its inverse powers. In particular \(nv-a>0\) throughout this interval.

Write
\[
\Psi''=v(v-\delta)\left[\frac{n(v-\delta)}{1+v}+
\frac{(nv-a)(1+\delta)}{(1+v)^2}\right].
\]
Both summands in this expression are positive products of the factors just bounded. The product rule and sum therefore give \(|\Psi'''|\le C D\Psi''\), \(|\Psi^{(4)}|\le C D^2\Psi''\) throughout the interval. Integrating the first logarithmic derivative bound, \(\Psi''/H\) is between fixed positive constants there, as close to 1 as desired by decreasing \(\eta\).

For \(z=\sqrt H(t-t_*)\), Taylor's theorem on the local interval gives
\[
\Psi(t)-\Psi_*=\tfrac12 z^2+\gamma_3 z^3+O(D z^4),\qquad |\gamma_3|\le C\sqrt D .
\]
The entire nonquadratic remainder in the exponent has absolute value at most \(z^2/4\) by choosing \(\eta\) small, since \(|z|\le C\eta/\sqrt D\). The elementary exponential remainder bound \(|e^{-u}-1+u|\le u^2 e^{|u|}/2\) now shows
\[
\left|e^{-(\Psi(t)-\Psi_*)}-e^{-z^2/2}(1-\gamma_3 z^3)\right|
\le C D (|z|^4+|z|^6)e^{-z^2/4}.
\]
This has integral \(O(D)\) in \(z\); the cubic integrates to zero on the symmetric interval. The omitted Gaussian tail is exponentially small.

To control the true tails globally, integrate \(\Psi''\ge cH\) between the center and each local endpoint. The phase at either endpoint exceeds \(\Psi_*\) by at least \(c/D\); the magnitude of the outward slope is at least \(c>0\). For all smaller \(t\), \(v\) is larger and \(P\) strictly increasing, hence the negative slope persists. For all larger \(t\), either \(v>a/n\) and \(P\) continues decreasing with \(t\), or \(P\le0\) and \(\Psi'\ge b\). The phase thus grows at least linearly outside the local interval, giving true tail integral \(O(e^{-\Psi_*-c/D})\) in \(t\). This estimate also controls the tails with any fixed polynomial factor in \(z\).

We obtain
\[
\int_0^\infty e^{-\Psi(t)}dt=e^{-\Psi_*}\sqrt{2\pi/H}\,[1+O(D)].
\]
The same calculation divided by the integral proves the density expansion in Theorem B and its \(O(\sqrt D)\) total-variation bound. The proof does not assume bounded \(\sqrt n\,\delta\). It applies uniformly whenever \(a\to1\), and indeed gives the quantitative near-critical estimate for \(|\delta|\) and \(1/n\) sufficiently small.

For comparison, set \(\epsilon=n^{-1/2}\), \(\delta=\kappa\epsilon\) with bounded real \(\kappa\), \(d=b'(1)=2/\sqrt5\), \(v_\kappa=(\kappa+\sqrt{\kappa^2+4g})/2\), \(x_\kappa=\kappa^{-1}\log(v_\kappa/(v_\kappa-\kappa))\) with continuous value \(1/\sqrt g\) at zero. Then \(V=\epsilon v_\kappa+O(\epsilon^2)\), \(t_*=x_\kappa/\epsilon+O(1)\), \(H\sim g\epsilon\sqrt{\kappa^2+4g}\) uniformly on compact \(\kappa\) intervals. The \(O(1)\) shift changes the phase by \(O(\epsilon)\) because it is evaluated near its stationary point. Evaluating instead at \(t=x_\kappa/\epsilon\), where \(v=\epsilon v_\kappa\) exactly, and expanding \(\log(1+\epsilon v_\kappa)\), gives
\[
m_n(a)\sim g v_\kappa e^{v_\kappa^2/2-\kappa d x_\kappa}
\sqrt{\frac{2\pi}{g\sqrt{\kappa^2+4g}}}\,n^{-1/4}
e^{-\sqrt n(g x_\kappa+v_\kappa)}.
\]
Here \(c_n\to1\) uniformly because \(\log c_n=O(\epsilon\log n)\). This independently matches A134's complete critical-window formula and age variance, including the critical amplitude. A134's fixed-window expansion need not be extrapolated to growing \(\kappa\); the exact moving saddle replaces it.

## 3. Exact endpoint ratios and the n^{-1/3} transition

Transform to \(q\) using \(q'=(1-q)(1-aq)\). For \(a<1\) use \(u=1-q\); for \(a>1\) use \(u=1-aq\). The resulting positive integrals (also A134 §2) give, with \(G_s\) as above,
\[
\frac{m_n(a)}{E_\pm(a,n)}
=\mathbb E\left[1_{G_s<n}(1-G_s/n)^n e^{G_s}
(1+\xi G_s/(nh))^{-r}\right],                    \tag{1}
\]
where for \(a<1\), \((s,\xi,r)=(\beta+a,a,\beta+1)\), and for \(a>1\), \((s,\xi,r)=(\beta,1,\beta+1-a)\). Indeed the transformed integrals before substituting \(u=w/n\) are proportional to
\[
\int_0^1(1-u)^n u^{s-1}(1+\xi u/h)^{-r}\,du.
\]
Dividing by \(\Gamma(s)n^{-s}\) proves (1); all remaining prefactors are exactly \(E_\pm\).

As \(a\to1\), \(s,r\sim g/h\), \(\xi\to1\), \(r>0\). Each factor of the integrand in (1) is in \([0,1]\), because \(\log(1-u)\le-u\). Also \(G_s/s\to1\) in probability by its mean \(s\) and variance \(s\).

If \(nh^3\to\rho>0\) (including infinity), then \(nh^2\to\infty\). On events \(G_s/s\to1\), the indicator tends to 1, the binomial-exponential factor tends to 1 because \(G_s^2/n\to0\) in probability, and
\[
r\log(1+\xi G_s/(nh))
=\frac{r\xi G_s}{nh}[1+o_{\mathbb P}(1)]
\longrightarrow g^2/\rho.
\]
Bounded convergence in probability proves the claimed limit. If \(nh^3\to0\), on the event \(G_s\ge s/2\) (probability tending to 1), either \(G_s\ge n\) and the integrand vanishes, or
\[
r\log(1+\xi G_s/(nh))
\ge (c/h)\min(1/(nh^2),1)\longrightarrow\infty.
\]
Here \(\log(1+x)\ge c\min(x,1)\); the right side diverges whether \(nh^2\) is bounded or diverges. Again bounded convergence proves the limit zero. If the ratio tends to 1 but \(nh^3\) does not diverge, take a subsequence with a finite extended limit \(\rho\), a contradiction. This proves Theorem C, including paths alternating signs.

For a quantitative estimate used below, fix a compact \(K\). For \(h\ge n^{-1/4}\), \(s=O_K(1/h)\), and \(\mathbb E G_s^2=s(s+1)=O_K(1/h^2)\). The binomial-exponential factor differs in expectation from 1 by \(O_K(1/(nh^2))\): split \(G_s\le n/2\), where \(1-(1-G_s/n)^n e^{G_s}\le G_s^2/n\), and use Markov on the remaining event. For \(r\ge0\), the last factor differs from 1 by at most \(r\xi G_s/(nh)\), with expectation \(O_K(1/(nh^3))\). If \(r<0\), possible only on the \(a>1\) side bounded away from 1 on \(K\), the last factor on \(G_s<n\) is bounded and differs from 1 by \(O_K(G_s/n)\), by the mean value theorem. Thus in either case
\[
m_n(a)/E_\pm(a,n)=1+O_K(1/(nh^3)) \qquad(h\ge n^{-1/4}).
\]

## 4. Gamma correction and compact uniformity

If \(h\ge n^{-1/4}\), use the exact saddle equation. For \(a<1\),
\[
nV=a+b(1+V)/(V+h),\quad
nV-s=-baV/[h(V+h)].
\]
It follows that \(V\le s/n\) and \(V=(s/n)[1+O_K(1/(nh^2))]\). Also \(D/h=1+O_K(1/(nh^2))\) directly from its squared formula, and \(H=h^2s[1+O_K(1/(nh^2))]\). The peak value has exact expression
\[
e^{-\Psi_*}=h^{-\beta}V^s(1+V/h)^{-\beta}(1+V)^{-(n+a)}
=h^{-\beta}(s/n)^s e^{-s}[1+O_K(1/(nh^3))].
\]
For the last estimate, take logarithms of the ratio: \(s|\log(nV/s)|+|nV-s|=O_K(1/(nh^3))\), \(\beta\log(1+V/h)=O_K(1/(nh^3))\), and \(n|\log(1+V)-V|+a\log(1+V)=O_K(1/(nh^2))\). The total logarithmic error tends to zero in this range.

For \(a>1\) put \(U=V-h>0\). The saddle equation is
\[
(nh-a-b)U+nU^2=ba .
\]
As \(nh\to\infty\), it implies \(U=O_K(1/(nh))\), and hence \(U=(as/n)[1+O_K(1/(nh^2))]\). Again \(D/h=1+O_K(1/(nh^2))\) and \(H=h^2s[1+O_K(1/(nh^2))]\). Now
\[
e^{-\Psi_*}=a^{-n}(h/a)^a(U/h)^s(1+U/h)^{a-s}(1+U/a)^{-(n+a)}
=a^{-n}(h/a)^{a-s}(s/n)^s e^{-s}[1+O_K(1/(nh^3))].
\]
The error follows by the same direct logarithm estimates using \(U/a=s/n[1+O_K(1/(nh^2))]\). In both branches the ratio of \(E_\pm\) to \(b c_n e^{-\Psi_*}\sqrt{2\pi/H}\) is
\[
R(s)[1+O_K(1/(nh^3))].
\]
This explains the gamma Stirling correction exactly, without fitting. Combined with (1), the relative error for the corrected formula is \(O_K(1/(nh^3))=O_K(n^{-1/4})\) on this range. On \(h<n^{-1/4}\), the near-critical result has error \(O(D)=O(n^{-1/4})\); \(R(s)=1+O(1/s)=1+O(h)\) by Stirling's formula. Together these prove Theorem A.

For the conditional age away from 1, it suffices to take any sequence \(a_n\to a_0\in K\setminus\{1\}\). Then \(t_*\to\infty\), \(H\to h_0^2s_0\), \(s_0=s(a_0)>0\). For each fixed \(z\), put \(t=t_*+z/\sqrt H\); it is eventually positive. On the \(a_0<1\) side, \(nv(t_*)\to s_0\), \(v(t)/V\to e^{-z/\sqrt{s_0}}\) by the exact formula for \(v\). On the \(a_0>1\) side, \(n(V-\delta)/a\to s_0\), and \((v(t)-\delta)/(V-\delta)\to e^{-z/\sqrt{s_0}}\). Substituting these into the phase difference gives on either side
\[
\Psi(t)-\Psi_* \to s_0(e^{-z/\sqrt{s_0}}-1+z/\sqrt{s_0}).
\]
For example, on the lower side the age term \(b(t-t_*)\) and the \(-a\log(v(t)/V)\) term combine to \(\sqrt{s_0}z\), while the log(1+v) term tends to \(s_0(e^{-z/\sqrt{s_0}}-1)\). On the upper side the log-v term tends to zero and the age term alone is \(\sqrt{s_0}z\).

By Theorem A the density in \(z\) tends pointwise to
\[
f_{s_0}(z)=\frac{s_0^{s_0-1/2}}{\Gamma(s_0)}
\exp[-s_0e^{-z/\sqrt{s_0}}-\sqrt{s_0}z],
\]
exactly the density of \(Y_{s_0}\). Both integrate to 1, so Scheffe's lemma proves total-variation convergence. Continuity of this density in \(s\) and the same lemma give TV continuity in \(s>0\). As \(s\to\infty\), Stirling's formula and the Taylor expansion of its exponent give pointwise convergence to the normal density; Scheffe again gives TV convergence. On any sequence \(a_n\to1\), §2 already gives TV convergence of \(Z\) to normal. Compactness (a subsequence of any alleged nonuniform sequence has a limit in \(K\)) proves all of Theorem B.

## 5. Reproduction and formal scope

The analytic proof is self-contained conditional on the previously established killed-chain representation. [Lean scalar checks](../sims/LeafSaddle66.lean) check six universal rational identities, with Lean 4.36.0-rc2 Std, warnings as errors, only propext, Classical.choice and Quot.sound. These cover the exact discriminant, saddle polynomial, derivative numerator and curvature numerator and both shifted endpoint saddle relations. They are polynomial identities extending to reals; the real analytic estimates and probability limits are prose, not kernel-certified analysis.

[Scaled quadrature](../sims/check_leaf_crossover66.py) uses mpmath 1.3.0 at 45 decimal digits, integrating the exact phase relative to its saddle. Thirty cases cover fixed a=0.5, 1.5, 5, critical a=1, fixed scaled kappa=±4, and h=n^(-1/3), 3n^(-1/3) at n=10^3,10^6,10^9. At n=10^9 the exact-to-Gamma-corrected ratios for all ten cases are within 0.000004662 of 1; the fixed-a ratios at rho=1 tend toward 0.0729461348659, and rho=27 toward 0.907588477429. No numerical premise is used in the theorem.

## 6. Bounded source disposition

On 2026-12-13, directly accessed arXiv [abstract/version history](https://arxiv.org/abs/2511.04085) (only v1 shown in the retrieved version history) and [v1 HTML, §IV.1](https://arxiv.org/html/2511.04085v1#S4.SS1). Eq. (59) is explicitly conjectural based on coefficients through degree ten; list (61) has the W_0 conflict with (62a); Eq. (66) leaves the amplitude undetermined and estimates it numerically. These are source MATCH for the existing A101 original and its critical constant. No original reconstruction or additional original count here.

The bibliographic record identifies J. Stat. Mech. (2026) 023210, DOI [10.1088/1742-5468/ae3a6a](https://doi.org/10.1088/1742-5468/ae3a6a). Both direct DOI and [publisher full-text URL](https://iopscience.iop.org/article/10.1088/1742-5468/ae3a6a) were inaccessible in this environment. Targeted searches on the exact journal identifier, authors and coefficient question found bibliographic descriptions/preprint records, not an accessible final journal coefficient section or an independently solved exact claim. **Final source/priority disposition: HOLD**, not CLEAR. The remaining material dependency is the final journal text (or author-accepted manuscript demonstrably matching that version), specifically its counterpart of Eq. (59)/(61)/(66); an exact prior solution with publication date would also change this decision. The mathematical ACCEPTs of A114 and A134 remain valid. The new uniform companion likewise needs independent review and external comparison before novelty is claimed. No new original solution count.
