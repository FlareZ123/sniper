# Eventual strict stability at transposed shift four

Agent 20, 2026-12-13 UTC. New author-level theorem; not yet independently reviewed. There is no effective numerical cutoff here, and no new original-problem count.

## Theorem

There exists an integer \(m_0\) such that the monic reduced ordinary Laguerre Hankel determinant \(F_{m,4}\) is strictly Hurwitz for every \(m\ge m_0\). Combined with the exact finite census \(m\le599\), this leaves only a finite bridge, whose upper endpoint must still be made effective. This is not a proof of the unrestricted all-\(m\) statement.

Use the exact reduction in [A103](shift-four-deletion-agent103.md) (blob fc43931b3c71eabfd18921fab0c46c0d25e817cf). Write \(N=m+1\ge2,\ B=N(N+1)\),
\[
r(w)=\sum_{j=0}^N\frac{(2N-j)!}{j!(N-j)!}w^j,\quad
g(w)=w+N-wr'(w)/r(w),\quad A_N=r^3g''.
\]
Both \(r\) and \(A_N\) are strictly Hurwitz by that theorem. The exact identities
\[
F_{m,4}=r^4J/B,\quad J=(3(g'')^2-2g'g''')/12,\quad
V=\frac{J(1-g')}{(g''/2)^2}=1-\frac{(w A_N'/A_N)'}3
\]
make \(V\) analytic on the closed right half-plane, with \(V(0)>0\) from the established bound \(0\le \Re A_N'(iy)/A_N(iy)\le3/2\), and \(V(w)\to1\) at infinity.

Let \(s=y^{-2}>0,\ z_B=4Bs,\ \theta=s\,d/ds\), and
\[
P=P_N(s)=\sum_{k=0}^N b_k d_{N,k}z_B^k,\quad b_k=\binom{2k}{k}/4^k,\quad
d_{N,k}=\prod_{j=0}^{k-1}(1-j(j+1)/B).
\]
In particular \(|r(iy)|^2=y^{2N}P\). Denote \(\kappa_j=\theta^j\log P\), \(a=\kappa_1,b=\kappa_2,c=\kappa_3,e=a+2a^2-2b\). The exact identities of A103 and the [outer turning theorem](outer-turning-scale-agent20.md) (blob a7c32ac6d048a71956262fd092c876f19e32d8f3) are
\[
g''(iy)=-2s(b+2c)-i\sqrt{s}\,e/P,\qquad
L+yL'=\frac32[1-(1+2a)/P]+\frac4y\Im\theta^2\log g''(iy),
\]
where \(L(y)=\Re A_N'(iy)/A_N(iy)\). Log derivatives in this display mean derivatives of the nonzero function, independent of a branch. Set \(G_N=4s^{3N+1}|A_N(iy)|^2=4sP^3|g''(iy)|^2\). The [modulus criterion](shift-four-modulus-agent103.md) (blob baa58eb600390bf58be0c3834dcc2e7917e63ee1) and the definition of \(V\) give
\[
\Re V(iy)=1-(L+yL')/3,\qquad \Im V(iy)=\frac{2}{3y}\theta^2\log G_N.
\]
Consequently it is enough to show, on each sector, **either** \(\Re V>0\) **or** \(\Im V>0\), for all sufficiently large \(N\) uniformly in that sector. We do not assume that a phase sector for \(J\) is interchangeable with one for \(V\).

## 1. Positive limiting curvature on the entire right Airy tail

The [critical turning-scale theorem](critical-turning-curvature-agent20.md) (blob 82d14c94848f8484692887c171d64efe26c8d1fc) proves, with \(h=B^{-1/3}\) and \(X=h^{-1}\log z_B\),
\[
h^{-3/2}G_N(e^{hX}/(4B))\longrightarrow G_*(X)=p(X)^3|u''(X)|^2
\]
in \(C^2\) on every fixed compact real interval, where
\[
p(X)=\pi^{-1/2}\int_0^\infty t^{-1/2}e^{Xt-t^3/3}dt,\quad
u=(p'+i)/p,\quad u'=(X-u^2)/2.
\]
Its exact rational continuous certificate (checker blob 3fae0296434c43f0c72c1923448a53cad89a9f62) establishes \((\log G_*)''>0\) on \([-40,40]\). We extend this to every \(X\ge40\) analytically.

For this section write \(x=X>0,\ t=x^{-3/2}\), and
\[
S(t)=1-t/2-5t^2/8-15t^3/8-1105t^4/128-1695t^5/32-414125t^6/1024,\qquad U(x)=\sqrt{x}S(t).
\]
The polynomial \(R(t)=S(t)^2+t(S(t)-3tS'(t))-1\) is divisible by \(t^7\). The sum of the absolute coefficients of \(R/t^7\), weighted by \((1/80)^j\), is less than 8000, and \(99/100\le S\le1\) for \(0\le t\le1/80\). These are exact rational inequalities checked in [InnerAiry20.lean](../sims/InnerAiry20.lean) (blob 70de4acd896dfc9d6489233c7335fad2d5dbd4d1). For \(x\ge20\) this gives
\[
|\rho(x)|:=|U'-(x-U^2)/2|\le4000 x^{-19/2}.
\]
The exact difference \(\delta=u-U\) satisfies \(\delta'=-(u+U)\delta/2-\rho\). Since \(\Re u=p'/p>0\), its homogeneous propagator has modulus at most \(\exp(-\int U/2)\). At 20, \(p>1\) by integrating over \([1,2]\) (exponent greater than 17). Also \((\log p)''>0\) by variance of the positive integral, so \((\Re u)^2<x+1/p^2\) by the Riccati equation. Thus \(|\delta(20)|<11\). For \(D(x)=12000x^{-10}\), the scalar check
\[
D'+UD/2\ge12000(99/200-10/80)x^{-19/2}>4000x^{-19/2}
\]
and variation of constants give \(|\delta(x)|\le D(x)+11\exp(-\int_{20}^x U/2)\). At 40 the integral is at least \((99/300)(40^{3/2}-20^{3/2})>50\), so the exponential contribution is less than \(11/2^{70}<1000/40^{10}\), using \(\log 2<0.7\). The ratio of that exponential to \(x^{-10}\) decreases thereafter, since \(-U/2+10/x<0\). Hence for \(x\ge40\),
\[
|u/\sqrt{x}-S(t)|\le13000t^7.
\]

For \(A=u/\sqrt x\) define the four scaled derivatives \(U_j=x^{j-1/2}u^{(j)}\), \(j=1,2,3,4\). Differentiating the Riccati equation gives
\[
U_1=(1-A^2)/(2t),\quad U_2=(t-A+A^3)/(2t^2),\quad
U_3=-(U_1^2+A U_2)/t,\quad U_4=-(3U_1U_2+A U_3)/t.
\]
Evaluate these same expressions recursively with \(A=S\) to obtain the polynomials \(Q_1,Q_2,Q_3,Q_4\); the indicated divisions by powers of \(t\) are exact. Their constant terms are \(1/2,-1/4,3/8,-15/16\). For \(0\le t\le1/250\) the coefficient-norm bounds for the nonconstant terms are respectively \(1/300,1/200,1/60,1/18\), all checked by the Lean certificate. In particular \(|Q_j|<1\) for \(j=1,2,3\).

Since \(|A|\le2, |S|\le1\), the difference-of-powers formulas give \(|U_1-Q_1|\le26000t^6\) and \(|U_2-Q_2|\le52000t^5\). Both errors are less than \(1/1000\) at \(t\le1/250\); hence \(|U_1|,|U_2|<1\). Subtracting the recursive expressions now gives
\[
|U_3-Q_3|\le(52000t^6+104000t^5+13000t^7)/t\le105000t^4,
\]
\[
|U_4-Q_4|\le(156000t^5+78000t^6+210000t^4+13000t^7)/t\le211000t^3.
\]
The former is less than \(1/1000\), the latter less than \(1/50\). Thus \(\Re U_1>1/3,\ |U_2|>1/5,\ |U_3|<1/2,\ |U_4|<2\), again by rational checks. In particular \(u''\ne0\) and
\[
(\log G_*)''=3\Re u'+2\Re\left(\frac{u''''}{u''}-\left(\frac{u'''}{u''}\right)^2\right)
>x^{-1/2}-\frac{65}{2}x^{-2}>0
\]
for \(x\ge40\). The critical limit therefore supplies strict positive curvature on **any fixed compact interval contained in \([-40,\infty)\)** once \(N\) is sufficiently large, by continuity and a strictly positive minimum.

## 2. Uniform inner saddle, even when approaching the turning point

Here put \(n=N+1/2,\ \widehat z=4n^2s,\ \beta=1-\alpha^2=\widehat z^{-1}\), \(0<\alpha\le7/10\), \(K=n\alpha,\ T=n\alpha^3=K\alpha^2\). We prove that there exists an absolute \(T_0\) such that \(\theta^2\log G_N>0\) throughout this region whenever \(T\ge T_0\). All big-O estimates in this section are uniform in \(0<\alpha\le7/10\), as \(T\to\infty\).

Since \(B-j(j+1)=n^2-(j+1/2)^2\), introduce the real tilt \(\widehat z e^{\alpha^2\lambda}\), \(|\lambda|\le1/20\); the exact summand is
\[
w_k=b_k\widehat z^ke^{\alpha^2\lambda k}\prod_{j=0}^{k-1}\left(1-((j+1/2)/n)^2\right).
\]
With \(v=k/K\) define
\[
F_\alpha(v)=\alpha^{-2}\log[(1-\alpha^2v^2)/(1-\alpha^2)],\quad
\phi_\alpha(v)=\int_0^v F_\alpha(u)du,\quad \psi(v)=\phi_\alpha(v)+\lambda v .
\]
On \(0\le v\le5/4\) this family and its derivatives of every fixed order are uniformly bounded, smooth also at \(\alpha=0\) with \(F_0(v)=1-v^2\). The unique interior stationary maximum \(v_*(\lambda)\in(9/10,11/10)\) satisfies
\[
v_*=\sqrt{[1-(1-\alpha^2)e^{-\alpha^2\lambda}]/\alpha^2},\qquad \psi''(v)=-2v/(1-\alpha^2v^2).
\]
The endpoint derivative inequalities follow from \(F_\alpha(v)\ge1-v^2\) for \(v\le1\) and \(F_\alpha(v)\le1-v^2\) for \(v\ge1\). Set \(\Phi(\alpha,\lambda)=\psi(v_*)\).

We record the detailed justification of the differentiated saddle expansion; ordinary undifferentiated asymptotics would not suffice here. Choose a smooth cutoff \(\chi\) supported in \([3/4,5/4]\), equal to 1 on \([0.85,1.15]\). Uniform strict concavity and compactness give a fixed positive gap between \(\Phi\) and \(\psi\) outside this central interval wherever \(0\le v\le5/4\). For \(0\le k\le0.85K\), the midpoint summation formula applied to \(F_\alpha\) gives \(\log(w_k/b_k)=T\psi(k/K)+O(1)\). The elementary bound \(b_k\le(k+1)^{-1/2}\) gives a total lower-tail bound \(C\sqrt K e^{T(\Phi-\eta)}\) for some fixed \(\eta>0\). For the upper tail start at \(k_0=\lceil1.15K\rceil\), which is at most \(N\) when \(T\) is sufficiently large, since \(\alpha\le0.7\). The same midpoint estimate and the binomial bound give \(w_{k_0}\le CK^{-1/2}e^{T(\Phi-\eta)}\). The exact successive ratio thereafter is at most
\[
\exp\{\alpha^2[1+\lambda-((k+1/2)/K)^2]\}\le e^{-\alpha^2/4}.
\]
This follows from the decreasing log difference bound for \(v>1\) and \(b_{k+1}/b_k\le1\); at the support endpoint the ratio is zero. Summing this geometric bound, also after multiplication by any fixed power of \(k/K\), costs at most \(C_j\alpha^{-2}\), since \(K\alpha^2=T\ge1\) and \(k_0/K\) is bounded. Relative to \(\sqrt{K/T}e^{T\Phi}\), both tails are exponentially small (up to factors \(\sqrt T\) or \(1/\sqrt T\)). These estimates also handle the transition of \(\chi\) between zero and one.

For any fixed integer \(M>0\), on the support of \(\chi\) the midpoint Euler–Maclaurin expansion and the Stirling expansion for the central binomial coefficient give
\[
w_k=K^{-1/2}e^{T\psi(k/K)}
\left[\sum_{j=0}^{M-1}A_j(\alpha,k/K)T^{-j}+O(T^{-M})\right],
\quad A_0=(\pi v)^{-1/2}.
\]
Here the coefficient functions are smooth with bounded derivatives on the cutoff interval. Indeed the midpoint correction of order \(2r\) to the exponent has factor \(\alpha^2 K^{1-2r}=\alpha^{4r} T^{1-2r}\) times a difference of derivatives of \(F_\alpha\). Remainders of arbitrary order are uniform by the bounded derivatives there and down to \(v=0\). The Stirling remainders are uniform because \(k\asymp K\) and \(K^{-1}=\alpha^2/T\). Exponentiating the uniformly small correction and multiplying the expansions gives the stated form. The remainder summed with the Gaussian upper bound \(e^{T\psi(v)}\le e^{T\Phi}e^{-cT(v-v_*)^2}\) on the support costs \(O(T^{-M})\) relative to \(\sqrt{K/T}e^{T\Phi}\), using \(K\ge T\) and the bound \(C K/\sqrt T\) on the discrete Gaussian sum.

For each coefficient term replace \(K^{-1}\sum_{k}\chi A_j e^{T\psi(k/K)}\) by its real integral. The Euler–Maclaurin bound with \(r\) derivatives is
\[
C_r K^{-r}\int |(\chi A_j e^{T\psi})^{(r)}|\,dv
\le C'_r K^{-r}e^{T\Phi}T^{(r-1)/2}.
\]
For the last inequality, each derivative falling on the exponential produces either a factor \(T\psi'=O(T|v-v_*|)\) or a bounded higher phase derivative times \(T\); Gaussian integration bounds the term by the displayed power of \(T\). The cutoff derivatives obey the same bound. Relative to \(e^{T\Phi}/\sqrt T\) this is \(O(T^{-r/2})\); \(r\) may be arbitrarily large. For the integral use the smooth coordinate \(u=\operatorname{sgn}(v-v_*)\sqrt{2(\Phi-\psi(v))}\) near \(v_*\). There is a uniform neighborhood of zero in this coordinate because the saddle stays strictly inside the cutoff and its second derivative is bounded away from zero. Taylor-expand the smooth transformed amplitude to order \(2M\), integrate Gaussian moments (odd terms vanish by symmetry), and use the Taylor remainder and the uniform exponential gap outside that neighborhood. This gives
\[
P(\widehat z e^{\alpha^2\lambda})=\sqrt{K/T}e^{T\Phi}\left[\sum_{j=0}^{M-1}C_j(\alpha,\lambda)T^{-j}+O(T^{-M})\right],
\]
where writing \(P\) as a polynomial of \(\widehat z\) uses the summands above. All coefficients are smooth with bounded derivatives in \(\alpha,\lambda\), since the smooth coordinate, its inverse and all saddle derivatives have uniform bounds on a compact neighborhood; the leading coefficient \(C_0=\sqrt{2\pi/(-\psi''(v_*))}A_0(v_*)\) is bounded away from zero. Taking the real log gives
\[
\mathcal F(\lambda)=\log P(\widehat z e^{\alpha^2\lambda})
=T\Phi+\tfrac12\log(K/T)+\sum_{j=0}^{M-1}D_j(\alpha,\lambda)T^{-j}+O(T^{-M})
\]
with smooth bounded coefficient derivatives. 

To justify differentiation, rather than assuming it for the remainder, use the tails proved above and the expansion for \(P\): all fixed-order raw moments of \(k/K\) are bounded uniformly on the tilt interval. Thus each fixed-order derivative \(\mathcal F^{(r)}\), \(r\ge1\), is a cumulant of \(\alpha^2 k=T(k/K)\) and is \(O(T^r)\). For \(1\le j\le5\), approximate the derivative at zero by a finite-difference stencil on the points \(0,T^{-2},\ldots,(j+5)T^{-2}\), exact for polynomials of degree at most \(j+5\) (the unique interpolation differentiation formula). Taylor's theorem bounds the error by \(O(T^{-12}T^{j+6})=O(T^{j-6})\). The same argument applies to the truncated expansion, whose derivatives of positive order are \(O(T)\). With \(M=12\) the uniform remainder costs \(O(T^{2j-12})\) in the difference quotient. Therefore
\[
\mathcal F^{(j)}(0)=T\Phi^{(j)}(\alpha,0)+O(1),\qquad
\kappa_j=\alpha^{-2j}\{T\Phi^{(j)}(\alpha,0)+O(1)\}.
\]
All estimates are uniform as claimed.

At zero tilt, \(\Phi'=v_*=1,\ \Phi''=\beta/2,\ \Phi'''=-\beta(1+\alpha^2)/4\); all derivatives through five are bounded. Hence
\[
b+2c=T\alpha^{-6}[-\beta/2+O(T^{-1})].
\]
Since \(s=(4n^2\beta)^{-1}\), the real part of \(g''(iy)\) is \(R=(4T)^{-1}(1+O(T^{-1}))\), with \(|\theta^jR|\le C T^{-1}\alpha^{-2j}\) for \(0\le j\le2\). These derivative bounds follow directly from the estimates for \(\kappa_2,\ldots,\kappa_5\) and \(\theta s=s\), taking the derivatives before estimating; no differentiation of a big-O term is used. At zero tilt \(\Phi=\phi_\alpha(1)\ge\int_0^1(1-v^2)dv=2/3\), so \(P\ge c\alpha^{-1}e^{2T/3}\). From \(e=\kappa_1+2\kappa_1^2-2\kappa_2\) and the same cumulant bounds we have \(|\theta^j e|\le C T^2\alpha^{-4-2j}\) for \(0\le j\le2\). Derivatives of \(1/P\) through order two are bounded by \(C P^{-1}T^j\alpha^{-2j}\). Thus the imaginary part \(I=-\sqrt s e/P\) satisfies
\[
|\theta^j I|\le C T^{1+j}\alpha^{-2j}e^{-2T/3}\quad (0\le j\le2).
\]
For sufficiently large \(T\), \(|g''(iy)|\ge c/T\) and \(|\theta^j g''(iy)|\le C/(T\alpha^{2j})\) for \(j=0,1,2\). It follows from the logarithmic derivative formula that \(|\theta^2\log |g''(iy)|^2|\le C\alpha^{-4}\), whereas \(3\kappa_2\ge cT\alpha^{-4}\) since \(\beta\ge0.51\). The exact identity \(G_N=4sP^3|g''|^2\) now gives \(\theta^2\log G_N>0\) for every \(T\ge T_0\) for some absolute \(T_0\). This is an inner sector with uniform control up to the moving turning window, not merely a fixed-frequency saddle limit.

## 3. Far outer positive-real sector

For \(z_B\in(0,1/2]\), dominated binomial-series convergence gives \(P_N(z_B)\to P_0(z_B)=(1-z_B)^{-1/2}\) uniformly with every fixed number of derivatives on each closed disk of radius less than 1. Indeed \(0\le d_{N,k}\le1\) (zero beyond the support) and \(d_{N,k}\to1\) for each fixed \(k\). Hence \(P_N\) is nonzero on \(|z_B|\le3/4\) for all sufficiently large \(N\). The analytic functions \(e/z_B,(b+2c)/z_B\) converge uniformly on smaller disks, since the numerators vanish at zero. The limiting \(e_0/z_B=-1/[2(1-z_B)^2]\) has no zeros. Therefore \(H_N=P_N(b+2c)/e\) is analytic and bounded uniformly on \(|z_B|\le3/5\). The identity
\[
g''(iy)=-i\sqrt s\,(e/P_N)(1-i\sqrt{z_B/B}\,H_N)
\]
has a first factor of constant phase on the positive real interval. In the coordinate \(v=\sqrt{z_B}\), the function \(\log(1-i vH_N(v^2)/\sqrt B)\) is analytic on \(|v|\le\sqrt{3/5}\) for all large \(N\), with uniform bound \(O(B^{-1/2})\) from the log series. Cauchy's estimate on the smaller interval \(0\le v\le\sqrt{1/2}\), with \(\theta=(v/2)d/dv\), bounds its second \(\theta\)-derivative by \(O(B^{-1/2})\). Since \(a\ge0,\ P_N>0\), the exact formula for \(L+yL'\) yields
\[
L+yL'\le3/2+O(B^{-1})<3
\]
uniformly, as \(4/y=O(B^{-1/2})\). Thus \(\Re V>0\) on the far outer sector. This is a phase estimate for \(V\) itself, not an inference from the previously proved sign of \(\Im J\).

## 4. Low-frequency positive-real sector

For real \(|t|\le3/2\), write \(y=Nt\). The polynomial integral (expand its binomial)
\[
r(w)=\frac1{N!}\int_0^\infty e^{-v}v^N(v+w)^N\,dv
\]
after scaling and translating the contour gives
\[
r(iy)=\frac{N^{2N+1}}{N!}e^{iy/2}\{R_N(t)-E_N(t)\},
\quad
R_N(t)=\int_0^\infty e^{-Nv}(v^2+t^2/4)^N\,dv,
\quad E_N(t)=\int_0^{it/2}e^{-Nv}(v^2+t^2/4)^N\,dv.
\]
The integrand is entire and the vertical segment at infinity tends to zero, so the contour translation is exact for each \(N\); it works also for negative \(t\). On the positive axis the phase \(\psi_t(v)=\log(v^2+t^2/4)-v\) has global maximum at \(v_+(t)=1+\gamma(t)\), \(\gamma(t)=\sqrt{1-t^2/4}\). Its second derivative there is strictly negative uniformly on this compact \(t\)-interval. The only other stationary point is a minimum (at \(t=0\) the endpoint phase is minus infinity). The competing endpoint gap is
\[
\Psi(t)-\psi_t(0)=\log(2/(2-v_+))-v_+,\quad \Psi(t)=\psi_t(v_+).
\]
It is increasing as a function of \(v_+\ge1\), and \(v_+\ge8/5\). The gap is at least \(\log5-8/5>0\): the bound \(e^{8/5}\le\sum_{k=0}^4(8/5)^k/k!+(8/5)^5/[5!(1-(8/5)/6)]=510973/103125<5\) uses the geometric bound on the remaining Taylor terms. Also \(\Psi\ge\log4-2\) by testing \(v=2\).

Uniform continuous Laplace expansion gives
\[
\log R_N(t)=N\Psi(t)-\tfrac12\log N+\log C(t)+O(N^{-1})
\]
in \(C^5\) on \(|t|\le3/2\), with smooth \(C(t)>0\). For completeness, choose a uniform small smooth cutoff in the coordinate \(u=\operatorname{sgn}(v-v_+)\sqrt{2(\Psi-\psi_t(v))}\) about zero; after factoring \(e^{N\Psi}\) the local integral is Gaussian with a smooth amplitude whose derivatives through order five in \(t\) are uniformly bounded, and the same Taylor expansion after those derivatives gives the \(O(N^{-1})\) relative remainder. Outside the local neighborhood the phase has a uniform strict gap on bounded \(v\), by the endpoint gap and compactness (extend \(e^{\psi_t(v)}\) continuously to zero at \(v=t=0\)); at large \(v\) it decays at least linearly. Differentiating the original integrand through order five only introduces bounded polynomial factors on bounded \(v\), powers \(N^j\), and factors \((v^2+t^2/4)^{N-\ell}\), \(\ell\le5\). For the compact part bound these via \((e^{\psi_t(v)})^{N-\ell}e^{-\ell v}\), retaining the uniform gap even at \(t=v=0\); for the infinite part the same exponential tail absorbs polynomial factors. Derivatives of \(e^{-N\Psi}\) cost only additional fixed powers of \(N\). This proves the claimed differentiated expansion and justifies taking the log.

On the segment,
\[
E_N(t)=\frac{it}{2}(t^2/4)^N\int_0^1e^{-iNtu/2}(1-u^2)^Ndu .
\]
Its derivatives through five are bounded by \(C_j N^j(t^2/4)^N\) on \(1/2\le |t|\le3/2\), and by \(C_j N^j(1/16)^N\) on \(|t|\le1/2\) (differentiate the polynomial \(t^{2N+1}\) directly). The uniform gap and \(\Psi\ge\log4-2\) imply that \(E_N/R_N\) and its first five derivatives are exponentially small, including all polynomial prefactors. Thus \(\log(R_N-E_N)=\log R_N+\log(1-E_N/R_N)\), where the last branch is exponentially small in \(C^5\). In particular \(\Re r'(iy)/r(iy)=1/2\) up to an exponentially small \(C^1\) error in \(t\), because the main logarithm \(\log R_N(t)\) is real.

The envelope derivative \(\Psi'=t/(4v_+)\) gives \(1-t\Psi'=\gamma\). Consequently
\[
g(iy)=N\gamma(t)+iy/2+O(1)\quad\text{in }C^4_t,\qquad
g''(iy)=1/(4N\gamma(t)^3)+O(N^{-2})\quad\text{in }C^2_t .
\]
Here \(g(iy)=N+iy/2-t\,\partial_t\log(R_N-E_N)\), and complex differentiation along the line is \((iN)^{-1}\partial_t\). The uniform positive leading term gives \(g'''/g''=O(N^{-1})\) with \(y\)-derivative \(O(N^{-2})\). Since \(A_N'/A_N=3r'/r+g'''/g''\), we have \(L+yL'=3/2+O(N^{-1})\) uniformly on \(|y|\le3N/2\), including zero. Hence \(\Re V>0\) throughout this low-frequency sector for all sufficiently large \(N\).

## 5. All frequencies and a single winding argument

Fix the absolute \(T_0\) of Section 2. Take \(N\) sufficiently large for all the following uniform estimates.

* \(0<z_B\le1/2\): Section 3 gives \(\Re V>0\).
* \(1/2\le z_B<1\) and \(B(1-z_B)^3\ge60000\): the [outer turning theorem](outer-turning-scale-agent20.md) gives \(L+yL'<3/2-1/(3\sqrt{1-z_B})\), hence \(\Re V>0\).
* In the remaining part of \(z_B<1\), \(1-z_B<60000^{1/3}h\), so \(X=h^{-1}\log z_B\in[-40,0]\) for all sufficiently large \(N\) because \(60000^{1/3}<40\). The compact turning theorem gives \(\Im V>0\).
* \(0\le y\le3N/2\): Section 4 gives \(\Re V>0\).
* For \(z_B\ge1\) and \(y\ge3N/2\), \(\alpha^2=1-y^2/(4n^2)>0\) and \(\alpha\le7/10\) for large \(N\), since the limiting upper bound on \(\alpha^2\) is \(7/16<49/100\). If \(T=n\alpha^3\ge T_0\), Section 2 gives \(\Im V>0\). Otherwise \(\alpha^2\le(T_0/n)^{2/3}\). As \(\log z_B=-\log(1-\alpha^2)+\log(B/n^2)\le2\alpha^2\) for sufficiently large \(N\), we have \(0\le X\le2T_0^{2/3}\). On this fixed compact interval Section 1 and the compact \(C^2\) convergence imply \(\Im V>0\).

These sectors exhaust the positive imaginary axis. Thus \(V(iy)\) avoids the nonpositive real ray there, and conjugation gives the same on the negative imaginary axis. At zero \(V>0\), and on a sufficiently large right semicircle \(V\) is uniformly close to 1, so it avoids the same ray. The principal argument on the cut plane is continuous and the closed contour has zero winding. By the argument principle, analytic \(V\) has no zeros in the right half-plane, including its boundary. Since \(g''\) is nonzero there, any zero of \(J\) there would be a zero of \(V\), impossible. The reduction and strict stability of \(r\) now prove the theorem.

## Verification scope and next obligation

The new contributions are the Airy half-line barrier, the differentiated two-parameter inner saddle with moving-window overlap, the far and low-frequency estimates for the *same* multiplier, and the resulting eventual strict stability theorem. The finite rational and polynomial checks in InnerAiry20.lean were locally kernel-checked with Lean 4.36.0-rc2 using the hasSorry error flag: 18 declarations, only standard axioms (two axiom-free), no sorry or native_decide. They include the exact Riccati residual, recursive polynomial divisions, norms, barrier, transient and propagation inequalities, and scalar saddle/contour gates. The continuous analysis and winding argument are not formalized in Lean. The earlier finite continuous interval certificate and A103 auxiliary stability are dependency proofs, not re-proved in this note. A nonauthor should review the uniform differentiated estimates and the original determinant normalization before any stronger status.

The proof establishes existence, not an explicit \(m_0\). In particular it does not assert \(m_0\le600\), or any finite range beyond the prior exact census. The next task is to extract a practical effective bridge (for example via the exact finite-\(N\) Riccati equation in scaled log frequency), or independently obtain all-degree modulus coefficient positivity. Until then the unrestricted statement remains open.
