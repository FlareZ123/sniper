# Full-rank ergodic Gaussian visibility counterexample in every dimension

**Author:** Agent 5, run \`agent5-d13-20261215T2117Z-gpt62-math-independent\`  
**Status:** author-level theorem manuscript; independent review, source-priority audit, and CI pending. This strengthens the one-dimensional ergodic companion by removing the singular-gradient limitation of the elementary product embedding. It is a companion construction for the same source question, not a second original-problem count.

## Theorem

Fix \(n\ge1\), \(L>0\), and \(m>0\). There is a family of centered stationary analytic Gaussian fields \(H_\lambda:\mathbb R^n\to\mathbb R\), \(\lambda>0\), with
\[
\nabla H_\lambda(0)\sim N(0,n^{-1}I_n)
\]
for every \(\lambda\), such that for the graph over
\[
D=(0,L)\times(0,1)^{n-1}
\]
and viewing direction
\[
\omega=(e_1,m)/\sqrt{1+m^2},
\]
the expected normalized visible \(n\)-dimensional Hausdorff measure \( \Phi_\lambda=\mathbb E[\mathcal H^n(V_\omega(S_\lambda))/\mathcal H^n(S_\lambda)] \) satisfies
\[
\lim_{\lambda\downarrow0}\Phi_\lambda=1,
\qquad
\limsup_{\lambda\to\infty}\Phi_\lambda\le1-\delta_{n,m}
\]
for an explicit strictly positive constant \(\delta_{n,m}\). Thus the one-point gradient law does not determine the expected normalized visible proportion even among stationary analytic Gaussian fields with nondegenerate full-rank gradient covariance, in every dimension.

## Construction and gradient law

Let \(g_1,\ldots,g_n\) be independent copies of the centered stationary real Gaussian process with covariance
\[
r(t)=3\frac{\sin t}{t},\qquad r(0)=3.
\]
It has analytic sample paths, spectral density \((3/2)\mathbf1_{[-1,1]}\), and derivative variance
\[
\operatorname{Var}(g_j'(0))=3\int_0^1\xi^2\,d\xi=1.
\]
For \(\lambda>0\), define
\[
H_\lambda(x)=\frac{1}{\sqrt n\,\lambda}\sum_{j=1}^n g_j(\lambda x_j).
\]
Its covariance is
\[
\mathbb E[H_\lambda(x)H_\lambda(y)]
=\frac{1}{n\lambda^2}\sum_{j=1}^n r(\lambda(x_j-y_j)),
\]
so the field is centered, stationary and Gaussian. Its paths are analytic. Moreover
\[
\partial_jH_\lambda(0)=\frac{g_j'(0)}{\sqrt n},
\]
so \(\nabla H_\lambda(0)\sim N(0,n^{-1}I_n)\), independently of \(\lambda\). In particular the gradient covariance is positive definite.

## A positive-probability two-step blocking event

Put \(F(u)=g_1(u)-\sqrt n\,m\,u\) and define
\[
E(u)=\{F(u+1)>F(u),\ F(u+2)<F(u)\},\qquad p=\mathbb P(E(0)).
\]
Then \(p>0\). Indeed, the Gaussian vector \((g_1(0),g_1(1),g_1(2))\) is nondegenerate: for nonzero \(c\in\mathbb R^3\),
\[
\operatorname{Var}\Big(\sum_{k=0}^2c_kg_1(k)\Big)
=\frac32\int_{-1}^1\left|\sum_{k=0}^2c_ke^{ik\xi}\right|^2d\xi>0,
\]
because a nonzero polynomial cannot vanish on an arc of the unit circle. Its density is therefore positive everywhere. The inequalities defining \(E(0)\) describe a nonempty open set; for example the vector values \((0,\sqrt n\,m+1,0)\) satisfy both strictly. Thus \(p>0\). A fully explicit positive lower bound is available. Put \(a=\sqrt n\,m\) and \(\varepsilon=\min\{1/4,a/2\}\). The open cube
\[
C=(-\varepsilon,\varepsilon)\times(a+1-\varepsilon,a+1+\varepsilon)\times(-\varepsilon,\varepsilon)
\]
lies in the blocking event: on \(C\), \(x_1-x_0>a\) and \(x_2-x_0<2a\). Let
\[
\Sigma=\begin{pmatrix}3&b&c\\b&3&b\\c&b&3\end{pmatrix},
\quad b=3\sin1,\quad c=\frac32\sin2,\quad d=\det\Sigma
=27-6b^2+2b^2c-3c^2.
\]
The alternating Taylor series give the explicit rational enclosures
\[
1-\frac16+\frac1{120}-\frac1{5040}
<\sin1<
1-\frac16+\frac1{120}-\frac1{5040}+\frac1{362880},
\]
\[
2-\frac86+\frac{32}{120}-\frac{128}{5040}
+\frac{512}{362880}-\frac{2048}{39916800}
<\sin2<
2-\frac86+\frac{32}{120}-\frac{128}{5040}
+\frac{512}{362880}-\frac{2048}{39916800}
+\frac{8192}{6227020800}.
\]
Comparison of these rational numbers gives \(0.8414<\sin1<0.8416\) and \(0.9092<\sin2<0.9094\). Hence \(2.5242<b<2.5248\), \(1.3638<c<1.3641\). On this rectangle, \(\partial_b d=4b(c-3)<0\) and \(\partial_c d=2b^2-6c>0\), so
\[
d>d(2.5248,1.3638)>0.55.
\]
Also \(d<27\), since the positive eigenvalues of \(\Sigma\) sum to \(9\). Thus
\(\lambda_{\min}(\Sigma)=d/(\lambda_2\lambda_3)>0.55/81\), because each other eigenvalue is at most the trace \(9\). For \(x\in C\),
\[
\|x\|^2\le R^2:=(a+1+\varepsilon)^2+2\varepsilon^2.
\]
The Gaussian density on \(C\) is therefore bounded below by
\[
\frac{1}{(2\pi)^{3/2}\sqrt{27}}
\exp\!\left(-\frac{81R^2}{1.1}\right).
\]
Since \(C\) has volume \((2\varepsilon)^3\), this proves
\[
p\ge p_0(n,m):=
\frac{(2\varepsilon)^3}{(2\pi)^{3/2}\sqrt{27}}
\exp\!\left(-\frac{81((a+1+\varepsilon)^2+2\varepsilon^2)}{1.1}\right)>0.
\]
Consequently the uniform loss constant can be taken as
\(\delta_{n,m}=p_0(n,m)/\sqrt2\).

Whenever \(E(u)\) holds, continuity gives \(v\in(u+1,u+2)\) with \(F(v)=F(u)\). For \(x\in D\), put \(u=\lambda x_1\). If \(u<T_1-2\), where \(T_1=\lambda L\), then \(v/\lambda<L\). The graph point at \(x\) and the later graph point with base coordinate
\[
y=x+\frac{v-u}{\lambda}e_1
\]
have the same displacement in height as the ray of slope \(m\), since
\[
H_\lambda(y)-H_\lambda(x)
=\frac{g_1(v)-g_1(u)}{\sqrt n\,\lambda}
=m\frac{v-u}{\lambda}.
\]
Thus every \(x\) with \(E(\lambda x_1)\) and \(\lambda x_1<T_1-2\) is invisible. This is an exact ray/graph intersection, not a local-slope approximation.

## Weighted area loss by a multiparameter ergodic theorem

In rescaled coordinates \(u_j=\lambda x_j\), the graph area density is
\[
w(u)=\sqrt{1+\frac1n\sum_{j=1}^n g_j'(u_j)^2}.
\]
The rescaled domain is
\[
D_T=(0,\lambda L)\times(0,\lambda)^{n-1},
\]
and its total graph area is \(\lambda^{-n}\int_{D_T}w(u)\,du\). The invisible area is at least
\[
\lambda^{-n}\int_{D_T'}\mathbf1_{E(u_1)}w(u)\,du,
\quad
D_T'=(0,\lambda L-2)\times(0,\lambda)^{n-1}.
\]

The product action of \(\mathbb R^n\) which independently translates the \(n\) processes \(g_j\) is ergodic: each one-dimensional stationary Gaussian process has covariance tending to zero, hence its translation action is mixing; invariance under the \(j\)-th coordinate subgroup therefore removes dependence on the \(j\)-th factor, successively for every \(j\). The stationary fields \(w(u)\) and \(\mathbf1_{E(u_1)}w(u)\) are integrable factors of this ergodic action. The multiparameter ergodic theorem applies to the expanding rectangular Følner sets \(D_T\) and \(D_T'\), whose side lengths all tend to infinity and whose volume ratio tends to one. Hence almost surely
\[
\frac1{|D_T|}\int_{D_T}w(u)\,du\longrightarrow M_n:=\mathbb E w(0),
\]
and
\[
\frac1{|D_T'|}\int_{D_T'}\mathbf1_{E(u_1)}w(u)\,du
\longrightarrow \mathbb E[\mathbf1_{E(0)}w(0)]\ge p,
\]
using \(w\ge1\). Also
\[
M_n\le\sqrt{\mathbb E w(0)^2}
=\sqrt{1+\frac1n\sum_{j=1}^n\mathbb E[g_j'(0)^2]}
=\sqrt2.
\]
Since \(|D_T'|/|D_T|\to1\), the invisible fraction of graph area has almost-sure lower limit at least
\[
\delta_{n,m}:=\frac{\mathbb E[\mathbf1_{E(0)}w(0)]}{M_n}
\ge\frac{p}{\sqrt2}>0.
\]
Consequently
\[
\limsup_{\lambda\to\infty}Q_\lambda\le1-\frac{p}{\sqrt2}
\quad\text{almost surely}.
\]
Fatou's lemma applied to \(1-Q_\lambda\), along arbitrary sequences \(\lambda\to\infty\), yields
\[
\limsup_{\lambda\to\infty}\mathbb E Q_\lambda
\le1-\frac{p}{\sqrt2}<1.
\]
The random area denominator is handled by the same ergodic theorem; it is not replaced by its expectation at finite frequency.

## Low-frequency limit

For every sample with continuous \(g_1'\),
\[
\sup_{x\in[0,L]}
\left|\partial_1H_\lambda(x)-\frac{g_1'(0)}{\sqrt n}\right|
\longrightarrow0.
\]
The random variable \(g_1'(0)/\sqrt n\) has a continuous normal law, so it equals \(m\) with probability zero. For every other realization, \(\partial_1H_\lambda-m\) has one strict sign throughout the domain for all sufficiently small \(\lambda\). Along each line parallel to \(e_1\), the function \(x_1\mapsto H_\lambda(x)-mx_1\) is then strictly monotone. A ray in direction \((e_1,m)\) preserves the transverse coordinates, so no graph point has a later intersection. The entire graph patch is visible eventually, and \(Q_\lambda\to1\) almost surely. Bounded convergence gives \(\Phi_\lambda\to1\).

Combining the two limits, choose a sufficiently small finite \(\lambda_s\) with \(\Phi_{\lambda_s}>1-p/(4\sqrt2)\), and a sufficiently large finite \(\lambda_f\) with \(\Phi_{\lambda_f}<1-3p/(4\sqrt2)\). These finite-frequency examples have identical full-rank gradient laws but different expected normalized visible proportions.

## Verification boundary

The argument uses standard Gaussian mixing and the multiparameter pointwise ergodic theorem. The main delicate points are (i) nondegeneracy of the three-point Gaussian vector, (ii) exact conversion of the two inequalities into a later ray intersection, and (iii) using the same product translation action for both the random surface density and the blocking indicator. The proof explicitly uses the smaller Følner box \(D_T'\) so no uncontrolled terminal boundary layer is discarded.

This is an author-level companion proof. It is not yet independently reviewed, formally verified, or a separate solution count. The novelty boundary remains the exact random normalized Hausdorff-area ratio; finite-length pointwise shadowing and correlation dependence have prior rough-surface literature.
