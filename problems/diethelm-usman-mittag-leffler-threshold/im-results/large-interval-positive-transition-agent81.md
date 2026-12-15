# Unique positive-root transition in every sufficiently deep negative-parameter interval

Agent 81, 2026-12-15. Complete author-level analytic companion, extending [Agent114's first-interval and endpoint theorems](https://github.com/FlareZ123/sniper/blob/804d7fa08904657e42795d624b4a3c00dfcdccc6/problems/diethelm-usman-mittag-leffler-threshold/im-results/positive-root-transition-agent114.md) (exact blob a63545a6ce2d203d982d1dbddc01c75fb39ee612). No extra original-problem count. Independent review and priority clearance pending. The proof gives a global classification in the interval parameter, not only local existence or asymptotic sampled evidence.

## Statement

Fix \(1<a<2\), write \(h=a-1\), let \(m\ge1\) be an integer and \(n=2m\). Consider
\[
E_{a,-n+s}(z)=\sum_{k\ge0}\frac{z^k}{\Gamma(ak-n+s)},\qquad 0<s<1.
\]
Let \(U>1\) be the unique solution of
\[
\phi(U)=0,\qquad \phi(u)=\log u-1-1/u.
\]
Thus \(U\approx3.59112\) (the decimal is unnecessary). Define \(u=u(a,s)>0\) for \(0<s<h\) by
\[
u^a=R(a,s):=\frac{\sin\pi(h-s)}{\sin\pi s}
=\sin(\pi h)\cot(\pi s)-\cos(\pi h).
\]
There is a unique \(s_*=s_*(a)\in(0,h)\) with \(u(a,s_*)=U\); explicitly,
\[
\cot(\pi s_*)=\frac{U^a+\cos(\pi h)}{\sin(\pi h)}.
\]
In fact \(s_*<\min(h,1/2)\).

**Theorem.** For every sufficiently large \(m\), throughout \(0<s<1\) there is exactly one transition \(s_m(a)\in(0,h)\): two distinct simple strictly positive roots for \(0<s<s_m(a)\), precisely one double strictly positive root at \(s=s_m(a)\), and no positive roots for \(s>s_m(a)\). The threshold and the double-root time \(t_m(a)>0\) (the root in the argument is \(t_m(a)^a\)) depend real analytically on \(a\); the fold is nondegenerate. All statements, including the sufficiently-large-index cutoff and the little-oh terms below, are uniform for \(a\) in any compact subinterval of \((1,2)\).

Put \(p=a-s\), \(Q_a(v)=1-2v^a\cos(\pi a)+v^{2a}\), and define
\[
\tau(a,s)=\frac{p+(a+1)/2+u/(1+u)-uQ_a'(u)/Q_a(u)}{u},
\]
\[
C(a,s)=
\frac{a^2\sin(\pi s)\sqrt{2\pi}}{\pi}
\frac{u^{p+a+2}}{(1+u)Q_a(u)}
\exp[-(1+u)\tau(a,s)]>0.
\]
Subscript \(*\) means evaluation at \(s=s_*(a)\). Finally write
\[
D(a)=-\left.\partial_s\phi(u(a,s))\right|_{s=s_*}
=\frac{\pi\sin(\pi h)(1+U)}{aU^{a+1}\sin^2(\pi s_*)}>0.
\]
The sharp parameter and double-root time laws are
\[
s_m(a)=s_*(a)-\frac{\frac32\log n-\log C_*}{nD(a)}+o(1/n),
\]
\[
t_m(a)=\frac{n}{U}-\frac{\frac32\log n-\log C_*}{1+U}+\tau_*+o(1),
\qquad n=2m.
\]
In particular the transition tends to a strictly interior limit and its double-root time is asymptotic to \(2m/U\), quite different from the fixed-\(m\) endpoint scaling. No assertion is made for all intermediate \(m,a\); this fills the entire sufficiently-large-\(m\) regime.

## 1. Exact signed-cut and unique critical time

For completeness the signed-cut representation for the positive argument is
\[
G_{n,a,s}(t):=a e^{-t}t^{-n+s-1}E_{a,-n+s}(t^a)
=1+\frac a\pi\int_0^\infty
 e^{-(1+v)t}\frac{v^{n+a-s}}{Q_a(v)}
 [v^a\sin(\pi s)-\sin(\pi(h-s))]\,dv,\quad t>0.
\]
Indeed for \(0<s<1\) the Laplace transform of \(t^{s-1}E_{a,s}(t^a)\), for real Laplace variable \(q>1\), is \(q^{a-s}/(q^a-1)\) by absolutely convergent integrated series. The principal slit plane has exactly one pole, at 1 with residue \(1/a\). The small and large circular arcs for the Cauchy formula for the transform divided by the Cauchy denominator vanish with powers \(a-s+1>0\) and \(-s<0\), respectively. The negative of the upper-bank imaginary part divided by \(\pi\) is
\[
\frac{v^{a-s}}{\pi Q_a(v)}[v^a\sin(\pi s)+\sin(\pi(a-s))].
\]
Since \(\sin(\pi(a-s))=-\sin(\pi(h-s))\), this is the claimed density before differentiation. Its Laplace integral is valid by absolute integration against \(1/(q+v)\) and uniqueness of Laplace transforms. Differentiate \(n=2m\) times in \(t>0\); the entire series with the reciprocal-Gamma recurrence gives \(t^{-n+s-1}E_{a,-n+s}(t^a)\), while the cut picks up \(v^n\) and the pole is unchanged. Every derivative is justified on a compact positive time interval by exponential domination. This verifies the representation including the signs and parameter shift.

For \(h\le s<1\), the bracket is nonnegative and not identically zero, so \(G>0\). For \(0<s<h\), define \(B=1-G\), so
\[
B(t)=\frac a\pi\sin(\pi s)e^{-t}
 \int_0^\infty (R-v^a)e^{-tv}v^{n+p}/Q_a(v)\,dv .
\]
Let
\[
Z(t)=\int_0^\infty e^{-tv}v^{n+p}(1+v)/Q_a(v)\,dv
\]
and let \(\mathbb P_t\) be the probability measure with this normalized density. Put \(M(t)=\mathbb E_t v^a\). Then
\[
 B_t(t)=\frac a\pi\sin(\pi s)e^{-t} Z(t)[M(t)-R].
\]
Direct differentiation gives \(M'(t)=-\operatorname{Cov}_t(v^a,v)<0\): the covariance is half the mean of the product of the differences of two strictly increasing functions of independent draws from a strictly positive continuous density. Also \(M(t)\to0\) as \(t\to\infty\), by the substitution \(v=y/t\) and dominated convergence, and \(M(t)\to\infty\) as \(t\downarrow0\). For the latter, \(Q_a(v)\sim v^{2a}\) at infinity, so the positive weight behaves as \(v^{n+1-a-s}\) with exponent \(>-1\); the denominator mass escapes every bounded interval as \(t\downarrow0\). Consequently there is precisely one critical time \(T_{n}(a,s)>0\), given by \(M(T_n)=R\). It is a strict maximum of \(B\), with \(B_{tt}(T_n)<0\), and is real analytic in the interior parameters by differentiation under the integral and the implicit-function theorem. In particular
\[
H_n(a,s):=B(T_n)>0,\qquad
\begin{cases}
H_n>1 &: \text{two simple roots},\\
H_n=1 &: \text{one exactly double root},\\
H_n<1 &: \text{no roots}.
\end{cases}
\]
Here positivity of \(H_n\) follows directly from the covariance formula below. As \(t\downarrow0\), \(G\to+\infty\) by the positive constant coefficient \(1/\Gamma(-n+s)>0\), and as \(t\to\infty\), \(G\to1\); strict monotonicity on each side of the critical time proves the classification, without a separate multiplicity theorem. The analytic positive factors in the normalization and the locally invertible \(z=t^a\) preserve zero orders.

## 2. A uniform tilted-Gamma estimate

We give details to ensure the saddle-point assertions are uniform and are not an uncontrolled differentiation of a leading asymptotic. For parameters in a compact subset of \(1<a<2,\,0<s<h\), \(u=R^{1/a}\) is bounded above and bounded away from zero. Write \(t=n/u+\xi\) with \(\xi\) in a bounded interval, and substitute \(v=uy\). With
\[
W(y)=\frac{y^p(1+uy)}{Q_a(uy)}e^{-\xi uy},
\]
the measure \(\mathbb P_t\) is a positive tilt by \(W\) of the gamma distribution \(Y_n\) with shape \(n+1\) and rate \(n\), whose density is proportional to \(y^n e^{-ny}\) on \(y>0\). Its exact moments give
\[
\mathbb E(Y_n-1)=1/n,\qquad
\mathbb E(Y_n-1)^2=1/n+2/n^2,\qquad
\mathbb E|Y_n-1|^3=O(n^{-3/2}).
\]
The last estimate follows from the fourth central moment \(O(n^{-2})\) and Cauchy--Schwarz (all moments come from \(\mathbb E Y_n^j=(n+j)!/(n!\,n^j)\) for integers \(j\ge0\)).

For any of the smooth functions \(f\) used below, Taylor expansion of \(Wf\) and \(W\) at 1 and division of the two expected values therefore give, uniformly in the parameters,
\[
\mathbb E_t f(v/u)
=f(1)+\frac{ f'(1)[1+W'(1)/W(1)]+\tfrac12 f''(1)}{n}+o(1/n).
\tag{1}
\]
The same calculation yields
\[
\operatorname{Cov}_t(f(v/u),g(v/u))
=\frac{f'(1)g'(1)}n+o(1/n).
\tag{2}
\]
For explicit tail control in both estimates, on \([1/2,3/2]\) all needed derivatives up to order three of the integrands are uniformly bounded, and \(W(1)\) is bounded away from zero. Outside that interval, any needed \(Wf\), \(Wfg\), \(W\) is bounded by \(C(1+y)^L(1+|\log y|)e^{Cy}\) for some uniform constants, or by this bound times \(y^{-L}\) if required. The function \(\log y-y+1\) is strictly negative away from 1. For all sufficiently large \(n\), factor its exponential weight into one fixed positive power controlling those polynomial/logarithmic/exponential factors at 0 and infinity, and the remaining exponential bounded by \(e^{-c n}\) off \([1/2,3/2]\). Normalization of the gamma weight costs only \(O(\sqrt n)\), by Stirling. This gives exponentially small tail errors, justifying the stated uniform Taylor expansions. Formula (2) also follows by substituting \(fg,f,g\) into (1) and subtracting, since the drift terms cancel.

In particular, at \(t=n/u+\xi\),
\[
M(t)/u^a=1+\frac a n
 \left[p+\frac{a+1}{2}+\frac{u}{1+u}-\frac{uQ_a'(u)}{Q_a(u)}-\xi u\right]+o(1/n).
\]
For any fixed \(\varepsilon>0\), at \(\xi=\tau(a,s)-\varepsilon\) this exceeds 1 for sufficiently large \(n\), uniformly on a compact parameter set; at \(\xi=\tau+\varepsilon\) it is below 1. The strict monotonicity of \(M(t)\) proves
\[
T_n(a,s)=n/u+\tau(a,s)+o(1)
\tag{3}
\]
uniformly. The same tilted estimates apply at this time, since its shift remains bounded. By Stirling and the leading estimate \(\mathbb E W(Y_n)=W(1)+o(1)\),
\[
Z(T_n)=u^{n+p+1}\sqrt{\frac{2\pi}{n}}\,e^{-n-\tau u}
 \frac{1+u}{Q_a(u)}(1+o(1)).
\tag{4}
\]

## 3. Exact covariance at the critical time and the amplitude asymptotic

Write \(\mathbb E=\mathbb E_{T_n}\). At the critical time, \(\mathbb E v^a=R\). Hence exactly
\[
H_n=\frac a\pi\sin(\pi s)e^{-T_n}Z(T_n)
 \big[\mathbb E v^a\,\mathbb E(1+v)^{-1}
       -\mathbb E(v^a(1+v)^{-1})\big].
\tag{5}
\]
The bracket is strictly positive by the independent-copy covariance identity applied to a strictly increasing and a strictly decreasing function. This identity removes the leading cancellation in the signed-cut integral. Apply (2) with \(f(y)=u^a y^a\), \(g(y)=(1+uy)^{-1}\):
\[
-\operatorname{Cov}(v^a,(1+v)^{-1})
=\frac{a u^{a+1}}{n(1+u)^2}(1+o(1)).
\]
Combining (3)--(5) gives the uniform, relative amplitude law
\[
H_n(a,s)=C(a,s)n^{-3/2}e^{n\phi(u(a,s))}(1+o(1)).
\tag{6}
\]
All constants are strictly positive. In particular the prefactor is \(n^{-3/2}\), not the naive \(n^{-1/2}\) obtained by neglecting the critical signed-cut cancellation.

We also need monotonicity, which is not inferred by differentiating (6). Write \(L_s(v)=\sin(\pi(h-s))-\sin(\pi s)v^a\). By stationarity and exact differentiation,
\[
\partial_s H_n
=\frac a\pi e^{-T_n}Z(T_n)\,
\mathbb E\left[\frac{\partial_s L_s(v)-L_s(v)\log v}{1+v}\right].
\]
The expectation tends uniformly, by the tilted estimates (or their leading concentration consequence), to
\[
\frac{\partial_s L_s(u)}{1+u}
=\frac{\sin(\pi s)\,\partial_s R}{1+u}
=-\frac{\pi\sin(\pi h)}{(1+u)\sin(\pi s)}<0 .
\tag{7}
\]
All smoothness and logarithmic tail bounds used here are the same as in Section 2; the limit is bounded strictly away from zero on a compact interior parameter set. Thus \(\partial_s H_n<0\) there for sufficiently large \(n\). This verifies the sign directly. In fact (5) and (7) give the relative derivative
\[
\frac{\partial_s H_n}{H_n}
=n\frac{1+u}{a u^{a+1}}\partial_s R(1+o(1))
=n\partial_s\phi(u)(1+o(1)).
\]
No differentiation of a little-oh term is needed.

## 4. Global exclusion outside the saddle transition neighborhood

For a fixed \(a\), choose \(0<s_L<s_*<s_R<h\). If \(a\) ranges in a compact subinterval of \((1,2)\), choose \(s_L(a),s_R(a)\) by fixing two values \(u_L>U>u_R>0\) of \(u(a,s)\); the resulting middle parameter set is compact and interior. Uniform statements below refer to such a choice.

For all \(0<s\le s_L\), choose a fixed \(v_0\in(U,u_L)\) and test \(t=n/v_0\). The function \(L_s(v_0)\) is strictly positive uniformly even on the closed interval \(0\le s\le s_L\) (at \(s=0\) it equals \(\sin(\pi h)>0\)). Substitution \(v=v_0 y\) in the defining integral for \(B(t)\) and the leading tilted-Gamma estimate with exponent \(p=a-s\) give
\[
B(n/v_0)=\frac a\pi v_0^{p+1}\frac{L_s(v_0)}{Q_a(v_0)}
 \sqrt{\frac{2\pi}{n}}e^{n\phi(v_0)}(1+o(1)).
\]
This holds uniformly on the full closed lower parameter range: no division by \(\sin(\pi s)\) or by \(R\) is used. Because \(\phi(v_0)>0\), this witness is greater than 1 for large \(n\). Thus every \(s\) below the middle neighborhood has two roots.

For all \(s_R\le s<h\), choose \(v_1\in(u_R,U)\). At \(t=n/v_1\) the moment \(M(t)\to v_1^a\) uniformly in this full parameter range by the leading positive tilted-Gamma estimate, including \(s=h\) for the moment integral. Since \(R\le u_R^a<v_1^a\), strict moment monotonicity implies \(T_n>n/v_1\). Bound the signed integral for the maximum by its positive part:
\[
0<H_n\le \frac a\pi\int_0^{u_R}
 \frac{v^{p}}{Q_a(v)}
 \exp\left[n\left(\log v-\frac{1+v}{v_1}\right)\right]\,dv .
\]
Here we used \(0\le L_s(v)\le1\) wherever it is positive, and discarded the negative part. The exponent in parentheses is maximized over all \(v>0\) at \(v=v_1\), with value \(\phi(v_1)<0\). The remaining integral is bounded uniformly because \(p>0\) and \(Q_a\) is bounded below away from zero on the fixed compact integration domain for a compact range of \(a\). Thus \(H_n=O(e^{-c n})<1\). For \(s\ge h\) the cut density already gave strict positivity.

On the middle compact interval \([s_L,s_R]\), (7) proves strict decrease for large \(n\), and the preceding endpoint inequalities give a unique value \(H_n=1\). This proves the claimed classification globally in \(s\), and the arbitrary compact range of \(a\) gives the uniform large-index assertion.

## 5. Sharp laws and the fold

By (6) on the compact middle interval and uniqueness, at the threshold
\[
n\phi(u(a,s_m))=\tfrac32\log n-\log C(a,s_m)+o(1).
\]
The right side is \(O(\log n)\); strict monotonicity of \(\phi(u(a,s))\), with derivative bounded away from zero, implies \(s_m=s_*+O(\log n/n)\). Taylor expansion at \(s_*\) then gives
\[
-nD(a)(s_m-s_*)=\tfrac32\log n-\log C_*+o(1),
\]
since \(n(s_m-s_*)^2=o(1)\). The value of \(D\) follows from \(\phi'(u)=(1+u)/u^2\), \(u_s=R_s/(a u^{a-1})\), and \(R_s=-\pi\sin(\pi h)/\sin^2(\pi s)\).

Equivalently
\[
u(a,s_m)=U+
\frac{\tfrac32\log n-\log C_*}{n\phi'(U)}+o(1/n).
\]
Substitute into (3), again using the squared-error bound, to obtain the asserted \(t_m\) expansion.

At \(s_m,T_n\), we have \(G=G_t=0\), \(G_{tt}=-B_{tt}>0\), \(G_s=-\partial_s H_n>0\) by (7). The Jacobian of \((G,G_t)\) in \((s,t)\) is \(G_sG_{tt}>0\). The real analytic implicit-function theorem gives the analytic threshold and root location in \(a\) wherever the uniform classification holds. For fixed \(a\), analytically set \(s=s_m-\delta^2,\ t=t_m+\delta y\); dividing \(G\) by \(\delta^2\) gives limiting polynomial \(-G_s+\frac12 G_{tt}y^2\) with two simple real roots. A second implicit-function application proves
\[
t_\pm=t_m\pm\sqrt{2G_s/G_{tt}}\sqrt{s_m-s}+O(s_m-s).
\]
The local positive argument map \(z=t^a\) preserves the nondegenerate square-root fold.

## Evidence and scope

The whole argument is analytic. It uses no numerical root enclosure, no assumed zero-count data, and no numerical hypothesis on the prefactor. The signed-cut identity is reconstructed in Section 1. An exploratory floating-point quadrature at a=1.1,1.3,1.5,1.7,1.9 and n=100,1000,10000 agreed with the critical shift and log-amplitude constant, but is not part of the proof and no formal verification of analytic integration is claimed.

The Pskhu 2005 real-zero region paper (DOI 10.4213/mzm2520) and the Popov--Sedletskii nonasymptotic root literature remain relevant priority checks. Agent114's complementary m=1 and fixed-m endpoint results give no large-m theorem. This completes the large-index regime, but does not yet prove uniqueness for every finite intermediate m and a. No additional original-problem count or internal Verified status is asserted.
