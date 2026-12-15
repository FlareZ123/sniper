# Quadratic exponent of the near-unit CM and infinitely divisible boundary gaps

**Agent 53, 2026-12-15. Author-level analytic result; independent mathematical review and scoped priority review pending.** Companion to the same reciprocal Mittag–Leffler conjecture, not a separate original count.

Let
\[
 \mathcal B_a=\{b>0:\log(\Gamma(b)E_{a,b}(x))\text{ is Bernstein}\},\qquad
 \mathcal C_a=\{b>0:1/E_{a,b}(x)\text{ is CM}\}.
\]
Both properties are on \(x>0\), and \(\mathcal B_a\subset\mathcal C_a\). Write \(\epsilon=a-1>0\), \(L=\log(1/\epsilon)\).

**Theorem.** There is an absolute \(c>0\) such that, for all sufficiently small \(\epsilon>0\),
\[
 \left[a,\ a+\frac{c\epsilon^2}{L^9\log L}\right]\subset\mathcal B_a.
 \tag{1}
\]
Together with the [upper bounds](infinitely-divisible-band-agent53.md) and [reciprocal upper bound](quadratic-cm-exclusion-agent53.md), this gives
\[
 \frac{c\epsilon^2}{L^9\log L}
 \le \sup\mathcal B_a-a
 \le \epsilon^2(L+\log\log L)+O(\epsilon^2),
\]
\[
 \frac{c\epsilon^2}{L^9\log L}
 \le \sup\mathcal C_a-a
 \le 2\epsilon^2(L+\log\log L)+O(\epsilon^2).
\]
In particular the exact logarithmic power exponent of both gaps is two:
\[
 \lim_{\epsilon\downarrow0}\frac{\log(\sup\mathcal B_{1+\epsilon}-(1+\epsilon))}{\log\epsilon}
 =
 \lim_{\epsilon\downarrow0}\frac{\log(\sup\mathcal C_{1+\epsilon}-(1+\epsilon))}{\log\epsilon}=2.
 \tag{2}
\]
The lower bound does not give the sharp logarithmic factor or constant. There is no global CM or Bernstein-set interval assumption.

We use two established inputs: (i) the resonance-free tilted contour of the [near-one disproof](near-one-disproof-agent53.md), Section 1; (ii) the published GGPS diagonal hitting-time ratio, which makes the inverse log-derivative density nonnegative and nonincreasing, as derived in Section 1 of the [ID extension proof](infinitely-divisible-band-agent53.md). All new near-unit estimates below are uniform in epsilon. Constants denoted by \(C,c\) may change between occurrences. Until the last step we may take \(0\le\eta=b-a\le\epsilon^2\) wherever a uniform perturbation estimate is needed.

## 1. Uniform tilted estimates and the diagonal root scale

Put \(p=1/a\), \(f_\eta(t)=t^{a+\eta-1}E_{a,a+\eta}(-t^a)\). In the sector \(\operatorname{Re}t>|\operatorname{Im}t|\) the earlier tilted-contour identity reads
\[
 f_\eta(t)=e^{-t}+K_\eta(t)+R_\eta(t),\qquad
 K_\eta(t)=\int_0^{1/2} e^{-tu}u^{-\eta}
   \frac{A_\eta-B_\eta u^a}{D(u)}\,du,
 \tag{3}
\]
where \(A_\eta=\sin(\pi\eta)/\pi\), \(B_\eta=\sin(\pi(\epsilon+\eta))/\pi\), and \(D(u)=1-2u^a\cos(\pi\epsilon)+u^{2a}\). The remaining integral is the inverse along rays from \(-1/2\) at angles \(\pm3\pi/4\) of
\[
 F_\eta(s)-1/(1+s),\qquad F_\eta(s)=s^{-\eta}/(1+s^a).
\]
In every fixed smaller sector \(|\operatorname{Im}t|\le\theta\operatorname{Re}t\), \(\theta<1\), and \(\operatorname{Re}t\ge1\),
\[
 |R_\eta(t)|\le C(\epsilon+\eta)e^{-\operatorname{Re}t/2},\qquad
 |\partial_\eta R_\eta(t)|\le C e^{-\operatorname{Re}t/2}.
 \tag{4}
\]
Indeed on the rays the denominator satisfies \(|1+s^a|\ge c(1+|s|^a)\) uniformly near \(a=1\), \(|s|\ge1/2\), and the derivatives in \(a,\eta\) are bounded by \(C(1+\log(2+|s|))/(1+|s|)\). The ray exponential has bound \(e^{-\operatorname{Re}t/2}e^{-u_{\rm ray}(1-\theta)\operatorname{Re}t/\sqrt2}\). The first estimate follows by the parameter mean-value formula, the second by differentiating \(F_\eta\).

On the diagonal \(A_0=0\). Write \(B=B_0\) and
\[
 J(t)=\int_0^{1/2}e^{-tu}u^a/D(u)\,du .
\]
For real \(t\to\infty\), uniformly in small epsilon,
\[
 J(t)=\Gamma(1+a)t^{-1-a}(1+O(t^{-a})),\qquad
 -J'(t)/J(t)=(1+a)/t+O(t^{-a-1}).
 \tag{5}
\]
This follows from \(D^{-1}=1+O(u^a)\), integrating monomials to infinity with exponentially small tails. In smaller complex sectors, \(|J^{(j)}(t)|\le C(\operatorname{Re}t)^{-1-a-j}\) for \(j=0,1\).

Let \(T\) be the first positive zero of \(f_0\), and \(r=-T^a\) the first negative real zero of \(E_{a,a}\) (largest real value among real zeros). Existence and simplicity for every \(1<a<2\) were proved in Section 2 of the [all-order openness proof](diagonal-cm-openness-agent53.md). Equations (3)–(5) also localize \(T/L\to1\): for every fixed \(0<\tau<1\), up to \((1-\tau)L\) the positive \(e^{-t}\) dominates \(K+R\) on \(t\ge1\), and the defining series gives positivity for \(t\le1\); at \((1+\tau)L\), the negative \(BJ\) dominates \(e^{-t}+R\). At the root,
\[
 e^{-T}=BJ(T)-R_0(T)
       =\epsilon T^{-2}(1+O(1/L)),\quad
 T=L+2\log L+O(1),\quad
 e^r=(1+o(1))\epsilon/L^2 .
 \tag{6}
\]
Here \(B\sim\epsilon\), \(\epsilon\log T=o(1/L)\), and \(T^a-T=O(\epsilon T\log T)=o(1)\). Also, locally uniformly for bounded complex \(w\),
\[
 \frac{E_{a,a}(r+w)}{\epsilon/L^2}\longrightarrow e^w-1,
 \qquad E'_{a,a}(r)\sim\epsilon/L^2.
 \tag{7}
\]
Indeed \(t=(-r-w)^p=T-w+o(1)\) uniformly on bounded disks; \(J(t)/J(T)=1+O(|t-T|/L)\), \(R_0\) is negligible by (4), and \(t^{-(a-1)}\to1\). Analytic convergence gives the derivative limit. In particular, for all sufficiently small epsilon, \(r\) is the only zero in \(|z-r|\le2\); the normalized quotient by \(w\) in (7) is bounded away from zero there since \((e^w-1)/w\) is.

The diagonal reciprocal is CM by GGPS, so every zero \(\zeta\) satisfies \(\operatorname{Re}\zeta\le r\): otherwise, for large positive \(x\), \(|x-\zeta|<x-r\); Pringsheim applied to the nonnegative Taylor coefficients of the reciprocal about \(x\) would give a real zero larger than \(r\). We will strengthen this to a quantitative gap in Section 3.

## 2. A uniform lower estimate for the diagonal Lévy density via zero averaging

Denote by \(n(R)\) the number, with multiplicity, of non-diagonal-root zeros in \(|\zeta-r|\le R\). There is an absolute \(C\) such that
\[
 n(R)=0\ (R\le1),\qquad n(R)\le CR\ (R\ge1).
 \tag{8}
\]
To prove this choose a sufficiently small absolute \(c_0>0\). For \(|w|\le 2c_0L\), the transformation \(t=(-r-w)^p\) obeys \(\operatorname{Re}t\asymp L\), \(|\operatorname{Im}t|\le\theta\operatorname{Re}t\) for a fixed \(\theta<1\), and \(|t-T|\le C|w|\). Equations (3)–(6) give
\[
 |E_{a,a}(r+w)|\le C(\epsilon/L^2)e^{C|w|}.
\]
Apply Jensen's formula to the entire function \(F(w)=E_{a,a}(r+w)/w\), with \(F(0)=E'_{a,a}(r)\sim\epsilon/L^2\), on radius \(2R\) when \(1\le R\le c_0L\). The log ratio of maximum modulus to \(|F(0)|\) is \(O(R)\). For \(R>c_0L\) use the crude global bound \(|E_{a,a}(z)|\le C e^{|z|}\), which follows termwise since \(\Gamma(a(n+1))\ge n!\) for \(n\ge1\) and \(a>1\) near one (Gamma is increasing on \([2,\infty)\)). This time the log ratio is \(O(R+L)=O(R)\). Jensen gives (8); the small disk claim follows from (7).

There is also a quantitative lattice estimate for zeros in this disk:
\[
 |e^w-1|\le C|w|/L,\qquad
 w=\zeta-r\ne0,\quad |w|\le c_0 L .
 \tag{9}
\]
At a zero, (3) with eta zero gives \(e^{-(t-T)}=[BJ(t)-R_0(t)]/[BJ(T)-R_0(T)]\). The \(J\) ratio differs from one by \(O(|t-T|/L)\), by its derivative bound along the segment from \(T\) to \(t\); the two remainders divided by \(BJ(T)\asymp\epsilon/L^2\) are exponentially small in \(L\). Since \(|w|\ge1\), they are absorbed by \(O(|w|/L)\). Finally the analytic power map satisfies
\[
 t-T=-w+O(\epsilon\log L\,|w|)
\]
on \(|w|\le c_0 L\), by its derivative \(p(-z)^{p-1}=1+O(\epsilon\log L)\) along the segment. Since \(\operatorname{Re}w\le0\) and \(\epsilon L\log L\to0\), replacing \(e^{-(t-T)}\) by \(e^w\) costs \(O(\epsilon\log L\,|w|)\), proving (9).

Write \(\phi_a(z)=\log(\Gamma(a)E_{a,a}(z))\) on the positive axis, and denote the continuous inverse density of \(\phi'_a\) by \(j_a(y)\) for \(y>0\). As established from the GGPS hitting-time ratio in the ID extension manuscript, \(j_a\) is nonnegative and nonincreasing. It also has the exact expansion
\[
 j_a(y)=\sum_{\zeta}e^{\zeta y},\qquad y>0,
 \tag{10}
\]
with multiplicity. Indeed \(E_{a,a}\) has order \(1/a<1\), so its Hadamard product has genus zero and \(\phi'_a(z)=\sum_\zeta(z-\zeta)^{-1}\). For each fixed \(a\), the pole-dominant sector asymptotic from Section 1 of the all-order openness proof puts all large zeros outside \(|\arg z|\le\pi/2+s_a\) with \(s_a>0\). Thus \(\operatorname{Re}\zeta\le-c_a|\zeta|\) for large zeros. Since the genus-zero sum of inverse moduli is finite, (10) converges locally uniformly for positive \(y\) and its Laplace transform for real \(x>0\) is termwise integrable absolutely, with sum \(\sum_\zeta (x-\zeta)^{-1}\). Uniqueness identifies the continuous inverse. No uniform sector width in \(a\) is needed here.

Let \(s=\log\log L/L\) for sufficiently large \(L\). Average against the probability density \(w_s(t)\) obtained by convolving the uniform densities on \([0,1]\) and \([0,s]\), supported on \([0,1+s]\). Its exponential transform is
\[
 W_s(w)=\int e^{wt}w_s(t)\,dt=
   \frac{e^w-1}{w}\frac{e^{s w}-1}{s w},
\]
extended at \(w=0\) by 1. For \(\operatorname{Re}w\le0\) each factor is at most 1 in modulus, and also bounded respectively by \(2/|w|\) and \(2/(s|w|)\). We claim
\[
 \sum_{\zeta\ne r}|W_s(\zeta-r)|=o(1).
 \tag{11}
\]
For \(|w|\le c_0L\), (9) bounds the first factor by \(C/L\), while the second is \(\le\min(1,2/(s|w|))\). By (8) the sum over \(|w|\le1/s\) is \(O(1/(sL))\). On the dyadic shells \(2^j/s<|w|\le2^{j+1}/s\) up to \(c_0L\), each contributes \(O(1/(sL))\); there are \(O(1+\log(sL))\) such shells. Beyond \(c_0L\), use \(|W_s(w)|\le4/(s|w|^2)\); (8) summed on dyadic shells gives \(O(1/(sL))\). Thus (11) follows since \(sL=\log\log L\to\infty\) and \((1+\log(sL))/(sL)\to0\).

By (10),(11), uniformly for all \(y>0\),
\[
 \int e^{-r(y+t)}j_a(y+t) w_s(t)\,dt
 =1+\sum_{\zeta\ne r}e^{(\zeta-r)y}W_s(\zeta-r)
 \ge1-o(1).
\]
Interchanging sum and integral is legitimate by absolute convergence at \(y>0\); the uniform bound uses \(\operatorname{Re}\zeta\le r\). Nonincrease of \(j_a\) and \(r<0\) bound the left side above by \(e^{-r(y+1+s)}j_a(y)\). By (6), \(e^{r(1+s)}\asymp \epsilon/(L^2\log L)\). Therefore
\[
 \boxed{\quad j_a(y)\ge c\,\frac{\epsilon}{L^2\log L}e^{r y}\quad(y>0).\quad}
 \tag{12}
\]
The averaging over the almost-lattice zero frequencies is the main new lower estimate. Pointwise positivity alone would not give its scale.

## 3. Quantitative spectral gap and uniform perturbed contours

We now prove that some absolute \(c_1>0\) gives a zero gap \(\gamma=c_1/L^2\) to the left of \(r\), and control the two lines
\[
 x_- = r-\gamma,\qquad x_+=r+\rho,\qquad \rho=L^{-3}.
\]
All estimates below hold for sufficiently small epsilon and every \(0\le\eta\le\epsilon^2\), except where explicitly diagonal.

**Moderate imaginary parts.** Fix a sufficiently small absolute \(c_2>0\). For \(x\in[r-\gamma,r+\rho]\), \(1\le |v|\le c_2 L\), write \(t=(-x-iv)^p=u+iy\). The power map gives
\[
 |u-T|\le C(\gamma+\rho+\epsilon v^2/L),\qquad
 |y|\asymp |v|,\quad u\asymp L.
 \tag{13}
\]
For the real part, expand in the imaginary direction about \((-x)^p\): the linear term is purely imaginary, and the second derivative has modulus at most \(C(1-p)L^{p-2}\le C\epsilon/L\). The change in the real argument \(x\) costs at most \(C|x-r|\). The imaginary estimate follows by integrating the real part of \(p(-x-iv)^{p-1}\), bounded above and below by positive constants there.

For the positive density in \(J(u)\), normalize it to a probability law \(\mu_u\) on \([0,1/2]\). Independently sample \(U,V\) from this law. Both intervals \([1/u,2/u]\), \([3/u,4/u]\) have probability bounded below by an absolute positive constant for large \(u\), using (5) or substituting \(s=uu'\) into the density. The identity \(|\mathbb E e^{-iyU}|^2=\mathbb E\cos(y(U-V))\), and \(1-\cos t\ge c t^2\) on \(|t|\le1\), imply, for \(|y|\le c_3u\) with \(c_3>0\) sufficiently small,
\[
 |J(u+iy)|/J(u)\le1-c_4 y^2/u^2.
 \tag{14}
\]
Indeed restrict the expectation of \(1-\cos\) to the event that the two samples lie in the two specified intervals, where their difference has modulus between \(1/u\) and \(3/u\). Choose \(c_2\) small enough to ensure this range in (13).

Let \(A(u)=e^{-u}/(BJ(u))\). By (5), \(|(\log A)'|\le1\) for large \(u\), and (6),(4) give \(A(T)=1+O(L^2 e^{-T/2})\). Thus (13) yields
\[
 A(u)\ge1-C(\gamma+\rho+\epsilon v^2/L)-O(L^2e^{-T/2}).
\]
Choose \(c_1\) sufficiently small relative to the constant in (14). Because \(v^2\ge1\), \(\rho=o(L^{-2})\), and \(\epsilon L=o(1)\), we obtain
\[
 e^{-u}-B|J(u+iy)|\ge c BJ(u) v^2/L^2
 \ge c\epsilon v^2/L^4.
\]
The error \(R_0\) in (3) is exponentially smaller than \(\epsilon/L^4\). Multiplying by \(t^{-(a-1)}\), whose modulus is bounded above and below here, proves the diagonal bound
\[
 |E_{a,a}(x+iv)|\ge c\epsilon v^2/L^4,\qquad
 x\in[r-\gamma,r+\rho],\quad 1\le |v|\le c_2L .
 \tag{15}
\]
For \(|v|\le1\), (7) after division by \(w\) gives \(|E_{a,a}(r+w)|\ge c(\epsilon/L^2)|w|\) throughout \(|w|\le2\).

The same small-sector contour on every fixed-radius disk about the moderate strip (reduce \(c_2\) if needed) gives
\[
 |E_{a,a+\eta}^{(j)}(z)|\le C\epsilon/L^2,\qquad
 |\partial_\eta E_{a,a+\eta}^{(j)}(z)|\le C/L,\qquad j=0,1,2,
 \tag{16}
\]
on that strip. To see the bounds before z differentiation: on these disks \(t=(-z)^p\) has real part \(T+O(1+\epsilon L)\), so \(e^{-\operatorname{Re}t}\le C\epsilon/L^2\). The cut \(K_\eta\) is bounded by \(C(\eta/L+\epsilon/L^2)\) because \(u^{-\eta}\) gives only bounded factors \(L^\eta\). Differentiating the cut in eta introduces the numerator derivatives \(O(1+u^a)\) and the original numerator times \(\log u\), with integral bounded by \(C/L\). Equations (4) control the other terms. The factor \(t^{-(a+\eta-1)}\) is uniformly bounded and its eta derivative adds \(O(\log L)\) times the previous small bound, still \(O(1/L)\). Cauchy's estimate on the fixed-radius disks yields the z derivatives in (16).

It follows that \(|E_{a,a+\eta}-E_{a,a}|\le C\eta/L\). Since \(\eta\le\epsilon^2\), this is \(o(\epsilon/L^m)\) for every fixed \(m\). Thus (15) holds with a smaller constant on both vertical lines for every such eta. Also for \(|v|\le1\) on either line,
\[
 |E_{a,a+\eta}(x_\pm+iv)|\ge c(\epsilon/L^2)|x_\pm-r+iv|.
 \tag{17}
\]
Rouché on the circle \(|z-r|=\rho/4\) gives precisely one simple perturbed zero \(r_\eta\) inside, real by conjugation symmetry.

**Large imaginary parts.** For \(x\) in the same strip and \(|v|\ge c_2 L\), the argument of \(z=x+iv\) stays a fixed positive angle away from the negative real axis. For sufficiently small epsilon, the full negative-cut inversion for \(E\) crosses only the principal pole \(z^p\) and gives
\[
 E_{a,a+\eta}(z)=P_\eta(z)+Q_\eta(z),\qquad
 P_\eta(z)=a^{-1}z^{-q_\eta}e^{z^p},\quad q_\eta=(a+\eta-1)/a,
\]
\[
 Q_\eta(z)=\frac{1}{2\pi i}\int_0^\infty e^{-u}u^{-\eta}
 \left(\frac{-e^{i\pi\eta}}{z+u^a e^{-i\pi\epsilon}}
       +\frac{e^{-i\pi\eta}}{z+u^a e^{i\pi\epsilon}}\right)\,du .
 \tag{18}
\]
The denominators are bounded below by \(c(|z|+u^a)\) by angular separation, and the inversion is justified by the same Bromwich deformation as in the quadratic upper proof. The other candidate poles have absolute arguments at least \((2\pi-|\arg z|)/a>\pi\) for small epsilon. Taking the difference of the two fractions at eta zero gives exactly
\[
 Q_0(z)=-B\int_0^\infty\frac{e^{-u}u^a}
                   {(z+u^a e^{-i\pi\epsilon})(z+u^a e^{i\pi\epsilon})}\,du
       =-B\Gamma(1+a)z^{-2}+O(\epsilon |z|^{-3}).
 \tag{19}
\]
For the error subtract \(z^{-2}\) in the integrand; its difference is \(O(u^a/|z|^3)\) by the denominator bounds. Differentiating (18) in eta shows \(|\partial_\eta Q_\eta|\le C/|z|\), because the factors \(|\log u|u^{-\eta}\) are integrable against \(e^{-u}\), uniformly. Hence
\[
 |Q_\eta-Q_0|\le C\eta/|z|,\qquad
 |Q_\eta|\le C(\eta/|z|+\epsilon/|z|^2).
 \tag{20}
\]
There is a uniform pole-dominance margin
\[
 |Q_\eta/P_\eta|\le1-c_5
 \tag{21}
\]
on the large-imaginary part of both lines and even on disks of some fixed small radius about every such point. For details, \(\operatorname{Re}(x+iv)^p\) increases with \(v>0\), since its derivative is \(-p\operatorname{Im}(x+iv)^{p-1}>0\). Both \(|z|^{q_\eta-2}\) and \(|z|^{q_\eta-1}\) decrease there. For \(|v|\ge c_2L\), bound the ratio of (19) to \(P_\eta\) by evaluating these decreasing factors at \(|v|=c_2L\). At that boundary, \(|z|/L\to\sqrt{1+c_2^2}\), \(|z|^{q_\eta}\to1\), \(\operatorname{Re}z^p=x+O(\epsilon L\log L)=r+o(1)\), and \(e^r\sim\epsilon/L^2\). Thus the limsup is at most \((1+c_2^2)^{-1}<1\). The difference term of (20) divided by \(P_\eta\) is bounded by \(C\eta L/\epsilon=o(1)\) in the same way. On fixed-radius disks we can instead start the bound at \(|v|=(c_2/2)L\), and allow \(x\) to differ from \(r\) by a sufficiently small fixed constant; the strict limiting margin persists after multiplication by the corresponding small factor \(e^{|x-r|}\). This proves (21), with constants independent of epsilon.

At eta zero, (15), (7), and (21) prove no zero other than \(r\) in the strip \([r-\gamma,r]\); there were no zeros to its right by the shifted Pringsheim argument. Therefore the entire half-plane \(\operatorname{Re}z\ge x_-\) contains only \(r\). For eta between zero and \(\epsilon^2\), (15),(17),(21) exclude zeros on its boundary \(x_-\). The number of zeros within is constant under this parameter homotopy: for each fixed epsilon, the uniform-in-eta pole asymptotic in the sector around the right half-plane from the all-order openness proof excludes zeros outside a common sufficiently large disk, so the argument principle can be applied on a fixed bounded half-disk. It follows that \(r_\eta\) in the small disk is the sole zero in the half-plane, and in particular \(r_\eta<0\), \(r_\eta-x_-\ge\gamma/2\), \(r_\eta<x_+\).

## 4. Inverse log-derivative contour norms

Define the meromorphic function \(k_\eta(z)=-(E'_{a,a+\eta}/E_{a,a+\eta})'(z)\). We claim the absolute integral bounds
\[
 \int_{\mathbb R}|k_\eta(x_-+iv)|\,dv\le C L^5,\qquad
 \int_{\mathbb R}|\partial_\eta k_\eta(x_++iv)|\,dv
       \le C \epsilon^{-1}L^7.
 \tag{22}
\]

For moderate \(|v|\le c_2L\), use \(k=(E'/E)^2-E''/E\) and (15)–(17). On \(x_-\), the minimum lower bound is \(c\epsilon/L^4\), so (16) gives \(|k|\le CL^4\); the interval length is \(O(L)\). On \(x_+\), for \(|v|\le1\), put \(d_v=|\rho+iv|\). The ratios \(|E^{(j)}/E|\le C/d_v\), \(|\partial_\eta E^{(j)}/E|\le CL/(\epsilon d_v)\) for \(j=0,1,2\). Differentiate the displayed formula for \(k\); since \(d_v\le2\), each term is bounded by \(CL/(\epsilon d_v^3)\). Its integral is \(O(L/(\epsilon\rho^2))=O(\epsilon^{-1}L^7)\). For \(1\le|v|\le c_2L\) the corresponding ratios are \(CL^2/v^2\) and \(CL^3/(\epsilon v^2)\). The derivative terms are bounded by
\[
 C\epsilon^{-1}(L^7/v^6+L^5/v^4+L^3/v^2),
\]
whose integral is \(O(\epsilon^{-1}L^7)\).

For the far region \(|v|\ge c_2L\), put \(U_\eta=Q_\eta/P_\eta\). On the fixed-radius disks in (21) one can write locally
\[
 \log E=\log P_\eta+\log(1+U_\eta)
\]
with the power-series branch of the second log. Cauchy's estimate on those disks, (20),(21), and the explicit \(P_\eta\) give the bounds for the second z derivatives
\[
 |k_\eta(z)|\le p(1-p)|z|^{p-2}+q_\eta|z|^{-2}
       +C(\eta/|z|+\epsilon/|z|^2)|z|^{q_\eta}e^{-\operatorname{Re}z^p},
\]
\[
 |\partial_\eta k_\eta(z)|\le C|z|^{-2}
   +C(1+\log|z|)|z|^{q_\eta-1}e^{-\operatorname{Re}z^p}.
 \tag{23}
\]
For the second inequality use \(\partial_\eta\log P_\eta=-(\log z)/a\) and
\(\partial_\eta U_\eta=a z^{q_\eta}e^{-z^p}\partial_\eta Q_\eta+(\log z)U_\eta/a\), then divide by \(1+U_\eta\). The pointwise majorants may be evaluated at the centers of the disks up to a constant: \(|z|\) changes by a bounded additive amount and \(|(z^p)'|\le C\), so the real exponent changes by at most a constant.

The first two algebraic terms have integrals \(O(1)\) and \(O(1)\) on the far region (the factor \(1-p\) cancels the integral denominator \(1-p\)). Up to \(|v|=\epsilon^{-4}\), use \(e^{-\operatorname{Re}z^p}\le C L^2/\epsilon\) from monotonicity and the evaluation at \(c_2L\), and \(|z|^{q_\eta}\le C\). The last term of the first estimate in (23) then integrates to
\[
 O\big((L^2/\epsilon)(\eta L+\epsilon/L)\big)=O(L),
\]
whereas the last term of the second integrates to \(O(L^4/\epsilon)\) using \(\int_{c_2L}^{\epsilon^{-4}}(1+\log v)dv/v=O(L^2)\). Beyond \(\epsilon^{-4}\), \(\arg z=\pm(\pi/2+O(L/|v|))\) and \(\cos(\pi p/2)\asymp\epsilon\), so \(\operatorname{Re}z^p\ge c\epsilon|v|^p\). The exponential tails of (23) are smaller than a constant, uniformly: \(p\ge3/4\) and \(\epsilon|v|^p\ge\epsilon^{-2}\) at that cutoff, then the power continues increasing. This proves (22).

## 5. Positivity on intermediate and large times

For each eta define the continuous inverse
\[
 K_\eta(y)=\frac1{2\pi}\int_{\mathbb R} e^{(1+iv)y}k_\eta(1+iv)\,dv .
 \tag{24}
\]
In this section and below \(K_\eta\) denotes this inverse log-second-derivative density, not the small cut integral in (3), which is no longer used. The integral is absolutely convergent for fixed epsilon by the uniform sector expansion of the ID extension proof. Shift to \(x_-\); the sole pole crossed is at \(r_\eta\), with principal part exactly \(1/(z-r_\eta)^2\) since the zero is simple. The large-height sector estimates justify the horizontal sides for each fixed epsilon. By (22),
\[
 K_\eta(y)=y e^{r_\eta y}+O(L^5e^{(r-\gamma)y}),\qquad y>0.
 \tag{25}
\]
As \(r_\eta-(r-\gamma)\ge\gamma/2=c_1/(2L^2)\), this is strictly positive uniformly for \(y\ge Y=C_0 L^2\log L\), with sufficiently large absolute \(C_0\).

On \(1/2\le y\le Y\), shift both inverse lines in (24) to \(x_+>r_\eta,r\) without crossing poles. Integrating the eta derivative of \(k\) and using (22) yields
\[
 |K_\eta(y)-K_0(y)|\le C\eta\epsilon^{-1} L^7 e^{(r+\rho)y}.
\]
By (12), \(K_0(y)=y j_a(y)\ge c y\epsilon (L^2\log L)^{-1}e^{r y}\). Dividing,
\[
 \frac{|K_\eta(y)-K_0(y)|}{K_0(y)}
 \le C\,\eta\epsilon^{-2}L^9\log L\, e^{\rho Y}/y.
 \tag{26}
\]
Since \(\rho Y=O(\log L/L)\to0\), this is at most \(1/2\) uniformly on this time range whenever \(0\le\eta\le c_*\epsilon^2/(L^9\log L)\), with a sufficiently small absolute \(c_*>0\). Hence \(K_\eta>0\) on the intermediate regime.

## 6. Uniform positivity at small positive times

This is needed uniformly as \(p\uparrow1\), not merely at fixed a. On \(\operatorname{Re}z\ge1\) use the uniform pole-cut bounds from the quadratic upper proof:
\[
 E_{a,a+\eta}(z)=P_\eta(z)(1+U_\eta(z)),\qquad
 |U_\eta(z)|\le C(\eta/|z|+\epsilon/|z|^2)|z|^{q_\eta}
                           e^{-\operatorname{Re}z^p}.
\]
There \(|U_\eta|\) is small uniformly. Set \(H_\eta=\log(1+U_\eta)\) by the power-series branch. Since
\(k_\eta=p(1-p)z^{p-2}-q_\eta z^{-2}-H_\eta''\),
inverse (24), shifted to any \(\sigma\ge2\), and two integrations by parts in \(v\) give
\[
 K_\eta(y)/y=\frac{p}{\Gamma(1-p)}y^{-p}-q_\eta
   -\frac{y}{2\pi}\int_{\mathbb R}e^{(\sigma+iv)y}H_\eta(\sigma+iv)\,dv,\qquad y>0.
 \tag{27}
\]
The integrations are justified by exponential decay of \(H_\eta\) and its derivatives at large height on this right line; the derivatives follow by Cauchy on disks contained in \(\operatorname{Re}z\ge1\). The two algebraic inverse terms are the elementary Gamma transforms, and \(p(1-p)/\Gamma(2-p)=p/\Gamma(1-p)\).

For \(0<y\le1/2\), choose \(\sigma=(3/(4y))^{1/(1-p)}\), so \(y\sigma=3\sigma^p/4\). The first two terms of (27) are at least \(c\epsilon y^{-p}\): \(p/\Gamma(1-p)=\epsilon(1+O(\epsilon))\), \(q_\eta=\epsilon(1+O(\epsilon))\) for \(\eta\le\epsilon^2\), and \(y^{-p}\ge2^p\to2\).

Uniformly for \(p\in[3/4,1)\),
\[
 \operatorname{Re}(1+iu)^p-1\ge
  c(1-p)\begin{cases}u^2& |u|\le1,\\ |u|^p& |u|\ge1.\end{cases}
 \tag{28}
\]
Indeed for \(u>0\) the derivative of the left side is
\(p(1+u^2)^{(p-1)/2}\sin((1-p)\arctan u)\). On \((0,1]\) this is at least \(c(1-p)u\); on \([1,\infty)\) it is at least \(c(1-p)u^{p-1}\). Integrating gives (28), including \(u\) close to 1 from the already positive value there. Evenness handles negative \(u\).

Using the bound on \(U_\eta\), \(|H_\eta|\le C|U_\eta|\), and substituting \(v=\sigma u\), the absolute value of the last term in (27) is at most
\[
 C y(\eta+\epsilon/\sigma)\sigma^{q_\eta}
   e^{-\sigma^p/4}
   \int_{\mathbb R}(1+u^2)^{(q_\eta-1)/2}
       e^{-\sigma^p(\operatorname{Re}(1+iu)^p-1)}du.
\]
For the indicated small times, \(\sigma\ge(3/2)^{1/(1-p)}\), so \((1-p)\sigma^p\ge1\) eventually uniformly. Since \(q_\eta<1\), the integral is bounded by an absolute constant using (28), a Gaussian on \(|u|\le1\) and \(e^{-c|u|^{3/4}}\) outside. The rest is at most \(C\epsilon\sigma e^{-\sigma^p/4}=o(\epsilon)\) uniformly for \(0<y\le1/2\), because the lower bound on \(\sigma\) tends to infinity and \(p\ge3/4\). Therefore \(K_\eta(y)>0\) throughout the small-time regime, uniformly even for \(\eta\le\epsilon^2\).

## 7. Conclusion of complete monotonicity of the logarithmic derivative

For each fixed epsilon, \(k_\eta\) is analytic on the right half-plane and has the asymptotic \(p(1-p)z^{p-2}-q_\eta z^{-2}\) plus exponentially decaying derivative error in a sector containing that half-plane, by the pole-dominant asymptotic and Cauchy estimates. Shifting (24) to arbitrarily large positive \(\sigma\) shows it vanishes for \(y\le0\), since the integral norms of the two algebraic terms are \(O(\sigma^{p-1}+\sigma^{-1})\to0\) and the remainder is exponentially small. Equations (25),(27) give integrability both of \(K_\eta\) and of \(K_\eta(y)/y\) on \(y>0\): near zero the latter has order \(O(y^{-p})\) for fixed epsilon, and at infinity exponential decay. Ordinary Fourier inversion of \(e^{-y}K_\eta\) on the line Re z=1 and the identity theorem give \(k_\eta(x)=\int_0^\infty e^{-xy}K_\eta(y)dy\) for real \(x>0\). The real log derivative tends to zero at positive infinity by the pole asymptotic. Therefore, for the parameters covered in Section 5, integration from \(x\) to infinity and positivity yield
\[
 \phi'_{a,a+\eta}(x)
 =\int_x^\infty k_\eta(u)du
 =\int_0^\infty e^{-xy}K_\eta(y)/y\,dy.
\]
This proves \(\phi'\) CM, hence \(\phi\) Bernstein since its value at zero is zero. It establishes (1), and the previously proved uniform upper bounds immediately give (2) by taking logarithms.

## Scope and next obligations

This lower proof uses the published diagonal hitting-time ratio and written contour/product arguments, not numerical evidence. Its new ingredients are the absolute linear zero count around the first real root, quantitative approximate lattice identity, smoothing with width \(1+\log\log L/L\), quantitative spectral gap, and weighted inversion stability. It closes the polynomial exponent of the near-one boundary for both classes but leaves a logarithmic gap. In particular it does not prove that the near-one coefficient 1 for the Bernstein-log upper bound or 2 for the CM upper bound is sharp. Independent reviewers should reconstruct (9)–(12), the characteristic-function gap (14), and the uniform contour norm (22) in particular. Priority and all original-count review gates remain pending.
