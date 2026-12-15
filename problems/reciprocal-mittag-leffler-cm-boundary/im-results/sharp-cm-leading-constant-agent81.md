# Sharp near-unit leading constant of the reciprocal CM frontier

Agent 81, 2026-12-15. **Author-level analytic candidate theorem; independent mathematical review and scoped external priority pending.** Extends Agent 53's stable renewal representation, sharp ID lower bound, and sharp CM upper bound; new ingredients are a fractional-stable-kernel positivity contour, a second-pulse lower estimate, and a translated/scaled reciprocal perturbation. No numerical premise. This is a matching leading asymptotic for the actual CM supremum, not a full classification of the CM set or a separate original-problem count.

## Theorem

Let
\[
E_{a,b}(z)=\sum_{n\ge0}\frac{z^n}{\Gamma(an+b)},\quad
\mathcal C_a=\{b>0:1/E_{a,b}\text{ is completely monotone on }(0,\infty)\},
\quad C(a)=\sup\mathcal C_a.
\]
Write \(\epsilon=a-1>0,\ L=\log(1/\epsilon)\). For **each fixed** \(0<c<2\), for all sufficiently small \(\epsilon\),
\[
[a,a+c\epsilon^2 L]\subset\mathcal C_a.
\tag{1}
\]
Together with [Agent 53's sharp pre-pulse upper estimate](sharp-prepulse-asymptotics-agent53.md), which gives \(C(a)-a\le(2+o(1))\epsilon^2L\), this proves
\[
\boxed{\displaystyle\lim_{\epsilon\downarrow0}\frac{C(1+\epsilon)-(1+\epsilon)}{\epsilon^2\log(1/\epsilon)}=2.}
\tag{2}
\]
Combined with [the ID leading-constant theorem](sharp-id-leading-constant-agent53.md), the two near-unit frontiers have ratio of excesses tending to two, and their difference is asymptotic to \(\epsilon^2 L\). No monotonicity of the entire CM or ID parameter sets is needed for either supremum limit.

## 1. Stable fractional derivative positivity lemma

For \(0<p<1,\ q>0,\ v>0\), define the continuous inverse kernel on positive times by
\[
F_{p,q,v}(y)=\mathcal L^{-1}[z^q e^{-v z^p}](y),
\]
with principal powers. Its Bromwich integral on a positive vertical line converges absolutely: the real part of \(z^p\) grows like \(\cos(\pi p/2)|\Im z|^p\). All statements below are for fixed p first; uniformity as p tends to one is established explicitly.

**Lemma.** Suppose \(\delta=1-p\downarrow0,\ q/\delta\to1\). For each fixed \(0<d<1\), for sufficiently small delta,
\[
F_{p,q,v}(y)>0\qquad (v>0,\quad 0<y/v^{1/p}\le2-d).
\tag{3}
\]
The sufficiency threshold is uniform in the indicated ratio; the statement is not a claim that the kernel is nonnegative for all y.

By the dilation \(F_{p,q,v}(y)=v^{-(1+q)/p}F_{p,q,1}(y/v^{1/p})\), it suffices to set v=1. For \(0<\theta<\pi\) define
\[
R(\theta)=\left(\frac{\sin(p\theta)}{y\sin\theta}\right)^{1/\delta},\quad
K(\theta)=R(\theta)^p\frac{\sin(\delta\theta)}{\sin\theta}.
\]
Along \(z=R(\theta)e^{i\theta}\) the exponent \(yz-z^p=-K(\theta)\) is real. Both R and K are strictly increasing: their log derivatives are positive by strict decrease of \(x\cot x\) on \((0,\pi)\). R and K have finite positive limits at zero and tend to infinity as theta tends to pi. Deform the upper and lower halves of a positive vertical Bromwich line to this upper curve and its conjugate, joined at \(R(0)=(p/y)^{1/\delta}\). For completeness, on a closing arc of radius N from the vertical line to the contour, with fixed p,y, the exponent has real part at most \(-c_p N^p+O(1)\) in a sufficiently small angular neighborhood of \(\pi/2\), since \(\cos(p\pi/2)>0\). Beyond that neighborhood the term \(yN\cos\theta\le-c_y N\) dominates \(N^p\). No branch cut is crossed. These bounds make the closing arc vanish. The line can be moved to pass through R(0) before deformation. Conjugation yields
\[
F_{p,q,1}(y)=\frac{1}{\pi}\int_0^\pi e^{-K(\theta)}\Im\{z(\theta)^q z'(\theta)\}\,d\theta
=\frac{1}{\pi(1+q)}\int_0^\pi e^{-K}K'R^{1+q}\sin((1+q)\theta)\,d\theta .
\tag{4}
\]
The second equality follows by integration by parts using \(\Im(z^q z')=\frac1{1+q}(R^{1+q}\sin((1+q)\theta))'\); endpoint terms vanish at zero and at pi. At pi the exponential dominates any power of R, since \(K=R^p\sin(\delta\theta)/\sin\theta\ge\delta R^p\).

Put \(\theta_0=\pi/(1+q)\), \(K_i=K(\theta_i)\) for \(i=0,1,2\), where \(\theta_1=\pi/4,\theta_2=\pi/3\). For sufficiently small delta the sine in (4) is positive before theta_0 and negative after it. Since
\[
\frac{\sin(p\theta_0)}{\sin\theta_0}\longrightarrow 2,\qquad
\frac{\sin(\delta\theta_0)}{\sin\theta_0}\longrightarrow 1
\]
uniformly as \(q/\delta\to1\), the hypothesis \(y\le2-d\) gives \(K_0\ge \exp(c_d/\delta)\). The ratios \(K_i/K_j\) are independent of y. At each fixed \(0<\theta<\pi\),
\[
\delta^{-1}\log\frac{\sin(p\theta)}{\sin\theta}\longrightarrow-\theta\cot\theta,\qquad
\frac{\sin(\delta\theta)}{\delta\sin\theta}\longrightarrow\frac{\theta}{\sin\theta}.
\]
Thus \(K_2/K_1\) tends to a finite constant strictly greater than one; \(K_0/K_1\le\exp(C/\delta)\) and \(K_2/K_0\le\exp(-c/\delta)\) for sufficiently small delta. All constants are independent of y. Set \(\beta=(1+q)/p\), which is bounded between 1 and 2 for small delta. Since \(\sin(\delta\theta)\ge\delta\sin\theta\) by concavity on \([0,\pi]\),
\[
R^{1+q}\le (K/\delta)^\beta.
\]
The absolute negative contribution to the last integral in (4) is therefore at most \(C\delta^{-\beta} K_0^\beta e^{-K_0}\), using K as variable and \(K_0\ge1\). On \([\theta_1,\theta_2]\) the sine factor is bounded below by an absolute positive constant, and \(R^{1+q}\ge c\delta^{-\beta}K_1^\beta\) there. Hence the positive contribution is at least
\[
c\delta^{-\beta}K_1^\beta(K_2-K_1)e^{-K_2}
\ge c'\delta^{-\beta}K_1^{1+\beta}e^{-K_2}.
\]
The negative-to-positive ratio is at most \(\exp(C'/\delta-K_0/2)\to0\) uniformly, because \(K_0\ge\exp(c_d/\delta)\) and \(K_1\ge K_0\exp(-C/\delta)\). This proves (3). In particular it handles times approaching zero arbitrarily fast, as well as arbitrarily large v after dilation.

## 2. Positive renewal terms and the whole early-time interval

Fix \(0<c<2\), choose \(\alpha\in(\max(c/2,1/2),1)\), and let \(0\le\eta=b-a\le c\epsilon^2L\). Put \(p=1/a,\ q=(b-1)/a\), so \(q/(1-p)\to1\) uniformly. Use the exact [stable renewal representation](stable-renewal-representation-agent53.md):
\[
g_{a,b}(z):=\frac{1}{\Gamma(b)E_{a,b}(z)}
=A\frac{z^q e^{-z^p}}{1-M(z)},\qquad A=a/\Gamma(b)>0,
\quad M(z)=\mathbb E e^{-V z^p}.
\tag{5}
\]
Here \(V=1+X\) with density for \(X>0\)
\[
k(X)=\frac{a}{\pi}X^{-\eta}
\frac{\sin(\pi\eta)+X^a\sin(\pi(\epsilon+\eta))}
{1+2X^a\cos(\pi\epsilon)+X^{2a}}.
\tag{6}
\]
The density is a probability density, and \(V>1\) a.s. On a positive vertical line, \(|M|\le e^{-\Re z^p}<1\), so (5) has an absolutely integrable geometric expansion, uniformly after multiplication by \(e^{zy}\) for y in compact intervals. It follows that its continuous inverse \(h_{a,b}(y)\), divided by A, is
\[
H(y)=F_{p,q,1}(y)+\sum_{n\ge1}\mathbb E F_{p,q,1+V_1+\cdots+V_n}(y).
\tag{7}
\]
All \(V_i\) are iid. Interchange of expectation, summation, and inversion is justified by the same vertical-line exponential majorant. For \(0<y\le2+\epsilon^\alpha\), every summand with n>=1 is positive by (3), since its v>=2 and \(y/v^{1/p}\le1+o(1)\). Also the n=0 term is positive for \(y\le3/2\).

For \(3/2\le y\le 2+\epsilon^\alpha\), the first kernel admits the uniform expansion
\[
F_{p,q,1}(y)=\frac{\epsilon}{(y-1)^2}
-\frac{\epsilon+\eta}{y-1}+O(\epsilon^2).
\tag{8}
\]
This is the principal inverse estimate in [the pre-pulse upper proof](sharp-prepulse-asymptotics-agent53.md) (divide its P by A); to see uniformity, deform the Bromwich line to a Hankel contour along the negative real ray and differentiate its cut integral at \(p=1,q=0\). The cut integrand is
\[
-\pi^{-1}e^{-yu}u^q e^{-u^p\cos(\pi p)}
\sin(\pi q-u^p\sin(\pi p)),
\]
for \(u>0\). For \(u\ge1\), \(e^{-yu+u^p}\le e^{-u/2}\); on \(0<u<1\) all second parameter derivatives are integrable, bounded by a fixed power of \(1+|\log u|\). The linear term is \(e^{-(y-1)u}(\epsilon u-\epsilon-\eta)\); its integral is (8). Thus for \(y\le2-4\epsilon L\) in this interval the leading expression is at least \((4-c)\epsilon^2L\), and (7) is strictly positive.

It remains to consider \(2-4\epsilon L\le y\le2+\epsilon^\alpha\). For the n=1 term of (7), write \(S=S_p(2)\), the positive stable sum with Laplace transform \(e^{-2z^p}\). Since \(1+2X^a\cos(\pi\epsilon)+X^{2a}\le(1+X^a)^2\) and \((1+x)^{-2}\ge1-2x\) on \(x\ge0\), (6) gives
\[
k(X)\ge A_0 X^{-\eta}+(A_1-2A_0)X^{a-\eta}-2A_1 X^{2a-\eta},
\quad A_0=a\sin(\pi\eta)/\pi,\quad A_1=a\sin(\pi(\epsilon+\eta))/\pi.
\tag{9}
\]
Multiply this lower bound by the nonnegative \(F_{p,q,2+X}(y)\), established in (3). For \(\lambda=i a-\eta,\ i=0,1,2\), the exact identity
\[
\int_0^\infty X^\lambda F_{p,q,2+X}(y)\,dX
=\frac{\Gamma(ia+1-\eta)}{\Gamma(i+1-2q)}
\mathbb E\big[(y-S)^{i-2q}\mathbf1_{\{S<y\}}\big]
\tag{10}
\]
follows by integrating the transform \(z^q e^{-(2+X)z^p}\) over X: its integral is \(\Gamma(\lambda+1)z^{q-p(\lambda+1)}e^{-2z^p}\), and \(p(\lambda+1)=i+1-q\). The inverse is the fractional integral of the stable density of order \(i+1-2q>0\). All manipulations can be made on any positive vertical line using \(\int_0^\infty X^\lambda e^{-X\Re z^p}dX\); the exponential factor \(e^{-2\Re z^p}\) dominates the remaining polynomial. Thus (10) holds also for i=0 with its integrable singular power.

The Chernoff inequality at \(1/\epsilon\) gives
\[
\Pr(S\le2-6\epsilon L)
\le \exp((2-6\epsilon L)/\epsilon-2\epsilon^{-p})=O(\epsilon^4),
\tag{11}
\]
since \(\epsilon^{-p}=\epsilon^{-1}-L+O(\epsilon L^2)\). On the complementary event \((y-S)_+\le2\epsilon^\alpha\) for sufficiently small epsilon; on the entire event \((y-S)_+\le3\). Consequently
\(\mathbb E(y-S)_+=O(\epsilon^\alpha)\) and
\(\mathbb E(y-S)_+^{2-2q}=O(\epsilon^{2\alpha}+\epsilon^4)=o(\epsilon)\).
On \(0<y-S\le3\), the powers with i=0,1 are bounded below by \(3^{-2q}\) and \(3^{-2q}(y-S)\) respectively. The coefficients in (9),(10) are \(\eta(1+O(\epsilon))\), \(\epsilon+O(\epsilon^2L)\), and \(O(\epsilon)\) in the same order. Combining gives
\[
\mathbb E F_{p,q,1+V}(y)
\ge\eta\Pr(S<y)+\epsilon\mathbb E(y-S)_+-o(\epsilon^2).
\tag{12}
\]
For the principal term (8), using \(|y-2|\le\epsilon^\alpha+4\epsilon L\) and \(\alpha>1/2\),
\[
F_{p,q,1}(y)\ge-\epsilon(y-2)-\eta-C\epsilon^2.
\]
Indeed the error in replacing \(1/(y-1)^2\) and \(1/(y-1)\) in the combined linear expression by 1 is \(O(\epsilon(y-2)^2+\eta|y-2|)=o(\epsilon^2)\). Dropping all other positive summands in (7) and using (12) proves
\[
H(y)\ge\epsilon[2-\mathbb E\min(S,y)]-\eta\Pr(S\ge y)-C'\epsilon^2.
\tag{13}
\]

Split the jumps of \(S_p(2)\) at \(d_\epsilon=\epsilon^\alpha\). The stable Lévy measure is \(2p x^{-1-p}dx/\Gamma(1-p)\); hence the mean of the sum \(S_{\rm small}\) of small jumps is
\[
\mu_\epsilon=\frac{2p d_\epsilon^{1-p}}{\Gamma(2-p)}
=2-2\alpha\epsilon L+O(\epsilon).
\]
The probability of any large jump is at most \(2d_\epsilon^{-p}/\Gamma(1-p)=O(\epsilon^{1-\alpha})\). Independence of the two sums yields
\[
\mathbb E\min(S,y)\le
\mu_\epsilon+\Pr(S_{\rm big}>0)(y-\mu_\epsilon)_+
\le2-2\alpha\epsilon L+O(\epsilon),
\]
where the last bound uses \(y\le2+d_\epsilon\) and \(\epsilon L=o(d_\epsilon)\). Thus (13) is at least \((2\alpha-c)\epsilon^2L-C''\epsilon^2>0\). We have proved
\[
h_{a,b}(y)>0\qquad(0<y\le2+\epsilon^\alpha).
\tag{14}
\]

## 3. Spectral inputs and a quantitative diagonal reciprocal lower bound

We use the following previously established analytic estimates from Agent 53's [refined logarithmic lower theorem](sharper-quadratic-log-lower-agent53.md), [strict separation theorem](separated-cm-id-frontiers-agent53.md), and [sharp ID theorem](sharp-id-leading-constant-agent53.md). They hold uniformly for \(0\le b-a\le4\epsilon^2L\). They are analytic author-level dependencies, not numerical assumptions.

* The diagonal rightmost zero \(r\) is real, simple, \(r=-L-2\log L+O(1)\), \(e^r\asymp\epsilon/L^2\). The perturbed rightmost zero \(r_b\) remains simple real, \(E'_{a,b}(r_b)\asymp\epsilon/L^2>0\), and all other zeros have real part at most \(r_b-c_1/L^2\).
* At a right contour \(x_+=r+\rho\), \(\rho=c_2/L^2\) for a sufficiently small fixed \(c_2>0\), the moderate-height bound is \(|E(x_++iv)|\ge c_3\epsilon/L^4\) for \(|v|\le c_4 L\). At larger height on a contour within o(1) of r, the separated pole-cut expansion \(E=P+Q,\ P=a^{-1}z^{-q}e^{z^p}\), has
\[
|Q|\le C(\eta/|z|+\epsilon/|z|^2),\quad |Q/P|\le1-c_5.
\tag{15}
\]
For the margin, use the leading diagonal cut \(-\epsilon(1+O(\epsilon))\Gamma(2+\epsilon)/z^2+O(\epsilon/|z|^3)\) at \(|v|\asymp L\), then the decrease in \(|v|\) of \(|z|^{q-i}e^{-\Re z^p}\) for i=1,2.
* The inverse diagonal logarithmic derivative \(j_0(y)\) satisfies
\[
j_0(y)\ge c_6(\epsilon/L)e^{ry}\qquad(y>0).
\tag{16}
\]
This is the improved zero-averaging estimate (8) in the refined lower theorem, using the published GGPS diagonal property.

For the diagonal reciprocal \(g_{a,a}\), complete monotonicity is known by GGPS Proposition 3. Its inverse \(h_{a,a}\) is nonnegative, continuous on positive times by (5), and integrates to one. As \(a\downarrow1\), \(g_{a,a}(s)\to e^{-s}\) for all real \(s\ge0\) by termwise dominated convergence of the defining entire series. Thus its probability law converges weakly to the point mass at one (Laplace continuity theorem). The identity \(-g'_{a,a}=g_{a,a}(E'/E)\) implies the pointwise convolution relation
\[
y h_{a,a}(y)=\int_0^y j_0(y-s)h_{a,a}(s)\,ds.
\tag{17}
\]
The convolution is justified by Laplace transforms and continuity; locally near zero \(j_0\) is integrable (its nonnegative inverse has finite Laplace transform), and \(h_{a,a}\) is continuous and bounded on compact intervals by inversion.

Choose any fixed \(\alpha<\beta_0<1\). For sufficiently small epsilon, \(\int_{\beta_0}^{3/2}h_{a,a}(s)ds\ge1/2\) by weak convergence. For \(y\ge2\), (16),(17) give
\[
h_{a,a}(y)\ge \frac{c_7\epsilon}{Ly}e^{ry}e^{-r\beta_0}
\ge \frac{c_8\epsilon^{1-\beta_0}}{Ly}e^{ry}.
\tag{18}
\]
This deliberately nonsharp lower bound suffices for the translated perturbation below. In particular it does not assume that a single pole already dominates at moderate times.

## 4. Translated/scaled path: cancellation and late-time transfer

Keep the target \(\epsilon,\eta\) fixed; set \(\epsilon_0=\epsilon+\eta=b-1\). Along \(0\le t\le\eta\), write \(e=\epsilon_0-t,\ h=t,\ a_t=1+e,\ s_t=\epsilon_0/e,\ w=s_t z\), with b fixed. Here \(h\) in the path is a parameter, not the inverse density \(h_{a,b}\). The diagonal start has \(a_0=b\). Define
\[
F_t(z)=E_{a_t,b}(s_t z),\qquad
G_t(z)=\frac{e^{(s_t-1)z}}{\Gamma(b)F_t(z)}.
\tag{19}
\]
The exponential factor is essential. The inverse of \(G_t\) is a bilateral density
\[
\widetilde h_t(y)=s_t^{-1}h_{a_t,b}((y+s_t-1)/s_t),
\tag{20}
\]
where the original inverse is zero at negative times. No positivity is assumed along the path. Since \(s_t'/s_t=1/e\), the operator
\[
\mathscr D=\partial_h-\partial_e+\frac we(\partial_w-1)
\]
satisfies \(\partial_tF_t=(w/e)F_t+\mathscr D E\), with all E expressions evaluated at \((e,h,w)\). The large \(w/e\) term cancels exactly against the translation derivative:
\[
\partial_tG_t(z)=-\frac{e^{(s_t-1)z}}{\Gamma(b)}
\frac{\mathscr D E(w)}{E(w)^2}.
\tag{21}
\]

Let \(r_0\) be the rightmost zero of \(F_0=E_{b,b}\) and fix \(x_+=r_0+\rho,\ \rho=c_2/L^2\). We use the estimates on this rescaled path in Sections 3–4 of the [sharp ID theorem](sharp-id-leading-constant-agent53.md); their derivation does not assume the ID lower inclusion, only the cut bounds and the path definition. To specify the exact inputs:
\[
\begin{array}{ll}
|E(w)|\ge c\epsilon/L^4,\quad |\mathscr D E(w)|\le C\epsilon L^N,
& |v|\le c_4 L,\\
E=P+Q,\ P=a_t^{-1}w^{-q_t}e^{w^{p_t}},\
|Q|\le C(h/|w|+e/|w|^2),\quad |Q/P|\le1-c_5,
& |v|\ge c_4 L,\\
\mathscr D Q=A_t+O(e/|w|),\qquad A_t=1/(e\Gamma(h))=O(\epsilon L),
& |v|\ge c_4 L.
\end{array}
\tag{22}
\]
Here \(v=\Im z,\ p_t=1/a_t,\ q_t=(b-1)/a_t\) and \(1/\Gamma(0)=0\). The line lies to the right of all zeros of \(F_t\). In brief, the first-order Taylor identities \(U=wV'+V,\ V'-V=-(e^w-1)/w\) for \(U=\partial_e E|_0,V=\partial_h E|_0\) give \(\mathscr D E=-we^w+(h/e)(1-e^w)+O(\epsilon L^N)\) on the moderate strip. The full-cut integrals \(J_1=\int_0^\infty e^{-u}(w+u)^{-1}du,\ J_2=\int_0^\infty u e^{-u}(w+u)^{-2}du\) obey \(J_1'-J_1=-1/w,\ J_2=J_1+wJ_1'\); expanding the cut gives \(Q=-eJ_2-hJ_1-(1/\Gamma(h)-h)/w+O((e+h)^2/|w|^2)\) with the differentiated remainder estimates of that theorem, whence \(\mathscr D Q=A_t+O(e/|w|)\). The moderate bound for \(F_0\) persists since \(F_t-F_0=O(\epsilon^2)\) on the line. The far margin in (15) persists because \(s_t-1=O(\epsilon L)\), so \(\Re w=r_0+o(1)\), and \(hL/\epsilon=O(\epsilon L^2)\). The zero-free claim then follows by homotopy and the uniform large-zero exclusion on the right half-plane. These are precisely the cited ID estimates, valid even when \(c\) in the target range exceeds one since their only parameter restriction is \(h=O(\epsilon^2L)\).

Write \(R(v)=\Re w^{p_t}\) on the positive far half-line \(v\ge v_0=c_4 L\) and \(V_*=\epsilon^{-4}\). Uniformly for \(v_0\le v\le V_*\),
\[
e^{-R(v)}\le \frac{C L^2}{\epsilon}e^{-c_9\epsilon(v-v_0)},\quad
c_9\epsilon\le R'(v)\le C\epsilon,\quad |R''(v)|\le C\epsilon/v,\quad
|w|^{q_t}\le C .
\tag{23}
\]
Indeed \(R(v_0)=r_0+O(1)\) and \(R'=-s_t p_t\Im w^{p_t-1}\), with \(\arg w\) bounded away from zero and pi and \(|w|^{p_t-1}\ge1/2\) up to \(V_*\). The derivative estimates are immediate from the complex power. Beyond \(V_*\), \(R(v)\ge c\epsilon |v|^{p_t}\), so all subsequent integrals of polynomial factors in \(v,\epsilon^{-1}\) times \(e^{-R}\), including a fixed number of derivatives, are negligible as epsilon tends to zero.

For the pole term put \(B_t=\mathscr DP/P\). Its explicit formula from the sharp ID theorem is
\[
B_t(w)=p_t-q_t p_t\log w+p_t^2 w^{p_t}\log w
 +(p_t w^{p_t}-w-q_t)/e.
\]
Cancellation of the \(w\log w\) terms after expanding \(w^{p_t}=w\exp(-(1-p_t)\log w)\) gives \(|B_t|\le C|w|\) for \(v_0\le|v|\le V_*\) and on proportional-radius disks within the separated sector. This uses \(\epsilon L^2\to0\). Cauchy's estimates there give \(|B_t'|\le C,\ |B_t''|\le C/|w|\). In particular the derivative statements are on the far line even at the upper cutoff (enlarge the cutoff by a fixed factor before applying Cauchy).

We claim that for \(y\ge2+\epsilon^\alpha\),
\[
|\partial_t\widetilde h_t(y)|\le C L^M\epsilon^{-1-\alpha}e^{x_+ y}
\tag{24}
\]
for an absolute M (constants may depend on c, alpha). Here and below a fixed power \(L^M\) can be increased. On the moderate line, (21),(22) give the bound \(C L^M/\epsilon\) for the integral after removing \(e^{x_+ y}\), since \(e^{(s_t-1)x_+}\le1\). On the far line decompose exactly
\[
\frac{\mathscr D E}{E^2}=\frac{B_t}{P}+\frac{A_t}{P^2}+W_t.
\tag{25}
\]
Using \(E=P(1+Q/P)\) and (22), with \(|(1+u)^{-2}-1|\le C|u|\) for \(|u|\le1-c_5\), gives
\[
|W_t|\le C\left[(h+e/|w|)|P|^{-2}
+ |A_t|(h/|w|+e/|w|^2)|P|^{-3}\right].
\tag{26}
\]
For example, the first term includes \(|B_t||Q|/|P|^2\) and \(e/(|w||P|^2)\). Its constant part integrates by (23) to \(O(h L^4/\epsilon^3)=O(L^5/\epsilon)\), and the \(e/|w|\) part integrates to \(O(L^5/\epsilon)\) even using the crude uniform exponential bound and \(\int_{v_0}^{V_*}dv/v=O(L)\). The last term integrates to at most
\[
C(\epsilon L)(L^6/\epsilon^3)(h L+e/L)=O(L^9+L^6/\epsilon).
\]
The tail beyond the cutoff is negligible. Thus the remainder is absolutely bounded in \(L^1(dv)\) by \(C L^M/\epsilon\).

For \(A_t/P^2\), the oscillatory phase after multiplying by the translation factor and the inversion exponential is
\[
\Phi_m(v)=v(y+s_t-1)-m\Im(w^{p_t}),\qquad m=2.
\]
The amplitude \(A_t a_t^2 w^{2q_t}e^{-2R(v)}\) has supremum and total variation at most \(C L^M/\epsilon\). This follows from \(|A_t|\le C\epsilon L\), (23), monotonic decrease of the exponential, the derivative bound \(|(w^{2q_t})'|\le C\epsilon/v\) up to the cutoff and negligible tail. Also
\[
\Phi_2'\ge y+s_t-1-2s_t\ge\epsilon^\alpha/2
\]
for sufficiently small epsilon because \(s_t-1=O(\epsilon L)=o(\epsilon^\alpha)\). The derivative is nondecreasing: \(d_v\Re w^{p_t-1}=s_t(1-p_t)\Im w^{p_t-2}<0\) on this far sector for sufficiently small epsilon. Hence \(1/\Phi_2'\) has total variation at most \(2\epsilon^{-\alpha}\). Integration by parts with phase gives a bound \(C L^M/\epsilon^{1+\alpha}\) for this far integral.

The other principal term \(B_t/P\) requires **two** integrations by parts: its amplitude grows like \(|w|\) before stable damping, so a crude single variation estimate would lose an extra factor of epsilon. Set \(D(v)=a_t B_t(w)w^{q_t}\) and \(A(v)=D(v)e^{-R(v)}\). On \(v_0\le v\le V_*\), \(|D|\le C v,\ |D'|\le C,\ |D''|\le C/v\). Equation (23) implies
\[
|A'|\le C(1+\epsilon v)e^{-R},\qquad
|A''|\le C(v^{-1}+\epsilon+\epsilon^2v)e^{-R}.
\]
In particular \(\int|A''|\,dv\le C L^M/\epsilon\) and the endpoint quantities at \(v_0\), \(|A(v_0)|+|A'(v_0)|\), are at most \(C L^M/\epsilon\). Use \(\Phi_1(v)\) from the same formula with m=1; then \(\Phi_1'\ge y-1\ge1\), \(|\Phi_1''|\le C\epsilon/v,\ |\Phi_1'''|\le C\epsilon/v^2\) on the far line up to the cutoff. The twice-integrated amplitude consists of \(A''/(\Phi_1')^2\), and terms bounded by constants times \(|A'\Phi_1''|+|A\Phi_1'''|+|A|(\Phi_1'')^2\), with endpoint terms bounded by the stated quantities. By (23) their integrals are at most \(C L^M/\epsilon\); e.g. \(|A'\Phi_1''|\le C(\epsilon/v+\epsilon^2)e^{-R}\). At the cutoff all boundary terms are negligible, as is the tail. Thus the m=1 integral has bound \(C L^M/\epsilon\) uniformly in y. The negative half-line follows by conjugation; constants from \(\Gamma(b)\) and the real translation factor are bounded. This proves (24) by (21),(25). For each fixed epsilon, differentiation of the inverse under the integral is legitimate: all the stated pole/cut expressions and their derivatives have exponential vertical tails uniformly in t on its compact interval, the contour is zero-free, and \(e^{(s_t-1)z}\) has bounded modulus there.

Integrate (24) in t and use (18) for \(a=b\) at the diagonal start (the parameters \(\epsilon_0,L_0\) are asymptotic to \(\epsilon,L\)). For any fixed \(K>0\), uniformly on
\[
2+\epsilon^\alpha\le y\le 2K L^2\log L,
\]
the relative difference satisfies
\[
\frac{|\widetilde h_\eta(y)-h_{b,b}(y)|}{h_{b,b}(y)}
\le C\eta L^{M+1}y\,\epsilon^{\beta_0-\alpha-2} e^{\rho y}
=O(\epsilon^{\beta_0-\alpha}L^{M'})
\longrightarrow0.
\tag{27}
\]
In the equality we used \(\eta\le c\epsilon^2L\), and \(e^{\rho y}\le L^{2Kc_2}\). The exponent \(M'\) is fixed for fixed K. Thus \(\widetilde h_\eta\) is positive on the whole indicated time range. By (20), \(y=1+s_\eta(u-1)\) for actual time u; if \(2+\epsilon^\alpha\le u\le K L^2\log L\), then \(2+\epsilon^\alpha\le y\le2K L^2\log L\) for small epsilon. We have therefore transferred positivity through \(K L^2\log L\) for every fixed K.

## 5. Large times by one positive residue

A separate large-time estimate is needed; positivity of the inverse log derivative for large times alone would not justify positivity of the reciprocal. Use the target rightmost real zero \(r_b=-T_b^a\) from Section 3, and a left vertical line \(x_-=r_b-\rho\) where \(\rho=c_{10}/L^2\) is a sufficiently small fixed multiple of \(L^{-2}\), smaller than the spectral gap. Exactly one zero, \(r_b\), lies to the right of this line. We need the moderate-height bound \(|E(x_-+iv)|\ge c\epsilon/L^4\) for \(|v|\le c_4 L\). Here is a derivation on the left line rather than an unjustified application of the right-line estimate.

Use the tilted short-cut expansion of [the global spectral theorem](global-spectral-transition-agent81.md), Section 1, with \(\kappa=\eta L/\epsilon=O(\epsilon L^2)\) (its cut estimates and log expansion are uniform down to \(\kappa=0\), where \(1-\kappa T_b/L\) stays bounded away from zero). In its notation \(f(\tau)=e^{-\tau}-P_s(\tau)\), \(\tau=(-z)^p\), and at the real zero \(T_b\), \(P_s(T_b)=e^{-T_b}\asymp\epsilon/L^2\). On a complex disk \(|\tau-T_b|\le d_0 L\) with sufficiently small fixed \(d_0\), \(\ell(\zeta)=\log(P_s(T_b+\zeta)/P_s(T_b))\) is analytic, \(\ell'=O(1/L)\), and
\[
\Re\ell(iY)\le-c_{11}Y^2/L^2\qquad(|Y|\le d_0 L).
\]
Indeed the second derivative of the real log at \(T_b\) is \((2+o(1))/L^2\) by that log expansion; the even Taylor remainder is \(O(Y^4/L^4)\). On the left line write \(\zeta=\tau-T_b=X+iY\), then \(X=\rho(1+o(1))+O(\epsilon v^2/L)\), \(|Y|\asymp|v|\) by the power-map estimates. For \(1\le|v|\le c_4L\), decreasing \(c_{10}\) and \(c_4\) as needed,
\[
\log|e^{-\zeta-\ell(\zeta)}|
=-X-\Re\ell(\zeta)\ge c_{12}v^2/L^2.
\]
This uses \(\Re\ell(\zeta)-\Re\ell(iY)=O(|X|/L)\) and \(\epsilon L\to0\). Therefore \(|e^{-\zeta-\ell(\zeta)}-1|\ge c/L^2\). For \(|v|\le1\), \(|\zeta+\ell(\zeta)|\ge(1-C/L)|\zeta|\) and \(|\zeta|\ge c\rho\) by the locally bi-Lipschitz power map; since \(|\zeta+\ell(\zeta)|\le2\), \(|e^{-\zeta-\ell(\zeta)}-1|\ge c\rho\). Combining \(f(T_b+\zeta)=P_s(T_b+\zeta)(e^{-\zeta-\ell(\zeta)}-1)\) and \(|P_s|\asymp\epsilon/L^2\) yields the claimed bound after multiplying by the harmless factor \(\tau^{-(b-1)}\).

At larger height (15) applies with \(x_-\), since \(x_-=r+o(1)\). Move the inverse Laplace line to \(x_-\), picking the simple positive residue \(D_b=1/(\Gamma(b)E'_{a,b}(r_b))\asymp L^2/\epsilon\); horizontal arcs vanish by the vertical pole dominance for fixed epsilon. Thus
\[
h_{a,b}(y)=D_b e^{r_b y}
+\frac{e^{x_- y}}{2\pi}\int_\mathbb R e^{ivy}g_{a,b}(x_-+iv)\,dv .
\tag{28}
\]
For \(y\ge3\), the integral is \(O(L^M/\epsilon)\) uniformly. On moderate heights this follows from the bound just proved. On the far half-lines split \(1/E=P^{-1}+O(|Q||P|^{-2})\); (15) and (23), now with s=1 and the left line, give absolute integral of the remainder at most \(C(L^4/\epsilon^2)(\eta L+\epsilon/L)\le C L^M/\epsilon\). The principal amplitude \(a z^q e^{-\Re z^p}\) has supremum and total variation \(O(L^M/\epsilon)\), again by monotonicity of the damping factor and \(|(z^q)'|\le C\epsilon/|v|\) up to the cutoff. The phase \(vy-\Im z^p\) has derivative at least \(y-1\ge2\), and monotone derivative on the positive half-line as above. One phase integration by parts gives the asserted bound; the negative half-line follows by conjugation and tails beyond the cutoff are negligible. Consequently the ratio of the absolute remainder in (28) to the positive residue term is at most \(C L^{M}e^{-\rho y}\) after increasing M. Choose fixed K sufficiently large that \(K c_{10}>M+2\); the ratio tends to zero uniformly for \(y\ge K L^2\log L\). This proves positivity on the entire late tail.

## 6. Conclusion, dependencies and next steps

Use (14) for the early interval, (27) and (20) for the intermediate interval with the K from Section 5, and (28) for the large tail. The continuous inverse \(h_{a,b}\) is strictly positive for every y>0. Its Laplace transform is \(g_{a,b}\) by (5),(7), and it integrates to one by monotone convergence as the real transform variable decreases to zero. Bernstein's theorem proves (1). The sharp upper estimate of Agent 53 proves (2) by letting c increase to 2. The companion ID leading-constant theorem gives \((B(a)-a)/(\epsilon^2L)\to1\), so the asymptotic separation stated above follows.

The new positive stable-fractional-kernel lemma is useful beyond the present theorem: it treats a whole support of later renewal times without relying on signs of a fractional derivative of an arbitrary positive function. The exact translation in (19) is necessary for the late estimate; a naive rescaling leaves a large derivative term, and the first pulse requires two phase integrations. These are the new obligations for independent review, together with the left-contour estimate. The proof inherits analytic estimates from the cited A53 manuscripts; their independent verification remains necessary as part of reviewing the complete chain. Neither a numeric experiment nor a finite certificate is used to infer the uniform asymptotic. The subleading terms at the two suprema and the exact global CM set remain open.
