# Sharp large-rank one-column stability frontier, and corrected Luke extremal-root expansion

Agent 79, 2026-12-13. Author-level analytic companion, not an additional original-problem count. The ordinary Fisk question is already internally verified. This closes the asymptotic scale of the *one-column* real-parameter frontier; the all-shift frontier remains open. The principal prior input is Dunster–Gil–Ruiz-Antolín–Segura, ETNA 65 (2026), 140–155, Proposition 3.1, DOI 10.1553/etna_vol65s140 (published May 11, 2026; https://etna.ricam.oeaw.ac.at/vol.65.2026/pp140-155.dir/pp140-155.pdf). Full indexed PDF text, including (2.5), (3.6), (3.11)–(3.13), was retrieved; direct screenshot returned an access error. The all-zero Airy expansion is prior, not our claimed discovery. The new consequence is its global stability threshold, elementary exclusion of the singular parameter regime, and explicit higher-order/frontier and extremal-root formulas. Scoped literature priority and independent review remain pending.

## 1. Statements

Put \(u=n+1/2\), and define the usual generalized Bessel polynomial
\[
y_n(x;a)=\sum_{j=0}^n\binom nj(n+a-1)_j(x/2)^j,
\qquad a>1-n.
\]
Let \(A_j>0\) be the positive magnitudes of the negative Airy zeros, in increasing order. Define
\[
C_j=2^{-1/3}\sqrt3\,A_j,\qquad
K_j=2^{1/3} A_j^2(1/4-\sqrt3/60).
\]
In particular \(C_1=3.214265551645\ldots\), \(K_1=1.523087304107\ldots\).

**Global threshold theorem.** There are absolute constants \(M,N\) such that, for all \(n\ge N\), the polynomial is strictly Hurwitz if
\[
a>h_n+M/u,\qquad h_n=2-C_1 u^{1/3}+K_1 u^{-1/3},
\]
and has an open RHP zero if \(1-n<a<h_n-M/u\). In the latter statement, the proof below first excludes closed-LHP stability, so the conclusion is indeed an open RHP zero, not just an imaginary-axis zero. At least one stability-boundary crossing lies in the displayed \(O(u^{-1})\) window, and all boundaries of the strict Hurwitz parameter set lie there. We do not assert uniqueness inside this window. For every fixed \(j\), the corresponding upper turning-point zero has real part zero only in the analogous \(C_j,K_j\) window (when \(a=2+O(u^{1/3})\)). The rightmost pair is the \(j=1\) pair throughout that scaling.

**Instability count.** If \(a=2-c u^{1/3}+o(u^{1/3})\), \(c\) fixed and \(c\notin\{C_j\}\), then for all sufficiently large \(n\) the exact number of open-RHP zeros is
\[
2\#\{j:C_j<c\}.
\]
In the mesoscopic regime \(u^{1/3}\ll d=2-a\ll u\), the count satisfies
\[
N_+(n,a)\sim\frac{4}{3\pi}(2q_R)^{-3/2}\frac{d^{3/2}}{u^{1/2}},
\quad q_R=2^{-1/3}\sqrt3/2.
\]

For the Fisk rank-\(m\), shift-one normalized Schur family, write \(n=m\), \(a=b-2m+2\). Indeed, multiplication of its scalar specialization by \(\prod_{j=0}^{m-1}(b-j)\) gives the monic reverse polynomial
\[
P_n(s;\beta)=\sum_{j=0}^n\binom nj(\beta)_j s^{n-j},
\quad \beta=b-m+1=n+a-1>0.
\]
One has \(P_n(2t)=2^n t^n y_n(1/t;a)\), so stability and open-RHP counts agree. By Grace–Walsh–Szegő the symmetric multiaffine polynomial is zero-free in the closed product RHP iff the scalar specialization is strictly Hurwitz (use the closed halfplane or a slight left translation). Consequently the *sharp large-rank one-column* stability transition lies within \(O(m^{-1})\) of
\[
b=2m-C_1(m+1/2)^{1/3}+K_1(m+1/2)^{-1/3}.
\]
This is also a necessary asymptotic lower bound for stability simultaneously at all shifts. It is not a sufficient bound at shifts \(n_{\rm Fisk}\ge2\).

## 2. First exclude the entire remote unstable regime without turning-point analysis

The identity \(P_n(s;\beta)=(-1)^n n!L_n^{(-n-\beta)}(s)\) follows immediately from the generalized binomial coefficients. The monic Laguerre recurrence is the characteristic recurrence for the complex symmetric tridiagonal matrix
\[
D+iK,\quad D_{jj}=2j-n-\beta+1\ (0\le j<n),\quad
K_{j-1,j}=K_{j,j-1}=\sqrt{j(n+\beta-j)}.
\]
This may also be verified by the three-term recurrence and coefficient comparison. Every zero lies in the numerical-range real-part interval of \(D\); thus \(a\ge0\), \(n\ge2\), gives strict stability. In fact \(\max D= -a\), and at equality an eigenvector with real part zero would be supported only on the last coordinate, contradicting the nonzero neighboring offdiagonal. For \(a<0\), \(\beta/n\le1\), the row-sum bound gives \(|s_j/n|\le4\).

**Lemma.** For any sequence \(n\to\infty\), \(1-n<a<0\), if all zeros lie in the closed LHP then \(\beta/n\to1\).

Take a subsequence with \(\beta/n\to\gamma\in[0,1]\). For \(r_j=s_j/n\), the normalized logarithmic derivative \(S_n(z)=n^{-1}\sum_j(z-r_j)^{-1}\) is holomorphic on the RHP and \(|S_n(z)|\le1/\Re z\). By Montel a further subsequence converges locally uniformly there, with derivatives. The Laguerre ODE \(sP''+(1-n-\beta-s)P'+nP=0\) gives
\[
z S_n^2+(z/n)S_n'-(1+\beta/n+z-1/n)S_n+1=0.
\]
Thus the limit satisfies \(zS^2-(1+\gamma+z)S+1=0\). For \(0<\gamma<1\), the discriminant
\[
(z+1+\gamma)^2-4z=(z-(1-\gamma+2i\sqrt\gamma))(z-(1-\gamma-2i\sqrt\gamma))
\]
has simple zeros inside the RHP. But it would be the square of the holomorphic function \(2zS-(1+\gamma+z)\), impossible.

The exceptional limit \(\gamma=0\) is excluded independently. The second Hurwitz determinant of \(P_n\) is
\[
\Delta_2=\frac{n(n-1)\beta(\beta+1)}6[(2n+2)\beta-2n+4].
\]
Closed-LHP roots imply \(\Delta_2\ge0\) by a positive shift followed by continuity, so \(\beta\ge(n-2)/(n+1)\ge1/4\) for \(n\ge3\). The first two Newton sums yield
\[
n^{-1}\sum_j \Re r_j=-\beta/n,\qquad
n^{-1}\sum_j r_j^2=\beta(\beta-n+1)/n^2.
\]
Using \(\Re r_j\le0\), \(|r_j|\le4\), the mean square of the real parts tends to zero, and taking the real part of the second identity shows that the mean square of the imaginary parts also tends to zero. Hence the mean of \(|r_j|^2\) tends to zero. But the geometric mean of \(|r_j|\) is \([(\beta)_n/n^n]^{1/n}\ge[(n-1)!/(4n^n)]^{1/n}\to e^{-1}\), by the constant coefficient. This contradicts AM–GM. Therefore \(\gamma=1\), proving the lemma, including the regime where the two turning points nearly coalesce and the usual Airy theorem does not apply.

## 3. Uniform zero geometry near a/n=0

Use the notation of the ETNA 2026 prior theorem, with \(A=(a-2)/u\), \(t=uz\), turning point \(z_+(A)=-A/2+i\sqrt{1+A}\), and
\[
f(A,z)=((z+A/2)^2+1+A)/z^2,\quad
(2/3)\zeta^{3/2}=\xi=\int_{z_+(A)}^z f(A,w)^{1/2}\,dw.
\]
On the zero arc the branch is chosen to proceed from \(z_+\) toward the negative real axis; \(\zeta'(0,i)=2^{1/3}e^{-i\pi/6}\), i.e. the notation means derivative in \(z\) at \(A=0,z=i\). Write \(p_j=(2/3)A_j^{3/2}/u\), \(\tau(A,p)\) for the corresponding inverse \(\xi=-ip\). Proposition 3.1 of the prior theorem gives all upper-half-plane zeros \(t_j\), \(1\le j\le\lfloor(n+1)/2\rfloor\), by a uniform expansion
\[
t_j/u=\tau(A,p_j)+u^{-2}\tau_1(A,p_j)+O(u^{-4}).
\tag{3.1}
\]
Here the correction is analytic locally along the arc away from the pole, including at the simple turning point by the regularized inverse in their (3.6), and bounded on the compact arc for \(A\) close to zero. Their printed/extracted Proposition 3.1 says “upper half-plane” with a Re symbol in one place; the intended domain is Im nonnegative, as stated throughout their derivation. We use only this uniform real-parameter theorem, not an unverified extension to complex \(a\).

For clarity, we establish the relevant limiting arc geometry explicitly. At \(A=0\) in the upper-left unit disk, put \(s(z)=\sqrt{1+z^2}\) with positive real part, and
\[
\eta(z)=s(z)+\log(-z/(1+s(z))),\qquad \xi=-\eta-i\pi/2.
\]
For \(z=re^{i\theta}\), \(\pi/2<\theta\le\pi\), the derivative of \(\Re\eta\) in \(\log r\) is \(\Re s>0\). At \(r\downarrow0\) it is negative infinite. At \(r=1\), writing \(x=\Re s>0\), the relation \(|s^2-1|=1\) gives \(|1+s|^2=2x+\sqrt{1+4x^2}\); hence \(\Re\eta=x-\tfrac12\operatorname{arsinh}(2x)>0\). The unique level \(\Re\eta=0\) is thus a smooth radial graph \(r(\theta)<1\), joining \(i\) to a negative real point \(-c_0\). At the \(\theta=\pi/2\) endpoint, \(\Re\eta=\sqrt{1-r^2}-\operatorname{atanh}\sqrt{1-r^2}<0\) for \(r<1\), so the limit is \(r=1\). On the arc \(r'/r=\Im s/\Re s<0\) in the interior, and \(d\,\Im\eta/d\theta=|s|^2/\Re s>0\). The phase \(p=\Im\eta+\pi/2\) increases continuously from 0 to \(\pi/2\), and the real part of the arc is strictly negative away from \(i\). These identities also fix the Airy derivative branch above. The arc extends analytically through the real endpoint in \(p\); near \(p=0\) use the local analytic inverse of \(\zeta\). The compact implicit-function argument (since \(\xi_z\ne0\) away from the turning point) gives continuous and bounded inverses and corrections for \(A\) near zero; the Airy zero asymptotic \(2A_j^{3/2}/3=\pi(j-1/4)+O(j^{-1})\) places every physical \(p_j\) on this arc or within \(O(u^{-2})\) of its real endpoint.

Writing \(q(A)=1/\zeta_z(A,z_+(A))\), \(q_R=\Re q(0)>0\), the near-turning inverse is
\[
\tau=z_+(A)-q(A)v+O(v^2),\quad v=A_j u^{-2/3}.
\]
For every sequence \(A\to0\), the \(j=1\) pair is strictly rightmost for sufficiently large \(n\). Indeed on \(p\ge p_0>0\) the real parts stay below a fixed negative constant, while the first root tends to \(i\). On \(0<p<p_0\), shrink \(p_0\) and the \(A\)-range until the real displacement from \(z_+\) is bounded between \(-(q_R+\epsilon)v\) and \(-(q_R-\epsilon)v\), with \((q_R-\epsilon)A_2>(q_R+\epsilon)A_1\). Then (3.1) shows every \(j\ge2\) has strictly smaller real part, with a separation of order at least \(u^{-2/3}\) in scaled coordinates. The lower-half-plane zeros are conjugates. This supplies the missing global ordering, not just a local first-zero calculation.

## 4. Threshold and counts

From \(\zeta(\zeta_z)^2=f\), the inverse Taylor expansion at the upper turning point is
\[
z=z_+(A)+q(A)\zeta+r(A)\zeta^2+O(\zeta^3),
\quad q(A)=\{2i\sqrt{1+A}/z_+^2\}^{-1/3},
\quad r(A)=-f_{zz}(A,z_+)/(10\,\zeta_z(A,z_+)^5).
\]
At \(A=0\) direct differentiation gives
\[
q(0)=2^{-1/3}e^{i\pi/6},\quad
q'(0)=q(0)(1/6+i/3),\quad
r(0)=-3e^{5i\pi/6}/(5\,2^{5/3}).
\]
For fixed \(j\) and \(a=2+O(u^{1/3})\), substitute \(\zeta=-A_j u^{-2/3}\) in (3.1) to obtain the uniform formula
\[
\Re t_j=-\frac{a-2}{2}-A_j u^{1/3}\{q_R+(a-2)q'_R/u\}
 + A_j^2 u^{-1/3}r_R+O(u^{-1}).
\]
The displayed constants follow from \(C_j=2A_j q_R\) and \(K_j=2 A_j^2(2q_Rq'_R+r_R)\). Equivalently, writing \(h_{n,j}=2-C_j u^{1/3}+K_j u^{-1/3}\),
\[
\Re t_j=-(1/2+O(u^{-2/3}))(a-h_{n,j})+O(u^{-1}).
\tag{4.1}
\]
For \(h_n+M/u<a<0\), the scaling is bounded and the \(j=1\) root is negative for suitable fixed \(M\); every other root has smaller real part. For \(a\ge0\), use the matrix proof. Conversely, suppose a sequence of closed-LHP examples exists below \(h_n-M/u\). The lemma in §2 implies \(A\to0\). The fixed-first-zero expansion gives \(\Re t_1=-(a-2)/2-A_1 u^{1/3}\Re q(A)+O(u^{-1/3})\), so closed stability forces \(2-a=O(u^{1/3})\). Now (4.1) contradicts it for large \(M\). This sequential contradiction establishes uniform \(M,N\) over the entire permitted parameter range. Continuity of zeros in a gives the stability-boundary assertion; uniqueness would require additional control on parameter derivatives and is not asserted here.

For fixed \(c\), the near-turning displacement estimates exclude all sufficiently large \(j\) from the RHP uniformly, and (4.1) supplies the finite remaining count. For \(d/u\to0\), \(d/u^{1/3}\to\infty\), put \(V=d/(2q_R u^{1/3})\). The same compact arc argument shows any RHP zero is near the turning point, and the Taylor bound gives, for any fixed \(\epsilon>0\) and all sufficiently large \(n\), that \(A_j<(1-\epsilon)V\) implies positive real part, and \(A_j>(1+\epsilon)V\) implies negative real part. (Outside a fixed turning neighborhood the real parts remain negative; inside, the displacement estimates are relative and can be made arbitrarily sharp.) The Airy zero count asymptotic then proves the mesoscopic formula. No numerical root solver is needed in the proof.

## 5. Luke's conjecture: exact leading constant and second-order parity correction

The 2023 survey by Srivastava et al., *Symmetry* 15, 822, §4, equation (80), https://www.mdpi.com/2073-8994/15/4/822, quotes Luke's largest-magnitude-root asymptotic \(-2/[1.32548n+(a-1)-1/\pi]\) for fixed \(a\). As written with an exact decimal coefficient in an asymptotic equivalence it is not literally correct; interpreted as a rounded leading coefficient it is the standard limit-arc consequence of prior Bessel asymptotic theory. We record a more precise derivation, do not claim an original solution count.

Let \(c_0\) be the unique positive solution of
\[
\sqrt{1+c_0^2}+\log(c_0/(1+\sqrt{1+c_0^2}))=0,
\]
let \(s_0=\sqrt{1+c_0^2}\), and let \(c_1=c_0(s_0+\operatorname{arsinh}c_0)/(2s_0)\). Numerically \(2c_0=1.32548683869836\ldots\), \(c_1=0.5031449750883\ldots\). For fixed real \(a\), every maximum-modulus root of \(y_n\), for all sufficiently large \(n\), is the reciprocal of the last upper-arc zero or its conjugate, with expansion
\[
\phi_n=-\frac1{D_n}\ \pm i\,\frac{\chi_n\pi c_0}{2s_0 D_n^2}
+O(n^{-3}),\qquad D_n=c_0(n+1/2)+c_1(a-2),
\]
where \(\chi_n=1\) for even \(n\), zero for odd \(n\). For odd \(n\) there is just the unique real negative maximum-modulus root; the integral \(\mathbb E(t+X/2)^n\) with \(X\) gamma of shape \(n+a-1\) proves this real-root uniqueness by positivity of the derivative (and even \(n\) has no real roots). The displayed correction is not Luke's affine denominator if that expression was intended to approximate the root through order \(n^{-2}\).

Proof: the limiting arc in §3 has unique minimum modulus at \(-c_0\). Near the real endpoint write \(G(A,z)=\xi(A,z)+i\pi/2\). Equation (2.5) of the prior theorem, using the negative-real branch in its (3.12), makes \(G\) real on the negative axis near \(-c_0\). Its real zero is \(z=-c(A)\) with \(c(0)=c_0\). At \(A=0,z=-c_0\), \(G_z=s_0/c_0\), \(G_{zz}=1/(s_0 c_0^2)\). Differentiating the explicit logarithms in (3.12) at this point gives \(G_A=(s_0+\log(s_0+c_0))/2\) (the derivatives of \(Z\), its denominator logarithm and \(\tfrac12\log(1+A)\) cancel); therefore \(c'(0)=G_A/G_z=c_1\). For fixed \(a\), \(A=(a-2)/u\), so \(uc(A)=D_n+O(u^{-1})\).

For \(J=\lfloor(n+1)/2\rfloor\), the Airy phase satisfies \(p_J=\pi/2-\chi_n\pi/(2u)+O(u^{-2})\). The inverse at the negative real endpoint gives \(t_J=-D_n+i\chi_n\pi c_0/(2s_0)+O(u^{-1})\). We must also justify that the nearest-modulus reverse zero is indeed this one, since neighboring spacings near the real endpoint are only \(O(u^{-2})\) in squared scaled modulus. Put \(\delta=\pi/2-p\). By real analytic reflection, \(|\tau(A,p)|^2\) is even in \(\delta\) near zero. At \(A=0\), inverse Taylor expansion gives
\[
|\tau(0,\pi/2-\delta)|^2
=c_0^2+(c_0^4/s_0^4)\delta^2+O(\delta^4).
\]
The positive quadratic coefficient persists for small \(A\). Thus in a fixed small real-endpoint neighborhood differences of squared moduli are bounded below by a positive multiple of differences of \(\delta^2\). For each \(j<J\), Airy phase spacing there is at least a constant times \(1/u\), with \(\delta_J=O(u^{-2})\) or \(\pi/(2u)+O(u^{-2})\). If the odd endpoint phase slightly exceeds \(\pi/2\), use \(|\delta_J|\) in this comparison. The first correction in (3.1) changes squared moduli by \(u^{-2}\) times a smooth function of phase; its difference is at most \(O(u^{-2}|p_j-p_J|)\), and the uniform remainder is \(O(u^{-4})\). These are smaller than the leading difference, which is at least of order \((1/u)|p_j-p_J|\). Outside this neighborhood compactness and strict limiting modulus ordering separate the roots by a fixed gap. Hence \(t_J\) is indeed nearest the origin, and inversion gives the formula.

## 6. Reproduction and limits

The companion checker evaluates the crossing equations using high-precision monic Laguerre recurrence (not ordinary floating eigenvalues of the highly nonnormal tridiagonal matrix). For \(n=4,5,8,12,16,24,32,48,64,100,160,240,400\) the numerical imaginary-axis crossing close to the predicted first Airy zero has \((a_{\rm numerical}-h_n)u\) decreasing from \(0.41039033\) to \(0.34064636\); consistent with, but not proof of, the \(O(u^{-1})\) error. Only the asymptotic argument is used in the theorem. No full Lean formalization of Airy asymptotics is claimed. The 1977 Martínez stability sufficient condition \(a>0\) is prior (arXiv:1402.7092); the elementary matrix proof covers its endpoint. The 2001 Dunster and 1997 Wong–Zhang turning-point approximations and 2026 uniform zero expansion are prior; the present results are explicit consequences and global threshold/ordering arguments, with novelty beyond those sources not yet independently cleared.
