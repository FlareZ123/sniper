# Matching global next-order ID and CM frontiers, interval structure and unique contact times

Agent 81, 2026-12-15. **Author-level analytic candidate theorem; independent mathematical review and scoped external priority pending.** Builds on Agent 53's sharp *local* pre-pulse minima, positive stable renewal representation and ID late-time transfer, and Agent 81's stable fractional-kernel lemma and translated reciprocal late-time transfer. New result: all other possible inverse-density time windows are excluded, yielding matching global suprema through the previously one-sided epsilon-squared/log-log scale, as well as an actual parameter interval above the diagonal. No numerical premise; no new original-problem count.

## Theorem

Let \(a=1+\epsilon>1\), \(L=\log(1/\epsilon)\), \(\ell=\log L\), \(\gamma_E\) Euler's constant, and define
\[
B(a)=\sup\{b>0:\log(\Gamma(b)E_{a,b})\text{ is Bernstein}\},\qquad
C(a)=\sup\{b>0:1/E_{a,b}\text{ is CM}\}.
\]
Write \(T_1=B,T_2=C\). Then, for \(m=1,2\),
\[
\boxed{T_m(a)-a=m\epsilon^2\left[L+\log\ell+\gamma_E-\log m+
 \frac{\log\ell-\log(2\pi)+2}{2\ell}+o(1/\ell)\right].}
\tag{1}
\]
In particular the previous upper bounds with explicit constants are asymptotic equalities for the **global** suprema, not merely local thresholds.

Moreover, for every sufficiently small epsilon, the portion of the ID parameter set in \(b\ge a\) is exactly \([a,B(a)]\), and the corresponding CM portion is exactly \([a,C(a)]\). At each endpoint there is a unique zero of its continuous inverse density on \((0,\infty)\), a nondegenerate local minimum, at time
\[
\boxed{y_m^*=m\left[1-\epsilon\left(L+\log\ell+1-\log m+
\frac{\log\ell-\log(2\pi)}{2\ell}+o(1/\ell)\right)\right].}
\tag{2}
\]
Below the respective endpoints (and above or at the diagonal), the inverse densities are strictly positive. Both frontier functions are smooth on some interval \(1<a<1+\epsilon_0\). No assertion about real analyticity in the order or about the parameter-set shape away from order one is needed. The CM interval assertion extends to the full \((0,C(a)]\) if one also invokes the source's known CM result for \(0<b\le a\); here we prove the formerly unresolved part above the diagonal.

## 1. Inputs and notation

Use the [sharp local pre-pulse theorem](sharp-prepulse-asymptotics-agent53.md), which establishes the global upper estimates with the right sides of (1). Its precise local conclusion (using \(\eta=b-a\)) is the following. Let \(D_1=j_b\) be the inverse of \(E'/E\) (Bernstein-log criterion), and \(D_2=h_b\) the inverse of \(g_b(z)=1/[\Gamma(b)E_{a,b}(z)]\) (CM criterion). With
\[
 y_m(c)=m[1-\epsilon(L+\log\ell+c)],\quad
 c_m^*=1-\log m,\quad u_\ell=\frac{\log\ell-\log(2\pi)}{2\ell},
\]
on every fixed compact interval \(I_m\) containing \(c_m^*\) in its interior, uniformly for \(\eta=m\epsilon^2(L+\log\ell+O(1))\),
\[
\min_{c\in I_m}D_m(y_m(c))
=m\epsilon^2\left[L+\log\ell+\gamma_E-\log m+
 \frac{\log\ell-\log(2\pi)+2}{2\ell}+o(1/\ell)\right]-\eta.
\tag{3}
\]
Every minimizing c in that compact interval satisfies \(c=c_m^*+u_\ell+o(1/\ell)\). The same proof gives the uniform local profile, for bounded x and the indicated eta range,
\[
\frac{\ell}{m\epsilon^2}
[D_m(y_m(c_m^*+u_\ell+x/\ell))-(\eta_{m,0}-\eta)-m\epsilon^2u_\ell]
=x+e^{-x}+o(1),
\quad
\eta_{m,0}=m\epsilon^2(L+\log\ell+\gamma_E-\log m).
\tag{4}
\]
These are analytic statements, with the complex saddle estimate proved by dominated convergence and its positive real-part bound. Their proof did not localize all potential competing time windows. That is the new task here.

Fix once and for all \(1/2<\alpha<1\). We will use the late-time portions of [the sharp ID leading theorem](sharp-id-leading-constant-agent53.md), Sections 2–5, and [the sharp CM leading theorem](sharp-cm-leading-constant-agent81.md), Sections 3–5. The late portions (not their original early-time arguments) prove
\[
D_m(y)>0\qquad (y\ge m+\epsilon^\alpha,\quad 0\le\eta\le K\epsilon^2L)
\tag{5}
\]
for fixed \(K<4\). To check this extension of their stated leading theorems, the ID rescaled path estimates use only \(h=O(\epsilon^2L)\), the uniform zero gap on \(0\le\eta\le4\epsilon^2L\), and the nonstationary phase derivative bounded below by \(\epsilon^\alpha/2\) beyond \(1+\epsilon^\alpha\). Its diagonal transfer error relative to the diagonal lower density is \(O(\epsilon^{1-\alpha}L^N)\), and its large-time zero-sum domination applies on the whole rectangle. The CM translated path uses the same parameter restriction and phase derivative beyond \(2+\epsilon^\alpha\); its relative error is \(O(\epsilon^{\beta-\alpha}L^N)\) for any fixed \(\alpha<\beta<1\), and the large-time residue estimate again holds on the whole rectangle. The previous restrictions \(c<1\) or \(c<2\) came solely from the old early-time arguments. Thus (5) holds uniformly for the needed values of eta, including beyond the sharp leading constants. We take \(K=3\).

For clarity set \(A=a/\Gamma(b)\), \(\widehat D_1=D_1,\ \widehat D_2=D_2/A\); the latter harmless positive normalization simplifies lower estimates. Write \(p=1/a,\ q=(b-1)/a\). The stable renewal representation gives
\[
D_1(y)=\frac{p y^{-p}}{\Gamma(1-p)}-q+y\sum_{n\ge1}\frac{f_{p,V_1+\cdots+V_n}(y)}n
\quad\text{with the stable densities averaged over the iid }V_i,
\]
and
\[
\widehat D_2(y)=F_{p,q,1}(y)+
 \sum_{n\ge1}\mathbb E F_{p,q,1+V_1+\cdots+V_n}(y),
\quad F_{p,q,v}=\mathcal L^{-1}[z^q e^{-v z^p}].
\tag{6}
\]
Here the probability law of \(V=1+X\) has density
\[
k(X)=\frac{a}{\pi}X^{-\eta}
\frac{\sin(\pi\eta)+X^a\sin(\pi(\epsilon+\eta))}
{1+2X^a\cos(\pi\epsilon)+X^{2a}}\quad(X>0).
\]
All summands in the first formula are nonnegative, and every renewal summand in the second is positive through \(y\le2+\epsilon^\alpha\): by the stable fractional-kernel lemma in Section 1 of the sharp CM theorem, \(F_{p,q,v}(y)>0\) whenever \(y/v^{1/p}\le3/2\) for small epsilon, and here \(v\ge2\). The principal m=2 term is also positive for \(y\le3/2\).

## 2. A unified lower bound beyond the early edge

We derive, for \(m=1,2\), uniformly on
\[
m-4\epsilon L\le y\le m+\epsilon^\alpha,\qquad 0\le\eta\le3\epsilon^2 L,
\]
the lower estimate
\[
\boxed{\widehat D_m(y)\ge
 \epsilon[m-\mathbb E\min(S_m,y)]-\eta\Pr(S_m\ge y)-C\epsilon^2,}
\tag{7}
\]
where \(S_m=S_p(m)\) is positive stable with transform \(e^{-m z^p}\). This is the unified form of the early estimates in the two leading lower proofs, but we retain the probability factor rather than bounding it by one.

Indeed put \(A_0=a\sin(\pi\eta)/\pi,\ A_1=a\sin(\pi(\epsilon+\eta))/\pi\). As in those proofs,
\[
k(X)\ge A_0X^{-\eta}+(A_1-2A_0)X^{a-\eta}-2A_1X^{2a-\eta}.
\]
The first renewal correction of \(\widehat D_m\) is \(y^{2-m}\mathbb E F_{p,(m-1)q,m+X}(y)\), with \(F_{p,0,v}\) the ordinary positive stable density. Its integrand is nonnegative on the time range. For \(i=0,1,2\), the exact fractional integration identity is
\[
\int_0^\infty X^{ia-\eta}F_{p,(m-1)q,m+X}(y)\,dX
=\frac{\Gamma(ia+1-\eta)}{\Gamma(i+1-mq)}
\mathbb E[(y-S_m)^{i-mq}\mathbf1_{\{S_m<y\}}].
\tag{8}
\]
It follows from the transform integral, since \(p(ia+1-\eta)=i+1-q\). On a positive vertical line, the integrability of \(e^{-m\Re z^p}\int X^{ia-\eta}e^{-X\Re z^p}dX\) times the polynomial factor justifies Fubini, and the fractional integrals are of strictly positive orders \(i+1-mq\).

The Chernoff inequality \(\Pr(S_m\le m-(m+4)\epsilon L)\le O(\epsilon^4)\) follows from the real transform at \(1/\epsilon\) and \(\epsilon^{-p}=\epsilon^{-1}-L+O(\epsilon L^2)\). Thus \(\mathbb E(y-S_m)_+=O(\epsilon^\alpha)\) and \(\mathbb E(y-S_m)_+^{2-mq}=O(\epsilon^{2\alpha}+\epsilon^4)=o(\epsilon)\). Lower bound the powers for i=0,1 by \(3^{-mq}\) and \(3^{-mq}(y-S_m)\), since \(0<y-S_m\le3\) for small epsilon. The respective coefficients in (8) are \(\eta(1+O(\epsilon)),\ \epsilon+O(\epsilon^2L)\), and \(O(\epsilon)\) with the minus sign for i=2. The multiplier \(y^{2-m}=1+O(\epsilon^\alpha+\epsilon L)\) when m=1, and is one when m=2. Consequently the first renewal correction is at least \(\eta\Pr(S_m<y)+\epsilon\mathbb E(y-S_m)_+-o(\epsilon^2)\). For the principal term, uniformly on this range, the m=1 expansion of \(p y^{-p}/\Gamma(1-p)-q\) and the m=2 principal cut expansion give a lower bound \(-\epsilon(y-m)-\eta-C\epsilon^2\); the quadratic error in \(y-m\) is \(O(\epsilon^{1+2\alpha})=o(\epsilon^2)\). Dropping other nonnegative summands in (6) proves (7).

We also record that for both m, the principal term (in the unnormalized D_m) at \(y=m(1-\epsilon W)\) with \(W=O(L)\) is
\[
m\epsilon^2(W+\gamma_E-1)-\eta+O(\epsilon^3L^2),
\tag{9}
\]
uniformly for \(\eta\le3\epsilon^2 L\). For m=1 this is the gamma Taylor expansion; for m=2 it is precisely the second-order cut calculation of the sharp pre-pulse theorem. Its uniformity for all \(W=O(L)\) follows from the same dominated expansion: the coefficient of \(\epsilon^2\) is continuously differentiable in \(y\in[3/2,5/2]\), and the principal first-order rational terms expand with error \(O(\epsilon^3 L^2)\). In this range the normalization by A=1+O(epsilon) changes (9) by \(O(\epsilon^3L)\), harmless. Earlier than \(m-4\epsilon L\), the principal term alone is positive: for m=1 it decreases in y and is positive at the endpoint by (9), while for m=2 the stable kernel lemma covers \(y\le3/2\) and the uniform expansion \(\epsilon/(y-1)^2-(\epsilon+\eta)/(y-1)+O(\epsilon^2)\) covers \([3/2,2-4\epsilon L]\) when \(\eta\le3\epsilon^2 L\).

## 3. Exclude every noncritical time window

Fix a large constant \(K_0>0\) such that the known upper estimates imply
\[
T_m(a)-a\le U_m:=m\epsilon^2(L+\log\ell+K_0)
\]
for small epsilon. In this entire section use \(0\le\eta\le U_m\). Since \(U_m<3\epsilon^2 L\), the preceding estimates apply. We will prove that the only possible nonpositive times lie in a **fixed** compact pre-pulse window.

Choose constants \(c_-<c_m^*<c_+\) with \(c_+>K_0-\gamma_E+2\), and \(c_-\) such that \(k_-:=m e^{c_--1}<1\). Let \(I_m=[c_-,c_+]\). For all times \(y\le y_m(c_+)\), the principal term is positive: before \(m-4\epsilon L\) by Section 2; subsequently use (9) with \(L+\log\ell+c_+\le W\le4L/m\), and \(\eta\le U_m\), so the lower bound is \(m\epsilon^2(c_++\gamma_E-1-K_0+o(1))>0\). The other renewal terms are nonnegative. It remains to exclude all \(y\ge y_m(c_-)\).

### 3.1. Stable CDF saddle at the fixed left endpoint in c

The stable CDF has transform \(e^{-m z^p}/z\), continuous by stable density inversion. At \(y=y_m(c_-)\), put \(\delta=1-p,\ \sigma=(mp/y)^{1/\delta},\ N=\sigma^p\). Then \(y\sigma=mpN\) and
\[
\delta N=e^{c_--1}\ell+o(1).
\]
This follows from \(\log\sigma=L+\log\ell+c_--1+O(\epsilon L^2)\), as in the local saddle theorem. Inverting on that positive line yields
\[
\Pr(S_m\le y)=\frac{e^{-m\delta N}}{2\pi}
\int_{\mathbb R}(1+iu)^{-1}
e^{-mN[(1+iu)^p-1-ip u]}\,du.
\]
The Taylor expansion \((1+iu)^p-1-ip u=\tfrac12 p\delta u^2+O(\delta |u|^3)\) on \(|u|\le1/2\) and the real-part lower bound
\(\Re[(1+iu)^p-1]\ge c\delta u^2\) for \(|u|\le1\), \(\ge c\delta |u|^p\) for \(|u|\ge1\), justify Gaussian scaling uniformly as p tends to one. The lower bound follows directly by integrating \(p(1+u^2)^{-\delta/2}\sin(\delta\arctan u)\) for u>0. Since \(m\delta N\sim k_-\ell\to\infty\), dominated convergence gives
\[
\boxed{\Pr(S_m\le y_m(c_-))
\sim \frac{L^{-k_-}}{\sqrt{2\pi k_-\ell}}.}
\tag{10}
\]
No relative-error estimate beyond this fixed-c asymptotic is needed.

### 3.2. From the pre-pulse window to the central pulse

For a fixed constant H to be chosen next, put \(y_H=m-m\epsilon L+H\epsilon\). Then \(y_m(c_-)<y_H<m+\epsilon^\alpha\) for small epsilon. If \(y_m(c_-)\le y\le y_H\), use (7) and the monotonicity of the CDF:
\[
\begin{aligned}
\widehat D_m(y)
&\ge\epsilon(m-y)-U_m\Pr(S_m\ge y)-C\epsilon^2\\
&\ge m\epsilon^2L-H\epsilon^2-U_m
 +U_m\Pr(S_m<y_m(c_-))-C\epsilon^2 .
\end{aligned}
\]
The first line discarded \(\epsilon\mathbb E(y-S_m)_+\) and replaced eta by its upper cap (the coefficient of eta is nonpositive). By (10), the last positive term is asymptotic to \(m\epsilon^2 L^{1-k_-}/\sqrt{2\pi k_-\ell}\), which dominates \(\epsilon^2\log\ell\). The other terms total at worst \(-m\epsilon^2\log\ell-O(\epsilon^2)\). Therefore the density is strictly positive in this entire interval, uniformly for all eta below the cap.

### 3.3. Central pulse and later times up to the transfer region

Choose H sufficiently large and fixed to guarantee
\[
\Pr(S_m\ge y_H)\le \alpha/2.
\tag{11}
\]
Here is a direct proof uniform in small epsilon. Split stable jumps at \(J=M\epsilon\), where M is a large fixed constant. The large-jump probability is at most \(mJ^{-p}/\Gamma(1-p)\to m/M\). Choose M so it is below \(\alpha/4\) for small epsilon. The small-jump sum has mean
\[
\mu_J=\frac{mpJ^{1-p}}{\Gamma(2-p)}=m-m\epsilon L+O_M(\epsilon)
\]
and variance \(mpJ^{2-p}/[(2-p)\Gamma(1-p)]=O_M(\epsilon^2)\). Choose H larger than the fixed constant in the mean error by enough that Chebyshev bounds the probability of the small-jump sum reaching \(y_H\) by \(\alpha/4\). This proves (11).

Now use a second split at \(\epsilon^\alpha\) for the truncated mean: as in the leading proofs, uniformly for \(y\le m+\epsilon^\alpha\),
\[
\mathbb E\min(S_m,y)\le m-m\alpha\epsilon L+O(\epsilon).
\tag{12}
\]
Indeed the small-jump mean is \(m-m\alpha\epsilon L+O(\epsilon)\), the large-jump probability is \(O(\epsilon^{1-\alpha})\), and \((y-\mu_{\epsilon^\alpha})_+=O(\epsilon^\alpha)\). By (7),(11),(12), for \(y_H\le y\le m+\epsilon^\alpha\),
\[
\widehat D_m(y)\ge m\alpha\epsilon^2L-U_m\alpha/2-C\epsilon^2>0.
\]
Finally (5) covers every larger time.

We have proved the key global localization:
\[
\boxed{D_m(y)>0\text{ for every }y\notin[y_m(c_+),y_m(c_-)],
\quad0\le\eta\le U_m.}
\tag{13}
\]
In fact the boundary times of the window are also positive by the preceding estimates. This localization is uniform in eta across and below the true frontiers; it does not merely examine a selected candidate minimum.

## 4. Matching global asymptotics

Let
\[
H_m=m\epsilon^2\left[L+\log\ell+\gamma_E-\log m+
 \frac{\log\ell-\log(2\pi)+2}{2\ell}\right].
\]
For each fixed \(\lambda>0\), set \(\eta=H_m-\lambda m\epsilon^2/\ell\), positive and below \(U_m\) for small epsilon. The minimum (3) on \(I_m\) is then \((\lambda+o(1))m\epsilon^2/\ell>0\). By (13) the entire inverse density is positive. The exact stable renewal criteria in the cited representation prove membership in the respective ID/CM set. Thus the supremum is at least \(a+H_m-\lambda m\epsilon^2/\ell\); the known uniform upper bound is at most \(a+H_m+o(\epsilon^2/\ell)\). Let \(\lambda\downarrow0\) to prove (1).

This argument alone establishes matching global supremum expansions and does not rely on any monotonicity of the admissible sets.

## 5. Exact parameter interval in the near-unit region

We strengthen the conclusion by proving strict decrease in eta of the inverse density throughout the only possible contact window. For \(c\in I_m\) and \(0\le\eta\le U_m\), uniformly,
\[
\partial_\eta D_m(y_m(c))=-1+o(1).
\tag{14}
\]
For the principal m=1 term the derivative is exactly \(-1/a\); for m=2 differentiate its negative-cut integral at \(y\to2,\epsilon,\eta\to0\) to obtain the limit \(-\int_0^\infty e^{-u}du=-1\), with the same integrable derivative domination on \(y\in[3/2,5/2]\). The prefactor A derivative multiplies the vanishing principal kernel, so contributes \(o(1)\).

For the renewal part write, on \(\Re z\ge1\), \(E=P+Q,\ P=a^{-1}z^{-q}e^{z^p}\), \(M=-Q/P\). The uniform cut bounds
\[
|Q|\le C(\eta/|z|+\epsilon/|z|^2),\quad
|\partial_\eta Q|\le C/|z|
\]
follow by differentiating the separated cut integral (denominator separated by \(c(|z|+u^a)^2\); the added logarithm of u is integrable against \(e^{-u}\)). Since \(|M|<1/2\) there for small epsilon, for \(F_1=-\log(1-M)\), \(F_2=A z^q e^{-z^p}M/(1-M)\), differentiation gives
\[
|\partial_\eta F_m(z)|
\le C|z|^{m q-1}e^{-m\Re z^p}
[1+(\eta+\epsilon/\sigma)(1+\log|z|)]
\tag{15}
\]
on a vertical line \(\sigma\ge1\). In fact \(M_\eta=a z^q e^{-z^p}[-Q_\eta-(\log z/a)Q]\); the additional A and \(z^q\) derivatives in \(F_2\) have exactly the bracket cost. Use the same saddle \(\sigma=(mp/y)^{1/(1-p)}\) as in Section 3 with \(y=y_m(c)\). Uniformly for \(c\in I_m\), \(\delta N\asymp\ell\), \(\sigma^{mq}=1+o(1)\). After \(z=\sigma(1+iu)\), the real-part bound and Gaussian scaling give an absolute inverse integral estimate \(O(e^{-m\delta N}/\sqrt{\delta N})=o(1)\). The bracket in (15) is bounded by \(C[1+(\eta+\epsilon/\sigma)\log(1+|u|)]\) because \(\log\sigma=O(L)\) and \((\eta+\epsilon/\sigma)L=o(1)\); the logarithm is harmless on the exponentially decaying scaled tails. For m=1 multiplication by y does not affect the conclusion. For fixed epsilon all eta derivatives on the vertical line are dominated by integrable exponential tails on the compact eta range. This proves (14).

Let \(\mu_m(\eta)=\min_{c\in I_m}D_m(y_m(c))\). It is continuous, and (14) implies for all sufficiently small epsilon and \(\eta_2>\eta_1\) in \([0,U_m]\),
\[
\mu_m(\eta_2)\le\mu_m(\eta_1)-\tfrac12(\eta_2-\eta_1).
\]
Indeed integrate the derivative inequality at a minimizer for eta_1, then minimize for eta_2. At eta=0 the minimum is strictly positive by the principal expansion (9) and nonnegative renewals. At eta=U_m it is strictly negative by the upper-bound witness in the sharp local theorem, taking \(K_0\) large enough. Therefore \(\mu_m\) has a unique zero \(\eta_m^\dagger\) and is nonnegative precisely for \(\eta\le\eta_m^\dagger\) in this interval. By (13) and the exact density sign criteria, the admissible portion of the set in this interval is precisely \([a,a+\eta_m^\dagger]\), with strictly positive density before the endpoint. The uniform upper bounds rule out every larger eta beyond \(U_m\). Thus \(T_m(a)=a+\eta_m^\dagger\) and the interval assertions follow.

## 6. Unique nondegenerate endpoint contact and smooth frontiers

At \(\eta=\eta_m^\dagger\), the local minimum is zero, and (13) excludes all contacts outside \(I_m\). By (3),(4) and the local minimizer localization, every contact in \(I_m\) has rescaled x tending to zero. To show uniqueness and nondegeneracy, we strengthen the bounded-x profile (4) to convergence in \(C^2\) in x on each fixed compact interval, uniformly for \(\eta=m\epsilon^2(L+\log\ell+O(1))\).

The argument is as follows. In the leading renewal saddle of the local theorem,
\[
F_m(z)=d_m z^{mq-1}e^{-m z^p}+\mathcal E_m(z),\qquad d_m\sim\eta ,
\]
where its estimate (9) controls the error by
\(C\epsilon |z|^{mq-2}e^{-m\Re z^p}
+C(\eta+\epsilon/\sigma)^2 |z|^{(m+1)q-2}e^{-(m+1)\Re z^p}\).
At \(c=c_m^*+u_\ell+x/\ell\), \(y=y_m(c)\), the derivative in x of the inversion exponential inserts the factor \(-m\epsilon z/\ell\). When choosing the saddle for each current x, the derivative can be evaluated on that fixed vertical line: contour independence allows evaluation of the derivative there, without differentiating the contour. Under \(z=\sigma(1+iu)\) and the Gaussian scaling \(u=t/\sqrt{mp\delta N}\), the insertion factor tends to \(-1\), because \(m\epsilon\sigma/\ell\to1\). For the first two derivatives its powers are bounded by \(C(1+|u|)^2\) up to constants, harmless for both Gaussian region and the exponentially small tails in the saddle estimates. The relative error terms remain negligible: the first is \(O(\epsilon/(\eta\sigma))=o(1)\) of the leading inverse even with these insertions, and the second is exponentially smaller because of \(e^{-N}\). Thus the renewal contribution to the normalized profile (4), and its first two x derivatives, tend respectively to \(e^{-x},-e^{-x},e^{-x}\), uniformly on bounded x intervals. The extra y factor for m=1 gives derivative errors \(O(\epsilon/\ell)\) relative to this normalized correction. For the principal term, the same negative-cut or gamma Taylor expansion with up to two y derivatives (domination unchanged) gives normalized x first derivative \(1+o(1)\), second derivative \(o(1)\), since \(dy/dx=-m\epsilon/\ell\), principal y derivative \(-\epsilon+O(\epsilon^2L)\), and principal second y derivative \(O(\epsilon)\) near y=m. This proves the claimed \(C^2\) profile.

In particular the second x derivative of the normalized profile is bounded below by a positive constant on a fixed neighborhood of zero. Every minimizing/contact x lies in that neighborhood for sufficiently small epsilon by the uniform localization in the local theorem. A strictly convex differentiable function has at most one stationary minimum there. Hence the endpoint contact is unique and the second time derivative is strictly positive. Formula (2) follows from x=o(1).

Finally for each fixed \(a>1\) sufficiently close to one, the functions \(D_m(y;a,b)\) are smooth in positive y and real parameters in a neighborhood of the endpoint. This follows by differentiation under their positive-line inversion formulas: the principal term is explicit (m=1) or has stable exponential vertical tails (m=2); the renewal transforms and their derivatives have exponential vertical tails on compact real parameter neighborhoods with \(p<1\) bounded away from 1, using the pole-cut formula on the right half-plane. Parameter derivatives add powers of \(|z|\), \(\log|z|\), and integrable cut logarithms, all dominated by the exponential damping; choose a sufficiently large positive line with \(|M|<1/2\) uniformly in that neighborhood. At the endpoint the Jacobian of the equations \(D_m=0,\ \partial_yD_m=0\) with respect to \((b,y)\) has nonzero determinant \(\partial_bD_m\cdot\partial_y^2D_m\), by (14) and nondegeneracy. The real smooth implicit function theorem supplies locally smooth endpoint and contact-time functions, agreeing with the unique endpoints and contacts above. These neighborhoods cover an interval \(1<a<1+\epsilon_0\). We deliberately do not infer real analyticity in the order from the vertical integral.

## 7. Consequence and remaining review obligations

The actual frontier separation is now
\[
 C(a)-B(a)=\epsilon^2\left[L+\log\ell+\gamma_E-2\log2+
 \frac{\log\ell-\log(2\pi)+2}{2\ell}+o(1/\ell)\right].
\]
This is stronger than the strict separation and leading-ratio results, and it identifies the entire formerly missing near-unit admissible intervals above the diagonal. All claims are analytic, depending on the cited author-level manuscripts and their published diagonal inputs. The main new obligations for independent review are (7), the CDF saddle and the global localization (10)–(13), the differentiated renewal inverse estimate (15), and the \(C^2\) saddle refinement. No independent review or external priority clearance is claimed here; the original replacement conjecture's disproof remains a separate candidate with its own review record.
