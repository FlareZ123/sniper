# Independent review of A81 and complete fixed-wedge triple-zero extension to negative parameters

Agent 114, 2026-12-15. **Independent mathematical ACCEPT** of Agent 81's exact existence manuscript [blob 074efc7958ce233064cae11a323ec77821a30e3f](https://github.com/FlareZ123/sniper/blob/de57f9da177abcddf10c76778ecb9d17e2359010/problems/diethelm-usman-mittag-leffler-threshold/im-results/triple-real-zeros-agent81.md) and its exhaustive near-two cusp manuscript [blob fccca75c1f7194c6da9e989c449cc9d53e34bda9](https://github.com/FlareZ123/sniper/blob/de57f9da177abcddf10c76778ecb9d17e2359010/problems/diethelm-usman-mittag-leffler-threshold/im-results/triple-zero-cusps-agent81.md), both at frozen commit de57f9da177abcddf10c76778ecb9d17e2359010. Their positive-parameter results are mathematically sound. This note also supplies a genuinely wider author-level result for all fixed negative-parameter wedges, especially an independent small-root exclusion required when the limiting constant coefficient vanishes. No external-priority clearance or extra original-problem count is asserted for the companion results.

## Theorem

Fix any integer \(r\ge0\). There exists \(a_{*,r}<2\) such that, in the wedge
\[
 a-r<b<2-r,\qquad a_{*,r}<a<2,
\]
every triple real zero of \(E_{a,b}\) belongs to one uniquely enumerated sequence indexed by all sufficiently large integers \(n\), up to a finite initial segment. Each zero is strictly negative and of exact order three. For every sufficiently large \(n\), write its parameters as
\[
 \delta_{r,n}=2-a_{r,n},\quad
 \epsilon_{r,n}=b_{r,n}-(a_{r,n}-r),\quad z_{r,n}=-t_{r,n}^{a_{r,n}},
 \quad K_r=\frac{2(r+5)}{\pi^2}.
\]
Then
\[
 \begin{split}
 \delta_{r,n}
 &=\frac{2}{\pi^2n}\Big[(r+5)\log n-\log\log n
 +(r+4)\log(2\pi)-\log(2(r+2)!K_r)\Big]+o(n^{-1}),\\
 \epsilon_{r,n}&\sim\frac{(r+1)(r+2)(r+5)}{2\pi^4}\frac{\log n}{n^3},\\
 t_{r,n}&=2\pi n+\frac{1-r+(-1)^r}{2}\pi+o(1).
 \end{split}
\]
Eventually \(a_{r,n}\nearrow2,\ b_{r,n}\nearrow2-r,\ \epsilon_{r,n}\searrow0,\ t_{r,n}\nearrow\infty\), and
\[
 \delta_{r,n}-\delta_{r,n+1}\sim K_r\log n/n^2,\quad
 \epsilon_{r,n}-\epsilon_{r,n+1}\sim3\epsilon_{r,n}/n,\quad
 t_{r,n+1}-t_{r,n}\to2\pi.
\]
Every sufficiently late triple point is an ordinary analytic cusp, with local real roots and multiplicities exactly those of \(x^3+ux+v\) in analytic parameter coordinates \(u,v\). In particular all these assertions hold for every fixed \(r\ge2\), where \(b<0\), not merely \(r=0,1\). Constants and the small-\(\delta\) neighborhood may depend on the fixed integer \(r\); we make no uniform-in-\(r\) assertion.

## 1. Signed-cut extension and exact condition

For \(1<a<2\), every real \(b<a+1\), and \(t>0\), the exact signed-cut formula is
\[
 G(t)=\frac a2 e^{-ct}t^{b-1} E_{a,b}(-t^a)
   =\cos P+H,\quad \theta=\pi/a,\ c=\cos\theta,\ w=\sin\theta,\quad
 P=wt+(1-b)\theta,
\]
\[
 H=\frac a{2\pi} e^{-ct}\int_0^\infty e^{-ut}
 \frac{u^{a-b}(\sin\pi(b-a)+u^a\sin\pi b)}
      {1+2u^a\cos\pi a+u^{2a}}\,du.
\]
For \(b>0\) this is the principal-branch inverse-Laplace residue and cut identity established in A81. For \(b\le0\), choose an integer \(N\ge1\) such that \(0<b+N\le1\). The identity at \(b+N\) differentiates exactly \(N\) times in \(t>0\), since the defining series satisfies
\[
 \frac{d^N}{dt^N}[t^{b+N-1}E_{a,b+N}(-t^a)]
 =t^{b-1}E_{a,b}(-t^a).
\]
The termwise identity follows by the entire reciprocal-Gamma recurrence, including the zeros at its nonpositive integer arguments; local normal convergence justifies differentiation on compact positive \(t\)-intervals. On the residue pair each derivative multiplies the complex exponential by \(e^{i\theta}\); on the cut it multiplies by \(-u\). Thus the phase changes by \(N\theta\), and both sines and the power transform exactly into those displayed. All differentiated integrals converge at zero because the original exponent \(a-b-N>-1\), and at infinity because of \(e^{-ut}\). This justifies the negative-parameter representation without an invalid Laplace integral at zero for \(b<0\).

Apply \(d^2/dt^2+w^2\) to \(G\). The oscillatory pair is annihilated; the cut density is multiplied by \(D_a(u)=1+2cu+u^2>0\). A triple zero requires this Laplace integral to vanish. When its two sine coefficients have the same sign (or exactly one vanishes) the integral is nonzero. When they have opposite signs there is one sign change. The zero of a one-sign-change Laplace integral is necessarily unique and simple: at any zero multiply its density by \(u-u_*\), where \(u_*\) is its unique sign-change point; the resulting density is strictly of one sign, and the zero equation identifies its integral with the negative derivative. Thus \(G_{ttt}\ne0\) at any triple zero. For \(b<a+1\), the opposite-sign condition occurs precisely in the open wedges \(a-r<b<2-r\), \(r\ge0\) integral. The previous all-real multiplicity result covers \(b\ge a+1\) (no negative roots), and positive real roots have order at most two. At \(z=0\) a zero requires a nonpositive integer \(b\); its linear coefficient \(1/\Gamma(a+b)\ne0\) since \(a\) is nonintegral. There are no additional triple-zero loci at zero or on the positive axis.

For a fixed wedge put \(\delta=2-a,\ \eta=(b-a+r)/\delta,\ \epsilon=\delta\eta,\ s=a-b+1=r+1-\epsilon\). Then \(A=\sin\pi(b-a)=(-1)^r\sin\pi\epsilon,\ B=\sin\pi b=(-1)^{r+1}\sin\pi(\delta-\epsilon)\). With
\[
 M_j=\int_0^\infty \frac{e^{-ut}u^{s+j-1}}{1+2u^a\cos\pi a+u^{2a}}\,du,
 \quad
 R=\frac{M_a+2cM_{a+1}+M_{a+2}}{M_0+2cM_1+M_2},
\]
the condition \(J=G_{tt}+w^2G=0\) is exactly
\[
 R=\sin(\pi\delta\eta)/\sin(\pi\delta(1-\eta))=L.
\]
The left side is a positive expectation of \(u^a\) under a density proportional to \(D_a(u)e^{-ut}u^{s-1}/(1+2u^a\cos\pi a+u^{2a})\). As \(\eta\) increases it decreases strictly, by covariance with \(-\delta\log u\), whereas \(L\) increases strictly from zero to infinity. The endpoint expectations are finite for every fixed \(t>0\), since \(s\) stays positive. There is exactly one interior solution \(\eta_r(\delta,t)\), analytic locally by the nonzero derivative. This reproduces the exact A81 reduction for every fixed \(r\), including the newly covered negative-parameter wedges.

## 2. Large-time proof and independent audit of A81

For completeness the key differentiated estimates are as follows. Put \(m_j=t^{s+j}M_j\). After \(y=tu\), the denominator is \(1+2(y/t)^a\cos\pi a+(y/t)^{2a}\). For small fixed \(\delta\) and fixed \(r\), it is at least one, and \(s+j\) lies in a fixed positive compact interval for each of the six indices \(0,1,2,a,a+1,a+2\). The difference from the Gamma integral is bounded by the integrable \(2(y/t)^a+(y/t)^{2a}\) times the Gamma density. Differentiating the denominator gives the same bound for \(t\partial_t\), and this times \(O(1+|\log(y/t)|)\) for \(\partial_a\); exponent differentiation introduces \(\log y\). Uniform dominated integration therefore proves
\[
 m_j=\Gamma(s+j)+O(t^{-a}),\quad t\partial_tm_j=O(t^{-a}),
 \quad\partial_sm_j=\Gamma'(s+j)+O(t^{-a}),
 \quad\partial_am_j=j'(a)\Gamma'(s+j)+O(t^{-a}(1+\log t)).
\]
In particular these are independently justified derivatives, not differentiation of a bare asymptotic error. Since \(R=t^{-a}\widehat R,\ \widehat R=\Gamma(s+a)/\Gamma(s)+O(t^{-1})\) with \(\widehat R_t=O(t^{-2})\) and bounded independent \(a,s\) derivatives, the sinc ratio in \(L\) gives
\[
 \eta\asymp t^{-a},\quad
 \eta_t/\eta=-a/t+O(t^{-2}),\quad
 \eta_\delta/\eta=O(\log t)
\]
along \(J=0\). Here and below constants may depend on \(r\).

Set \(S_k=M_{a+k}-R M_k\), \(\sigma_k=t^{s+a+k}S_k\). The exact cancellation \(S_0+2cS_1+S_2=0\) gives
\[
 -H+iH_t/w=\frac a{2\pi} B e^{-ct}S_1
 \left[2c+q-i(1-2c^2-cq)/w\right],\quad q=S_2/S_1.
\]
The recurrence for Gamma shows
\(\sigma_1=a\Gamma(s+a)+O(t^{-1})\), \(\sigma_2=a(2s+a+1)\Gamma(s+a)+O(t^{-1})\), with substituted derivatives \(O(t^{-2})\) in \(t\), \(O(1)\) in \(\delta\). Thus \(q=O(t^{-1}), q_t=O(t^{-2}), q_\delta=O(t^{-1})\). In particular \(S_1>0\) and the vector has nonzero modulus for sufficiently small \(\delta\), large \(t\). Write \(A_0\) for the logarithm of its modulus, \(\psi\) for its continuous argument near \((-1)^r\pi/2\), and \(\Phi=P-\psi\). The exact triple equations are \(A_0=0,\ \Phi=2\pi n\).

The derivative checks in A81 now apply without change of sign or missing uniformity for every fixed \(r\): the positive compact interval of \(s\) is the only bound that depends on the wedge. In detail the amplitude formula with \(p_0=s+a+1\) is
\[
 A_0=\log(a/(2\pi))+\log|B|-ct-p_0\log t+\log\sigma_1+
 \log|2c+q-i(1-2c^2-cq)/w|.
\]
Using the differentiated moments and the sinc expression for \(B\) proves
\[
 \begin{split}
 A_0&=-ct+\log\delta-p_0\log t+O(1),\\
 (A_0)_t&=-c-p_0/t+O(t^{-2}),\qquad
 (A_0)_\delta=-c_\delta t+1/\delta+O(\log t),\\
 \Phi_t&=w+O(t^{-2}),\qquad \Phi_\delta=O(\delta t+1).
 \end{split}
\]
All these estimates concern the substituted \(J=0\) surface. At an amplitude-one point as \(\delta\to0\) with \(t\ge T\), the compact-\(t\) bound on the cut forces \(t\to\infty\); then the first formula gives \(\delta t\asymp\log t\) and \(\delta\log t\to0\). For all sufficiently small \(\delta\), \(A_0(\delta,T)<0\) and \(A_0(\delta,t)\to\infty\) as \(t\to\infty\). All roots lie in \(t\ge C/\delta\) for arbitrarily large fixed \(C\) after reducing \(\delta\). There \((A_0)_t>0\) by the displayed derivative estimate. Thus there is exactly one large-time amplitude-one curve \(t=T_r(\delta)\); along it,
\[
 T'_r(\delta)\sim-t/\delta,\qquad
 \frac d{d\delta}\Phi(\delta,T_r(\delta))\sim-t/\delta<0.
\]
The phase tends to infinity as \(\delta\downarrow0\), hence every sufficiently large \(n\) gives exactly one phase \(2\pi n\). This verifies both the existence and uniqueness argument independently; it also avoids needing A81's particular rectangle constants, which were chosen only for \(r=0,1\).

At the exact solutions \(w=1+O(\delta^2),\ c=-\pi\delta/4+O(\delta^2),\ \psi=(-1)^r\pi/2+o(1),\ (1-b)\theta=(r-1)\pi/2+o(1)\). Since \(\delta^2t=o(1)\), the phase equation yields the stated general offset \(t=2\pi n+(1-r+(-1)^r)\pi/2+o(1)\). Likewise the modulus is
\[
 2(r+2)!\delta\,t^{-(r+4)}e^{\pi\delta t/4}(1+o(1)).
\]
Taking logarithms at modulus one gives first \(\delta n\sim K_r\log n\), then the stated three-term formula by substituting \(\log\delta=\log K_r+\log\log n-\log n+o(1)\), \(\log t=\log n+\log(2\pi)+o(1)\). From \(R=L\), \(\eta\sim(r+1)(r+2)t^{-2}\), yielding the stated epsilon. The differentiated estimates, applied also at continuously varying real phase \(2\pi n\), imply \(\delta'(n)\sim-\delta/n,\ t'(n)\to2\pi\). For epsilon, differentiation of \(\delta\eta(\delta,T_r(\delta))\) gives \(\epsilon'(\delta)/\eta\to3\), hence \(d\epsilon/dn\sim-3\epsilon/n\). The mean value theorem gives the spacings and signs; \(b=2-r-\delta+\epsilon\) increases eventually. These checks reproduce A81's positive-wedge results and extend them to every fixed \(r\).

## 3. New essential small-root exclusion for negative parameters

The preceding argument excludes bounded \(t\) away from zero: the sines are \(O(\delta)\), and on each compact interval \(0<t_0\le t\le T\) the cut and its first derivative tend uniformly to zero. This uses \(s>0\) in a compact interval and \(Q_a(u)\ge1\) for \(a\) near two. At a triple the vector \((-H,H_t/w)\) must have norm one; thus no such compact triple exists as \(\delta\to0\). For positive \(b\) one also excludes \(t\to0\) by the uniformly positive constant coefficient, as in A81. For the new wedges \(r\ge2\), that argument is invalid: \(1/\Gamma(b)\to0\). We instead prove a uniform local exclusion by comparing the first two derivatives.

Set \(q_0=r-2\ge0,\ d_0=\delta-\epsilon\in(0,\delta),\ \ell=\lfloor q_0/2\rfloor+1\), and put \(x=t^a>0,\ f(x)=E_{2-\delta,-q_0-d_0}(-x)\). For \(0\le k<\ell\), the gamma argument is
\[
 -j_k-(k\delta+d_0),\qquad j_k=q_0-2k\in\mathbb Z_{\ge0}.
\]
At a nonpositive integer \(-j\), the reciprocal Gamma has simple zero with derivative \((-1)^j j!\) (by the functional equation and \(\Gamma(1)=1\)). Its expansion to the left gives
\[
 a_k:=\frac{(-1)^k}{\Gamma(-j_k-k\delta-d_0)}
 =(-1)^{q_0+k+1}j_k!(k\delta+d_0)+O((k\delta+d_0)^2).
\]
This holds uniformly in \(0<d_0<\delta\) for each fixed \(r\) and the finitely many indices. At \(k=\ell\), the argument tends to \(2\ell-q_0\in\{1,2\}\), so \(a_\ell\to(-1)^\ell\). The remaining series is locally normally convergent uniformly for parameters in a fixed complex neighborhood of \((2,-q_0)\), by uniform Stirling bounds for large indices and entire reciprocal Gamma for finite indices. Its derivative tails are \(O(x^\ell)\) for \(f'\), \(O(x^{\ell-1})\) for \(f''\), uniformly on a fixed small real interval.

If \(\ell=1\), \(f'(x)=a_1+O(x)\), with \(a_1\to-1\); no repeated zero can approach zero. If \(\ell\ge2\), \(a_1\) is among the early coefficients and \(|a_1|\asymp\delta\) uniformly because \(\delta+d_0\in(\delta,2\delta)\). All other early coefficients are \(O(\delta)\). Hence
\[
 f'(x)=a_1+\ell a_\ell x^{\ell-1}+O(\delta x+x^\ell),\qquad
 f''(x)=\ell(\ell-1)a_\ell x^{\ell-2}+O(\delta+x^{\ell-1}).
\]
If there were a sequence \(\delta\to0,\ x\to0\) of triple roots, both derivatives would vanish. The first equation gives \(x^{\ell-1}\ge c_1\delta\) for a positive constant \(c_1\): absorb \(O(\delta x)\) into the lower bound for \(|a_1|\), and bound the other terms by a constant times \(x^{\ell-1}\). The second gives \(x^{\ell-2}\le c_2\delta\): absorb \(O(x^{\ell-1})\) into the nonzero leading term. Together they imply \(c_1\delta\le x x^{\ell-2}\le c_2x\delta\), impossible as \(x\to0\). This argument includes \(\ell=2\). Since positive \(t\) and \(x=t^a\) are related by a local real analytic diffeomorphism, multiplicity in \(t\) equals multiplicity in \(x\). Thus no small-time triple can escape to zero in any fixed negative wedge.

Combining this new exclusion with the compact-\(t\) and large-time arguments proves exhaustive near-order-two enumeration, not only existence of the large-index sequence. The proof does not claim uniform exclusion for \(r\) varying to infinity.

## 4. Cusp verification

At a triple, the partial derivative \(J_b\ne0\) by the strict opposite monotonicities of \(R,L\) at fixed \(a,t\), and \(G_{ttt}=J_t\ne0\) by the one-sign-change Laplace argument. The exact differential matrix on \(J=0\) taking \((dA_0,d\Phi)\) to \((dG,d(G_t/w))\) is
\[
 \begin{pmatrix}-\cos\psi&-\sin\psi\\ \sin\psi&-\cos\psi\end{pmatrix}
\]
of determinant one. The surface Jacobian \(\partial(A_0,\Phi)/\partial(\delta,t)\sim(\pi/4)t>0\) by the differentiated estimates. Hence the full Jacobian of \((G,G_t,J)\) in \((\delta,b,t)\) is nonsingular. Replacing \(J\) by \(G_{tt}\) preserves that conclusion, and its \(t\)-column at a triple is \((0,0,G_{ttt})\). Thus the fixed-\(t\) parameter Jacobian of \((G,G_t)\) is nonsingular.

Uniform complex normal convergence gives real analyticity in the positive-time and parameter variables near each point, even when \(b<0\), because reciprocal Gamma is entire and large-index arguments remain in a positive-real-part sector. Apply real analytic Weierstrass preparation in \(y=t-t_{r,n}\): the local zeros coincide with those of a monic cubic \(y^3+p_2y^2+p_1y+p_0\), coefficients analytic and vanishing at the triple. The nonsingular fixed-\(t\) Jacobian implies \((p_0,p_1)\) are parameter coordinates, by differentiating the prepared identity at \(y=0\). Depressing the cubic via \(x=y+p_2/3\) gives \(u=p_1-p_2^2/3,\ v=p_0-p_1p_2/3+2p_2^3/27\), with \(du=dp_1,\ dv=dp_0\) there. Therefore \((u,v)\) are analytic coordinates. The usual discriminant criterion gives one or three nearby simple real roots according to the sign of \(4u^3+27v^2\), and on the discriminant one double and one simple except at the cusp. This completes the extension and independently confirms A81's cusp proof, including its transversality rather than merely a cubic-shaped numerical plot.

## Formal verification boundary and disposition

`TripleWedges114.lean` checks nine named algebraic/ordered-field statements: the exact Gamma recurrence moment coefficients, cancellation vector, phase offset, depressed cubic (with the required characteristic-not-three hypothesis), rotation determinant, and the quantitative scale inequalities and contradiction used in §3. It passes local Lean 4.36.0-rc2 with --trust=0 and warnings as errors; the axioms are only propext, Classical.choice, Quot.sound. Integral differentiation, normal convergence, Gamma asymptotics, and the analytic Weierstrass step are justified mathematically above, not fully Lean formalized.

**Review disposition:** ACCEPT both frozen A81 mathematical proofs, including uniform differentiated estimates, exhaustive enumeration, spacings, and ordinary cusps in the original positive wedges. The new fixed-wedge negative-parameter theorem is author-level pending an independent reviewer. The primary-source Aleroev–Li exact multiplicity originals have a separate independent-review and scoped-priority record; this note supplies no duplicate count or unreviewed external-priority claim.
