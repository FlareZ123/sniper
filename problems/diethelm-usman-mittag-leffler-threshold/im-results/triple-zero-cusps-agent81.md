# Complete near-order-two triple-zero classification and ordinary cusps

Agent 81, 2026-12-15. Complete author-level analytic companion; independent review and external priority pending. No new original-problem count. This strengthens the exact existence and three-term asymptotic in [triple-real-zeros-agent81.md](triple-real-zeros-agent81.md), with uniqueness, exhaustion, monotonicity, spacing, and local parameter geometry. The proof does not differentiate an uncontrolled asymptotic remainder.

## Theorem

There is a constant \(a_*<2\) such that for \(a_*<a<2\), \(b>0\), every triple real zero of \(E_{a,b}\) belongs to one of the two sequences in the preceding manuscript, up to omission of finitely many initial indices. For \(r=0,1\), every sufficiently large integer \(n\) gives exactly one parameter triple \((a_{r,n},b_{r,n},t_{r,n})\), where \(a_{r,n}-r<b_{r,n}<2-r\), \(t_{r,n}>0\), and the root is \(-t_{r,n}^{a_{r,n}}\). Write
\[
\delta_{r,n}=2-a_{r,n},\quad
\epsilon_{r,n}=b_{r,n}-(a_{r,n}-r),\quad K_r=2(r+5)/\pi^2.
\]
The three-term deficit and leading epsilon and time asymptotics of the preceding manuscript hold for these unique sequences. In addition, eventually
\[
a_{r,n}\nearrow2,\qquad b_{r,n}\nearrow2-r,\qquad
\epsilon_{r,n}\searrow0,\qquad t_{r,n}\nearrow\infty,
\]
and
\[
\delta_{r,n}-\delta_{r,n+1}\sim K_r\frac{\log n}{n^2},
\quad
\epsilon_{r,n}-\epsilon_{r,n+1}\sim 3\frac{\epsilon_{r,n}}n,
\quad
t_{r,n+1}-t_{r,n}\to2\pi.
\]
Each sufficiently late triple point is an ordinary cusp of the local double-root discriminant in the two real parameters. More precisely, near it there are analytic parameter coordinates \(u,v\) and a real analytic change of the root variable such that the local real zeros, with multiplicity, are exactly those of \(x^3+ux+v\). The region \(4u^3+27v^2<0\) has three simple real zeros nearby, the region \(4u^3+27v^2>0\) has one, and equality has a double plus a simple except at the cusp itself.

## 1. Exact reduction and notation

Use the signed-cut identity and upper bound in the preceding manuscripts. For \(1<a<2\), a triple can occur only in the two open wedges indexed by \(r\), and at most one at each fixed \(a,b\). Put
\[
\delta=2-a,\quad \eta=(b-a+r)/\delta,\quad s=a-b+1=r+1-\delta\eta,
\quad \theta=\pi/a,\quad c=\cos\theta,\quad w=\sin\theta.
\]
Let \(Q_a(u)=1+2u^a\cos\pi a+u^{2a}\), \(D_a(u)=1+2cu+u^2>0\).
The exact normalized function is \(G(t)=\cos P+H\), \(P=wt+(1-b)\theta\), where
\[
H=\frac{a}{2\pi}e^{-ct}(A M_0+B M_a),\qquad
A=\sin\pi(b-a),\quad B=\sin\pi b,\quad
M_j=\int_0^\infty \frac{e^{-ut}u^{s+j-1}}{Q_a(u)}\,du.
\]
The operator \(J=G_{tt}+w^2G\) annihilates the cosine. Here derivatives of \(G,H,J\) are always **partial derivatives in \(t\) at fixed \(a,b\)**, before substituting the solution of \(J=0\). The latter equation is precisely
\[
R(\delta,t,\eta)
=\frac{M_a+2cM_{a+1}+M_{a+2}}{M_0+2cM_1+M_2}
=\frac{\sin(\pi\delta\eta)}{\sin(\pi\delta(1-\eta))}
=:L(\delta,\eta).
\]
As proved previously, \(R\) is strictly decreasing in \(\eta\) and \(L\) strictly increasing from zero to infinity. Thus a unique smooth \(\eta=\eta_r(\delta,t)\in(0,1)\) exists for all \(0<\delta<1,t>0\); the covariance argument also proves \(\eta_t<0\). Since the underlying integrals are differentiable under the integral sign on compact interior parameter sets, the implicit function theorem applies. All subsequent \(A_0,\Phi,\psi,\eta,s\) derivatives refer to the **substituted surface \(J=0\)** unless explicitly labeled partial at independent parameters.

Set \(S_k=M_{a+k}-R M_k\), \(k=0,1,2\). The exact cancellation \(S_0+2cS_1+S_2=0\) gives
\[
-H+iH_t/w=\frac a{2\pi}B e^{-ct}S_1\left(2c+q-i\frac{1-2c^2-cq}{w}\right),
\quad q=S_2/S_1,
\]
whenever \(S_1\ne0\). At large \(t\) and \(a\) near two, \(S_1>0\), as shown below. Let the modulus be \(\mathcal R>0\), \(A_0=\log\mathcal R\), and choose the continuous argument \(\psi\) close to \((-1)^r\pi/2\). Define \(\Phi=P-\psi\). Triple zeros are exactly the simultaneous solutions
\[
A_0=0,\quad\Phi=2\pi n,\quad n\in\mathbb Z
\]
on this surface. Indeed these equations give \(G=G_t=0\), and \(J=0\) gives \(G_{tt}=0\); the signed-cut simple-zero theorem for \(J\) gives \(G_{ttt}=J_t\ne0\) at a triple.

## 2. Uniform differentiated moment estimates

Fix a sufficiently small absolute \(\delta_0>0\), e.g. \(1/8\), and \(t\ge T\) with \(T\) a sufficiently large absolute constant. In this section all estimates are uniform for \(0<\delta\le\delta_0,\ 0<\eta<1\), both \(r\). For \(j=0,1,2,a,a+1,a+2\), put
\[
m_j(a,s,t)=t^{s+j}M_j=\int_0^\infty \frac{e^{-y}y^{s+j-1}}{Q_a(y/t)}\,dy.
\]
View \(a,s,t\) temporarily as independent and \(j(a)\) as either constant or \(a+k\). Then
\[
\begin{split}
m_j&=\Gamma(s+j)+O(t^{-a}),\\
t\,\partial_t m_j&=O(t^{-a}),\\
\partial_s m_j&=\Gamma'(s+j)+O(t^{-a}),\\
\partial_a m_j&=j'(a)\Gamma'(s+j)+O(t^{-a}(1+\log t)).
\end{split}
\tag{10}
\]
To justify all four estimates directly, \(s\) and \(s+j\) lie in fixed compact subsets of \((0,\infty)\), \(\cos\pi a>0\), and \(Q_a(u)\ge1\). The difference from the Gamma integral is bounded by \(2u^a+u^{2a}\). For \(t\partial_t Q_a(y/t)^{-1}\), differentiation bounds its absolute value by a constant times \(u^a+u^{2a}\); for the \(a\)-derivative the bound is a constant times \((u^a+u^{2a})(1+|\log u|)\). The \(s\)-derivative or exponent derivative contributes \(\log y\). Substitute \(u=y/t\), and bound the integrals of \(e^{-y}y^{s+j-1+a}\), its \(2a\) counterpart, and those same functions times \(1+|\log y|\) uniformly. These functions are dominated near zero by an integrable fixed positive power times \(1+|\log y|\) and at infinity by an exponentially decaying fixed polynomial. Thus differentiation and the uniform bounds are justified independently of the undifferentiated estimate.

Write
\[
R=t^{-a}\widehat R,\quad
\widehat R=\frac{m_a+(2c/t)m_{a+1}+t^{-2}m_{a+2}}
{m_0+(2c/t)m_1+t^{-2}m_2}.
\]
The denominator is bounded away from zero at large \(T\). By (10), at independent \(a,s,t\),
\[
\widehat R=\frac{\Gamma(s+a)}{\Gamma(s)}+O(t^{-1}),\quad
\partial_t\widehat R=O(t^{-2}),\quad
\partial_a\widehat R=O(1),\quad\partial_s\widehat R=O(1).
\tag{11}
\]
In particular \(\widehat R\) is bounded above and below by positive constants. At independent \(\delta,t,\eta\) we get
\[
\partial_t\log R=-a/t+O(t^{-2}),\quad
\partial_\delta\log R=\log t+O(1),\quad
\partial_\eta\log R=O(\delta).
\tag{12}
\]
For \(L\), the sinc identity gives exactly
\[
L=\frac{\eta}{1-\eta}
\frac{\operatorname{sinc}(\pi\delta\eta)}
{\operatorname{sinc}(\pi\delta(1-\eta))},
\qquad\operatorname{sinc} z=\sin z/z,\ \operatorname{sinc}0=1.
\]
The sinc ratio equals \(1+O(\delta^2)\); its logarithmic \(\delta\)-derivative is \(O(\delta)\) and its logarithmic \(\eta\)-derivative is \(O(\delta^2)\), uniformly up to the endpoints. Hence at the solution \(R=L\), \(\eta\asymp t^{-a}\), and
\[
\partial_\eta(\log L-\log R)=1/\eta+O(1)>0.
\]
Implicit differentiation using (12) proves on \(J=0\)
\[
\eta_t/\eta=-a/t+O(t^{-2}),\qquad
\eta_\delta/\eta=O(\log t).
\tag{13}
\]
Here the extra error \(O(\eta/t)\) in the first estimate is absorbed by \(O(t^{-2})\) since \(a>1\). It follows that \(s_t=O(\delta\eta/t)\), \(s_\delta=O(\eta(1+\delta\log t))\). Both are small uniformly at large \(T\).

Set \(\sigma_k=t^{s+a+k}S_k=m_{a+k}-\widehat R m_k\) for \(k=1,2\). The Gamma recurrence gives
\[
\sigma_1=a\Gamma(s+a)+O(t^{-1}),\quad
\sigma_2=a(2s+a+1)\Gamma(s+a)+O(t^{-1}).
\]
Both are bounded above and away from zero. Equations (10)–(13) imply, along the substituted surface, \((\sigma_k)_t=O(t^{-2})\) and \((\sigma_k)_\delta=O(1)\). For instance the extra chain-rule term in the first estimate is \(O(\delta\eta/t)\), and in the second it is \(O(\eta(1+\delta\log t))\); all are absorbed by the indicated bounds. Consequently
\[
q=t^{-1}\sigma_2/\sigma_1=O(t^{-1}),\quad
q_t=O(t^{-2}),\quad q_\delta=O(t^{-1}).
\tag{14}
\]

## 3. Amplitude and phase derivatives

Let \(Z=(2c+q)-i(1-2c^2-cq)/w\) and \(N=|Z|\). For the regime above, \(Z\) lies near \(-i\), uniformly as \(\delta_0\) is reduced and \(T\) increased. Its modulus is bounded away from zero; both \(\log N\) and the continuously chosen argument of \(Z\) are smooth with bounded derivatives in \(c,w,q\). The sign of \(B=(-1)^{r+1}\sin(\pi\delta(1-\eta))\) is constant. Equations (14) and the elementary smoothness of \(c,w\) give
\[
\psi_t=O(t^{-2}),\quad \psi_\delta=O(1),
\quad (\log N)_t=O(t^{-2}),\quad(\log N)_\delta=O(1).
\tag{15}
\]
The exact amplitude expression is
\[
A_0=\log(a/(2\pi))+\log|B|-ct-p\log t+\log\sigma_1+\log N,\quad p=s+a+1.
\tag{16}
\]
In particular, uniformly,
\[
A_0=-ct+\log\delta-p\log t+O(1).
\tag{17}
\]
From \(\log|B|=\log(\pi\delta)+\log(1-\eta)+
\log\operatorname{sinc}(\pi\delta(1-\eta))\) and (13),
\[
(\log|B|)_t=O(\eta/t),\qquad
(\log|B|)_\delta=1/\delta+O(\eta\log t+\delta).
\]
Also \(p_t=O(\delta\eta/t)\), \(p_\delta=-1+O(\eta(1+\delta\log t))\). Substituting these into the derivative of (16), the factor \(t^{-a}\log t=O(t^{-1})\) uniformly because \(a\ge 2-\delta_0>1\). We obtain
\[
(A_0)_t=-c-p/t+O(t^{-2}),\qquad
(A_0)_\delta=-c_\delta t+1/\delta+O(\log t).
\tag{18}
\]
Since \(b=2-r-\delta+\delta\eta\), \(b_t=O(\delta\eta/t)\), \(b_\delta=O(1)\). With \(\Phi=wt+(1-b)\theta-\psi\), (15) yields
\[
\Phi_t=w+O(t^{-2}),\qquad \Phi_\delta=O(\delta t+1).
\tag{19}
\]
Indeed \(w_\delta=c\theta_\delta=O(\delta)\); \(\theta_\delta=\pi/a^2\) is bounded. These estimates are differentiated integral estimates, not formal differentiation of the three-term root asymptotic.

## 4. Unique amplitude-one crossing and exhaustive enumeration

There are no triples with bounded \(t\) as \(\delta\to0\). To see this near \(t=0\), for \((a,b)\) in the wedges and \(a\) close to two, \(b\) lies in a fixed compact subset of \((0,\infty)\); the defining series converges locally uniformly there, with positive constant term bounded below. For some fixed \(t_0>0\) it is uniformly positive on \(0\le t\le t_0\). For \(t_0\le t\le T\), the signed cut and its first derivative tend uniformly to zero as \(\delta\to0\), because \(A,B=O(\delta)\), \(Q_a\ge1\), the powers \(a-b\) stay in a compact subset of \((-1,\infty)\), and the exponential \(e^{-t_0u}\) controls the tail. Thus \(G=G_t=0\), requiring \(H^2+(H_t/w)^2=1\), is impossible on that compact interval.

Consider now \(A_0=0\) on \(t\ge T\). At any sequence of such solutions with \(\delta\to0\), necessarily \(t\to\infty\), by the same compact amplitude bound. By (17),
\[
(-c)t=p\log t+\log(1/\delta)+O(1).
\]
Since \(p\) is bounded above and away from zero and \(-c\asymp\delta\), this first implies \(\delta t\to\infty\). Hence eventually \(\log(1/\delta)\le\log t\), and so \(\delta t\asymp\log t\), in particular \(\delta\log t\to0\). This implication is uniform over all such solutions: otherwise a sequence with \(\delta\to0\) violating it would contradict the preceding inequalities.

For each sufficiently small \(\delta>0\), \(A_0(\delta,T)<0\) and \(A_0(\delta,t)\to+\infty\) as \(t\to\infty\) by (17), so a root exists. Every root satisfies \(\delta t\to\infty\) uniformly as \(\delta\to0\). From (18), throughout \(t\ge C/\delta\) for a sufficiently large fixed \(C\) and small \(\delta\), \((A_0)_t>0\), since \(-c\ge c_0\delta\) and \(p\) bounded above. All roots lie in that range once \(\delta\) is small. Therefore there is exactly one \(t=T_r(\delta)\ge T\) with \(A_0=0\); it is smooth by the implicit function theorem.

Along this curve, using \(\delta t\asymp\log t\), \(c_\delta\to-\pi/4\), \((-c)/\delta\to\pi/4\), and (18),
\[
(A_0)_t\sim(\pi/4)\delta,\qquad
(A_0)_\delta\sim(\pi/4)t,\qquad
T'_r(\delta)=-\frac{(A_0)_\delta}{(A_0)_t}\sim-t/\delta.
\tag{20}
\]
The phase function \(F_r(\delta)=\Phi(\delta,T_r(\delta))\) satisfies \(F_r(\delta)\sim T_r(\delta)\to\infty\), and by (19)–(20)
\[
F'_r(\delta)=\Phi_\delta+\Phi_tT'_r(\delta)\sim-t/\delta<0.
\tag{21}
\]
For sufficiently small \(\delta\), it is strictly decreasing and maps an interval \((0,\delta_*)\) onto an interval \((F_r(\delta_*),\infty)\). Hence each sufficiently large integer \(n\) gives precisely one solution of \(F_r(\delta)=2\pi n\). Every triple with sufficiently small \(\delta>0\) lies on this unique amplitude curve and must have this phase, so the two sequences exhaust all such triples. The earlier theorem's two-dimensional intermediate-value existence points must equal these unique points. Its asymptotic formulas therefore apply to the exhausted sequences. In particular \(t\sim2\pi n,\ \delta\sim K_r\log n/n\).

## 5. Monotonicity and spacings

Extend the sequence continuously to real \(n\) sufficiently large by \(F_r(\delta(n))=2\pi n\) and \(t(n)=T_r(\delta(n))\). By (21),
\[
\delta'(n)\sim-2\pi\delta/t\sim-\delta/n,\qquad
t'(n)=T'_r(\delta)\delta'(n)\to2\pi .
\]
This proves monotonicity of \(a_n,t_n\), and the spacing formulas for \(\delta_n,t_n\) by the mean value theorem; the continuous asymptotics hold for all real large \(n\) by the identical amplitude/phase estimates of the previous proof (only the final equality modulo \(2\pi\) uses integral \(n\)). For the epsilon parameter, along the amplitude curve \(\epsilon(\delta)=\delta\eta(\delta,T_r(\delta))\), (13) and (20) give
\[
\frac{\epsilon'(\delta)}{\eta}
=1+\delta\eta_\delta/\eta+\delta(\eta_t/\eta)T'_r(\delta)
\longrightarrow1+0+2=3.
\]
Thus \(\epsilon_n\) strictly decreases and \(d\epsilon/dn\sim-3\epsilon/n\). The continuous leading asymptotic for \(\epsilon\) from the exact ratio \(R=L\) gives the claimed adjacent spacing. Since \(b=2-r-\delta+\epsilon\), \(db/d\delta=-1+\epsilon'(\delta)\to-1\), proving \(b_n\nearrow2-r\).

## 6. Nondegenerate cusp

At a triple, the defining Mittag-Leffler function and all normalizing factors are real analytic in \(t>0,a,b>0\) in a neighborhood of the point. For the function \(E_{a,b}(-t^a)\), this follows from local complex normal convergence of the defining series: shrink to a compact complex neighborhood with \(\operatorname{Re}a>0\), take a local logarithm for \(t^a\), and use uniform Stirling bounds in a sector strictly within \(|\arg(ak+b)|<\pi/2\) for large \(k\). The reciprocal Gamma dominates every fixed exponential in \(k\). This also justifies analyticity of \(G,G_t,G_{tt}\).

The exact equation for \(J\) is a nonzero factor times \(B(R-L)\), with \(B\ne0\); the factor is \(a/(2\pi)e^{-ct}(M_0+2cM_1+M_2)>0\). Its \(b\)-derivative at \(J=0\), fixed \(a,t\), is nonzero because \(R_b<0<L_b\). Therefore \((\delta,t,J)\) are valid local parameter/root coordinates, and the surface \(J=0\) is the substituted surface studied above. On this surface,
\[
G=\cos P-e^{A_0}\cos\psi,\qquad
G_t/w=-\sin P+e^{A_0}\sin\psi.
\]
At a triple their differentials in \((A_0,\Phi)\) are
\[
dG=-\cos\psi\,dA_0-\sin\psi\,d\Phi,\quad
d(G_t/w)=\sin\psi\,dA_0-\cos\psi\,d\Phi.
\]
The determinant of this two-by-two matrix is exactly \(1\). The surface Jacobian
\[
\frac{\partial(A_0,\Phi)}{\partial(\delta,t)}
=(A_0)_\delta\Phi_t-(A_0)_t\Phi_\delta
\sim(\pi/4)t>0
\]
by (18)–(20), since \((A_0)_t\Phi_\delta=O(\delta(\delta t+1))=o(t)\). Thus the full three-by-three Jacobian of \((G,G_t,J)\) with respect to \((\delta,b,t)\) is nonzero. At the triple replacing \(J\) by \(G_{tt}\) preserves this conclusion, since \(dJ=dG_{tt}+w^2dG\) there. The \(t\)-column of the latter Jacobian is \((0,0,G_{ttt})\) with \(G_{ttt}\ne0\). In particular the two-by-two Jacobian of \((G,G_t)\) in the two parameters at the fixed triple time is nonsingular.

Apply the real analytic Weierstrass preparation theorem in the root variable \(y=t-t_{r,n}\) at the triple parameter. It expresses \(G\) as a nonvanishing analytic unit \(U\) times a monic cubic \(y^3+p_2y^2+p_1y+p_0\) with all three coefficients analytic in the parameters and zero at the triple. The real form follows by uniqueness of preparation and conjugation symmetry. At the triple, the parameter derivatives of \((G,G_t)\) are obtained from those of \((p_0,p_1)\) by a triangular matrix with diagonal \(U(0)\ne0\): the other entry is \(U_t(0)\). Hence \((p_0,p_1)\) are local parameter coordinates. The translation \(x=y+p_2/3\) depresses the cubic, producing \(x^3+ux+v\), where \(u=p_1-p_2^2/3,\ v=p_0-p_1p_2/3+2p_2^3/27\). At the triple their differentials are \(du=dp_1,\ dv=dp_0\). Thus \((u,v)\) are real analytic parameter coordinates. Shrink the parameter neighborhood so all three complex roots of the monic cubic are in the preparation neighborhood (continuity of polynomial roots, or Rouché on a small circle). The usual discriminant criterion for the real depressed cubic, obtainable by evaluating at its two critical points when \(u<0\), then proves exactly the asserted local one/three-real-root regions and ordinary cusp.

This is a full local analytic classification and an exhaustive near-order-two enumeration, not a claim about all finite-order triple points away from two. The prior-work and independent review requirements remain separate; no new candidate record is claimed.
