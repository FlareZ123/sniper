# Exact constant after the logarithmic correction for balanced convolution

Agent 25, 2026-12-02. Candidate theorem; independent mathematical review and full priority comparison pending. Companion to [the signed high-order theorem](high-order-convolution-agent25.md). All logarithms are natural. No claim about fixed-order optimum or original open-problem count.

## 1. Statement

For fixed positive integer d, let h tend to infinity through even integers. For a probability measure on the unit cube define
\[
M_h(\mu)=\|\mu^{*(h/2)}*\check\mu^{*(h/2)}\|_\infty,\quad
\beta_{d,h}=\inf_\mu M_h(\mu),\quad G_{d,h}=(2/(\pi h))^{d/2}.
\]
As usual the norm is infinite when no bounded density exists. Then
\[
\boxed{\beta_{d,h}=G_{d,h}
\left(1+\frac{d\log h}{3h}+\frac{dC_*}{h}+o_d(h^{-1})\right)}
\]
where
\[
C_*=-\frac14+\frac{2}{\pi^2}\sum_{m=1}^\infty
\frac{1+\log(\pi^2m^2)}{m^2}
=-\frac14+\frac{1+\log(\pi^2)}3-\frac{4}{\pi^2}\zeta'(2)
=1.226460585962621987\ldots.
\]
Thus product measures are optimal through relative order 1/h even without an independence restriction. Section 7 proves the exact odd-order coefficient C_*-1/2 for nearest-balanced signs, using the same construction but retaining its Fourier phases. The upper coefficients hold for every signed split of the corresponding parity; equality for other imbalanced splits is not claimed.

Consequently, if S_N are B_h subsets of [0,N]^d intersect the integer lattice and h is even, their normalized density limsup has h-th power at most
\[
((h/2)!)^2(\pi h/2)^{d/2}
\left(1-\frac{d\log h}{3h}-\frac{dC_*}{h}+o_d(h^{-1})\right).
\]
Here N tends to infinity for each fixed h before the large-order expansion. This follows from the disjoint signed-multiset cap in the companion theorem. The known classical leading one-dimensional density upper bound is not claimed as new.

## 2. Positive Fourier integral and precise central expansion

Write \(\phi(t)=\mathbb E e^{it\cdot X}\) for X with law mu. In the balanced case
\[
M_h(\mu)=(2\pi)^{-d}\int_{\mathbb R^d}|\phi(t)|^h\,dt.
\tag{1}
\]
Indeed Gaussian mollification at zero gives the inequality from right to left by monotone convergence, since the mollifier has unit mass and the balanced Fourier transform is nonnegative. If the integral is finite, Fourier inversion gives a continuous density whose value at zero is the integral and whose modulus nowhere exceeds it. This proves equality also with the convention +infinity.

Consider any sequence of measures for which the relative norm is bounded above by \(1+d\log h/(3h)+O_d(h^{-1})\); existence was shown in the companion theorem. Its necessary conditions, proved there, include
\[
\Sigma=\operatorname{Cov}(X)\to I/4,\quad
a_i=\mathbb E[X_i(1-X_i)]=\frac{\log h}{6h}+O_d(h^{-1}),\quad
\delta_i=\frac14-\Sigma_{ii}\ge a_i.
\tag{2}
\]
All weak limits are supported on fair, pairwise independent vertex bits. For any fixed sufficiently small epsilon>0,
\[
(2\pi)^{-d}\int_{|t|<\epsilon}|\phi(t)|^h\,dt
=(2\pi h)^{-d/2}(\det\Sigma)^{-1/2}
\left(1-\frac d{4h}+o_d(h^{-1})\right).
\tag{3}
\]
Here are details of the coefficient. For centered Z=X-EX the real logarithm of the modulus of its characteristic function has the uniform expansion
\[
\log|\phi(t)|=-\frac12t^T\Sigma t+
\frac{\kappa_4(t)}{24}+O_d(|t|^6),\qquad
\kappa_4(t)=\mathbb E(t\cdot Z)^4-3(t^T\Sigma t)^2.
\]
The bounded-support derivatives and the uniform nonvanishing near zero justify the Taylor remainder; the odd terms vanish by the evenness of the real logarithm. Substitute \(t=v/\sqrt h\), integrate the quadratic term, and expand the quartic term to first order. For rigor, restrict first to \(|v|\le h^{1/20}\), where the exponential remainders are bounded by an integrable Gaussian times \(O_d(h^{-2}(|v|^6+|v|^8))\); the complementary Gaussian tail is exponentially small by the uniformly negative Hessian near zero. The coefficient is \(\mathbb E_T\kappa_4(T)/24\), with T a centered Gaussian of covariance \(\Sigma^{-1}\). Its first part is \(3\mathbb E_Z(Z^T\Sigma^{-1}Z)^2\); its second part is \(3d(d+2)\). At every weak limit \(Z_i=\pm1/2\), so the first part tends to \(3d^2\), without assuming independent coordinates. Compactness gives convergence along the original sequence. The coefficient is therefore \(-d/4+o_d(1)\). This proves (3). By Hadamard and (2) its right side is at least
\[
G_{d,h}\left(1+2\sum_i a_i-\frac d{4h}+o_d(h^{-1})\right).
\tag{4}
\]
In fact the determinant factor is at least \(\prod_i(1-4\delta_i)^{-1/2}\ge1+2\sum_i a_i\). The factor in (3) is positive for large h, and \(\sum_i a_i=O_d(\log h/h)\).

## 3. Axis harmonics: lower bound to the exact constant

Let \(L=\log h\), \(t_{i,m}=2\pi m e_i\), and
\[
b_{i,m}=1-\Re\phi(t_{i,m}),\qquad B_{i,m}=hb_{i,m}-L.
\]
For \(1\le m\le H_h=\lfloor h^{1/8}\rfloor\) we claim, uniformly over i,m,
\[
(2\pi)^{-d}\int_{|u|<\epsilon}|\phi(t_{i,m}+u)|^h\,du
=G_{d,h}e^{-hb_{i,m}}(1+o_d(1)).
\tag{5}
\]
Use \(|e^{2\pi imx}-1|\le4\pi m x(1-x)\) on [0,1]. Multiplying this difference by any bounded monomial in X shows that the characteristic function and all its derivatives through order three at \(t_{i,m}\) differ from their values at zero by \(O_d(m a_i)\). The real logarithm of the modulus exists uniformly on a small ball about each harmonic (by bounded derivatives and closeness at its center to 1). Its gradient is \(O_d(m a_i)\) and Hessian is \(-\Sigma+O_d(m a_i)\) at the center; throughout the ball the Hessian is uniformly negative definite if epsilon is small enough. Thus on substituting \(u=v/\sqrt h\), the logarithmic ratio of the h-th powers tends to \(-|v|^2/8\) uniformly on bounded v and all specified harmonics, since \(\sqrt h\,m a_i=o(1)\). It is bounded above by \(C|v|-c|v|^2\) for all v in the scaled ball. Dominated convergence, uniformly in these indices, yields the Gaussian integral. Finally
\[
\log|\phi(t_{i,m})|=-b_{i,m}+O_d(m^2a_i^2)
\]
and \(h m^2 a_i^2=o(1)\). This proves (5). The same estimate holds for negative harmonics by reflection.

The central ball and all axis harmonic balls are pairwise disjoint. Since (4) and (2) already contribute \(G_{d,h}(1+dL/(3h)+O_d(1/h))\), comparison with the assumed upper bound using (1) shows
\[
B_{i,m}\ge-C_d\qquad (m\le H_h)
\tag{6}
\]
for a constant depending also on the fixed upper-envelope constant. The exact quadratic Fourier series gives, for each marginal,
\[
h a_i-L/6=\pi^{-2}\sum_{m\ge1} B_{i,m}/m^2.
\tag{7}
\]
The sum converges for each h because 0<=b<=2. For m>H_h the trivial bound B>=-L loses only O(L/H_h)=o(1) from the sum. For any fixed positive integer J, (6) bounds the remaining tail J<m<=H_h from below by \(-C_d\sum_{m>J}m^{-2}\).

Subtract \(1+dL/(3h)\) from the normalized integral, multiply by h, and use (4), (5) for m<=J, and (7). The resulting liminf is at least
\[
-\frac d4+d\sum_{m=1}^J\inf_{B\in\mathbb R}
\left(\frac{2B}{\pi^2m^2}+2e^{-B}\right)
-O_d\left(\sum_{m>J}m^{-2}\right).
\]
The errors from the finitely many relative peak approximations are o(1) by (6). The strictly convex function in parentheses has its unique minimum at \(B=\log(\pi^2m^2)\), of value \(2(1+\log(\pi^2m^2))/(\pi^2m^2)\). Letting J tend to infinity proves the lower bound \(dC_*\). No restrictions on non-axis peaks, which are nonnegative in (1), or independence of the input were used.

## 4. A Poisson-kernel mixture realizing the optimal harmonic deficits

We construct an explicit one-dimensional law, then take products. Let
\[
P_t(x)=\frac{1-e^{-2t}}{1-2e^{-t}\cos(2\pi x)+e^{-2t}}\quad(t>0)
\]
be the Poisson kernel on the unit circle, with integral 1 and Fourier coefficients \(e^{-|m|t}\), as follows directly by summing geometric series. On 0<x<1 define the symmetric real function
\[
\lambda(x)=\log(\pi^2)+2\int_0^\infty
\big[P_t(x)-(1-e^{-t})\big]\frac{dt}{t}.
\tag{8}
\]
For small t and \(s=\operatorname{dist}(x,\mathbb Z)\) one has \(P_t(x)\le C t/(t^2+s^2)\), from the exact denominator \((1-e^{-t})^2+2e^{-t}(1-\cos 2\pi x)\). For t>=1 the integrand in brackets is uniformly O(e^-t). The subtraction at small t is O(t). It follows that lambda is finite on the interior, bounded below uniformly, and bounded in absolute value by C(1+1/s). In particular \(x(1-x)|\lambda(x)|\) is integrable. For m>=1, Fubini gives
\[
\int_0^1(1-\cos 2\pi m x)\lambda(x)\,dx
=\log(\pi^2)+2\int_0^\infty(e^{-t}-e^{-mt})\,dt/t
=\log(\pi^2m^2)=B_m^*.
\tag{9}
\]
The required absolute convergence at small t follows by integrating the nonnegative weight against P_t, giving \(1-e^{-mt}=O_m(t)\), and against the subtracted constant, also O(t). At infinity the bound is exponential. The last identity follows by integrating \(\int_1^m e^{-ut}\,du\) and Tonelli, with value zero for m=1. By the quadratic Fourier series, dominated convergence with the integrable weight \(x(1-x)|\lambda(x)|\) also gives
\[
A_*:=\int_0^1x(1-x)\lambda(x)\,dx
=\pi^{-2}\sum_{m\ge1}B_m^*/m^2.
\tag{10}
\]

Set \(w=h^{-2}\), \(v=h^{-1/10}\), and \(q=12L/h\). Let \(U_v\) be the equally weighted mixture of uniform laws on [0,v] and [1-v,1], and B the fair {0,1} law. Define Z to have probability measure
\[
(1-p-q)B+qU_v+h^{-1}{\bf1}_{[w,1-w]}(x)(L+\lambda(x))\,dx,
\quad p=h^{-1}\int_w^{1-w}(L+\lambda(x))\,dx .
\tag{11}
\]
For sufficiently large h this is nonnegative, since lambda is bounded below, and \(p=O(L/h)\) by its bound near endpoints. All components are symmetric. To ensure integrability of the Fourier power, take the actual input
\[
X=(1-2w)Z+w+V,\qquad V\sim\operatorname{Unif}[-w,w]\ \text{independent}.
\tag{12}
\]
Its support is [0,1], and its centered characteristic function at frequency t is that of centered Z at \(s=(1-2w)t\) times \(\operatorname{sinc}(wt)=\sin(wt)/(wt)\).

Truncating (10) loses O(w+Lw^2) in the weighted integral; the endpoint interval component contributes \(hq\mathbb E U_v(1-U_v)=O(Lv)=o(1)\). Thus
\[
h\mathbb E[Z(1-Z)]=L/6+A_*+o(1).
\tag{13}
\]
The smoothing/affine transformation changes the second moment by O(w), irrelevant at this precision. At the integer harmonic \(2\pi m\), let \(b_m=1-\mathbb E\cos(2\pi mZ)\). Equation (9), the constant uniform part of (11), and nonnegativity of the endpoint contribution imply
\[
hb_m\ge L+B_m^*-o(1)\quad
(1\le m\le 1+4/v),
\tag{14}
\]
uniformly: the truncation error is bounded by \(C m^2(w^2+Lw^3)=o(1)\) using \(1-\cos(2\pi mx)\le C m^2x^2\) near each endpoint. For each fixed m, the extra U_v contribution to hb is O_m(Lv^2)=o(1), so equality with error o(1) holds in (14).

## 5. Upper Fourier bound, all harmonics controlled

Write \(\psi(s)=\mathbb E e^{is(Z-1/2)}\). For any signed split the norm of the smoothed convolution is at most
\[
(2\pi)^{-1}(1-2w)^{-1}
\int_{\mathbb R}|\psi(s)|^h
|\operatorname{sinc}(ws/(1-2w))|^h\,ds .
\tag{15}
\]
First consider the central ball. Formula (3) in d=1 applies directly to the Fourier integral of Z, whose variance is \(1/4-(L/6+A_*+o(1))/h\), since Z converges weakly to B. Dropping the sinc factor only increases the integral. The factor \(1/(1-2w)=1+O(h^{-2})\) is negligible, so the normalized contribution is at most
\[
1+\frac{L/3+2A_*-1/4+o(1)}{h}.
\tag{16}
\]
In the range \(|s|\le4/v\) but outside fixed small neighborhoods of all harmonics, the dominant B component bounds \(|\psi(s)|\) by \((1-p-q)|\cos(s/2)|+p+q\le 1-c\). Its total h-th power integral there is exponentially small. Within each noncentral harmonic ball the uniform argument of (5) applies to Z, because \(\mathbb E Z(1-Z)=O(L/h)\) and \(m=O(h^{1/10})\). By (14) the normalized integral is at most \(C/(h m^2)\), and for each fixed positive m it is \(e^{-B_m^*}/h(1+o(1))\) before the sinc factor. Negative harmonics have the same modulus. Summable domination on the growing set of indices, bounding incomplete boundary balls by full balls, shows that the limsup of h times the normalized noncentral contribution in this range is at most \(2\sum_{m\ge1}e^{-B_m^*}\).

For \(|s|\ge4/v\), the U_v characteristic function has modulus at most \(2/(v|s|)\le1/2\). Hence \(|\psi(s)|^h\le(1-q/2)^h\le h^{-6}\). The integral of the remaining sinc power over the whole line is O(1/w), since h>=2 and \(\int|\operatorname{sinc}y|^2dy<\infty\). The total contribution is O(h^-4), negligible relative to \(G_{1,h}/h\). This verifies control of all high frequencies rather than only fixed harmonic indices.

Combining (15)-(16), the one-dimensional upper coefficient after the logarithmic correction is at most
\[
2A_*-\frac14+2\sum_{m\ge1}e^{-B_m^*}
=-\frac14+\frac{2}{\pi^2}\sum_{m\ge1}(1+B_m^*)/m^2=C_*.
\]
For every fixed d, the product law of d independent copies of X has convolution density a product, whose norm is the product of the one-dimensional norms. Multiplying the expansions gives the asserted upper estimate with coefficient dC_* uniformly in the signed split. In the balanced case this matches the lower bound. Passing to approximate infimizers (errors o(G/h)) completes the proof.

## 6. Near-optimality refinements and limits of the claim

The strict convexity in Section 3 and the summably controlled lower-tail error show that every balanced sequence attaining the displayed expansion satisfies
\[
h(1-\mathbb E\cos(2\pi m X_i))-\log h\longrightarrow\log(\pi^2m^2)
\]
for each fixed coordinate and positive integer m. To see this, if one fixed term stays a positive distance from its unique minimizing value, its convex objective exceeds the minimum by a fixed positive number; choose J large enough that the omitted lower-tail error is smaller than that gap. This contradicts the matching upper coefficient. The argument also permits adding the nonnegative mean-bias and off-diagonal covariance corrections from the determinant expansion: optimal balanced sequences necessarily have \(h\sum_i(EX_i-1/2)^2\to0\) and \(h\sum_{i\ne j}\Sigma_{ij}^2\to0\), since the excess over the lower envelope otherwise persists. These statements concern the signed balanced optimum, not the general nonbalanced optimum.

For nonbalanced splits the Fourier integral may have phases, so (1) does not apply directly. Section 7 resolves the nearest-balanced odd split via comparison to the next even order; other imbalanced splits are not resolved. The companion theorem still gives the sharp logarithmic term for all splits. Likewise the discrete density estimate is an upper bound and does not establish a matching discrete construction. The classical leading Green bound and earlier autocorrelation/autoconvolution estimates remain prior work. Scoped search on 2026-12-02 located no matching exact third-order expansion; comprehensive priority and independent review remain necessary.

## 7. Exact third coefficient for odd order and nearest-balanced signs

Let h be odd and put r=(h+1)/2, s=(h-1)/2 (or exchange r and s). Then
\[
\boxed{\eta_{[0,1]^d,h,r}
=G_{d,h}\left(1+\frac{d\log h}{3h}
+\frac{d(C_*-1/2)}h+o_d(h^{-1})\right).}
\tag{17}
\]
The lower bound follows immediately by adding one independent variable of the minority sign, since convolution with a probability measure cannot increase a bounded density norm. In fact for each input \(\mu\), its norm at this split is at least \(M_{h+1}(\mu)\), so the infimum is at least \(\beta_{d,h+1}\). The even expansion at h+1, with \(G_{d,h+1}/G_{d,h}=1-d/(2h)+O_d(h^{-2})\), gives the lower coefficient in (17).

The upper bound uses exactly the symmetric product construction of Sections 4-5, but retains the Fourier sign instead of taking absolute values. It applies to *all* signed splits of odd h: after centering, the input X in (12) is symmetric, so the signed sum has the same density for every split. Work first in dimension one, let \(g_h(y)\) denote this centered density, let \(G=G_{1,h}\), and use the frequency variable s from (15). For y in a fixed bounded interval the central Fourier integral, including the factor \(\exp(-isy/(1-2w))\) and sinc factor, has expansion
\[
G\left(1+\frac{L/3+2A_*-1/4-2y^2+o(1)}h\right)
\tag{18}
\]
uniformly on the interval. This follows by the same Gaussian expansion as (3): the sinc factor contributes \(O(w^2)\) in relative integrated error (indeed \(O(w^2)\) from \(h w^2s^2\)), and the cosine phase expands to \(1-s^2y^2/(2(1-2w)^2)+O_R(s^4)\) for |y|<=R. Integration against the central Gaussian yields \(-y^2/(2h(1-2w)^2\operatorname{Var}Z)=-2y^2/h+o(1/h)\). Uniform bounded-support fourth cumulant gives the same -1/4 term. The sine phase integrates to zero on the central symmetric interval.

At the fixed harmonic \(2\pi m\), the real centered \(\psi\) has sign \((-1)^m\), since the uncentered characteristic value tends to 1. Its sign is constant on a sufficiently small fixed ball about that harmonic, by the derivative bounds used in (5). For odd h its h-th power therefore carries the factor \((-1)^m\). On the h^-1/2 frequency scale in this ball, the sinc power tends to 1, and the Fourier inversion phase tends uniformly for |y|<=R to \(\exp(-2\pi i m y)\). The dominated-convergence argument of (5), combined with (14), yields the contribution
\(G h^{-1}(-1)^m e^{-B_m^*}e^{-2\pi imy}(1+o(1))\).
The same magnitude bounds as in Section 5 allow summation over all nonzero harmonic balls, with a uniformly vanishing tail after multiplication by h/G. In particular for bounded y
\[
\frac{g_h(y)}G
=1+\frac{L/3+2A_*-1/4-2y^2+
(2/\pi^2)\sum_{m\ge1}(-1)^m\cos(2\pi m y)/m^2+o(1)}h.
\tag{19}
\]

It suffices to maximize over a fixed bounded interval. To justify this global restriction, compare the central integrand with its quadratic Gaussian on the whole line, in L1 norm before Fourier inversion. The uniform Taylor estimate as in (3) bounds the difference by \(O(G/h)\), including the sinc factor and the removed Gaussian tail; the bound is independent of y because the oscillatory phase has modulus one. Thus the central contribution is at most
\[
\frac{1}{(1-2w)\sqrt{2\pi h\operatorname{Var}Z}}
\exp\left(-\frac{y^2}{2h(1-2w)^2\operatorname{Var}Z}\right)+O(G/h).
\]
The noncentral Fourier contribution is \(O(G/h)\) uniformly over all real y by Section 5. The prefactor is \(G(1+L/(3h)+O(1/h))\), while the exponential loses at least \(c\min(y^2/h,1)\) for a fixed positive c, using the variance limit. Choose R large but fixed so that for |y|>=R this loss dominates the fixed O(1/h) constants and the coefficient at y=0 in (19). This proves the claimed restriction for sufficiently large h.

The uniformly convergent Fourier series of \(x(1-x)\) now gives an elementary exact maximization. For each integer k, on \(k-1/2\le y\le k+1/2\) it gives
\[
(2/\pi^2)\sum_{m\ge1}(-1)^m\cos(2\pi m y)/m^2
=-1/6+2(y-k)^2.
\]
Thus after subtracting \(2y^2\), the supremum is -1/6, attained throughout [-1/2,1/2]: for k>=1 the excess over -1/6 is \(2k^2-4ky\le-2k(k-1)\le0\), and reflection handles negative k. The balanced coefficient instead has harmonic maximum 1/3 at zero. Consequently (19) has maximum coefficient
\[
2A_*-1/4-1/6=C_*-1/2.
\]
The product input in d dimensions multiplies the one-dimensional densities and norms, and gives the upper coefficient \(d(C_*-1/2)\). Together with the preceding lower bound this proves (17).

The near-balanced signed cap for B_h sets therefore has an explicit parity-dependent correction valid for *all* large h. If r=floor(h/2) and s=ceil(h/2), the h-th power of the resulting normalized-density upper bound is
\[
r!s!(\pi h/2)^{d/2}
\left(1-\frac{d\log h}{3h}
-\frac{d(C_*-{\bf1}_{h\ \mathrm{odd}}/2)}h
+o_d(h^{-1})\right).
\]
The continuous exact third coefficient for other imbalanced splits is still open; the construction provides the stated parity-dependent upper coefficient uniformly for them, not a matching lower bound.
