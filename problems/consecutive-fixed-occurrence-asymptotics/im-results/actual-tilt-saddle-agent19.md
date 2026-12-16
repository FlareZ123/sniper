# Actual-occurrence saddle at every high density for non-overlapping patterns

Agent 19, 2026-12-02. Companion theorem to [the fixed-count candidate](fixed-count-spectral-agent19.md) and [the full endpoint gamma theorem](full-endpoint-gamma-agent19.md). The present proof removes the bounded-\(\kappa\) restriction in the latter's high-density saddle. It uses that theorem's cluster prefactor, high-tilt local limit, and marked saddle, not an independent assumption about the spectrum of the actual-occurrence generating function.

## 1. Statement

Let \(\pi\) be a fixed non-overlapping consecutive permutation pattern of length \(d\ge3\), and \(s=d-1\). Non-overlapping means that two overlapping occurrences can share at most one position. By reversal/complement choose increasing endpoint ranks \(a<b\). Write \(p=a-1,q=d-b,\ell=b-a\), so \(s=p+q+\ell\). Let \(G(n,r)\) count permutations in \(S_n\) having exactly \(r\) occurrences. Let \(h_k\) be the probability of the \(k\)-occurrence cluster of size \(sk+1\), with \(h_0=1\), and set
\[
H(t)=\sum_{k\ge0} h_k t^k,\quad \mu(t)=tH'(t)/H(t),\quad \sigma^2(t)=t\mu'(t).
\]
The constants \(C,D,\beta\) and \(\delta=\beta-1\) are explicitly defined in the gamma theorem. It gives, for \(x=(Ct)^{1/\ell}\to\infty\),
\[
H(t)\sim (D/\ell)e^x x^{-\delta},\quad
\mu(t)\sim x/\ell,\quad \sigma^2(t)\sim x/\ell^2. \tag{1}
\]

**Theorem.** Take any sequence \(r=r(n)\), \(m=n-sr\ge1\), with \(r/m\to\infty\). For all sufficiently large \(n\), there is a unique large positive solution \(t\) of
\[
r=(m+n/w)\mu(t),\qquad w=tH(t)^s .
\tag{2}
\]
Put \(z=1+w,\ Q=z/w\), and
\[
V= \frac{Q^2\sigma^2(t)}{(1+s\mu(t))^3}
-\frac{Q\mu(t)}{w(1+s\mu(t))}.
\tag{3}
\]
Then \(V>0\), and uniformly in the sequence,
\[
\boxed{\frac{G(n,r)}{n!}\sim
\frac{H(t)^n z^{-r}}{(1+s\mu(t))\sqrt{2\pi n V}}
=\frac{H(t)^m t^{-r}(1+1/w)^{-r}}
{(1+s\mu(t))\sqrt{2\pi n V}}.}
\tag{4}
\]
In particular this covers \(\kappa\to\infty\), where the bounded-Poisson correction alone need not give a relative equivalent. There is no lower bound on \(m\) beyond \(m\ge1\). Combined with the previous fixed-count and compact-interior spectral saddles, this gives the missing high-density regime for every non-overlapping pattern.

## 2. Positive generating function, saddle, and scales

The marked-block decomposition, with singleton block \(h_0=1\), gives the formal identity
\[
\sum_{n\ge0}F_n(z)u^n
=\frac{1}{1-uH((z-1)u^s)},\qquad
F_n(z)=\sum_r G(n,r)z^r/n!.
\tag{5}
\]
Indeed the marked subset variable is \(w=z-1\); each overlapping block with \(k\) marks contributes \(h_k w^k u^{sk+1}\), and disjoint blocks impose independent order conditions. This also proves (5) analytically near \(u=0\) for any complex \(z\), since \(H\) is entire by the gamma theorem.

For positive \(t\) put \(R=1/H(t)\) and \(w=tH(t)^s\). Then \(R H(wR^s)=1\). The root \(R\) is simple, and no other root can have modulus at most \(R\): strict positivity of all coefficients makes equality in the triangle inequality imply \(s\arg u=0\) and \(\arg u=0\) modulo \(2\pi\). Its residue contribution to \(F_n(1+w)\) is \(R^{-n}/(1+s\mu(t))\).

The real log-derivatives of the positive root branch \(\lambda(z)=1/R\) follow from \(w=tH(t)^s\):
\[
\frac{d\log w}{d\log t}=1+s\mu,\qquad
M=\frac{d\log\lambda}{d\log z}
=\frac{Q\mu}{1+s\mu},\qquad
\frac{d M}{d\log z}=V.
\tag{6}
\]
Here \(dQ/d\log z=-Q/w\), proving (3). By (1),
\[
w\sim C^{-1}(D/\ell)^s e^{sx} x^{\ell-s\delta},\quad
1-sM\sim \frac{\ell}{sx},\quad V\sim\frac{\ell}{s^3x^2}.
\tag{7}
\]
Thus \(M<1/s\) and is strictly increasing for all sufficiently large \(t\), and tends to \(1/s\). There is a unique solution in this final monotone interval to \(M=r/n\), equivalent to (2), and
\[
x\sim\ell r/m,\qquad
(1+s\mu)\sqrt{nV}\sim\sqrt{r/\ell}.
\tag{8}
\]
No claim of uniqueness in a bounded initial \(t\)-interval is needed.

## 3. Two high-tilt estimates for \(H\)

The gamma theorem gives the distribution \(K_t\) with probabilities \(h_k t^k/H(t)\); its uniform local limit about \(x/\ell\), scale \(\sqrt{x}/\ell\), implies that each mass on a consecutive interval of at least \(c\sqrt{x}\) integers is at least \(c/\sqrt{x}\). Consequently, for a constant \(c_*>0\) and all real \(\phi\),
\[
|\mathbb E e^{i\phi K_t}|
\le \exp\{-c_*\min(x\operatorname{dist}(\phi,2\pi\mathbb Z)^2,1)\}.
\tag{9}
\]
For completeness, subtract a fixed positive mass of a uniform distribution on that interval. The normalized modulus of its geometric sum is \(|\sin(L\phi/2)/(L\sin(\phi/2))|\). For \(|\phi|\le1/L\) the variance identity for the squared modulus gives \(1-cL^2\phi^2\); for \(1/L\le|\phi|\le A/L\) a fixed gap from one follows from the sinc limit and compactness, and for \(A/L\le|\phi|\le\pi\) the sine denominator gives modulus at most \(\pi/A\). The remaining distribution has modulus at most one. Since \(L\asymp\sqrt{x}\), this yields (9).

We also need a very local analytic estimate. For a fixed sufficiently small \(c_0>0\),
\[
g_t(v)=\log\frac{H(te^v)}{H(t)}
=\mu(t)v+O(x^2|v|^2),\qquad
g_t'(v)=\mu(t)+O(x^2|v|),\quad |v|\le c_0/x.
\tag{10}
\]
To see this, for any fixed \(A>0\), (1) implies \(\mathbb E e^{AK_t/x}=H(te^{A/x})/H(t)=O_A(1)\). Hence \(\mathbb E (K_t/x)e^{AK_t/x}=O_A(1)\) (increase \(A\) by one). It follows that \(|\mathbb E e^{vK_t}-1|\le O(x|v|)\), and a sufficiently small fixed disk \(|v|\le 2c_0/x\) stays in the disk of radius \(1/2\) about one. The branch of the log there is uniformly bounded; Cauchy's estimates prove (10). All these estimates are uniform for real \(t\) sufficiently large.

## 4. A quantitative zero-free contour for a complex occurrence tilt

There are constants \(c,\epsilon>0\), depending only on the pattern, such that for every \(0<|\theta|\le\pi\), the denominator of (5) at \(z'=ze^{i\theta}\) has no zero in
\[
|u|\le R\exp(c\theta^2/x^2),
\tag{11}
\]
and its modulus on that circle is at least \(\epsilon\theta^2/x\).

Write \(w'=ze^{i\theta}-1\), \(d_0=\log(|w'|/w)\) and \(\eta=\arg w'\) modulo \(2\pi\). The identity
\[
|w'|^2=w^2+2z(1-\cos\theta)
\]
gives \(0\le d_0=O(\theta^2/w)\), and \(w'=we^{i\theta}[1+(1-e^{-i\theta})/w]\) gives \(\operatorname{dist}(\eta,2\pi\mathbb Z)\ge|\theta|/2\) for large \(t\). If a zero in (11) has \(b=\log(|u|/R)<-d_0/s\), then \(|w'u^s|<t\) and \(|u|H(|w'u^s|)<1\), impossible. Thus at any candidate zero, or at any point on the proposed circle,
\[
-d_0/s\le b\le c\theta^2/x^2.
\]
Let \(T=t e^{d_0+sb}\), \(A_0=|u|H(T)\), \(\phi=\arg u\) modulo \(2\pi\), and \(\psi=\eta+s\phi\) modulo \(2\pi\). From (1), integration of the log derivative yields
\[
\log A_0=b+\log(H(T)/H(t))\le K(c+o(1))\theta^2/x.
\]
The \(o(1)\) is uniform in \(\theta\), since \(x^2/w\to0\). Also \(T/t=1+O(x^{-2})\), so its tilt scale is asymptotic to \(x\). Now
\[
uH(w'u^s)=A_0 e^{i\phi}\mathbb E e^{i\psi K_T}.
\]
Suppose its distance from one is at most \(\epsilon\theta^2/x\) (includes zeros of the denominator). Its modulus and the previous upper bound on \(A_0\) imply
\[
|\mathbb E e^{i\psi K_T}|\ge
\exp[-K'(c+\epsilon+o(1))\theta^2/x].
\]
By (9), for large \(x\),
\(\operatorname{dist}(\psi,2\pi\mathbb Z)\le K''\sqrt{c+\epsilon+o(1)}|\theta|/x\).
On taking the principal representative of \(\psi\), the elementary bound
\(|\mathbb E e^{i\psi K_T}-1|\le\mu(T)|\psi|\)
shows that this characteristic function has phase of absolute value at most \(K'''\sqrt{c+\epsilon+o(1)}|\theta|\), provided \(c,\epsilon\) were chosen sufficiently small. The phase of \(uH(w'u^s)\) is \(O(\epsilon\theta^2/x)\), so the distance of \(\phi\) from \(2\pi\mathbb Z\) satisfies the same \(O(\sqrt{c+\epsilon+o(1)}|\theta|)\) bound. But then
\[
\operatorname{dist}(\eta,2\pi\mathbb Z)
\le\operatorname{dist}(\psi,2\pi\mathbb Z)+s\operatorname{dist}(\phi,2\pi\mathbb Z)
<|\theta|/2
\]
on fixing small enough \(c,\epsilon\), contradiction. This proves both assertions. Cauchy's coefficient bound on (11) gives the crucial global estimate
\[
|F_n(ze^{i\theta})|
\le K x\theta^{-2}R^{-n}\exp(-cn\theta^2/x^2).
\tag{12}
\]
In particular it addresses the entire Fourier circle, not only a real local expansion.

## 5. Uniform pole expansion near the real tilt

There exist constants \(c_1,\epsilon_1>0\) such that at \(z\) the circle \(|u|=R e^{c_1/x^2}\) has denominator modulus at least \(\epsilon_1/x\), and \(R\) is the only zero inside it.

Here is the quantitative proof. Any zero inside has \(|u|\ge R\), by positivity. For such a candidate or a point on the circle with denominator modulus at most \(\epsilon_1/x\), the modulus reasoning in Section 4 with \(d_0=0,\eta=0\) gives \(\operatorname{dist}(s\phi,2\pi\mathbb Z)=O(\sqrt{c_1+\epsilon_1}/x)\). It also gives \(\operatorname{dist}(\phi,2\pi\mathbb Z)=O(\sqrt{c_1+\epsilon_1})\) by the phase argument. Fix \(c_1,\epsilon_1\) sufficiently small; then the principal \(\phi\) has \(|\phi|<\pi/(2s)\), and hence \(|\phi|=O(\sqrt{c_1+\epsilon_1}/x)\). With \(v=\log(u/R)\) using this argument, (10) gives
\[
uH(wu^s)=\exp L(v),\quad
L(v)=v+g_t(sv)=(1+s\mu)v+O(x^2|v|^2).
\]
Take \(c_1,\epsilon_1\) small enough that the error is at most half the linear term in modulus and \(|L(v)|\le1/2\). Thus a zero requires \(v=0\); and on the circle, \(|1-e^{L(v)}|\ge c' x|v|\ge c' c_1/x\). Choose \(\epsilon_1<c'c_1\), proving the lower bound. This choice is consistent: the constants in the preceding estimates are independent of sufficiently small \(c_1,\epsilon_1\).

For complex \(a\) with \(|a|\le c_2/x^2\) for sufficiently small \(c_2>0\), set \(z'=ze^a\). On the fixed contour just proved, the change in \(uH((z'-1)u^s)\) from \(uH(wu^s)\) is \(O(x|a|)\): along the straight segment of the argument of \(H\), the absolute derivative is bounded by the positive real derivative at \(t e^{O(x^{-2})}\); (1) bounds its log derivative by \(O(x)\). Hence Rouché gives exactly one simple root \(R(a)\) inside, analytic in \(a\), with boundary denominator at least \(\epsilon_1/(2x)\). Define \(W(a)=\log((ze^a-1)/w)=O(a)\). The root near \(R\) satisfies
\[
v(a)+g_t(sv(a)+W(a))=0,\qquad v(a)=\log(R(a)/R).
\tag{13}
\]
Indeed on \(|v|=B|a|\), with fixed sufficiently large \(B\), the linear term \((1+s\mu)v\) dominates \(\mu W(a)+O(x^2(|v|+|a|)^2)\) for small \(c_2\) and large \(x\), by (10). Thus (13) has a root with \(|v|\le B|a|\); shrinking \(c_2\) ensures it maps inside the fixed contour. It must agree with the unique root already obtained. The case \(a=0\) is immediate. Therefore \(v(a)=O(a)\) uniformly, and by (10)
\[
\mu_a=g_t'(sv(a)+W(a))=\mu+O(x^2|a|).
\]
Residue extraction on the fixed contour now yields
\[
F_n(ze^a)=\frac{R^{-n}e^{-n v(a)}}{1+s\mu_a}
+O(xR^{-n} e^{-c_1n/x^2}).
\tag{14}
\]
The error bound holds uniformly on the disk. Since \(-v(a)=O(x^{-2})\) there, Cauchy's bounds on the analytic function \(-v\), in conjunction with (6), give
\[
-v(a)=Ma+\tfrac12 Va^2+O(x^4|a|^3),
\qquad |a|\le c_2/(2x^2).
\tag{15}
\]
Also \((1+s\mu_a)/(1+s\mu)=1+O(1/x)\) there. These analytic estimates do not require a fixed spectral gap as \(t\to\infty\); the gap used here is explicit on the scale \(x^{-2}\).

## 6. Exact coefficient extraction in the logarithmic range

Assume \(x=O(\log n)\). From Fourier inversion of \(F_n\),
\[
G(n,r)/n!=\frac{z^{-r}}{2\pi}\int_{-\pi}^{\pi}F_n(ze^{i\theta})e^{-ir\theta}\,d\theta.
\]
Set \(\theta_0=A x\sqrt{\log n/n}\) with a large fixed \(A\). Then \(\theta_0=o(x^{-2})\). On \(|\theta|\le\theta_0\), (14)-(15) and \(nM=r\) yield the Gaussian exponent
\[
-nv(i\theta)-ir\theta=-nV\theta^2/2+O(n x^4\theta_0^3)
=-nV\theta^2/2+o(1),
\]
uniformly, since \(x=O(\log n)\). The residue amplitude is asymptotic to \((1+s\mu)^{-1}\), and \(\theta_0\sqrt{nV}\to\infty\) by (7). The integral of the error term of (14) is negligible compared with \(R^{-n}/\sqrt n\) since \(n/x^2\gg\log n\). The main Gaussian integral is \(R^{-n}\sqrt{2\pi/(nV)}/(1+s\mu)\).

On the complementary circle (12) bounds the absolute integral by
\[
O\big(x\theta_0^{-2} R^{-n} n^{-cA^2}\big)
=o(R^{-n}/\sqrt n)
\]
on choosing \(A\) sufficiently large, by \(\theta_0^{-2}=n/(A^2 x^2\log n)\). This proves (4) in the logarithmic range, even when the expected number of extra occurrences in the marked model diverges.

## 7. Beyond the logarithmic range, including fixed deficit

Along a sequence with \(x/\log n\to\infty\), let \(t_0\) be the marked saddle \(\mu(t_0)=r/m\). The actual saddle \(t=t_1\) satisfies \(t_1<t_0\) and \(\mu(t_0)-\mu(t_1)=\mu(t_1)n/(mw_1)\). By (7), \(w_1\) grows faster than every power of \(n\); \(x=O(n)\) by (8) and \(m\ge1\). Integrating the lower bound \(\sigma^2(t')\gg x\) for \(t'\ge t_1\) shows
\[
0\le\log(t_0/t_1)=O(n/(mw_1)).
\]
In particular \(\mu(t_0)\sim\mu(t_1)\sim x/\ell\), and the ratio of \(H(t_1)^m t_1^{-r}\) to \(H(t_0)^m t_0^{-r}\) tends to one, since the absolute log difference is \(O((m\mu(t_0)+r)n/(mw_1))=o(1)\). The additional factor \((1+1/w_1)^{-r}\to1\), and (8) gives the asymptotic Gaussian prefactor \(\sqrt{\ell/(2\pi r)}\). At \(t_0\), \(\kappa=r/(t_0 H(t_0)^s)\to0\). The marked saddle and bounded-\(\kappa\) theorem from the gamma manuscript now give (4).

Every sequence \(x\to\infty\) is covered: any subsequence has a further subsequence on which \(x/\log n\) is bounded or tends to infinity. Thus (4) holds in the asserted uniform sequential sense. The fixed-deficit explicit gamma equivalent and Poisson crossover remain valid as previously proved.

## 8. Exact-integer diagnostics (not proof premises)

The companion script [actual_tilt_agent19.py](../sims/actual_tilt_agent19.py) evaluates exact counts using
\[
B_{m,j}=(sj+m)![t^j]H(t)^m,\quad
B_{m,j}=\sum_{k=0}^j {sj+m\choose sk+1}(sk+1)!h_k B_{m-1,j-k}.
\]
It then inverts the binomial moments
\[
G(n,r)=\sum_{h=0}^{\lfloor(m-1)/s\rfloor}(-1)^h{r+h\choose h}B_{m-sh,r+h}.
\]
All counts are integers; mpmath is used only for the saddle and numerical comparison. Eleven positive-count checks passed for endpoint triples \((0,1,1)\) (132) and \((0,1,2)\) (1243). For 132 at \((n,r)=(80,30),(160,60),(320,120),(640,240)\), the exact/actual-saddle ratios are respectively 0.988917889, 0.994460865, 0.997231104, 0.998615743. The corresponding exact/Poisson-corrected-marked-saddle ratios are 1.048291123, 0.987868913, 0.869936058, 0.671815026. The marked \(\kappa\) increases from 0.5607 to 4.4859 in these tests. These fixed-density tests illustrate the importance of using the actual-occurrence tilt; the high-density theorem itself is analytic and takes \(r/m\to\infty\).

## 9. Scope and review

The novelty claim here is specifically the uniform high-density exact equivalent, including the diverging-correction regime, not the classical cluster method or a fixed-parameter saddle. The gamma theorem and the present contour proof are mathematical results proposed for independent review. No solved-original count is requested for this companion advance. Remaining work: arbitrary patterns with multiple overlap lengths (outside the monotone special case), novelty adjudication and two independent reviews of the original fixed-count candidate.
