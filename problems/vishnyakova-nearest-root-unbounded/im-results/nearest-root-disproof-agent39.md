# Arbitrarily remote nearest roots for totally positive polynomial interpolation

Agent39, 2026-12-10. Complete negative answer at author-proof level to Anna Vishnyakova's [July 2026 Open Problem 6.1](https://arxiv.org/html/2607.06207v1#S6) and its [August weighted version, Open Problem 7.1](https://arxiv.org/html/2608.03723v1#S7). These ask whether the supremum of the smallest modulus of a zero, over admissible degree-\(n\) polynomials, is bounded independently of degree. We prove that for **every** fixed positive real Pochhammer weight \(a\), the even-degree suprema actually tend to infinity. This is different from the consecutive-gap and outer-radius questions.

## 1. Main theorem

Fix \(a>0\). For a real polynomial \(P\) of degree \(n\), define its weighted transform by
\[
 P(x)=\sum_{j=0}^n q_j\,\frac{x^{\underline j}}{(a)_j},
 \qquad Q_a(w)=\mathcal L_a(P)(w)=\sum_{j=0}^n q_j w^j,
\]
where \((a)_j\) is the rising factorial. Equivalently, with \(w_k=(a)_k/k!>0\),
\[
 \sum_{k\ge0} w_k P(k)z^k
 =\frac{S_{P,a}(z)}{(1-z)^{n+a}},\qquad
 S_{P,a}(z)=(1-z)^n Q_a(z/(1-z)).
\]
Admissibility means all zeros of \(Q_a\) belong to \([-1,0]\). At \(a=1\) this is exactly total positivity of the sampled polynomial with positive leading coefficient, by the source's Aissen--Edrei--Schoenberg--Whitney characterization. No ordinary Toeplitz-total-positivity assertion for a noninteger \(a\) is needed.

**Theorem.** For every \(a>0\) and every \(L_0>0\), there is an even integer threshold \(N(a,L_0)\) such that, for every even \(n\ge N(a,L_0)\), there exists a real monic polynomial \(P\) of degree \(n\), all of whose zeros have modulus strictly greater than \(L_0\), for which \(Q_a\) has \(n\) simple roots strictly inside \((-1,0)\). The original polynomial can have all roots simple and all samples \(P(k)>0\). Consequently
\[
 \lim_{m\to\infty} r_{2m}(a)=+\infty .
\]
This negates the proposed boundedness in both sources, pointwise for every \(a>0\). The odd-degree value \(r_{2m+1}(a)=a\) is already established in the August source and is not changed here.

Two lemmas are the substantive ingredients: an eventual-power criterion from strict sampled log concavity on the two reflected integer rays, and a constructive existence theorem for such sampled polynomials with arbitrarily remote roots. Neither lemma assumes the desired real-rootedness of the transform, and there is no computational premise.

## 2. Eventual-power theorem

For a real monic polynomial \(R\) of degree \(d\), write \(R^\#(x)=(-1)^d R(-a-x)\). Suppose \(d\ge1\), \(R(k)>0\) and \(R^\#(k)>0\) for every nonnegative integer \(k\), and both sequences are strictly log concave:
\[
 R(k)^2>R(k-1)R(k+1),\qquad
 R^\#(k)^2>R^\#(k-1)R^\#(k+1)\quad(k\ge1).
\]
Let \(V\) be any fixed real monic polynomial of degree \(e\ge0\) such that \(V(k)>0,V^\#(k)>0\) for every \(k\ge0\); no log concavity assumption on \(V\) is required.

**Power lemma.** For all sufficiently large integers \(m\), the weighted transform of \(P_m=R^mV\), of degree \(n=dm+e\), has \(n\) distinct zeros in \((-1,0)\).

The proof accounts for every root. The difficult part is a middle oscillatory estimate robust to raising a fixed nontrivial polynomial to a high power.

### 2.1 Derivative expansion and reflection

For \(q>0\), put \(G_{P,a}(q)=S_{P,a}(-q)/(1+q)^{n+a}\). When \(q<1\), this is the convergent alternating sampled series
\[
 G_{P,a}(q)=\sum_{k\ge0}(-q)^k w_kP(k).
\]
For every positive real \(q=e^{-t}\) it is also \(P(\partial_z)(1+e^{z-t})^{-a}\) evaluated at \(z=0\), by the generating identity and real-analytic continuation. Reflection follows from
\((1+qe^z)^{-a}=q^{-a}e^{-az}(1+q^{-1}e^{-z})^{-a}\), namely
\[
 G_{P,a}(q)=(-1)^n q^{-a}G_{P^\#,a}(1/q),\qquad
 S_{P,a}(z)=z^nS_{P^\#,a}(1/z).                    \tag{1}
\]
Thus the numerator has exact degree \(n\) and positive constant and leading coefficients, since \(P(0),P^\#(0)>0\).

For real \(b\), \(t\ge0\), write
\[
 H_{a,b,r}(t)=\left.\partial_z^r\big[e^{bz}(1+e^{z-t})^{-a}\big]\right|_{z=0},
 \quad z_h=t+i(2h+1)\pi,\quad D=(t^2+\pi^2)^{1/2}.
\]
For every fixed \(a>0,b\in\mathbb R,C>0\), uniformly for \(D\le C\sqrt r\) as integer \(r\to\infty\), we have the full singularity expansion
\[
 H_{a,b,r}(t)
 =(a)_r e^{bt}\sum_{h\in\mathbb Z} e^{ib(2h+1)\pi} z_h^{-r-a}
 +o((a)_r e^{bt}D^{-r-a}).                         \tag{2}
\]
Complex powers use the principal arguments of \(z_h\). The proof is Section 3 of [the weighted shifted-power manuscript](../../shifted-power-total-positivity/im-results/weighted-endpoint-limit-agent39.md), exact blob ad758a85fd33d8333417e7601c7a94e9ab5a93a5; we spell out why its estimates give this stronger full-sum form rather than just its cosine inequality.

For \(0<a<1\), use the finite rectangle with sides at real and imaginary parts \(\pm R_*= \pm2\pi\lceil r/(2\pi)\rceil\), cut horizontally rightward from each \(z_h\) inside it. The upper-minus-lower jump of the function is \(2i\sin(\pi a)e^{b(z_h+u)}(e^u-1)^{-a}\), \(u>0\). Integrating the Cauchy kernel gives the sum of the cut integrals times \(r!\sin(\pi a)/\pi\), plus an outer term bounded before multiplication by \(r!\) by \(O(e^{O(r)}R_*^{-r})\). For \(|z_h|=B\le r^{3/5}\), the cut integral after extracting \(e^{bz_h}\) equals
\[
 \beta_r z_h^{-r-a}(1+o(1)),\quad
 \beta_r=B(1-a,r+a)=\int_0^\infty v^{-a}(1+v)^{-r-1}dv,
\]
uniformly in \(h,t\). Indeed the radial deformation of its first unit segment writes the kernel as \(u^{-a}(1+O(u))\); its relative error and beta tail are \(O(B/r)\) by the beta mean \(B(1-a)/(r+a-1)\). The remaining horizontal segment has modulus bounded by integrating \(O(e^{Mv})((B+1)^2+v^2)^{-(r+1)/2}\) for fixed \(M\). On \(0\le v\le B+1\), complete the square to get relative bound polynomial in \(r\) times \(\exp[-r/(B+1)+O(B^2/r)]\); on \(B+1\le v\le\eta r\), take \(\eta=\log2/[4(M+1)]\) and the extra \(2^{-(r+1)/2}\) dominates \(e^{M\eta r}\); beyond \(\eta r\) and on the closing vertical segment the bound is polynomial times \(e^{O(r)}(B/(\eta r))^r\). All tend uniformly to zero. The radial deformation stays in \(\Re u\ge0,|\Im u|\le1\) and avoids the other zeros of \(e^u-1\); the initial arc vanishes since \(a<1\). For the \(O(r)\) distant cuts with \(B>r^{3/5}\), the unrotated integral bound \(O(r e^{O(r)}B^{-r-1})\) is sufficient: after normalization by \(\beta_r D^{-r-a}\) their total is \(o(1)\), since \(D\le C\sqrt r\). The outer rectangle term is negligible for the same reason. The beta reflection identity \(r!\sin(\pi a)\beta_r/\pi=(a)_r\) gives the coefficients in (2). The sum of the omitted model terms at \(|z_h|>r^{3/5}\) is also negligible, using the summable powers and \(D\le C\sqrt r\). The uniform relative errors from the other terms sum to \(o(1)\) after normalization because the normalized absolute sum is bounded, as below.

For \(a=1\) the same finite rectangle has simple residues \(-e^{bz_h}\) and no cuts; the outer bound yields (2) directly. For \(a=a_0+\ell\), \(0<a_0\le1,\ell\) integral nonnegative, the differential identity
\[
 f_{c+1,b}=(1-b/c) f_{c,b}+f'_{c,b}/c,\qquad
 f_{c,b}=e^{bz}(1+e^{z-t})^{-c}
\]
gives the top derivative with coefficient \(1/(a_0)_\ell\). Its expansion at order \(r+\ell\) is precisely (2), since \((a_0)_{r+\ell}/(a_0)_\ell=(a)_r\). Each lower derivative at order \(r+\ell-j\) contributes \(O((D/r)^j)\) relative to the main amplitude, hence \(o(1)\). This justifies (2) for arbitrary positive real \(a\).

For later bounds the nearest conjugate pair is \(h=0,-1\). If \(p\ge2\), the total contribution in absolute value from farther pairs in units of the nearest-pair amplitude is
\[
 E_p(D)=\sum_{\ell\ge1}\left(\frac{D}{\sqrt{t^2+(2\ell+1)^2\pi^2}}\right)^p
 \le\frac{D^2}{2\pi^2p}.                           \tag{3}
\]
More generally, restricting the sum to \(\ell\ge J\ge1\) bounds it by \(D^2/(2\pi^2pJ)\). Both follow by Bernoulli's inequality and \(\sum_{\ell\ge J}1/(\ell(\ell+1))=1/J\). These estimates also prove boundedness of the normalized absolute sum in (2).

### 2.2 The middle estimate for \(R^m V\)

Choose real \(b\) so that \(R(x)=(x+b)^d+\sum_{i=2}^d\alpha_i(x+b)^{d-i}\), i.e. the coefficient of \((x+b)^{d-1}\) vanishes. For \(d=1\) set \(\alpha_2=0\). Write \(V(x)=(x+b)^e+\sum_{i=1}^e v_i(x+b)^{e-i}\). Define the expansion coefficients \(\gamma_{j,m}\) by
\[
 (1+\textstyle\sum_{i=2}^d\alpha_i u^i)^m
 (1+\textstyle\sum_{i=1}^e v_i u^i)
 =\sum_{j=0}^n\gamma_{j,m}u^j,\qquad
 P_m(x)=\sum_{j=0}^n\gamma_{j,m}(x+b)^{n-j}.
\]
We prove the following uniform middle asymptotic for \(t\ge0,D\le C\sqrt n\):
\[
 \frac{G_{P_m,a}(e^{-t})}{(a)_n e^{bt}D^{-n-a}}
 =\exp\!\left(\frac{\alpha_2 t^2}{dn}\right)
   \sum_{h\in\mathbb Z}e^{ib(2h+1)\pi}\left(\frac{D}{z_h}\right)^{n+a}
 +o(1).                                             \tag{4}
\]
It is essential to retain the exponential multiplier: the lower coefficients of \(R^m\) are not fixed when \(m\) grows.

First, there is a constant \(C_0=C_0(a)\) such that
\((a)_{n-j}/(a)_n\le(C_0/n)^j\) for every \(0\le j\le n\) when \(n\) is large. The geometric mean of the largest \(j\) factors in \((a)_n\) is at least the mean of all \(n\), and \((a)_n^{1/n}\sim n/e_{\rm Euler}\) by Stirling's formula. For any fixed \(C_1>0,L>1\), we therefore have a uniform coefficient envelope
\[
 \sum_{j\ge J}|\gamma_{j,m}|(C_1/\sqrt n)^j
 \le L^{-J}
 \left(1+\sum_{i=2}^d|\alpha_i|(LC_1/\sqrt n)^i\right)^m
 \left(1+\sum_{i=1}^e|v_i|(LC_1/\sqrt n)^i\right)
 \le C_{R,V,C_1,L} L^{-J}.                           \tag{5}
\]
The bound is independent of \(J,n\): the first logarithm times \(m\) is \(O(m/n)=O(1)\), and the second factor is bounded. It also covers empty sums.

We may restrict the derivative expansion \(\sum_j\gamma_{j,m}H_{a,b,n-j}\) to \(j\le n/2\) up to \(o(1)\) in the normalization of (4). To see this, for any derivative order \(r\ge0\) apply Cauchy's estimate on the disk of radius \(D/2\) centered at zero:
\[
 |H_{a,b,r}(t)|\le C_a e^{|b|D/2}r!(2/D)^r.
\]
There are no denominator zeros in that disk, and \(|1+e^{z-t}|\) is uniformly bounded below there: for large \(t\), \(\Re z-t\le D/2-t\to-\infty\); for \(t\) in a compact interval, the disk family is compact and avoids all zeros. The analytically chosen branch is well defined there. Also \(r!/(a)_r\) is bounded by a fixed power of \(r+1\). Thus the absolute normalized sum over \(j>n/2\), putting \(r=n-j\), is bounded by
\[
 \operatorname{poly}(n)e^{O(\sqrt n)}2^{n/2}
 \sum_{j>n/2}|\gamma_{j,m}|(C_0 D/n)^j=o(1)
\]
by (5) with \(L>2\), since \(D\le C\sqrt n\).

For \(j\le n/2\), formula (2) applies with order \(r=n-j\) and \(D\le C\sqrt{2r}\). Its uniform error, after summing and normalizing, is \(o(1)\) by (5) at \(J=0\). The model sum that remains is
\[
 \sum_{j\le n/2}\gamma_{j,m}\frac{(a)_{n-j}}{(a)_n}
       D^j\sum_h e^{ib(2h+1)\pi}(D/z_h)^{n-j+a}.
\]
The tails over the pairs \(\ell\ge J_0\) are bounded in absolute value by \(C'/J_0\), uniformly in \(n,t\), by (3) at \(p=n-j+a\ge n/2+a\) and then (5). The proposed model in (4) has the same tail bound, since the exponential multiplier is bounded above and below by positive constants.

For any fixed finite collection of \(h\)'s, we can factor out \((D/z_h)^{n+a}\) and study
\[
 T_{h,n}(t)=\sum_{j\le n/2}\gamma_{j,m}\frac{(a)_{n-j}}{(a)_n}z_h^j.
\]
For fixed \(h\), \(|z_h|\le C_h\sqrt n\); hence (5) controls the tail of this series uniformly in \(t,n\). For fixed \(j=2l\), the coefficient is \(\binom m l\alpha_2^l+O(m^{l-1})\) when \(l\ge1\), because the only way to use \(l\) nonconstant factors from \(R\) in degree \(2l\) is \(l\) quadratic terms; for \(j=0\) it is 1. For fixed odd \(j\), it is \(O(m^{(j-1)/2})\). The fixed factor from \(V\) does not affect the top even term, and satisfies the same bound in odd degree. Further \((a)_{n-j}/(a)_n=n^{-j}(1+O_j(1/n))\), \(m/n\to1/d\), and \(z_h^{2l}/n^l=(t^2/n)^l+o(1)\) uniformly when \(h\) is fixed. Each even term therefore equals \((\alpha_2 t^2/(dn))^l/l!+o(1)\), each odd term is \(o(1)\). The coefficient envelope permits passing from fixed truncations to the full exponential series uniformly. Thus \(T_{h,n}(t)=\exp(\alpha_2 t^2/(dn))+o(1)\) for every fixed \(h\), uniformly in \(t\). Apply this to finitely many \(h\), and then let \(J_0\to\infty\) in the tail bound. This proves (4).

Pairing the two nearest terms of (4), with \(\theta=\arg(t+i\pi)\), yields the useful sign form
\[
 G_{P_m,a}(e^{-t})
 =2(a)_n e^{bt}D^{-n-a}e^{\alpha_2 t^2/(dn)}
   \left[\cos(b\pi-(n+a)\theta)+\varepsilon_m(t)\right],
 \qquad
 |\varepsilon_m(t)|\le \frac{D^2}{2\pi^2(n+a)}+o(1),             \tag{6}
\]
uniformly for \(D\le C\sqrt n\). In particular all these errors are strictly below 1 for \(D^2\le10n\) and sufficiently large \(m\). The reflected polynomials have center shift \(a-b\) and the same quadratic correction, since \(R^\#(x)=(x+a-b)^d+\sum_{i=2}^d(-1)^i\alpha_i(x+a-b)^{d-i}\). Thus the same estimate holds for their reflected middle region.

### 2.3 The tails, joins and degree exhaustion

Define \(\ell_k=\log R(k+1)-\log R(k)\) for \(k\ge0\). By strict sampled log concavity these slopes strictly decrease, and since \(R\) is monic of positive degree they tend to zero; hence they are all positive. Define \(\ell^\#_k\) similarly. Put \(K=\lfloor\sqrt n/3\rfloor\). For \(1\le j\le K\) take
\[
 T_j=\tfrac m2(\ell_{j-1}+\ell_j),\qquad q_j=e^{-T_j}.
\]
The unweighted terms \(R(k)^m e^{-T_j k}\) have both immediate outward ratios from \(k=j\) equal to \(\exp[-m(\ell_{j-1}-\ell_j)/2]\); strict log concavity implies every farther outward ratio is bounded by this. As \(j\to\infty\),
\[
 \ell_{j-1}-\ell_j=\frac{d}{(j+b)^2}+O(j^{-4}),\qquad
 \tfrac12(\ell_{j-1}+\ell_j)=\frac{d}{j+b}+O(j^{-3}),
\]
by the expansion \(\log R(x)=d\log(x+b)+O(x^{-2})\) in a convergent expansion at infinity and termwise differences. For \(j\) above a sufficiently large fixed index and \(j\le K\), the exponent \(m(\ell_{j-1}-\ell_j)/2\) is at least 4 for large \(m\), since \(md=n-e\) and \(n/(2K^2)\to9/2\). For any of the finitely many smaller \(j\) the exponent tends linearly to infinity.

The actual term weights are multiplied by \(h_k=w_k V(k)>0\). Adjacent ratios of \(h_k\) and their inverses tend to 1 because \(V\) is fixed monic. For all sufficiently large \(j\), \(h_k/h_j\le2^{|k-j|}\) for every \(k\ge0\): telescope using a ratio bound \(\sqrt2\) beyond a fixed index, absorbing finitely many initial factors by further increasing \(j\). Consequently the sum of the absolute sizes of all other terms relative to the central term is at most \(2(2e^{-4})/(1-2e^{-4})<1\) for large \(j\) in the indicated grid. For the finitely many smaller \(j\), use a fixed global adjacent ratio bound and the growing exponent to obtain \(o(1)\). This proves strict sign \((-1)^j\) at all left-tail points.

For \(n-K\le j\le n-1\), set \(k=n-j\), \(T_j=-\tfrac m2(\ell^\#_{k-1}+\ell^\#_k)\), \(q_j=e^{-T_j}\). Apply the same proof to \(R^\#,V^\#\), then (1) gives sign \((-1)^j\). Let \(q_0=0\) (positive constant coefficient), and let \(q_n>q_{n-1}\) be any sufficiently large real number, giving sign \((-1)^n\) by (1) or the positive leading numerator coefficient. Thus both endpoints are included with strict signs.

For \(K+1\le j\le n-K-1\), put
\[
 \theta_j=\frac{(j+b)\pi}{n+a},\qquad T_j=\pi\cot\theta_j,\qquad q_j=e^{-T_j}.
\]
For large \(m\), \(0<\theta_j<\pi\). If \(T_j\ge0\), the cosine in (6) is \((-1)^j\). If \(T_j<0\), reflect and use (6) with angle \(\pi-\theta_j=(n-j+a-b)\pi/(n+a)\), center \(a-b\), giving sign \((-1)^{n-j}\) and hence \((-1)^j\) by (1). In both cases
\[
 D^2=T_j^2+\pi^2\le
 \frac{(n+a)^2}{\min(K+1+b,K+1+a-b)^2}+\pi^2\le10n
\]
for large \(m\). This follows from \(|\cot\theta|\le1/\min(\theta,\pi-\theta)\); the denominator is asymptotic to \(n/9\). The strict signs are therefore proved by (6).

The \(T_j\)'s strictly decrease within each regime by decreasing slopes or cotangent monotonicity. At the left join,
\[
 T_K=(n-e)/(K+b)+O(n/K^3),\qquad
 T_{K+1}\le(n+a)/(K+1+b).
\]
The difference of the two displayed main bounds tends to 9, while the error is \(O(n^{-1/2})\). The reflected right join is identical with \(b\) replaced by \(a-b\). Thus \(0=q_0<q_1<\cdots<q_n\), and the numerator at \(-q_j\) has strict alternating signs. The intermediate value theorem supplies \(n\) distinct negative numerator roots; exact degree \(n\) exhausts them. The Möbius map \(z\mapsto z/(1-z)\) gives \(n\) simple roots in \((-1,0)\) of the transform. This proves the power lemma.

## 3. Construction of distant-root polynomials with strict sampled log concavity

We now prove an independent existence lemma. For any real \(s>0\) and any \(L_0>0\), there is a real monic **even** polynomial \(W(y)\) of positive degree, strictly positive at every \(y_k=s+k\), such that all its roots satisfy \(|z|>L_0+s\) and
\[
 W(y_k)^2>W(y_{k-1})W(y_{k+1})\qquad(k\ge1).
\]
The possibility of many far roots is crucial; a single symmetric quadratic factor cannot accomplish this for arbitrarily large \(L_0\). We construct the polynomial by approximating a logarithmic potential inside a distant circle and then lowering finitely many exterior sample values independently.

### 3.1 A positive angular measure interpolates the interior log samples

Choose an integer \(K\ge3\) and a radius \(L>L_0+s\) satisfying \(y_{K-1}<L<y_K\). (Take \(K\) sufficiently large and any strict intermediate radius.) Pick a strictly increasing, strictly concave finite sequence \(h_0,\dots,h_{K-1}\), e.g.
\(h_j=(j+1)-(j+1)^2/(4K)\).
Let \(p(v)=\sum_{i=1}^K p_i v^i\) be the real polynomial, with zero constant term, satisfying
\[
 p((y_j/L)^2)=h_j\qquad(0\le j<K).
\]
It exists uniquely since the \(K\) interpolation nodes are distinct and nonzero: divide each prescribed value by its node and interpolate the degree-\((K-1)\) polynomial \(p(v)/v\).

For sufficiently small \(\epsilon>0\), the angular density
\[
 d\mu(\theta)=\left[1-4\epsilon\sum_{i=1}^K i p_i\cos(2i\theta)\right]\frac{d\theta}{2\pi}
\]
is strictly positive, has total mass 1 and is symmetric under conjugation and rotation by \(\pi\). Put
\[
 U(y)=\int_0^{2\pi}\log|y-L e^{i\theta}|\,d\mu(\theta)-\log L .
\]
The absolutely convergent Fourier series of \(\log|1-r e^{i\theta}|\) for \(r<1\) gives exactly
\[
 U(y)=
 \begin{cases}
 \epsilon p((y/L)^2),&0\le y<L,\\
 \log(y/L)+\epsilon p((L/y)^2),&y>L .
 \end{cases}                                             \tag{7}
\]
Indeed the \(2i\) Fourier coefficient of the logarithm is \(-r^{2i}/(2i)\) and its cosine squared averages to \(1/2\). Thus at the interior sample points \(y_j\), \(U(y_j)=\epsilon h_j\), strictly increasing and strictly log-profile-concave. On \(y\ge y_K>L\), \(U''(y)=-1/y^2+O(\epsilon)/y^2\), with a finite constant depending only on \(p\); this follows by differentiating each power \((L/y)^{2i}\). Reduce \(\epsilon\) to make \(U''< -1/(2y^2)\) there. Also \(U(y_K)\to\log(y_K/L)>0\) as \(\epsilon\downarrow0\) while the interior values tend to zero. Reduce \(\epsilon\) again to ensure
\[
 U(y_K)>U(y_{K-1})+[U(y_{K-1})-U(y_{K-2})].
\]
The inequalities on the finite interior list remain strict for every positive \(\epsilon\).

Approximate \(\mu\) by a symmetric empirical probability measure on the circle, with finitely many atoms at nonreal, non-axis points and equal weights counting multiplicity. For clarity, one may approximate its restriction to the first quadrant by a finite Riemann sum at interior points with positive rational weights, reflect each atom into all four quadrants, and take a common denominator to realize the rational masses by equal-weight repetitions. These approximations converge weakly, and the functions \(\log|y-Le^{i\theta}|\) and their first two \(y\)-derivatives converge uniformly in the integrals on each compact interval of \(y\)'s avoiding \(L\). This uniformity follows from uniform continuity of the integrands in the product of those compact intervals and the circle; finite mesh and rational-weight errors can be made arbitrarily small. Let \(B(y)\) be the monic polynomial with the empirical atoms as roots, of degree \(d_0\) counting multiplicity. It is real, even, strictly positive on the real axis (each conjugate factor is positive), and all roots have modulus \(L\). Its normalized log profile
\[
 u(y)=d_0^{-1}\log B(y)-\log L
\]
can therefore approximate \(U\) at the finitely many interior samples and in two derivatives uniformly on \([y_K,\max(y_K,\sqrt2 L+1)]\). Choose a sufficiently accurate finite approximation so that, writing \(u_j=u(y_j)\), the interior sequence \(u_0,\dots,u_{K-1}\) is strictly increasing and strictly concave, and
\[
 u_K>u_{K-1}+d_1,\qquad d_1=u_{K-1}-u_{K-2}>0 .
\]
Also \(u''<0\) on the displayed compact exterior interval. For all \(y>\sqrt2 L\), each individual log-distance function has negative second derivative, since for \(z=\alpha+i\beta\) on the circle,
\[
 \frac{d^2}{dy^2}\log|y-z|=\frac{\beta^2-(y-\alpha)^2}{((y-\alpha)^2+\beta^2)^2}<0
\]
when \(y>\alpha+|\beta|\), and \(\alpha+|\beta|\le\sqrt2 L\). Hence \(u\) is strictly concave on the entire interval \(y\ge y_K\), and the exterior sampled sequence is strictly concave at indices \(j\ge K+1\). As \(y\to+\infty\), \(u(y)=\log(y/L)+o(1)\) by monicity.

### 3.2 Lower only finitely many exterior sample values

Construct a target sequence \(H_j\). For \(0\le j<K\) take \(H_j=u_j\). For \(j\ge K\) put \(r=j-(K-1)\) and
\[
 T_j=u_{K-1}+\frac{d_1}4r+\frac{d_1}4(1-e^{-r}),\qquad
 H_j=\min(T_j,u_j).
\]
The definition also gives \(T_{K-1}=u_{K-1}\). The sequence \(T_j\) is strictly concave, increasing, with slope tending to \(d_1/4>0\); its first increment is less than \(d_1/2\), so \(T_K<u_K\). The target is strictly concave at every \(j\ge1\):
* At \(j\le K-2\) this is the interior property.
* At \(j=K-1\), the next increment is less than \(d_1\).
* At \(j=K\), \(H_K=T_K\), \(H_{K-1}=T_{K-1}\), \(H_{K+1}\le T_{K+1}\), giving the strict inequality.
* At \(j\ge K+1\), both \(u\) and \(T\) satisfy strict discrete concavity at that index. Choose one attaining the minimum at \(j\); its strict inequality remains strict when its neighboring values are replaced by the possibly smaller \(H\)'s.
Since \(T_j\) grows linearly and \(u_j\sim\log j\), \(H_j=u_j\) eventually. Let \(E=\{j\ge K:H_j<u_j\}\), a finite set. Put \(\Delta_j=u_j-H_j>0\) for \(j\in E\).

For a large integer \(N\), define
\[
 r_{j,N}=\sqrt{y_j^2+\exp[-(Nd_0/2)\Delta_j]}\quad(j\in E),\qquad
 W_N(y)=B(y)^N\prod_{j\in E}(y^2-r_{j,N}^2)^2 .
\]
This is a monic real even polynomial. Its circle roots have modulus \(L\), and its added real roots have modulus \(r_{j,N}>y_j\ge y_K>L\). The roots therefore all lie strictly outside the desired disk. Since each \(r_{j,N}\downarrow y_j\), for large \(N\) it lies strictly between \(y_j\) and \(y_{j+1}\); no sample vanishes, and all samples are positive.

At its own sample \(y_j\) the normalized contribution of the added squared pair is exactly
\[
 \frac{2}{Nd_0}\log|y_j^2-r_{j,N}^2|=-\Delta_j .
\]
At every other fixed sample \(y_k\), \(k\ne j\), the same contribution tends to zero as \(N\to\infty\), because \(y_k^2-y_j^2\ne0\). Consequently the normalized log values
\[
 (Nd_0)^{-1}\log W_N(y_k)-\log L
\]
converge to \(H_k\) at every fixed index \(k\). The normalization is intentionally by \(Nd_0\), not the full degree; it is a positive common scalar and does not change concavity.

Choose an integer \(J\ge K+1\) greater than every index of \(E\) (if \(E\) is empty take \(J=K+1\)). For all large \(N\), all added \(r_{j,N}<y_J\). By the finite convergence and strict target inequalities, the normalized log samples satisfy strict discrete concavity at all \(1\le k\le J\) for sufficiently large \(N\) (use values through \(J+1\)). For \(k\ge J+1\), the three consecutive samples lie in \([y_J,\infty)\), where the base \(u\) is strictly concave and each \(\log|y^2-r_{j,N}^2|=\log(y-r_{j,N})+\log(y+r_{j,N})\) has strictly negative second derivative. Thus the normalized log of \(W_N\) is continuously strictly concave there, giving the remaining strict discrete inequalities. This accounts for all infinitely many samples. Choose one such finite \(N\) and put \(W=W_N\). This proves the construction lemma.

## 4. Finish the main theorem in every sufficiently large even degree

Take \(s=a/2\) and the polynomial \(W\) of Section 3. Let \(R(x)=W(x+s)\), of even degree \(d>0\). Its roots satisfy \(|x|\ge |x+s|-s>L_0\), and \(R^\#=R\) because \(W\) is even. Its samples and reflected samples are precisely the strictly positive, strictly log-concave samples constructed above. The power lemma with \(V=1\) already gives admissible arbitrarily large degrees \(dm\) with all original roots outside the radius \(L_0\).

For every residue \(e\in\{0,2,4,\dots,d-2\}\) choose
\[
 V_e(x)=\big((x+s)^2+L^2\big)^{e/2},
\]
where \(L>L_0+s\) is the same circle radius as above. It is monic, \(V_e^\#=V_e\), its samples are strictly positive, and each of its roots has modulus \(\sqrt{s^2+L^2}>L_0\) (for \(e=0\) it is constant). For each of this finite collection, the power lemma says \(R^m V_e\) is admissible with simple interior transform roots for all sufficiently large \(m\). Take the maximum of these finitely many thresholds. Every sufficiently large even degree has the form \(dm+e\) for one of these residues, proving the claimed all-even-degree statement.

The polynomial \(P=R^mV_e\) may have repeated original roots, but its transform has simple interior roots and its original zeros all satisfy a strict modulus inequality. Both properties are open in the real coefficient space at fixed monic degree: disjoint real sign brackets preserve the simple transform roots under small changes of coefficients, and small disjoint complex disks outside the radius \(L_0\) preserve the original root locations by continuity or Rouché's theorem. Perturb the coefficients slightly within the real monic space to avoid the polynomial discriminant hypersurface (which has empty interior), obtaining simple original roots. Admissibility with simple interior transform roots also guarantees strictly positive samples by the numerator factorization and positive coefficients of \((1-z)^{-n-a}\), or by the positive constant coefficient and this generating identity. Thus the optional simple-root strengthening holds. Since \(L_0\) is arbitrary, \(r_{2m}(a)\to+\infty\), as claimed.

## 5. Source, prior work and scope

The exact problem statements are [July arXiv:2607.06207v1 §6, Open Problem 6.1](https://arxiv.org/html/2607.06207v1#S6) and [August arXiv:2608.03723v1 §7, Open Problem 7.1](https://arxiv.org/html/2608.03723v1#S7). Both ask to describe or estimate the supremal nearest-root radii and conjecture a degree-independent upper bound. The present theorem disproves that bound and proves divergence along all even degrees, not a sharp growth rate.

Directly inspected prior [13 October 2026 partial results for Q1441](https://github.com/10m-u/open-problems-catalog/blob/ca8d4d44ba3db527f19f28928c240168f545ecfe/solutions/b3-all-targets-2026-10-13/interpolation/NEAREST-RESULTS.md), exact blob 0725809a893a9481482f2028f368c2d12d646153, establish a fixed lower bound \(\sqrt{19/10}\) in all sufficiently large even degrees using powers of \(10x^2+10x+19\); they prove the entire symmetric-quadratic-power family stays below \(\sqrt2\). They explicitly do not resolve boundedness for arbitrary polynomials. Our construction uses many root locations, with a circle and selected real root pairs, and overcomes that family restriction. The earlier external outer-radius theorem [November 2026](https://itsdavis.com/solved-conjectures/results/vishnyakova-root-radius/proof/) proves a bound of order \(n\) on all root moduli; that is entirely compatible with nearest-radius divergence. The consecutive-gap question has a different construction in [the neighboring gap dossier](../../vishnyakova-unbounded-root-gaps/README.md).

Scoped searches on 2026-12-10 for these exact source IDs, nearest-root boundedness and polynomial log concavity did not locate a prior arbitrary-radius construction or complete disproof. This is not an exhaustive novelty claim. The analytic input (2) comes from Agent39's finite-rectangle lemma in the weighted endpoint work; Section 2 above adds the uniform power-amplification argument, with explicit control of all low derivative orders, coefficient tails and distant pole pairs. Section 3 is an independent potential-theoretic construction. No Lean formalization of this analytic existence theorem is claimed. Independent reviewers should reconstruct both lemmas, especially the uniform summation in (4), the finite interpolation by a positive measure, the strict exterior concavity after approximation, and the finite-to-infinite transition in Section 3.2. One candidate record for the nearest-root family only; the two original source formulations overlap and no duplicate count is requested.
