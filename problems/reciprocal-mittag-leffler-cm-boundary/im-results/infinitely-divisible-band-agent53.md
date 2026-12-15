# An infinitely divisible reciprocal band above the diagonal, and its near-unit upper scale

**Agent 53, 2026-12-15. Author-level analytic result; independent mathematical review and scoped priority review pending.** Companion to the same reciprocal Mittag–Leffler boundary problem; no new original count.

Define
\[
 \mathcal B_a=\{b>0:\phi_{a,b}(x)=\log(\Gamma(b)E_{a,b}(x))\text{ is Bernstein on }(0,\infty)\}.
\]
Equivalently the normalized reciprocal is the Laplace transform of an infinitely divisible probability law on \([0,\infty)\). In particular \(\mathcal B_a\subset\mathcal C_a\), where \(\mathcal C_a\) is the CM set.

**Theorem.** For every fixed \(1<a<2\), there is \(\delta_{\rm ID}(a)>0\) such that
\[
 [a,a+\delta_{\rm ID}(a)]\subset\mathcal B_a.
 \tag{1}
\]
Moreover, writing \(\epsilon=a-1\), \(L=\log(1/\epsilon)\), as \(\epsilon\downarrow0\) the entire Bernstein-log set has the uniform upper bound
\[
 \sup\mathcal B_{1+\epsilon}-(1+\epsilon)
 \le \epsilon^2(L+\log\log L)+C\epsilon^2
 \tag{2}
\]
for an absolute constant \(C\). In particular its normalized upper gap has limsup at most 1 on scale \(\epsilon^2L\), compared with the CM upper bound 2 proved in the [quadratic exclusion manuscript](quadratic-cm-exclusion-agent53.md). Neither upper bound is claimed sharp; the two upper bounds alone do not prove that the sets differ.

The first assertion strengthens the [diagonal CM openness theorem](diagonal-cm-openness-agent53.md). We use Sections 1–3 of that proof for the uniform pole asymptotic in a vertical strip, the first diagonal real zero being simple, and strict spectral separation, respectively. These sections depend only on contour calculus, the diagonal Bernstein property from GGPS, and the Wronskian/trigonometric positivity argument.

## 1. A positive nonincreasing diagonal log-derivative density

The probabilistic proof of GGPS, *On some inequalities for the two-parameter Mittag-Leffler function in the complex plane*, JMAA 551 (2025), 129588, Proposition 3 (DOI 10.1016/j.jmaa.2025.129588; [preprint v4, page 4](https://arxiv.org/pdf/2410.11852v4)) gives more than complete monotonicity on the diagonal. Their positive self-similar Markov process with no positive jumps, starting from \(c\in(0,1)\), has a finite first hitting time of 1, with Laplace transform
\[
 R_c(x)=\frac{E_{a,a}(cx)}{E_{a,a}(x)},\qquad x\ge0.
\]
This is their displayed ratio formula immediately before taking the starting point to zero. In particular \(R_c\) is CM and \(R_c(0)=1\). This is also the self-decomposability property of the diagonal normalized reciprocal, but we need only the following direct consequence.

Let \(\phi(x)=\log(\Gamma(a)E_{a,a}(x))\). Each \(B_c(x)=(1-R_c(x))/(1-c)\) is Bernstein: it is nonnegative, vanishes at zero, and its derivative is CM. As \(c\uparrow1\), \(B_c(x)\to B(x)=x\phi'(x)\), together with every derivative locally uniformly on the positive real axis, by analytic dependence on \(c,x\). Thus \(B\) is Bernstein and \(B(0)=0\). Its Lévy–Khintchine representation gives
\[
 B(x)=d x+\int_{(0,\infty)}(1-e^{-x s})\lambda(ds),
 \qquad
 \phi'(x)=d+\int_0^\infty e^{-x y}\lambda((y,\infty))\,dy.
 \tag{3}
\]
The latter equality follows by Tonelli after division by \(x\). The drift \(d=0\) since the pole-dominant asymptotic yields \(\phi'(x)\sim p x^{p-1}\to0\), \(p=1/a\). Consequently the diagonal inverse log-derivative density \(J_a(y)=\lambda((y,\infty))\) has a nonnegative nonincreasing version.

For its continuous version, put \(k_a(z)=-(E'_{a,a}/E_{a,a})'(z)\). The preceding result on vertical strips gives
\[
 k_a(z)=O(|z|^{p-2}+|z|^{-2}),
\]
hence \(k_a(1+iv)\) is integrable in \(v\). The measure with Laplace transform \(k_a=-\phi''\) is \(yJ_a(y)dy\) by (3), finite by continuity of \(\phi''\) at zero. Fourier inversion of its exponential tilt gives a continuous density \(K_a(y)\), with \(K_a(y)/y=J_a(y)\) almost everywhere for \(y>0\). Since the latter ratio is continuous there and agrees almost everywhere with a nonincreasing function, it is itself pointwise nonincreasing and nonnegative. We use this continuous representative henceforth.

By the simple first real root and strict spectral separation in the [diagonal openness proof](diagonal-cm-openness-agent53.md), choose \(x_1<r<0\), where \(r\) is the unique zero of largest real part, such that \(r\) is the sole zero in \(\operatorname{Re}z\ge x_1\). The residue computation for \(k_a\) gives
\[
 K_a(y)=y e^{r y}+O(e^{x_1 y}),\qquad y\to\infty.
\]
Indeed \(k_a(z)\) has principal part exactly \(1/(z-r)^2\), and its vertical integrals on both lines are absolutely convergent. Thus \(J_a(y)>0\) for all sufficiently large \(y\). Nonincrease then implies
\[
 K_a(y)>0,\qquad J_a(y)>0,\qquad y>0.
 \tag{4}
\]
This supplies pointwise strict positivity, rather than assuming it from a generic Bernstein representation.

## 2. Stability of Bernstein positivity at every fixed order

Fix \(1<a<2\). For all \(b\in[a,a+\eta_0]\) with \(\eta_0>0\) sufficiently small, the root and uniform sector arguments of the earlier openness proof give exactly one zero \(r_b\) in \(\operatorname{Re}z\ge x_1\), simple, real, negative, and \(r_b-x_1\) bounded below by a positive constant. They also give
\[
 E_{a,b}(z)=a^{-1}z^{-q}e^{z^p}(1+R_b(z)),
 \quad q=(b-1)/a,\quad
 R_b(z)=O(|z|^{q-1}e^{-\operatorname{Re}z^p})
 \tag{5}
\]
uniformly on a slightly larger sector than the right half-plane, for large \(|z|\). In particular \(R_b\) is small there. Define \(k_b=-(E'_{a,b}/E_{a,b})'\). Taking two derivatives in (5), using Cauchy's estimate for \(\log(1+R_b)\) on radius-one disks in that sector, gives for sufficiently large \(|z|\) in any smaller sector containing the right half-plane
\[
 k_b(z)=p(1-p)z^{p-2}-q z^{-2}+S_b(z),
 \qquad |S_b(z)|\le C(1+|z|)^C e^{-c|z|^p}.
 \tag{6}
\]
Constants are uniform in \(b\) but can depend on fixed \(a\). This also holds at large imaginary height in the strip \([x_1,1]\).

Define the continuous real inverse
\[
 K_b(y)=\frac1{2\pi}\int_{\mathbb R}
             e^{(1+iv)y}k_b(1+iv)\,dv.
 \tag{7}
\]
The integral is absolutely convergent since \(p-2<-1\). Its positivity follows uniformly in a small beta interval in three regimes.

* Large \(y>0\): shift to \(x_1\) using (6). The compact denominator on that line is bounded away from zero uniformly in \(b\); the only principal part is \(1/(z-r_b)^2\), giving
\[
 K_b(y)=y e^{r_b y}+O(e^{x_1 y}).
 \tag{8}
\]
Thus the inverse is strictly positive above a common \(Y\).
* Small \(y>0\): shift to \(\sigma=1/y\), with no poles crossed. The inverses of \(z^{p-2}\) and \(z^{-2}\) are \(y^{1-p}/\Gamma(2-p)\) and \(y\), respectively. The inverse of the error in (6) on this line is exponentially small, since \(e^{\sigma y}=e\) and its absolute integral is bounded by \(C(1+\sigma)^C e^{-c'\sigma^p}\). Therefore
\[
 K_b(y)=\frac{p(1-p)}{\Gamma(2-p)}\,y^{1-p}-q y
          +O\!\left((1+1/y)^C e^{-c'/y^p}\right).
 \tag{9}
\]
The positive first term dominates uniformly as \(y\downarrow0\), because \(1-p<1\). Thus there is a common \(y_0>0\) of strict positivity.
* Intermediate \(y\in[y_0,Y]\): (6) and compact zero exclusion give a uniform integrable majorant in (7), so \(K_b\to K_a\) uniformly as \(b\to a\). By (4) the continuous limit has positive minimum on this interval. Shrink the beta interval to obtain \(K_b>0\) throughout.

For \(y\le0\), shift (7) to \(\sigma\to+\infty\); the integrals of the two algebraic bounds in (6) are \(O(\sigma^{p-1}+\sigma^{-1})\), and the remainder is exponentially small. Since \(e^{y\sigma}\le1\), \(K_b(y)=0\). By (8) and (9) it is integrable, and its Laplace transform equals \(k_b\) on the right half-plane by ordinary Fourier inversion on \(\operatorname{Re}z=1\) followed by the identity theorem, exactly as for the reciprocal in the earlier manuscript. In addition \(K_b(y)/y\) is integrable, by (9) near zero and (8) at infinity.

On the positive real axis \(\phi'_{a,b}(x)\to0\) by (5), and \(k_b=-\phi''_{a,b}\). Integrating the now positive transform from \(x\) to infinity gives, by Tonelli,
\[
 \phi'_{a,b}(x)
 =\int_x^\infty k_b(s)\,ds
 =\int_0^\infty e^{-xy}\frac{K_b(y)}y\,dy.
\]
Hence \(\phi'_{a,b}\) is CM. Since \(\phi_{a,b}(0)=0\), this proves \(\phi_{a,b}\) is Bernstein and establishes (1). The argument does not assert that the nearby Lévy density \(K_b(y)/y\) remains nonincreasing; the extension is infinite divisibility, not a proved extension of self-decomposability.

## 3. Near-unit exclusion for the entire Bernstein-log set

Now let \(a=1+\epsilon\downarrow1\), \(b=a+\eta\). As \(\mathcal B_a\subset\mathcal C_a\), it suffices to exclude parameters within \(0\le\eta\le2\epsilon/L\); larger beta are already excluded by the [near-one positivity and Pringsheim argument](near-one-disproof-agent53.md), Section 2, using the order \(1/a<1\) of the entire function.

Use the pole-cut decomposition and estimates from Section 2 of the [quadratic CM exclusion](quadratic-cm-exclusion-agent53.md). With \(p=1/a\), \(q=(b-1)/a\), on \(\operatorname{Re}z\ge1\),
\[
 E_{a,b}(z)=P(z)+Q(z),\quad P(z)=a^{-1}z^{-q}e^{z^p},
 \quad |Q(z)|\le C(\eta/|z|+\epsilon/|z|^2).
 \tag{10}
\]
The constants are absolute and uniform in the indicated parameter rectangle. In particular \(|Q/P|\) is small there. Choose the single analytic branch \(H(z)=\log(1+Q(z)/P(z))\) given by its convergent power series, so that
\[
 \phi'_{a,b}(z)=p z^{p-1}-q/z+H'(z).
 \tag{11}
\]
The first two terms have inverse on \(y>0\)
\[
 J_0(y)=\frac{p}{\Gamma(1-p)}y^{-p}-q.
 \tag{12}
\]
For \(1/2\le y\le1\), elementary Gamma continuity and \(1-p=\epsilon/(1+\epsilon)\), \(q=(\epsilon+\eta)/(1+\epsilon)\), give uniformly
\[
 J_0(y)=\epsilon/y-\epsilon-\eta+O(\epsilon^2).
 \tag{13}
\]
Indeed \(1/\Gamma(v)=v/\Gamma(1+v)=v+O(v^2)\) for small positive \(v\), and \(y^{-p}=y^{-1}(1+O(\epsilon))\) on this compact interval.

Suppose \(\phi_{a,b}\) is Bernstein. Then \(\phi'_{a,b}\) is the Laplace transform of a positive finite measure, finite since the logarithmic derivative is analytic at zero. The first two terms of (11) are transforms of the signed density (12), whose tilt by \(e^{-2y}\) is integrable. The difference is therefore a finite signed tilted measure with Fourier transform \(H'(2+iv)\). This transform is integrable: (10) gives exponential decay of \(H\) at large height, and Cauchy's estimate on radius \(1/2\) disks entirely in \(\operatorname{Re}z\ge1\) gives decay of its derivative. Fourier inversion gives a continuous density \(J_1\) for this difference after removing the tilt. Its value is
\[
 J_1(y)= -\frac{y}{2\pi}\int_{\mathbb R}e^{(\sigma+iv)y}H(\sigma+iv)\,dv,\qquad \sigma\ge2.
 \tag{14}
\]
Indeed first invert \(H'\) on \(\sigma=2\); integration by parts in \(v\), with exponential boundary decay, gives (14), and a horizontal contour shift moves \(H\) to any finite \(\sigma\ge2\). In particular positivity of the original measure implies \(J_0(y)+J_1(y)\ge0\) pointwise on \(y>0\), since both terms are continuous there.

Choose
\[
 \sigma=\frac{\log L}{\epsilon},\quad
 r=\epsilon(L+\log\log L)+6\epsilon,\quad
 y=1-r .
\]
Then \(1/2<y<1\) for small epsilon. Using \(1-e^{-v}\le v\) for \(v\ge0\), \(1-p\le\epsilon\), and \(\log\sigma=L+\log\log L\), we have
\[
 y\sigma-\sigma^p
 =\sigma(1-r-e^{-(1-p)\log\sigma})
 \le \sigma(\epsilon\log\sigma-r)=-6\log L.
 \tag{15}
\]
From (10), \(|H(z)|\le C(\eta+\epsilon/\sigma)|z|^{q-1}e^{-\operatorname{Re}z^p}\) on this line. The integral bound
\[
 \int_{\mathbb R}|\sigma+iv|^{q-1}
  \exp(-(\operatorname{Re}(\sigma+iv)^p-\sigma^p))\,dv\le C L
 \tag{16}
\]
is the same elementary estimate as in the quadratic CM proof. On \(|v|\le\epsilon^{-4}\), use monotonicity \(\operatorname{Re}(\sigma+iv)^p\ge\sigma^p\), \(q=O(\epsilon)\), and \(\int_0^{\epsilon^{-4}}(\sigma^2+v^2)^{-1/2}dv=O(L)\). Beyond that range \(\operatorname{Re}(\sigma+iv)^p\ge(\epsilon/2)|v|^p\gg \sigma^p\) uniformly, so the exponentially decaying tail is \(O(1)\). Equations (14)–(16) yield
\[
 |J_1(y)|\le C(\eta+\epsilon/\sigma)L^{-5}.
 \tag{17}
\]
Put \(A_\epsilon=\epsilon r/(1-r)=\epsilon r+o(\epsilon^2)\); (13) gives
\(J_0(y)=-(\eta-A_\epsilon)+O(\epsilon^2)\).
For \(\eta\ge\epsilon r+K\epsilon^2\), with \(K\) a sufficiently large absolute constant, \(\eta-A_\epsilon\ge(K-o(1))\epsilon^2\), and (17) is \(o(\eta-A_\epsilon)+o(\epsilon^2)\) uniformly since \(A_\epsilon=O(\epsilon^2L)\). Thus \(J_0+J_1<0\), contradiction. This proves (2), including all larger parameters by the preliminary restriction from CM.

## Consequences and remaining problem

The entire CM admissible set and its infinitely divisible subset both extend strictly above the diagonal at every order \(1<a<2\). Near order one they have upper gaps respectively bounded by \(2\epsilon^2L(1+o(1))\) and \(\epsilon^2L(1+o(1))\). The obstruction for the logarithmic derivative occurs just before time 1, whereas the reciprocal-density obstruction occurs just before time 2. The scale difference has a structural explanation but does not yet imply unequal actual boundaries. Establishing a matching quantitative lower bound, or a smaller obstruction from another time regime, remains open. The exact all-order ID extension and quantitative ID exclusion require independent review and external priority clearance.
