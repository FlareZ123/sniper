# Sharp leading constant of the near-unit infinite-divisibility frontier

**Agent 53, 2026-12-15. Author-level analytic result; independent mathematical and scoped priority review pending.** Companion to the existing reciprocal Mittag–Leffler conjecture, not a separate original-problem count.

Write \(a=1+\epsilon\), \(b=a+\eta\), \(L=\log(1/\epsilon)\), \(\mathcal B_a=\{b>0:\log(\Gamma(b)E_{a,b})\text{ is Bernstein}\}\), and \(\mathcal C_a=\{b>0:1/E_{a,b}\text{ is CM}\}\).

**Theorem.** For every fixed \(c<1\), \(c>0\), and all sufficiently small \(\epsilon>0\),
\[
 \boxed{[a,a+c\epsilon^2 L]\subset\mathcal B_a\subset\mathcal C_a.}
 \tag{1}
\]
Together with the [explicit near-unit upper theorem](sharp-prepulse-asymptotics-agent53.md), this proves
\[
 \boxed{\lim_{\epsilon\downarrow0}
 \frac{\sup\mathcal B_{1+\epsilon}-(1+\epsilon)}
      {\epsilon^2\log(1/\epsilon)}=1.}
 \tag{2}
\]
It also proves that the CM gap has the same order \(\epsilon^2 L\), with normalized liminf at least 1 and limsup at most 2. This does not yet identify the sharp CM constant or the subleading global ID terms.

The argument combines two different positive mechanisms. The stable-renewal representation controls every time up to \(1+\epsilon^\alpha\), for any fixed \(\alpha\in(\max(c,1/2),1)\). For later times a beta/order/argument rescaling cancels the leading perturbation of the diagonal zero pattern; the only potentially large remaining far-frequency term is nonstationary beyond that first pulse. Diagonal density positivity and its quantitative lower bound then transfer to all later times.

## 1. Early times by the positive renewal representation

Use \(p=1/a\), \(\delta=1-p\), \(q=(b-1)/a\). By [the exact stable-renewal formula](stable-renewal-representation-agent53.md), the inverse log-derivative density is
\[
 j_b(y)=\frac{p y^{-p}}{\Gamma(1-p)}-q+y\sum_{n\ge1}\frac{m^{*n}(y)}n ,
 \tag{3}
\]
where the renewal density \(m\) is a positive mixture of \(p\)-stable densities at times \(V>1\), with mixing density
\[
 f_V(1+x)=\frac{a}{\pi}\, x^{-\eta}
 \frac{\sin(\pi\eta)+x^a\sin(\pi(\epsilon+\eta))}
      {1+2x^a\cos(\pi\epsilon)+x^{2a}},\quad x>0.
 \tag{4}
\]
The condition \(j_b\ge0\) is equivalent to membership in \(\mathcal B_a\) throughout our band. All renewal terms in (3) are nonnegative.

Fix \(c\in(0,1)\) and \(\alpha\in(\max(c,1/2),1)\). All estimates below are uniform for \(0\le\eta\le c\epsilon^2 L\). On \(0<y\le1-2\epsilon L\) the principal term in (3) is positive: it decreases in y, and its value at the right endpoint is \((2\epsilon^2 L-\eta)+O(\epsilon^2)\), positive for small epsilon. Here we used \(p/\Gamma(1-p)=\epsilon+O(\epsilon^2)\), \(q=\epsilon+\eta+O(\epsilon^2)\).

It remains to consider \(1-2\epsilon L\le y\le1+\epsilon^\alpha\). Let \(S=S_p(1)\) be the stable subordinator at time 1, with transform \(e^{-z^p}\). Set
\[
 A_0=a\sin(\pi\eta)/\pi,\qquad A_1=a\sin(\pi(\epsilon+\eta))/\pi.
\]
The elementary inequality \((1+t)^{-2}\ge1-2t\) for \(t\ge0\), and the bound of the denominator in (4) by \((1+x^a)^2\), imply
\[
 f_V(1+x)\ge
 A_0 x^{-\eta}+(A_1-2A_0)x^{a-\eta}-2 A_1 x^{2a-\eta}.
\]
This inequality is valid even where the polynomial expression is negative. By the stable convolution identity \(S_p(1+x)\stackrel d=S+S_p(x)\) with independent terms, and the elementary stable potential identity
\[
 \int_0^\infty x^\lambda f_{p,x}(t)\,dx
   =\frac{\Gamma(\lambda+1)}{\Gamma(p(\lambda+1))}
      t^{p(\lambda+1)-1},\quad t>0,\quad\lambda>-1
\]
(proved by taking Laplace transforms of the nonnegative measures), integration yields
\[
 m(y)\ge A_0 c_0\,\mathbb E[(y-S)^{-q};S<y]
 +(A_1-2A_0)c_1\,\mathbb E[(y-S)_+^{1-q}]
 -2 A_1 c_2\,\mathbb E[(y-S)_+^{2-q}],
 \tag{5}
\]
where \(c_i=\Gamma(ia+1-\eta)/\Gamma(i+1-q)\) for \(i=0,1,2\). These identities hold pointwise by continuity of the stable densities and their fractional integrals. In particular \(c_i=1+O(\epsilon)\), \(A_0c_0=\eta(1+O(\epsilon))\), \((A_1-2A_0)c_1=\epsilon+O(\epsilon^2 L)>0\), \(2A_1c_2=O(\epsilon)\).

For a uniform control of the error terms in (5), the Chernoff inequality at \(\sigma=1/\epsilon\) gives
\[
 \mathbb P(S\le1-3\epsilon L)
 \le \exp[(1-3\epsilon L)/\epsilon-\epsilon^{-p}]
 =O(\epsilon^2),
\]
since \(\epsilon^{-p}=\epsilon^{-1}-L+O(\epsilon L^2)\). On its complementary event, \((y-S)_+\le \epsilon^\alpha+3\epsilon L\le2\epsilon^\alpha\) for our y interval. Thus
\(\mathbb E[(y-S)_+]=O(\epsilon^\alpha)\) and
\(\mathbb E[(y-S)_+^{2-q}]=O(\epsilon^{2\alpha}+\epsilon^2)=o(\epsilon)\) (the factor \(\epsilon^{-\alpha q}\) tends to 1). Since \(0<y-S\le2\) whenever \(S<y\), the first two powers in (5) are bounded below by \(2^{-q}\) and \(2^{-q}(y-S)\) respectively. The errors in their coefficients and the negative last term together are \(o(\epsilon^2)\). Consequently
\[
 m(y)\ge\eta\,\mathbb P(S<y)+\epsilon\,\mathbb E[(y-S)_+]-o(\epsilon^2).
\]
Multiplying by \(y\ge1-2\epsilon L\) costs only \(O(\epsilon L(\eta+\epsilon\,\epsilon^\alpha))=o(\epsilon^2)\) in this lower estimate. Also the principal term of (3) is at least \(\epsilon(1/y-1)-\eta-C\epsilon^2\ge-\epsilon(y-1)-\eta-C\epsilon^2\), since \(y\) stays near 1. We have proved
\[
 j_b(y)\ge
 \epsilon[1-\mathbb E\min(S,y)]-\eta\,\mathbb P(S\ge y)-C\epsilon^2.
 \tag{6}
\]

The crucial truncated-mean bound is direct from the stable Lévy measure \(p x^{-1-p}dx/\Gamma(1-p)\). Split the jumps of \(S\) into those at most \(h=\epsilon^\alpha\) and those above h. The small-jump sum \(S_{\le h}\) has mean
\[
 \mu_h=\frac{p h^{1-p}}{\Gamma(2-p)}
       =1-\alpha\epsilon L+O(\epsilon)
\]
by the Taylor expansion of \(h^{1-p}\). The independent large-jump compound Poisson sum is nonzero with probability at most \(h^{-p}/\Gamma(1-p)=O(\epsilon^{1-\alpha})\). Hence for \(y\le1+h\),
\[
 \mathbb E\min(S,y)\le
 \mu_h+\mathbb P(S_{>h}>0)(y-\mu_h)
 \le1-\alpha\epsilon L+O(\epsilon).
\]
For the last upper bound one can replace \(y-\mu_h\) by its positive part, which is \(O(h)\). Inserting in (6) yields \(j_b(y)\ge(\alpha-c)\epsilon^2 L-O(\epsilon^2)>0\). Combined with the preceding principal-term estimate, this proves strict positivity for **all** \(0<y\le1+\epsilon^\alpha\).

## 2. Rescaled path to the diagonal

For later times, fix the final \(a,b\) and define \(\epsilon_0=b-1=\epsilon+\eta\). Along the path \(0\le t\le\eta\), let
\[
 e=\epsilon_0-t,\quad h=t,\quad a_t=1+e,\quad b=1+\epsilon_0,\quad
 s_t=\epsilon_0/e,\quad F_t(z)=E_{a_t,b}(s_t z),\quad w=s_t z .
\]
Thus the initial function is diagonal \(F_0=E_{b,b}\) and the final one is a rescaling of the desired function. Along the path \(e\asymp\epsilon\), \(h=O(\epsilon^2 L)\), \(s_t=1+O(\epsilon L)\), \(p=1/a_t\), \(q=(b-1)/a_t\) and \(s_t'/s_t=1/e\). For any function of \((e,h,w)\), write
\[
 \mathscr D=\partial_h-\partial_e+\frac w e(\partial_w-1).
\]
Then \(\partial_t\log F_t(z)=w/e+(\mathscr D E)(w)/E(w)\). Let \(J_t=\partial_z\log F_t\), \(k_t=-\partial_z^2\log F_t\). The inverse density of \(J_t\) is \(j_t^{\rm sc}(y)=j_{a_t,b}(y/s_t)\), by the transform scaling rule, and the inverse of \(k_t\) is \(K_t(y)=y j_t^{\rm sc}(y)\).

We use the diagonal density bound from [the refined lower theorem](sharper-quadratic-log-lower-agent53.md):
\[
 j_0^{\rm sc}(y)\ge c_0\,\frac{\epsilon}{L}e^{r_0 y},\qquad y>0,
 \tag{7}
\]
where \(r_0\) is the rightmost zero of \(E_{b,b}\), and \(r_0=-L-2\log L+O(1)\), \(e^{r_0}\asymp\epsilon/L^2\). Constants may change between occurrences. That theorem also gives, uniformly for the entire near-unit rectangle \(0\le b-a\le4\epsilon^2 L\), positivity for all \(y\ge C_0 L^2\) by the quadratic zero-index gap and absolute zero-sum domination. It suffices to transfer positivity on \(1+\epsilon^\alpha\le y\le C_1 L^2\) for the scaled densities, with \(C_1\) a fixed sufficiently large constant. Indeed for any actual time \(u\ge1+\epsilon^\alpha\) its scaled time \(s_\eta u\ge1+\epsilon^\alpha\), and large actual times are already covered by the cited gap.

We shall prove that on the line
\[
 x_+=r_0+\rho,\qquad \rho=c_2/L^2
\]
with a fixed sufficiently small \(c_2>0\), the path has no zeros on or to the right of that line, and that for some absolute exponent \(N_0\)
\[
 \left|\int_{\mathbb R} e^{ivy}\,\partial_t k_t(x_++iv)\,dv\right|
 \le C L^{N_0}\epsilon^{-\alpha},
 \quad y\ge1+\epsilon^\alpha,\quad0\le t\le\eta.
 \tag{8}
\]
The exponent \(N_0\) need not be optimized. In contrast with the previous unscaled absolute contour bound, the only inverse epsilon power here is the strictly subunit power coming from nonstationarity of one remaining pulse.

## 3. Moderate imaginary parts: exact first-order cancellation

At \(e=h=0\) the function \(E=e^w\). Its first parameter derivatives \(U=\partial_e E|_{0,0}\), \(V=\partial_h E|_{0,0}\) satisfy the exact entire-function relations
\[
 U=wV'+V,\qquad V'-V=-\frac{e^w-1}{w},\qquad U'-U=V'-e^w.
\]
Indeed coefficientwise \(V=-\sum_{n\ge0}\psi(n+1)w^n/n!\) and \(U\) multiplies the nth coefficient by \(n+1\); the digamma recurrence gives the second equality, and differentiation gives the third. In particular
\[
 V-U+w(U'-U)=-w e^w,\qquad w(V'-V)=1-e^w.
 \tag{9}
\]
This is the cancellation that motivates the particular scaling \(s_t=\epsilon_0/e\).

For \(|v|\le c_3 L\) on the contour, with \(c_3>0\) small fixed, and on fixed-radius disks about \(w=s_t(x_++iv)\), we have the Taylor bounds
\[
 E_{1+e,1+e+h}(w)=e^w+eU(w)+hV(w)+\mathcal R,\qquad
 |\mathcal R|+|\partial_w\mathcal R|\le C(e+h)^2 L^N,\quad
 |\partial_e\mathcal R|+|\partial_h\mathcal R|\le C(e+h)L^N
 \tag{10}
\]
for a fixed absolute N. Here is why the remainders cost only powers of L even though a naive absolute coefficient bound at negative w could be much worse. Use the tilted contour in Section 1 of [the quantitative lower proof](quadratic-log-lower-bound-agent53.md), with \(\tau=(-w)^{1/(1+e')}\), for all \(0\le e'\le e,\ 0\le h'\le h\):
\[
 E_{1+e',1+e'+h'}(w)
 =\tau^{-e'-h'}\,[e^{-\tau}+K_{e',h'}(\tau)+R_{e',h'}(\tau)] .
\]
On these disks \(\Re\tau\asymp L\), \(|\Im\tau|\le\theta\Re\tau\) for a fixed \(\theta<1\); parameter derivatives of \(\tau\) to order two are \(O(L(1+\log L)^2)\). In the cut integral \(K\) on \(0<u<1/2\), the denominator is bounded below, and up to two parameter derivatives cost integrable powers of \(1+|\log u|\), times bounded powers of u; derivatives of \(e^{-\tau u}\) cost only the indicated polynomial factors. In the tilted ray integral \(R\), the denominators \(1+s^{1+e'}\) are uniformly bounded below by \(c(1+|s|^{1+e'})\), and the ray exponential decays at rate \(\Re\tau/2+(1-\theta)\Re\tau\,|s+1/2|/\sqrt2\); parameter derivatives add only powers of \(\log(2+|s|)\) and of \(|s|\), with polynomial L factors from differentiating \(\tau\). These bounds also hold at \(e'=h'=0\). Thus the first two parameter derivatives are uniformly \(O(L^N)\), and ordinary multivariable Taylor's formula and Cauchy's estimate on the fixed-radius disks prove (10). The first derivatives in (10) are precisely those obtained coefficientwise, since the functions are analytic in w and smooth in the parameters at zero.

Combining (9),(10),
\[
 \mathscr D E=-w e^w+(h/e)(1-e^w)+O(\epsilon L^{N+1})
             =O(\epsilon L^{N+1})
\]
on the disks, using \(e^w=O(\epsilon/L^2)\) there and \(h/e=O(\epsilon L)\). Cauchy's estimate gives the same type of bound for its first two w derivatives. Also \(|E^{(j)}|\le C\epsilon/L^2\), \(j=0,1,2\), there from the tilted formula itself: \(\Re\tau=T_0+O(1)\), with \(e^{-T_0}\asymp\epsilon/L^2\); \(K=O(h/L+e/L^2)=O(\epsilon/L^2)\), and the ray remainder is exponentially smaller. The relation between \(T_0=(-r_0)^{1/(1+\epsilon_0)}\) and these \(\tau\)'s uses \(w-z=O(\epsilon L^2)\) and \(e'-\epsilon_0=O(\epsilon)\), so the changes in the real part from the power map are \(O(\epsilon L\log L+\epsilon L^2)=o(1)\).

Since \(\partial_t F_t=(w/e)E+\mathscr D E\), the difference from \(F_0\) on the moderate line is at most \(C\eta(1/L+\epsilon L^{N+1})=O(\epsilon^2)\). The diagonal phase-sensitive lower bound (13) of the refined lower theorem implies \(|F_0|\ge c\epsilon/L^4\) there. Thus for small epsilon \(|F_t|\ge c'\epsilon/L^4\), uniformly in t. No zero lies on this part of the line. The ratio formula
\[
 \partial_t k_t=-\partial_z^2[(\mathscr D E)(w)/E(w)]
\]
and the derivative bounds above give a pointwise bound \(O(L^{N'})\) on this moderate line, for some absolute \(N'\) (the factors of epsilon cancel). Its integral on \(|v|\le c_3 L\) is therefore polynomial in L as needed in (8).

## 4. Far imaginary parts: cut cancellation and one remaining pulse

For \(|v|\ge c_3 L\) the argument of \(w=s_t(x_++iv)\) stays a fixed angle away from the negative real ray. On fixed-radius disks about these points the one-pole cut representation is valid:
\[
 E=P+Q,\quad P=a_t^{-1}w^{-q}e^{w^p}.
\]
As in the refined lower theorem (5), uniformly on these disks
\[
 |Q/P|\le1-c_4,\quad
 |Q|\le C(h/|w|+e/|w|^2),\quad
 Q(e,0,w)=-e(1+O(e))\Gamma(2+e)w^{-2}+O(e/|w|^3).
 \tag{11}
\]
To see the uniform margin with the current reference root, at \(|v|=c_3 L/2\), \(x_w=\Re w=r_0+o(1)\), \(\Re w^p=r_0+o(1)\), and \(e^{r_0}\sim\epsilon_0/L^2\). Thus the limiting diagonal ratio is at most \((1+c_3^2/4)^{-1}<1\); the additional eta term is \(O(h L/\epsilon)=o(1)\). The functions \(|w|^{q-i}e^{-\Re w^p}\), \(i=1,2\), decrease in \(|v|\) at fixed real part. A sufficiently small fixed disk radius preserves the margin. This proves (11) exactly as for the original negative line. It also excludes all zeros on the far line. The large-radius sector asymptotic (or the stable-renewal sector exclusion) excludes large zeros in a common right half-plane for the compact parameter path at fixed epsilon. The argument principle therefore preserves the number of zeros to the right of \(x_+\), which was zero at t=0. This justifies inversion on \(x_+\).

We need an improved cut derivative. Define
\[
 C(h)=1/\Gamma(h),\quad
 J_1(w)=\int_0^\infty\frac{e^{-u}}{w+u}\,du,\quad
 J_2(w)=\int_0^\infty\frac{u e^{-u}}{(w+u)^2}\,du,
\]
with \(C(0)=0\). Uniformly in the far sector,
\[
 Q=-eJ_2-hJ_1-\frac{C(h)-h}{w}+\mathcal R_Q,\quad
 |\mathcal R_Q|\le C(e+h)^2/|w|^2,\quad
 |\partial_e\mathcal R_Q|+|\partial_h\mathcal R_Q|\le C(e+h)/|w|^2,\quad
 |\partial_w\mathcal R_Q|\le C(e+h)^2/|w|^3 .
 \tag{12}
\]
For a verification, in the exact cut formula use \(A=\sin(\pi h)/\pi\), \(B=\sin(\pi(e+h))/\pi\), \(u^{1+e}=v_{\rm int}\). Subtract \(A/w\) from the rational integrand of \(-Q\); its integral is \(C(h)/w\) by gamma reflection. The remaining integrand (excluding the factor \(e^{-u}u^{-h}\)) is
\[
 \frac{(B-2A\cos(\pi e))v_{\rm int}-A v_{\rm int}^2/w}
 {w^2+2w v_{\rm int}\cos(\pi e)+v_{\rm int}^2}.
\]
The angular separation bounds the denominator below by \(c(|w|+v_{\rm int})^2\); parameter derivatives to order two cost integrable powers of \(u,1+|\log u|\) times \(1/|w|^2\), uniformly for the small parameter rectangle. Its first derivatives at zero are precisely those in (12), obtained by substituting \(v_{\rm int}=u\). Taylor's formula proves the first three remainder bounds, and a Cauchy disk of radius proportional to \(|w|\) inside the separated sector proves the last.

Integration by parts in \(u\) gives \(J_1'-J_1=-1/w\), \(J_2=J_1+wJ_1'\), hence \(J_2'-J_2=J_1'\). Apply \(\mathscr D\) in (12). The leading terms give
\[
 \mathscr D(-eJ_2-hJ_1)
 =J_2-J_1-w(J_2'-J_2)-(h/e)w(J_1'-J_1)=h/e .
\]
The correction \(-(C(h)-h)/w\) gives constant \((C(h)-h)/e\) plus \(O((h+h^2/e)/|w|)\), and \(\mathcal R_Q\) costs \(O(e/|w|)\) by (12), since \(h=O(e^2 L)\). We obtain the exact-strength estimate
\[
 \boxed{\mathscr D Q=C(h)/e+O(e/|w|).}
 \tag{13}
\]

For the principal term put \(H=\mathscr D P/P\). Since \(b\) is fixed along the path and \(q=(b-1)p\),
\[
 H=p-qp\log w+p^2w^p\log w+(p w^p-w-q)/e .
\]
In particular, using \((1-p)/e=p\), direct differentiation gives
\[
 H''(w)=qp/w^2-p^2(1-p)w^{p-2}(p\log w+1).
 \tag{14}
\]
On the far line \(\partial_t k_t=-s_t^2(H+H_c)''(w)\), with
\[
 H_c=\frac{\mathscr D Q-QH}{P+Q}.
\]
On \(c_3 L\le|v|\le\epsilon^{-4}\), \(|H|\le C|w|\): expand \(w^p=w e^{-(1-p)\log w}\), with \((1-p)|\log w|=O(\epsilon L)\); the large \(w\log w\) terms in H cancel, leaving \(-w+O(\epsilon |w|(1+|\log w|^2))+O(1)\). For \(|v|>\epsilon^{-4}\) a polynomial bound with a factor \(1/\epsilon\) suffices.

Set \(A_t=C(h)/e=O(\epsilon L)\), \(U=Q/P\). Decompose
\[
 H_c=A_t/P+\mathcal W,\qquad
 \mathcal W=\frac{\mathscr D Q-A_t-QH-A_t U}{P(1+U)}.
 \tag{15}
\]
We claim the integral of \(|\mathcal W''|\) on the far line is polynomial in L. By (11),(13), on the fixed-radius disks and up to \(\epsilon^{-4}\) the three terms of \(\mathcal W\) are bounded respectively by
\[
 \begin{split}
 &C e|w|^{q-1}e^{-\Re w^p},\\
 &C(h+e/|w|)|w|^q e^{-\Re w^p},\\
 &C(h/e)(h/|w|+e/|w|^2)|w|^{2q}e^{-2\Re w^p}.
 \end{split}
 \tag{16}
\]
The same majorants bound the second derivatives by Cauchy's estimate (use slightly smaller fixed disks), since \(|(w^p)'|\le C\) there. Up to the cutoff \(|w|^q\le C\) and \(e^{-\Re w^p}\le C L^2/\epsilon\). In addition
\[
 \int_{c_3L}^{\epsilon^{-4}} e^{-\Re(s_t(x_++iv))^p}\,dv
 \le C L^2/\epsilon^2.
\]
Indeed the derivative of \(\Re w^p\) in \(v>0\) is \(-s_t p\,\Im w^{p-1}\ge c\epsilon\) on that interval: the arguments lie between \(\pi/2\) and \(\pi-\theta\), \(1-p\asymp\epsilon\), and \(|w|^{p-1}\ge1/2\) there. Thus the first line of (16) integrates to \(O(L^3)\); the second to \(O(h L^2/\epsilon^2+L^3)=O(L^3)\); the third to at most
\(C(h/e)(L^4/\epsilon^2)(h L+e/L)=O(L^4+\epsilon L^7)\).
Beyond the cutoff \(\Re w^p\ge c\epsilon |v|^p\), so all polynomial factors, including \(1/\epsilon\), are dominated by the exponential and the tail integral is negligible. This proves the claimed polynomial bound, on both halves by symmetry.

The term \(H''\) itself in (14) has a conditionally better inverse bound: integrate \(e^{ivy}H''(w)\) by parts on each far half-line. The boundary value and the absolute integral of its derivative \(s_t i H'''(w)\) are polynomial in L, since the latter is bounded by \(C(q/|w|^3+\epsilon(1+\log|w|)|w|^{p-3})\). Thus its oscillatory integral is polynomial in L for \(y\ge1\). This avoids an unnecessary absolute integral loss of \(1/\epsilon\) in \(H''\).

It remains to control the sole main pulse \(A_t/P=A_t a_t w^q e^{-w^p}\) in (15). Its second derivative is
\[
 A_t a_t e^{-w^p} w^q D(w),\qquad
 D(w)=(q/w-pw^{p-1})^2-q/w^2-p(p-1)w^{p-2}.
\]
On the positive far half-line write the inverse integrand as \(\mathcal A(v)e^{i\Phi(v)}\), where
\(\Phi(v)=vy-\Im w^p\), \(\mathcal A(v)=A_t a_t w^q D(w)e^{-\Re w^p}\) (the bounded factor \(s_t^2\) is immaterial). We have
\[
 \sup_{v\ge c_3L}|\mathcal A(v)|
 +\int_{c_3L}^\infty|\mathcal A'(v)|\,dv
 \le C L^3.
\]
For clarity, \(|D|\le C\), \(|(w^qD)'|\le C|w|^q(\epsilon/|w|+1/|w|^2)\) by the explicit powers; up to \(\epsilon^{-4}\) their integrated variation apart from the exponential is bounded. The decreasing exponential has total variation at most its initial value \(C L^2/\epsilon\); multiply by \(|A_t|\le C\epsilon L\). The tail beyond the cutoff is again negligible by the positive lower bound on \(\Re w^p\). These observations prove the displayed variation estimate.

For \(y\ge1+\epsilon^\alpha\), the phase derivative satisfies
\[
 \Phi'(v)=y-s_t p\Re w^{p-1}\ge\epsilon^\alpha/2
\]
because \(|w|^{p-1}\le1\) and \(s_t p\le1+C\epsilon L\). Moreover \(\Phi'\) is increasing for \(v\ge c_3 L\) and small epsilon: \(d_v\Re w^{p-1}=s_t(1-p)\Im w^{p-2}<0\) since the argument of w is at most \(\pi-\theta\) and \((2-p)(\pi-\theta)<\pi\). Thus \(1/\Phi'\) has total variation at most \(2\epsilon^{-\alpha}\). Integration by parts with phase \(\Phi\) now gives
\[
 \left|\int_{c_3L}^\infty \mathcal A(v)e^{i\Phi(v)}dv\right|
 \le C L^3\epsilon^{-\alpha}.
\]
The negative far half-line follows by conjugation. This proves (8) from the moderate bound, (14), (15) and the estimates above.

## 5. Transfer of the diagonal positivity

For each fixed epsilon the functions \(k_t\) and their t derivatives are absolutely integrable on the contour \(x_+\): in the far sector the principal derivatives are bounded by constants (depending on epsilon) times \((1+\log|v|)|v|^{p-2}+|v|^{-2}\), and the cut terms decay exponentially; the compact moderate portion is zero-free. These bounds are uniform on the compact t interval for each fixed epsilon. Thus Fourier inversion of \(k_t\) can be differentiated in t under the integral. The inverse is \(K_t(y)=y j_t^{\rm sc}(y)\) by the Laplace transform derivative rule and the zero-free half-plane; equivalently use the absolutely convergent zero-sum formula from the refined lower theorem, with all zeros to the left of the contour. Consequently (8) yields
\[
 |K_\eta(y)-K_0(y)|
 \le C\eta L^{N_0}\epsilon^{-\alpha} e^{x_+ y}.
\]
Divide by \(K_0(y)=y j_0^{\rm sc}(y)\) and use (7):
\[
 \frac{|K_\eta(y)-K_0(y)|}{K_0(y)}
 \le C\eta L^{N_0+1}\epsilon^{-1-\alpha}\frac{e^{\rho y}}y
 =O(\epsilon^{1-\alpha} L^{N_0+2})=o(1)
\]
uniformly for \(1+\epsilon^\alpha\le y\le C_1 L^2\), since \(\rho y\) is bounded. Thus the scaled final density is strictly positive on that interval. As explained in Section 2, the already proved large-time positivity covers the rest, and Section 1 covers the actual time interval \(0<u\le1+\epsilon^\alpha\). Hence \(j_b(u)>0\) for every \(u>0\). By (3) and \(\phi_b(0)=0\), this proves (1).

Letting the fixed \(c<1\) tend to 1 gives the lower leading constant in (2), and the independent upper estimate in the sharp pre-pulse manuscript gives the upper leading constant. Since \(\mathcal B_a\subset\mathcal C_a\), the earlier factor-2 upper bound also gives the stated two-sided CM order.

## 6. Scope and review

The cancellation (9) is an exact entire-function identity from the digamma recurrence; (13) is its separated-cut analogue. These are essential for removing the previous logarithmic lower losses. The early-time estimate (6) uses only a positive renewal term and the elementary truncated stable-jump mean. Independent reviewers should reconstruct the uniform parameter Taylor bound (10), the refined cut remainder (12), the cancellation (13)–(14), and the phase-variation estimate in Section 4. No numerical or CI premise. The subleading global ID terms and the leading CM constant remain open; the earlier sharp local pre-pulse formula does not by itself establish either. No original-problem count increment, and no external novelty certification yet.
