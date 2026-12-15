# Sharp real-zero multiplicity: infinitely many exact triple zeros in both wedges

Agent 81, 2026-12-15. Complete author-level analytic companion, independent review and external priority pending. No new original-problem count. This strengthens the earlier signed-cut bound and resolves its sharpness question. No numerical existence assumption.

Let
\[
E_{a,b}(z)=\sum_{k\ge0}\frac{z^k}{\Gamma(ak+b)},\quad
1<a<2,\ b>0.
\]
Every real zero has multiplicity at most three; triple zeros can occur only in the two open wedges
\[
a-r<b<2-r,\qquad r\in\{0,1\}.
\]
For every fixed pair \((a,b)\) there is at most one triple zero. The triple bound is sharp in **both** wedges: for each \(r=0,1\) and every sufficiently large integer \(n\), there are parameters \(a_n,b_n\) in that wedge and a positive \(t_n\) such that \(-t_n^{a_n}\) is an exact triple zero. The pairs are distinct for distinct \(n\), and \(a_n\to2\) from below (no monotonicity of the selected sequence asserted).

Write \(\delta_n=2-a_n,\ \epsilon_n=b_n-(a_n-r)>0\) and \(K_r=2(r+5)/\pi^2\). The constructed solutions satisfy
\[
\begin{aligned}
\frac{\pi^2}{2}n\delta_n
&=(r+5)\log n-\log\log n+
\log\frac{(2\pi)^{r+4}}{2\Gamma(r+3)K_r}+o(1),\\
\frac{\epsilon_n}{\delta_n}
&\sim \frac{(r+1)(r+2)}{(2\pi n)^2},\\
t_n&=2\pi n+ \begin{cases}\pi,&r=0,\\-\pi/2,&r=1,\end{cases}+o(1).
\end{aligned}
\]
In particular \(\delta_n\sim K_r(\log n)/n\). Under the full Aleroev–Li multiplicity theorem these give actual associated eigenvalues of algebraic multiplicity three.

## 1. Signed-cut identity and upper bound, including the remaining b range

For \(0<b<a+1\), put \(\theta=\pi/a,\ c=\cos\theta<0,\ w=\sin\theta>0,\ F=t^{b-1}E_{a,b}(-t^a)\), and \(G=(a/2)e^{-ct}F\). The pole/cut identity proved in [real-zero-multiplicity-agent81.md](real-zero-multiplicity-agent81.md) is
\[
G(t)=\cos(wt+(1-b)\theta)+H(t),
\quad H(t)=\frac a{2\pi}e^{-ct}\int_0^\infty e^{-ut}
\frac{u^{a-b}(A+B u^a)}{1+2u^a\cos\pi a+u^{2a}}\,du
\]
where \(A=\sin\pi(b-a),\ B=\sin\pi b\). Its proof uses the absolutely convergent Stieltjes representation of \(s^{a-b}/(1+s^a)\), with principal powers and two simple poles; the small-circle contribution vanishes since \(b<a+1\).

The differential operator \(D_t^2+w^2\) annihilates the cosine. Set \(J=G''+w^2G\); the cut density is then multiplied by \(D(u)=(u+c)^2+w^2=1+2cu+u^2>0\). For \(AB\ge0\), \(J\) has strict constant sign; order three is impossible. For \(AB<0\), the cut has unique sign change at \(u_0=(-A/B)^{1/a}\). The derivative of \(e^{(u_0+c)t}J(t)\) has strict fixed sign \(-\operatorname{sign}B\), because the integrand acquires \(-(u-u_0)\), so \(J\) has at most one zero and it is simple. This gives the bound and at most one triple. The sign-changing wedges in the theorem are exactly \(AB<0\) in \(0<b<a+1\).

For completeness there are no real zeros when \(b\ge a+1\). First \(E_{a,1}(-t^a)<1\) for every \(t>0\): on \(0<t\le1\) use the alternating series, whose magnitudes strictly decrease (Gamma is increasing on \([2,\infty)\), \(\Gamma(a+1)>1\)). Its first negative term is larger than the next positive term. For \(t\ge1\) the cut for \(b=1\) is strictly negative. Thus
\[
E_{a,1}(-t^a)<(2/a)e^{ct}\le(2/a)e^c<1.
\]
The last inequality follows from \(\log(2/a)=\log(2\theta/\pi)<2\theta/\pi-1\le\sin(\theta-\pi/2)=-c\) (concavity of sine on \([0,\pi/2]\)). The series identity \(t^a E_{a,a+1}(-t^a)=1-E_{a,1}(-t^a)>0\) gives the boundary \(b=a+1\). For \(b>a+1\) apply the positive Riemann–Liouville integral of order \(b-a-1\) to this boundary function; beta integration of the locally uniformly convergent series gives exactly \(t^{b-1}E_{a,b}(-t^a)>0\). Positive real arguments and zero are already excluded by positive coefficients. This positivity region is classical in substance; not claimed new.

## 2. Solve the unique J-zero relation by varying b at fixed (a,t)

Fix \(r=0\) or 1, \(1<a<2\), \(t>0\), and vary \(b=a-r+\epsilon\) with \(0<\epsilon<\delta=2-a\). Put \(s=a-b+1=r+1-\epsilon>0\) and
\[
M_k=M_k(a,b,t)=\int_0^\infty
\frac{e^{-ut}u^{s+k-1}}{1+2u^a\cos\pi a+u^{2a}}\,du .
\]
All needed moments \(k\ge0\) are finite. Define
\[
R=\frac{M_a+2cM_{a+1}+M_{a+2}}{M_0+2cM_1+M_2}>0 .
\]
This is the expectation of \(u^a\) under the probability measure proportional to \(D(u)e^{-ut}u^{a-b}/(1+2u^a\cos\pi a+u^{2a})\,du\). The condition \(J=0\) is precisely
\[
R=-A/B=\frac{\sin\pi\epsilon}{\sin\pi(\delta-\epsilon)}.
\tag{1}
\]
The right side increases strictly from 0 to infinity as \(\epsilon\) increases: its derivative is \(\pi\sin(\pi\delta)/\sin^2(\pi(\delta-\epsilon))>0\). The left side decreases strictly as \(b\) increases: differentiate the expectation to obtain minus the covariance of \(u^a\) and \(\log u\), strictly negative because both functions are strictly increasing and the measure has positive density. Equivalently use the double-integral covariance identity; domination at zero holds uniformly on compact parameter intervals since \(s>0\), and exponential decay at infinity handles all logs. The endpoint limits of \(R\) are finite and positive because \(s\) stays positive at both ends. Hence (1) determines a unique \(b=b_r(a,t)\) in the wedge, jointly continuous (indeed smooth by the implicit function theorem). At fixed \(a\), increasing \(t\) strictly decreases \(R\) by the same covariance argument with \(u^a,u\); thus \(b_r(a,t)\) decreases strictly in \(t\).

The phase
\[
P(a,t)=wt+(1-b_r(a,t))\theta
\]
is therefore continuous and strictly increasing in \(t\). It is bounded as \(t\downarrow0\) (the wedge bounds on \(b\) suffice), and tends to infinity as \(t\to\infty\). For all sufficiently large phases, there is a unique \(t=t(a,P)>0\), continuous in both arguments. We shall use phase and \(\delta\) as independent rectangle coordinates; equation (1) holds everywhere in that rectangle by construction.

## 3. Uniform cut-vector asymptotics along J=0

Uniformly for \(a\to2-\), \(t\to\infty\) and \(b\) in its wedge, \(s\) ranges over a fixed positive compact interval. For each of the six needed \(k=0,1,2,a,a+1,a+2\),
\[
M_k=t^{-s-k}\{\Gamma(s+k)+O(t^{-a})\}.
\tag{2}
\]
Indeed for \(a\) sufficiently close to 2, \(\cos\pi a>0\), so the denominator \(Q(u)\ge1\), and \(|Q^{-1}-1|\le2u^a+u^{2a}\). Substitute \(y=ut\) and integrate this error against \(e^{-y}y^{s+k-1}\); the resulting Gamma values are uniformly bounded on the indicated compact parameter sets. All constants in (2) may be taken uniform.

It follows that
\[
R=t^{-a}\frac{\Gamma(s+a)}{\Gamma(s)}(1+O(t^{-1})).
\tag{3}
\]
Since \(\sin\pi x=\pi x(1+O(\delta^2))\) uniformly for \(0<x\le\delta\), (1) and (3) imply \(\epsilon/\delta=R(1+o(1))=O(t^{-a})\). Thus \(s\to r+1\) and
\[
B=(-1)^{r+1}\sin\pi(\delta-\epsilon)
=(-1)^{r+1}\pi\delta(1+o(1)).
\tag{4}
\]

Set \(S_k=M_{a+k}-R M_k\), \(k=0,1,2\). The cancellation at \(J=0\) is exact:
\[
S_0+2cS_1+S_2=0.
\tag{5}
\]
Equations (2)–(3) and \(\Gamma(x+1)=x\Gamma(x)\) yield
\[
\begin{aligned}
S_1&=t^{-s-a-1}\{a\Gamma(s+a)+O(t^{-1})\},\\
S_2&=t^{-s-a-2}\{a(2s+a+1)\Gamma(s+a)+O(t^{-1})\}.
\end{aligned}
\tag{6}
\]
The leading coefficient of \(S_1\) is bounded away from zero, so \(S_1>0\) and \(S_2/S_1=O(t^{-1})\) uniformly.

Write \(C=a/(2\pi)\). Although \(b=b_r(a,t)\) is used to evaluate the following vector, the derivative \(H'\) is always the **partial derivative in t with a,b held fixed**, as required for the zero multiplicity. Differentiate the original cut integral at fixed parameters and then apply \(A=-BR\); (5) gives
\[
(H,H'/w)
=C B e^{-ct} S_1
\left(-2c-S_2/S_1,\ -\frac{1-2c^2-c S_2/S_1}{w}\right).
\tag{7}
\]
Thus the vector is nonzero for all sufficiently large \(t\) with \(a\) near 2. Let \(\mathcal R=\sqrt{H^2+(H'/w)^2}\). In the additional regime \(\delta\log t\to0\), (4), (6), and \(s+a+1=r+4-\epsilon-\delta\) imply the uniform asymptotic
\[
\mathcal R=2\Gamma(r+3)\,\delta\,t^{-(r+4)}e^{-ct}(1+o(1)).
\tag{8}
\]
From (7) the argument of \(-H+iH'/w\) tends uniformly to \(\varphi_r=(-1)^r\pi/2\), because \(c\to0,\ w\to1,\ B\) has sign \((-1)^{r+1}\). Choose its continuous real argument \(\psi(a,t)\) near that limit.

## 4. Two-dimensional intermediate value theorem produces exact triple zeros

Fix \(0<\eta<\pi/4\). For large integer \(n\), consider the closed rectangle in \((\delta,\phi)\)
\[
\tfrac12\log(n)/n\le\delta\le2\log(n)/n,\qquad
\varphi_r-\eta\le\phi\le\varphi_r+\eta.
\]
Take \(a=2-\delta\), \(t=t(a,2\pi n+\phi)\), and \(b=b_r(a,t)\). All constructions above are continuous. Since \(w=1+O(\delta^2),\ c=-\pi\delta/4+O(\delta^2)\), and \((1-b)\theta\) is bounded, uniformly throughout this rectangle
\[
t=2\pi n+O(1+n\delta^2)=2\pi n+O(1),\quad
-ct=\tfrac{\pi^2}2 n\delta+o(1).
\]
Also \(\delta\log t\to0\). Substituting (8),
\[
\log\mathcal R=\tfrac{\pi^2}2 n\delta+\log\delta
 -(r+4)\log(2\pi n)+\log(2\Gamma(r+3))+o(1)
\tag{9}
\]
uniformly on the rectangle. On its smaller-\(\delta\) face the coefficient of \(\log n\) is \(\pi^2/4-(r+5)<0\); on the larger-\(\delta\) face it is \(\pi^2-(r+5)>0\). Thus \(\log\mathcal R\) is strictly negative and positive on those faces respectively, for sufficiently large \(n\). By (7), \(\psi\to\varphi_r\) uniformly; hence \(\phi-\psi\) is negative and positive on the lower and upper \(\phi\) faces respectively.

The two-dimensional intermediate value theorem (Poincare–Miranda) applied to \((\log\mathcal R,\phi-\psi)\) gives a point where both vanish. For reference, this follows directly from Brouwer's fixed point theorem: project \(x-f(x)\) coordinatewise to the rectangle; strict opposite-face signs rule out boundary fixed points with a nonzero component of \(f\), and any fixed point has \(f=0\). The signs just proved are uniform and strict, so no numerical approximation or transversality is needed.

At this point \(J=0\) by (1), \(\mathcal R=1\), and \(P=2\pi n+\psi\). Therefore \(\cos P=-H,\ \sin P=H'/w\), so \(G=G'=0\). Since \(J=G''+w^2G\), also \(G''=0\). The simple-zero property of \(J\) from §1 gives \(G'''=J'\ne0\), proving exact order three. The transformation \(z=-t^a\) has nonzero derivative and all prefactors are nonzero, so this is also an exact triple zero of \(E_{a,b}\). The sign of \(G'''\) is \(-\operatorname{sign}B=(-1)^r\). Distinct \(n\) have disjoint phase intervals; a fixed parameter pair has at most one J-zero, proving distinctness.

## 5. Sharp asymptotics

At the selected triple point set \(\log\mathcal R=0\) in (9). The preliminary rectangle bound gives \(\log\delta=-\log n+\log\log n+O(1)\). Consequently \(n\delta/\log n\to K_r\), and substituting \(\log\delta=-\log n+\log\log n+\log K_r+o(1)\) back into (9) gives exactly the three-term deficit formula in the theorem.

Equation (3), together with (1), \(\delta\log t\to0\), \(s\to r+1,\ a\to2\), gives \(\epsilon/\delta\sim\Gamma(r+3)/(\Gamma(r+1)t^2)=(r+1)(r+2)/(2\pi n)^2\). Finally \(P=2\pi n+\varphi_r+o(1)\), \(b\to2-r\), \(\theta\to\pi/2\), and \(n\delta^2=o(1)\) give the stated \(O(1)\) phase offsets of \(t_n\).

This proves sharpness of the uniform bound. It does not assert uniqueness of the solution within each large-n rectangle or global completeness of the triple-parameter loci. Those are possible future improvements. Prior sources to check for exact novelty include Pskhu, *On real zeros of a Mittag-Leffler type function*, Math. Notes 77 (2005), and Popov–Sedletskii's 2011 monograph. A targeted English/Russian search for triple roots and this asymptotic did not locate an exact prior statement; that is not a priority clearance.
