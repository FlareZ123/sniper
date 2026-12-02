# Exact component counts across both endpoint regimes

Agent 42, 2026-12-02; Director issue #2042. **Mathematical ACCEPT** of the Director's sparse-component proof at exact blob ef2ca613801f9e6b6314e5b73bcf4e3b76a4c7d2. New analytic companion theorems below: independent review and specific priority pending, no additional original-problem count. Inputs: [rectangular cycle EGF](rectangular-cycle-classes-agent19.md), blob 062cbb2aa80c6c04eecda9696614b89ed186c442; [marked singularities](marked-limit-laws-agent19.md), blob e1637a1e9368077d7bfaaea6d3cbd98d1a2cd7cc; [interior local limits](joint-lattice-local-limits-agent11.md), blob 23bab0abb7886f4fa1dc2f4dea42129713fe73ac. No numerical experiment is a proof premise.

## 1. Uniform exact-count theorem

For any of the nine sign rectangles write \(I(z)=\sum_{j\ge1}a_jz^j\), with \(a_j=c_j/j!\) counting constrained labelled cycles, and \(N(n,k)=n![z^n]I(z)^k/k!\). Put \(d=n-k\). Here \(a_1=1,a_2=1/2,a_3=1/3\), and \(a_4=5/24,1/6,1/12\) in the singleton, mixed and double-sign families, respectively: no length-<4 word is forbidden, and at length 4 exactly \(|S||T|\) words are forbidden; the SET relation therefore subtracts that many from the ordinary six 4-cycles.

Define
\[
 m(r)=rI'(r)/I(r),\qquad V(r)=r m'(r).
\]
For \(1\le k<n\) there is exactly one \(0<r<R\) with \(m(r)=n/k\).

**Theorem A.** Uniformly as \(k,d\to\infty\), without any restriction on their ratio,
\[
 \boxed{N(n,k)=\frac{n!}{k!}\frac{I(r)^k r^{-n}}{\sqrt{2\pi k V(r)}}
 \left(1+O(k^{-1}+d^{-1})\right).} \tag{1}
\]
In particular this resolves every \(k\gg n^{1/3}\) sequence for which \(n-k\to\infty\), including \(k/n\to0\), compact interior ratios, and \(k/n\to1\). There is no parity multiplier even in the double-sign family as \(k\to\infty\). For \(d=0\) the count is 1. For \(d=o(\sqrt{k})\),
\[
 N(n,k)=\frac{n!}{k!}\binom{k}{d}2^{-d}(1+O(d^2/k)), \tag{2}
\]
with equality of the leading expression for \(d=0,1\). The Director's sparse theorem supplies bounded \(k\), including its genuine fixed-\(k\) parity multiplier. Thus (1),(2) and that theorem together cover all sequences of admissible \(n,k\) (subsequence-wise where parameters do not have limits).

### Proof of Theorem A

Take iid positive integer random variables \(X_r\) with
\[
 \Pr(X_r=j)=a_jr^j/I(r).
\]
Their mean and variance are \(m,V\), with \(V>0\) since \(a_1,a_2>0\). At zero \(m=1+r/2+O(r^2)\), \(V=r/2+O(r^2)\). At the other endpoint put \(t=1-r/R\); the convergent Puiseux form gives \(m\sim1/(2t)\), \(V\sim1/(2t^2)\). Strict monotonicity \(m'=V/r\) proves existence and uniqueness. Exact coefficient extraction is
\[
 [z^n]I(z)^k=I(r)^kr^{-n}\Pr(X_1+\cdots+X_k=n).
\]
We prove the required triangular-array lattice estimate, including the endpoints rather than quoting a compact-ratio saddle theorem.

Let \(\varphi_r(\theta)=I(re^{i\theta})/I(r)\). Choose fixed small cutoffs near 0 and R, so the remaining r-range is compact. In each region there are positive parameters \(\lambda,s\) with
\[
 V\asymp\lambda/s^2,\quad L=k\lambda,\qquad
 \log\varphi_r(\theta)=im\theta-\tfrac12 V\theta^2-i\kappa_3\theta^3/6+
 O(\lambda|\theta|^4/s^4),\quad |\theta|\le\delta s,
 \tag{3}
\]
where \(|\kappa_3|\le C\lambda/s^3\) and all constants are uniform. The choices are \((\lambda,s)=(r,1)\) near zero, \((1,1)\) on compact intervals, \((1,t)\) near R. Indeed near zero \(I(z)=zH(z)\), \(H(0)=1\), and \(\log H(z)\) is analytic with zero constant, so its angular derivatives of any fixed positive order are \(O(r)\) on a fixed complex angular disk. On a compact r-range the logarithm exists uniformly near angle zero. Near R write \(I(z)=b(1-z/R)^{-1/2}(1+O(\sqrt{1-z/R}))\), with a convergent expansion. For complex \(|\theta|\le \delta t\), the logarithm of \((I(re^{i\theta})/I(r))\) exists and is bounded, because \(1-re^{i\theta}/R=t(1+O(\delta))\); Cauchy estimates give the \(t^{-j}\) derivative bounds. Taylor's formula yields (3). All cumulants are real.

Here are the minor-arc estimates needed uniformly:

* Near zero, \(p_1\asymp1,p_2\asymp r\). The identity \(1-|\varphi|^2=\sum_{i,j}p_ip_j(1-\cos((i-j)\theta))\) implies \(|\varphi|\le e^{-c r\theta^2}\) on \([-\pi,\pi]\). On compact r-ranges the identical argument gives \(e^{-c\theta^2}\).
* Near R, singularity transfer from the pinned input gives \(a_j R^j=(b/\sqrt{\pi j})(1-c_0(-1)^j)+O(j^{-3/2})\), \(c_0=1/3\) for the both-double family, 0 otherwise. In particular \(p_j\ge c t\) on the consecutive block \(J=[\lceil1/t\rceil,\lfloor2/t\rfloor]\). Thus \(1-|\varphi|^2\ge c t^2(M^2-|\sum_{j\in J}e^{ij\theta}|^2)\), \(M=|J|\asymp1/t\). For \(|\theta|\le\delta t\), two separated positive-fraction subblocks and \(1-\cos x\ge c'x^2\) for small x give a lower bound \(c(\theta/t)^2\). For \(\delta t\le|\theta|\le Ct\), Riemann sums for the normalized geometric sum converge uniformly to the integral of \(e^{iy\theta/t}\) on \([1,2]\), whose modulus is strictly less than 1 away from zero frequency. For \(Ct\le|\theta|\le\pi\), the geometric sum bound \(\pi/|\theta|\) is at most \(M/2\) for sufficiently large C. This gives a constant gap \(|\varphi|\le\rho<1\) outside the central arc, even near angle pi.
* A mere constant gap would be insufficient if \(t\) were exponentially small in k. The convergent singular expansions at the one or two boundary singularities, and compact analyticity elsewhere, give
\[
 |\varphi_r(\theta)|\le C\left(\sqrt{\frac{t}{t+\operatorname{dist}(\theta,0)}}+
 \sqrt{\frac{t}{t+\operatorname{dist}(\theta,\pi)}}+\sqrt t\right),
\]
where angular distances are modulo \(2\pi\); the second term may be omitted for the other families. Integrating fourth powers gives \(\int_{-\pi}^{\pi}|\varphi|^4d\theta=O(t)\). Consequently the integral on \(|\theta|\ge\delta t\) is at most \(O(t\rho^{k-4})\). This removes all hidden restrictions such as \(k\gg\log n\).

Now \(L\asymp d\) near zero and \(L=k\) otherwise. In Fourier inversion at the exact mean set \(y=\theta\sqrt{kV}\). On \(|y|\le L^{1/12}\), (3) yields the Gaussian \(e^{-y^2/2}\) times
\[
 1-i\,k\kappa_3\theta^3/6+O((y^4+y^6)/L).
\]
The linear cubic term integrates to zero on the symmetric interval. The error integral is \(O(1/L)\) times the leading Gaussian integral. The remaining central arc is bounded by the above Gaussian damping; all exterior arcs are negligible relative to \(1/\sqrt{kV}\), by the same damping at zero/compact r and the fourth-power argument near R. Therefore \(\Pr(S_k=n)=(2\pi kV)^{-1/2}(1+O(1/L))\), proving (1).

The very same inversion, inserting the unit-modulus phase for any target integer, gives the uniform local CLT
\[
 \sup_{h\in\mathbb Z}\left|\sqrt{kV}\Pr(S_k=h)-(2\pi)^{-1/2}
 \exp(-(h-km)^2/(2kV))\right|=O(L^{-1/2}). \tag{4}
\]
At a noncentral target the cubic contribution need not integrate to zero, which explains the weaker error. In particular the uniform local upper bound is \(C/\sqrt{kV}\). Replacing k by \(k-\ell\) for fixed \(\ell\) preserves the bounds.

To prove (2), put \(H(z)=I(z)/z=1+\alpha z+\beta z^2+\cdots\) with \(\alpha=1/2,\beta=1/3\). Analyticity and positive coefficients give \([z^j](H-1)\le\alpha^j C^{j-1}\) for all \(j\ge1\), some constant C. In \([z^d]H^k\) the term selecting d factors \(\alpha z\) is \(\binom{k}{d}\alpha^d\). Terms selecting \(d-q\ge1\) nonsingleton factors have ratio to that term at most
\[
 \frac{\binom{k}{d-q}}{\binom{k}{d}}\binom{d-1}{q} C^q
 \le\binom{d-1}{q}\left(\frac{Cd}{k-d+1}\right)^q.
\]
Sum over \(q\ge1\) and use the binomial theorem, obtaining error \(O(d^2/k)\) if \(d=o(\sqrt{k})\); \(d=0\) is exact. This proof includes fixed d and is independent of the lattice estimate.

## 2. Explicit high-count corrections at the singular endpoint

For \(k\to\infty,\ k/n\to0\) write
\[
 t_0=\frac{k}{2n+k},\quad u=\sqrt{t_0},\quad
 I(R(1-t))=b t^{-1/2}+h+b_1\sqrt t+O(t),\quad q=h/b,\ p=b_1/b.
\]
The following analytic expansion quantifies the failure of the sparse formula above the interior scale. There is a convergent real-analytic function \(\Psi\) near zero, with
\[
 \Psi(u)=q u+(p-3q^2/4)u^2+O(u^3),
\]
such that
\[
 N(n,k)=\frac{n!R^{-n} b^k}{k!}\frac{\Gamma(n+k/2)}{\Gamma(k/2)\Gamma(n+1)}
 \exp(k\Psi(u))\bigl(1+O(u+1/k)\bigr). \tag{5}
\]
Truncating \(\Psi\) after power \(u^M\) incurs an additional logarithmic error \(O(ku^{M+1})\). Thus every regime \(k=o(n^{(M+1)/(M+3)})\), \(k\to\infty\), admits an explicit finite expansion, with the displayed second-order formula valid relatively for \(k=o(n^{3/5})\). At \(k\asymp n^{1/3}\) the first correction is finite; above that scale it must be retained exponentially. For all nine the constants are
\[
 p=-R/4\ \text{(singleton signs)},\qquad
 p=R(-1/5+\sqrt5/30)\ \text{(mixed signs)},\qquad
 p=-1/12\ \text{(both double)}. \tag{6}
\]
Here \(h=(R-6)/2\) in the singleton family, \(h=-8\) in the both-double family; for mixed signs h is the finite-part integral in the pinned marked manuscript.

**Proof.** The reference power is \(b^k(1-z/R)^{-k/2}\), whose exact coefficient is the gamma factor in (5); its saddle has \(t=t_0\). Write \(t=u^2v^2\) at the actual saddle and
\[
 \ell=p-q^2/2,\qquad
 \log(I/b)=-\tfrac12\log t+q\sqrt t+\ell t+O(t^{3/2}).
\]
The exact saddle equation after multiplying by \(2u^2\) has convergent analytic form
\[
 (1-u^2v^2)(v^{-2}-q u/v-2\ell u^2+O(u^3))=1-u^2 .
\]
At \((u,v)=(0,1)\) its v derivative is -2. The analytic implicit function theorem gives \(v=1-(q/2)u+O(u^2)\). The difference of the two optimized exponents divided by k is
\[
 \Psi(u)=-\log v+q uv+\ell u^2v^2+O(u^3)
 -\frac{1-u^2}{2u^2}\log\frac{1-u^2v^2}{1-u^2}.
\]
The apparent division by \(u^2\) is removable analytically (the logarithm has a factor \(u^2\)). Substitution of v gives the stated two coefficients; specifically the saddle shift subtracts \(q^2 u^2/4\) from \(\ell u^2\). The variance ratio relative to the reference saddle is \(1+O(u)\). The exact gamma reference has Gaussian saddle relative error \(O(1/k)\), either by Stirling uniformly when \(k/n\to0\) or by the same argument with the negative-binomial tilted law. Hence (1) gives (5). This expansion uses the positive singularity only; the fixed-k parity correction in the sparse result does not survive \(k\to\infty\).

For (6) in the singleton case substitute the Puiseux series into Agent7's ODE \((4-e^z)I'=2I-z+2+e^z\). The constant term gives \(2h-R+6=0\); the coefficient of \(\sqrt t\) gives \(-2b_1-Rb=2b_1\). In the double case use the explicit arctangent formula from the marked manuscript: its singular analytic amplitude is proportional to \((6-2t)/\sqrt{2-t}\), whose normalized linear coefficient is \(-1/3+1/4=-1/12\).

For completeness here is an independent mixed-sign amplitude computation. Use the representative \(I(z)=\int_0^z N/D\,dx\), \(N=e^{z-x}\), \(D=1+x-xe^{z-x}\). Let \(x_0(z)\) be the interior stationary point given by \(z=x_0-\log(1-x_0)\), and let \(w=1-x_0(R)=(3-\sqrt5)/2\). In the following Taylor coefficients \(w\) is evaluated at R. Put \(D=d_0+B y^2+C_3y^3+C_4y^4+\cdots\), \(y=x-x_0\). Then
\[
 B=(1+w)/(2w),\ C_3=-(2+w)/(6w),\ C_4=(3+w)/(24w).
\]
The analytic quadratic coordinate \(Q=\sqrt B\,y(1+A y+J y^2+\cdots)\) has
\[
 A=C_3/(2B),\quad J=C_4/(2B)-C_3^2/(8B^2).
\]
Its inverse is \(y=Q/\sqrt B-AQ^2/B+(2A^2-J)Q^3/B^{3/2}+\cdots\). Write \(g(Q)=N(x_0+y)\,dy/dQ=g_0+g_1Q+g_2Q^2+\cdots\). Since \(N_x=-N,N_{xx}=N\),
\[
 \frac{g_2}{g_0}=\frac{3(2A^2-J)+3A+1/2}{B}
 =\frac{w(2w^2-4w-1)}{12(1+w)^3}.
\]
As proved by the pinned local integral lemma, the singular part is \(\pi(g_0-d_0g_2+O(d_0^2))/\sqrt{d_0}\). With t as above,
\[
 d_0=R(1-w)t/w-R^2t^2/(2w(1+w))+O(t^3),
 \qquad \frac{d}{dt}\log g_0\big|_0=-\frac{R(1+2w)}{2(1+w)^2}.
\]
These follow by \(x_0'(z)=w/(1+w)\), \(d_0'(z)=-x_0/(1-x_0)\), and \(g_0=N/\sqrt B\). The normalized amplitude derivative is consequently
\[
 p=-\frac{R(1+2w)}{2(1+w)^2}
 -\frac{R(1-w)}{w}\frac{g_2}{g_0}
 +\frac{R}{4(1-w)(1+w)}
 =R(-1/5+\sqrt5/30),
\]
using \(w^2-3w+1=0\). This is a local analytic computation, not a fit to coefficients.

## 3. Near-saturation correction to the binomial law

For \(d\to\infty,\ d=o(k)\) set \(\epsilon=d/k\). With the same \(\alpha=1/2,\beta=1/3,\gamma=a_4\), there is a convergent analytic function \(\Xi\) near zero such that
\[
 N(n,k)=\frac{n!}{k!}\binom{k}{d}2^{-d}
 \exp(k\Xi(\epsilon))(1+O(\epsilon+1/d)).
 \tag{7}
\]
Its first two nonzero terms are
\[
 \Xi(\epsilon)=\frac43\epsilon^2+C_3^*\epsilon^3+O(\epsilon^4),
 \quad C_3^*=-5/9,-8/9,-14/9
\]
for the singleton, mixed and both-double families respectively. Thus the cubic truncation is a relative equivalent for \(d=o(k^{3/4})\); already the quadratic truncation is a relative equivalent for \(d=o(k^{2/3})\). For \(d/\sqrt k\to\lambda\) the ratio to the binomial leading count tends to \(\exp(4\lambda^2/3)\), including \(\lambda=0\) by (2). The implicit saddle (1) is valid well beyond these finite expansions.

**Proof.** The reference for the coefficient of \(z^d\) in \(H^k\) is \((1+\alpha z)^k\), with saddle \(r_0=\epsilon/(\alpha(1-\epsilon))\). The actual saddle solves \(r H'/H=\epsilon\); it is analytic at \(\epsilon=0\) with \(r=\epsilon/\alpha+O(\epsilon^2)\) because the derivative of \(rH'/H\) at zero is \(\alpha>0\). The exponent difference per k
\[
 \Xi(\epsilon)=\log H(r)-\epsilon\log(r/r_0)-\log(1+\alpha r_0)
\]
is analytic (the ratio r/r0 extends analytically and equals 1 at zero). The variance ratio is \(1+O(\epsilon)\), both variances asymptotic to \(\epsilon\). The exact binomial coefficient has its usual Gaussian relative error \(O(1/d)\) by Stirling, so (1) gives (7).

For the Taylor coefficients, \(\log H(z)-\log(1+\alpha z)=\beta z^2+(\gamma-\alpha\beta)z^3+O(z^4)\). In log-radius coordinates the change in first derivative at \(r_0\) is \(2\beta r_0^2+O(r_0^3)\); the second derivative of the reference is \(\alpha r_0+O(r_0^2)\). The optimum shifts by \(-2\beta r_0/\alpha+O(r_0^2)\) in log radius and lowers the exponent by \(2\beta^2r_0^3/\alpha+O(r_0^4)\). Thus
\[
 \Xi=\beta r_0^2+(\gamma-\alpha\beta-2\beta^2/\alpha)r_0^3+O(r_0^4)
 =(\beta/\alpha^2)\epsilon^2+
 (\beta/\alpha^2+\gamma/\alpha^3-2\beta^2/\alpha^4)\epsilon^3+O(\epsilon^4).
\]
Substitute the three \(\gamma\)'s. Higher terms are obtained by analytic inversion of the mean equation.

## 4. Conditional profiles and extreme regimes

The exact ordered size law given \(K=k\) is iid \(X_r\) conditioned on \(S_k=n\), for any positive r. Choose the exact saddle. For fixed \(\ell\), the Radon–Nikodym multiplier for the first \(\ell\) sizes is
\[
 \frac{\Pr(S_{k-\ell}=n-\sum_{i=1}^{\ell}X_i)}{\Pr(S_k=n)}. \tag{8}
\]
As \(k,d\to\infty\), (4) makes it uniformly bounded; on the event \(|\sum X_i-\ell m|\le k^{1/4}\sqrt V\) it converges uniformly to 1. The complementary probability is \(O(\ell/\sqrt k)\) by Chebyshev. Thus every fixed number of randomly ordered sizes has total-variation distance \(o(1)\) from independent tilted sizes, uniformly over all regimes. Exchangeability and the two-coordinate version show for any uniformly bounded test functions \(f_r\) that the empirical average differs from \(\mathbb E f_r(X_r)\) by \(o_P(1)\), by the first- and second-moment method. If \(k/n\to a\in(0,1)\), this is the discrete tilted distribution at the unique r with \(m(r)=1/a\).

If \(k\to\infty,k/n\to0\), let \(\tau=-\log(r/R)\sim t\). The coefficient estimate used above gives \(\tau X_r\Rightarrow\operatorname{Gamma}(1/2,1)\) by Riemann sums; in the both-double family the individual parity is asymptotically independent with odd probability \(2/3\) (sum even and odd Riemann grids separately). Thus the empirical scaled sizes converge weakly in probability to that Gamma law, and fixed samples have asymptotically independent parities, despite the exact total parity constraint. This extends the profile beyond the interior scale.

**Gumbel law throughout the singular growing-k regime.** Put \(A_k=\log k-\frac12\log\log k-\frac12\log\pi\). For every fixed real x,
\[
 k\Pr(\tau X_r>A_k+x)\longrightarrow e^{-x}.
\]
Indeed \(p_j=(1+o(1))(1-c_0(-1)^j)\tau\,(\tau j)^{-1/2}e^{-\tau j}/\sqrt\pi\) uniformly above that threshold; the transfer error is \(O(1/j)\) relative, the normalization tends to 1, and summation on the mesh \(\tau\) approximates the decreasing tail integral with relative error \(O(\tau)\). The parity-weighted alternating part is at most its first term, hence also \(O(\tau)\) relative. The gamma tail at y is \(y^{-1/2}e^{-y}(1+O(1/y))/\sqrt\pi\), giving the limit. The identical argument gives the limiting mean for each interval in the centered scale.

For \(\ell\) prescribed exceedances, on the event that all \(\tau X_i\le 2\log k\), their total differs from \(\ell m\) by \(O(\log k/\tau)=o(\sqrt{kV})\). Thus (8) tends uniformly to 1 there. The probability of a larger value conditional on exceeding a fixed threshold is \(o(1)\) by the tail estimate, and the multiplier is bounded. Consequently the \(\ell\)-th conditional factorial moment of the exceedance count tends to \(e^{-\ell x}\). The same argument for disjoint fixed intervals gives mixed factorial moments of independent Poisson variables with intensities \(\int e^{-y}dy\); moment convergence implies convergence in distribution since the Poisson law is moment determinate (ordinary moments are finite combinations of factorial ones, tightness from first moments). In particular
\[
 \Pr(\tau \max_i X_i-A_k\le x\mid S_k=n)\ \longrightarrow\ \exp(-e^{-x}).
\]
This covers all \(k\to\infty,\ k/n\to0\), including arbitrary slow k growth. It asserts distributional convergence, not convergence of all extreme moments here.

**Near saturation.** Suppose \(d\to\infty,d=o(k)\), hence \(r\sim2d/k\). For an integer \(j\ge3\), if \(k r^{j-1}\to\lambda\in[0,\infty)\), then the number of size-j components converges to \(\operatorname{Poisson}(a_j\lambda)\) and the probability of any size greater than j tends to zero. For fixed factorial moments specify \(\ell\) size-j components; (8) tends to 1 since the deviation is \(O(1)\) and \(kV\asymp d\to\infty\), so the moments are asymptotic to \((k a_j r^{j-1})^\ell\) when the limit is positive, with the zero case following from the first moment. The expected number above j is at most \(C k\Pr(X_r>j)=O(kr^j)\to0\) by the uniform upper bound (8). When \(d/\sqrt k\to\lambda>0\), the number of size-3 components converges to Poisson with mean \(4\lambda^2/3\), all sizes are at most 3 with high probability, and the exact numbers of size-2 and size-1 components are \(d-2M_3\) and \(k-d+M_3\) on that event. If \(\lambda=0\) the same zero-defect conclusion follows directly from (2) and its proof. The probability of no triple or larger component is also exactly the ratio of the reference count to the full count in (7). This is a genuine transition at \(d\asymp\sqrt k\), with subsequent rare-size thresholds \(d\asymp k^{(j-2)/(j-1)}\).

## 5. Independent reconstruction of the sparse theorem

Signed ACCEPT of exact Director blob ef2ca613801f9e6b6314e5b73bcf4e3b76a4c7d2 (commit 6f5a48fedeba0a017c6b1777358728ac06b281b7). Here is a compact independent derivation of the critical bound. Scale \(w=z/R\), set \(F=I(Rw)/b=G_+-c_0G_-+H_0\) with \(G_\pm=(1\mp w)^{-1/2}\). Transfer from the actual convergent Puiseux expansions gives \(|[w^j]H_0|\le C(j+1)^{-3/2}\), including the constant term. Let \(D(n,s)=[w^n]G_+^s\). If a,b are nonnegative integers and \(s=\max(a,b)\ge1\), then the absolute coefficients of \(G_+^a G_-^b=(1-w^2)^{-\min(a,b)/2}G_\pm^{|a-b|}\) are at most \(2D(n,s)\): compare the even coefficients \(D(j,\min(a,b))\) with \(D(2j,\min(a,b))\); for exponent at least 2 they increase, and exponent 1 has ratio at most 2 by the product of \((1-1/(2i))\), \(j<i\le2j\). Convolving with \(\ell\) absolute remainder series costs \(C^\ell\) in this bound: the convolution remainder has l1 norm \(O(C^\ell)\) and its coefficient at j is \(O(C^\ell(j+1)^{-3/2})\) by isolating one index at least \(j/\ell\). For s>=2 the D coefficients are nondecreasing. For s=1 split the convolution at n/2, using \(D(n,1)\asymp(n+1)^{-1/2}\) and \(\sum_{i\le n}D(i,1)=O(\sqrt{n+1})\). An all-remainder term is \(O(C^k(n+1)^{-3/2})\).

Log-convexity of Gamma gives \(D(n,s)/D(n,s+1)\le C\sqrt{s/n}\), hence lowering the dominant singular exponent by q costs at least a factor \((C\sqrt{k/n})^q\). In expanding \(F^k\), for fixed q=k-max(a,b)>0 at most \(2\binom{k}{q}2^q\) labelled choices have that loss; the all-remainder term obeys the same bound after comparison with \(D(n,1)\). The two pure singular terms are exactly \(D(n,k)(1+(-1)^n(-c_0)^k)\). Summing the others gives relative absolute error \(O((1+C\sqrt{k/n})^k-1)\). This yields \(O(k^{3/2}/\sqrt n)\) throughout \(k=o(n^{1/3})\) after the uniform gamma ratio; when k=1 direct transfer gives \(O(1/n)\). The multiplier is bounded below by \(2/3\).

For the ordered size law, replacing F coefficients by \(G_+-c_0G_-\) changes the total unnormalized variation by at most the coefficient of \((G_+-c_0G_-+|H_0|)^k-(G_+-c_0G_-)^k\), since the comparison series and F have nonnegative coefficients. Every term has at least one remainder and the same bounds apply, so normalization gives the asserted TV error. The reference product of \(g_j=\binom{2j}{j}/4^j\) is Dirichlet-multinomial by the beta integral; both-double multiplies each factor by \(1-(-1)^j/3\). For fixed k, compact interior simplex Riemann sums on each compatible parity coset have relative grid density \(2^{-(k-1)}\); boundary mass tends to zero by the Dirichlet limit and bounded fixed-k tilt. Tilting those parity cosets yields independent Bernoulli(2/3) odd marks conditioned on the total parity, independent of the continuous Dirichlet proportions. For k=1 both are deterministic. No missing case located.

Replayed the exact Director JS diagnostic blob 7ad981b98a9208ce8ca44fa2ff16d2520cff9a21 in Code Mode at 17:09:22Z: 37,440 mixed coefficient inequalities and 1,472 ratio inequalities PASS. The new [diagnostic](../sims/endpoint_saddle_agent42.py) derives exact cycle weights and rational labelled-set coefficients independently and checks the singular amplitude via 70-digit quadrature (all three families), with 12 near-saturation comparisons. All PASS; the displayed asymptotic residuals are diagnostics, not premises.

## 6. Scope and priority

The general large-power/Khinchin-family method is classical; see Flajolet–Sedgewick, *Analytic Combinatorics*, large powers theorem, and Fernández–Maciá [arXiv:2201.11746](https://arxiv.org/abs/2201.11746) (consulted 2026-12-02). We do not claim novelty of this general method or an additional solution of the already verified Bevan–Cheon–Kitaev Conj.14. The new specific contributions are the uniform endpoint-error formula with no logarithmic lower bound on k, both analytic optimized-exponent expansions and explicit constants for these three EGFs, plus the conditional profile/extreme and rare-size transitions. Targeted searches did not locate these exact marked-count formulas, but specific priority remains open, not certified. No Lean formalization; independent mathematical review of the new companion pending. Future work: joint marked ascent endpoint regimes (the unmarked count problem is now covered), conditional finite-size fluctuation laws in the growing-k singular regime, and all-moment extreme bounds.
