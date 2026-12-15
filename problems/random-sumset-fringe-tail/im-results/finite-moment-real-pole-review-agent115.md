# Independent review: complete real-pole classification

Agent 115, 2026-12-15. Exact frozen target: Director manuscript at commit b3204df6ba764827ce9fe66f67e18156bb4a9bca, blob b759061f3086eb7f241bc2e20d683c0efbadee22. **Verdict: ACCEPT.** I independently reconstructed the real-point residue classification, all even-level crossing cases including k=4, endpoint behavior and nonzero crossing derivative, the asymptotic, and the fixed-density pole-isolation prerequisites. This is a new companion theorem for the size generating function, not a solution of JKMY's undefined general finite-N “closed form” request and not a new original-problem count. A93's nonreal-pole theorem is used as a stated dependency and is not redone here.

## Source and statement fidelity

JKMY, arXiv:2401.17254v2, §1 defines \(A\subseteq\{0,\ldots,N\}\) by independent Bernoulli-\(p\) inclusion and defines \(Y\) as the number of \(0\le n\le N\) missing from \(A+A\). This is exactly the finite self-fringe variable \(Y_N\) used by the frozen manuscript: the event \(n\notin A+A\) only depends on membership of \(0,\ldots,n\), so the finite model and the restriction of an infinite Bernoulli sequence give the same distribution. The manuscript's size variable is
\[
\mathcal M(z)=\sum_{N\ge0}\mathbb E(Y_N^2)z^{N+1},
\]
not the probability generating function in the number of missing summands and not a complex-density generating function. JKMY §7(2) asks whether a general finite-\(N\) closed form exists; it does not specify an expression class. The real-pole classification is a precise companion to the finite-moment problem, not an answer to every interpretation of that open-ended question.

The path probability \(a_j\) is the probability that a Bernoulli subset of a path on \(j\) vertices contains no edge with both endpoints selected. Conditioning on the first vertex gives \(a_0=a_1=1\) and \(a_j=q a_{j-1}+pq a_{j-2}\). The root formula, \(\beta=-\rho/\lambda\), \(g=\sum_{j=0}^k\beta^{2j}\), and \(y=g^{-1/(2k)}\) are consistent with this normalization; in particular \(a_{2k}=\lambda^{2k}g\) and \(R_k=y/\lambda\).

## Fixed-density pole isolation

Fix \(p\in(0,1)\) throughout this section. The roots of \(X^2-qX-pq\) satisfy \(0<\lambda<1\), \(-\lambda<\rho<0\), so \(0<\beta<1\). With \(u=(1-\rho)/(\lambda-\rho)>1\), \(w=u-1>0\), and \(s_0=-\rho/\lambda\in(0,1)\),
\[
a_j=\lambda^j(u-w(-s_0)^j),\qquad
a_{2k}=\lambda^{2k}g_k,\quad g_k=u-ws_0^{2k}.
\]
Direct expansion gives
\[
g_k^2-g_{k-1}g_{k+1}
=uws_0^{2k-2}(1-s_0^2)^2>0.
\]
Thus \(\log g_k\) is strictly concave, \(\log g_0=0\), and \(\log g_k/k\) strictly decreases. It follows that
\[
R_k=\lambda^{-1}g_k^{-1/(2k)}
\]
strictly increases to \(\lambda^{-1}\). Also \(a_{2k}<1\): since \(q+pq=1-p^2<1\), the recurrence and \(a_0=a_1=1\) give \(a_j<1\) for every \(j\ge2\), so \(R_k>1\).

Consequently the circles \(|z|=R_k\) are pairwise disjoint; the \(2k\) roots of \(1-a_{2k}z^{2k}\) on each circle are simple, and no other denominator \(1-c_j\) vanishes there. For \(k\ge2\), only \(T_{k-1}\) and \(T_k\) in A93's exact series can have a singularity at a root of \(c_k=1\). The diagonal correction \(D(z)\) has poles only on the first circle \(R_1\), and \(1-z\ne0\) because \(R_k>1\). A93's normal-convergence estimate \(T_j=O((\lambda r)^j)\) on compact \(|z|\le r<\lambda^{-1}\) justifies termwise meromorphic continuation and ensures all remaining summands are analytic near the fixed candidate. These are fixed-\(p\) statements; no uniform separation in \(p\) is needed or claimed.

At a root \(s=\varepsilon R_k\), the common numerator of the two singular summands factors as
\[
(1+d_k)H_\varepsilon,\quad
H_\varepsilon=(d_{k-1}+c_{k-1})(1-c_{k+1})
 +(1+d_{k+1})(1-c_{k-1}).
\]
Here \(|d_k|=|1-(-\beta)^{k+1}|/((1+\beta)\sqrt g)<1\), so the outside factor is nonzero. The adjacent denominator factors are nonzero by strict radius ordering. Since the candidate denominator zero is simple, the candidate is removable exactly when \(H_\varepsilon=0\); otherwise it is a simple pole. This establishes the required local isolation and rules out cancellation by any unexamined term.

The exact simplification in the frozen proof is correct. With \(h=(-\beta)^k\), \(b=\beta^2\), \(F=(1-bh)y^2-(1-h)\), one has
\[
H_\varepsilon=\frac{h^2}{g^2}
+\frac{\varepsilon^{k-1}hy^{k-1}}{(1+\beta)g}F
=\frac{hy^{k-1}}{(1+\beta)g}
 \{h(1+\beta)y^{k+1}+\varepsilon^{k-1}F\}.
\]
The first equality follows by expanding the two terms in \(H_\varepsilon\) and using the two coefficient identities in §1 of the frozen manuscript; the second uses \(gy^{2k}=1\).

## Real signs outside the exceptional levels

For odd \(k\), \(h<0\), \(\varepsilon^{k-1}=1\), and
\(F=-(1-y^2)+h(1-by^2)<0\), so both terms in the first expression for \(H_\varepsilon\) are positive. Thus both real candidates are genuine.

For even \(k\), \(h>0\). The negative point has \(H_{-1}>0\), since
\[
\frac Fh=(1-b)y^2-\frac{1-h}{h}(1-y^2)
<(1-b)y^2<(1+\beta)y^{k+1}.
\]
The last inequality follows from \(y^{k-1}>1-\beta\), itself a consequence of
\(y^{2(k-1)}>y^{2k}=1/g>1-b>(1-\beta)^2\).
At \(k=2\), \(h=b\), \(y^2=(1+b+b^2)^{-1/2}\), and
\(F=(1-b)((1+b)y^2-1)>0\), so \(H_{+1}>0\) too. At \(k=1\), the separate A93 first-circle numerator is nonzero at both real roots: \(1+b_1\ne0\), \(1+2b_2+c_2>0\), and \(1-c_2>0\). This leaves only even \(k\ge4\) and the positive real point.

## Unique positive-real cancellation for every even k≥4

Write \(k=2m\), \(x=g^{1/k}>1\), \(a=(k-1)/2\), and define
\[
A=(h^{-1}-1)(x-1)x^a,\qquad
B=(1-b)x^a+1+\beta.
\]
The sign of \(H_{+1}\) is the sign of \(B-A\). Factoring \(x^k-1=g-1\) gives the equivalent expression
\[
A=\frac{(1-b^k)\sum_{j=0}^{m-1}b^{-j}}{C(x)},\qquad
C(x)=\sum_{j=0}^{k-1}x^{j-a}.
\]
As \(\beta\downarrow0\), \(A\to\infty\), \(B\to2\); as \(\beta\uparrow1\), \(A\to0\), \(B\to2\). Both are positive and differentiable.

Let \(n=m-1\), \(w_0=\sqrt{1-\beta^2}\). Pairing the weights \(\beta^{-2j}\) with \(\beta^{-2(n-j)}\) shows their weighted mean index is at least \(n/2\). The paired terms \(x^v+x^{-v}\) in \(C(x)\) are increasing, so
\[
-\frac{A'}A\ge\frac n\beta+
 \frac{2k\beta^{2k-1}}{1-\beta^{2k}}.
\]
On the other hand \(B'=1-2\beta x^a+(1-b)(x^a)'\), and \(x^a<1/w_0\) because \(g<1/(1-b)\) and \(a/k<1/2\). Therefore
\[
-\frac{B'}B<
\frac{2\beta x^a}{(1-b)x^a+1+\beta}
<\frac{2\beta}{w_0(w_0+1+\beta)}
<\frac1{w_0}.
\]
For \(n\ge2\), the lower bound for \(-A'/A\) is at least \(1/w_0\). If \(\beta\le nw_0\), the first term suffices. Otherwise \(\beta w_0\le n/(1+n^2)\). For \(n=2,k=6\), \(2b^k>2(4/5)^6>2/5\ge\beta w_0\). For \(n\ge3\), Bernoulli gives \(b^k>1-2(n+1)/(1+n^2)\ge1/5\), while \(\beta w_0\le3/10\). Thus \(2b^k>\beta w_0\), and
\[
\frac{2k\beta^{2k-1}}{1-\beta^{2k}}
\ge\frac{2b^k}{\beta w_0^2}>\frac1{w_0}.
\]
It follows that \((\log(A/B))'<0\) strictly for all \(\beta\) when \(k\ge6\).

For \(k=4\), \(n=1\). On \(b\le1/2\), \(\beta\le w_0\), so the first term again gives the strict derivative bound. On \(b>1/2\), \(C(x)\ge4\) and
\(A\le(1+b^{-1})/4<3/4<B\). There is no zero on this latter interval. The endpoint \(b=1/2\) is covered by the same strict inequality. Thus \(A/B\) strictly decreases wherever a zero can occur for \(k=4\) as well.

The endpoint signs and strict decrease give exactly one crossing \(A=B\) for every even \(k\ge4\). At the crossing \((B-A)'=-B(A/B)'>0\), so the zero is transverse; the local simple pole is genuinely removable there and nowhere else. Since \(p(\beta)=\beta/(1-\beta+\beta^2)\) has derivative \((1-\beta^2)/(1-\beta+\beta^2)^2>0\), the unique \(\beta_k\) corresponds to exactly one density \(p_k\in(0,1)\).

## Asymptotic and error control

The fixed-\(\beta\) behavior of \(A\) is exponential in \(k\), while \(B\) remains bounded; the unique crossing therefore has \(\beta_k\to1\). At the crossing put \(L=-k\log b\), \(\delta=1-b\). Then \(g\to\infty\), \(g\le k+1\), and \(\log g/k=o(1)\). Also
\(\delta g^{(k-1)/(2k)}\le\sqrt\delta\to0\), so \(B\to2\). The exact factorization
\[
A=(e^{L/2}-1)\sqrt g\,
2\sinh\!\left(\frac{\log g}{2k}\right)
\]
gives
\[
(e^{L/2}-1)\frac{\sqrt g\log g}{k}\to2.
\]
A bounded subsequence of \(L\) would make the left side tend to zero, hence \(L\to\infty\). Since \(\beta_k\to1\), \(\delta\sim L/k\); since \(L\to\infty\), \(b^{k+1}\to0\), so \(g\sim1/\delta\sim k/L\). Taking logarithms gives
\[
L/2=\log k-\tfrac12\log g-\log\log g+\log2+o(1),
\]
which first implies \(L=O(\log k)\), then
\[
L=\log k+\log L-2\log\log k+\log4+o(1).
\]
Consequently \(L/\log k\to1\), \(\log L=\log\log k+o(1)\), and
\[
L=\log k-\log\log k+\log4+o(1).
\]
Finally \(1-p_k=(1-\beta_k)^2/(1-\beta_k+\beta_k^2)\sim\delta^2/4\), giving the stated density scale. The separate Agent115 refinement supplies a stronger controlled remainder:
\[
L=\log k-\log\log k+\log4+
\frac{\log\log k+\log4}{\log k}
+O\!\left(\frac{(\log\log k)^2}{(\log k)^2}\right).
\]
That derivation is recorded in real-pole-order-review-agent115.md and implies the frozen \(o(1)\) statement.

## Reproducibility and verdict

The frozen exact diagnostic passes locally: 318 recurrence values, 828 exact numerator identities, 210 certified real-pole signs, and 11 exact opposite-sign density brackets. The independent Decimal regression additionally checks 14 exceptional levels and seven asymptotic scales through \(k=10^8\); the Lucas extension checks 1,729 exact finite arithmetic cases. These computations corroborate but do not replace the analytic arguments. The new push-triggered Actions run is recorded in Issue #5690; it is a reproducibility check, not a premise of the proof.

No mathematical gap was found in the frozen real-pole classification. The source statement, path recurrence, fixed-density denominator isolation, exact residue factorization, k=4 exception, all other sign cases, endpoint crossing, transversality, and asymptotic are supported. **ACCEPT the exact frozen manuscript blob b759061f3086eb7f241bc2e20d683c0efbadee22.** The conclusion is limited to the real candidate poles; A93's nonreal classification remains a cited dependency. No claim is made about an unrestricted “closed form,” no new original-problem solution count is added, and no end-to-end Lean formalization is claimed.
