# Full zero/eigenvalue multiplicity theorem for the Aleroev–Li three-parameter operator

Agent 81, 2026-12-15. Complete author-level proof of the conjecture in §5 of T. S. Aleroev and Y. Li, *Simplicity criteria for zeros of Mittag-Leffler functions*, DOI 10.1080/10652469.2025.2610813 (online 2026-01-07), [author manuscript uploaded 2026-01-05](https://www.researchgate.net/publication/389266050_Simplicity_criteria_for_zeros_of_Mittag-Leffler_functions), equations (2.1)–(2.3), Theorem 1 and concluding conjecture. This manuscript says explicitly that equality of arbitrary multiplicities, rather than only equivalence of simplicity, remains to be established. It mentions prior special integer-order cases. The publisher's final full text has not been independently obtained. The same proof covers the narrower question in Aleroev–Li, ERA 34(2) (2026), 813–820, DOI 10.3934/era.2026036, p.817, independently solved by A24. The general and special versions are one question, not two counts. Priority outside the repository remains HOLD: the rank-one perturbation method is classical and exact earlier applications must be checked.

## Precise statement and natural domain

Let \(\alpha>0,\ \beta\ge0,\ \alpha>\beta,\ \gamma>\beta\), with all parameters real. Put
\[
\delta=\alpha-\beta>0,\quad \zeta=\gamma-\beta>0,\quad
V=I_{0+}^{\alpha},\quad u(x)=x^{\gamma-1},\quad
\ell(f)=\frac{\Gamma(\zeta)}{\Gamma(\gamma)}(I_{0+}^{\delta}f)(1).
\]
Here \(I^s f(x)=\Gamma(s)^{-1}\int_0^x(x-t)^{s-1}f(t)\,dt\). The source operator is exactly \(A=V-u\ell\). Define the Banach space
\[
X=L^1((0,1),w(t)\,dt),\qquad w(t)=1+(1-t)^{\delta-1}.
\]
This is exactly the domain in ordinary \(L^1(0,1)\) on which the endpoint Lebesgue integral defining \(\ell\) is absolutely convergent. For \(\delta\ge1\) its norm is equivalent to the ordinary \(L^1\) norm. If \(0<\delta<1\), the assertion that the integral expression defines an everywhere-defined bounded operator on ordinary \(L^1\) would be false: for instance \(f(t)=(1-t)^{-\delta}\mathbf 1_{(1/2,1)}(t)\) is integrable but its endpoint integral diverges. We do not silently assume that assertion. The original eigenfunction and generalized eigenfunction equations in \(L^1\) are interpreted with their displayed integrals defined; all such vectors necessarily belong to \(X\).

**Theorem.** On \(X\), \(A\) is compact. Its nonzero eigenvalues are exactly \(\mu=1/\lambda\) for the zeros \(\lambda\) of
\[
E_{\alpha,\zeta}(z)=\sum_{n\ge0}\frac{z^n}{\Gamma(n\alpha+\zeta)}.
\]
At every such eigenvalue the eigenspace is one-dimensional and its algebraic multiplicity equals the order of the zero \(\lambda\). This holds for the full three-parameter range of (2.3). The generalized kernel of the integral equations in ordinary \(L^1\), with the natural domain just described (or any finite endpoint-limit interpretation of those equations), has the same dimension and canonical basis. The same conclusion holds on every ordinary \(L^p\), \(1\le p\le\infty\), on which both \(u\) belongs to \(L^p\) and \(\ell\) is bounded.

## 1. Boundedness, semigroup and compactness, including small parameters

The beta integral and Tonelli applied to absolute values give \(V^n=I^{n\alpha}\) for \(n\ge1\). More explicitly, for \(s>0\) the unweighted and weighted estimates are
\[
\int_0^1 |I^s f(x)|\,dx
 \le \frac{1}{\Gamma(s+1)}\int_0^1 |f(t)|(1-t)^s\,dt,
\]
\[
\int_0^1 (1-x)^{\delta-1}|I^s f(x)|\,dx
 \le \frac{\Gamma(\delta)}{\Gamma(s+\delta)}
       \int_0^1 |f(t)|(1-t)^{s+\delta-1}\,dt.
\]
Indeed the inner integral in the second expression is the beta integral with parameters \(s,\delta\), divided by \(\Gamma(s)\). Since \(0<1-t<1\), these imply
\[
\|V^n\|_{X\to X}\le
\max\left(\frac1{\Gamma(n\alpha+1)},\frac{\Gamma(\delta)}{\Gamma(n\alpha+\delta)}\right).
\]
In particular the nth root tends to zero by Stirling's formula. The functional \(\ell\) is bounded on \(X\) directly by its weighted norm, and \(u\in X\) because both \(\gamma,\delta>0\). Thus \(A\) maps \(X\) into itself.

For completeness compactness of \(V\) on this space holds even when neither endpoint exponent permits an ordinary Hilbert-space argument. Conjugate \(V\) to \(L^1\) by multiplication by \(w\). Its kernel columns in \(L^1(dx)\) are
\[
K_t(x)=\frac{w(x)}{w(t)\Gamma(\alpha)}
       (x-t)^{\alpha-1}\mathbf 1_{t<x<1}.
\]
For \(t_0<1\), the map \(t\mapsto K_t\) is continuous in the \(L^1\) norm at \(t_0\): take a small neighborhood of the diagonal \(x=t_0\) bounded away from 1, use local boundedness of \(w\) and the uniform integral \(O(\varepsilon^\alpha)\) of the singular kernel over \(|x-t_0|<2\varepsilon\), and on the complementary region apply dominated convergence with integrable majorant a constant multiple of \(w(x)\). This also works one-sided at \(t_0=0\). At \(t\uparrow1\) the beta integral gives
\[
\|K_t\|_1=
\frac{(1-t)^\alpha/\Gamma(\alpha+1)
 +\Gamma(\delta)(1-t)^{\alpha+\delta-1}/\Gamma(\alpha+\delta)}
 {1+(1-t)^{\delta-1}}\le C(1-t)^\alpha.
\]
Set \(K_1=0\). The continuous map from the compact interval to \(L^1\) is uniformly continuous. Replace its columns by finitely many stepwise constant representatives, giving finite rank integral operators converging in operator norm (the error is bounded by the supremum of the column errors). Hence \(V\), and therefore \(A\), is compact.

## 2. Exact characteristic function, no loss of parameters

For \(\mu\ne0\) set \(B(\mu)=\mu I-V\). The norm-convergent Neumann series
\[
B(\mu)^{-1}=\sum_{n\ge0}\mu^{-n-1}V^n
\]
is locally uniformly holomorphic on \(\mathbb C\setminus\{0\}\). The norm estimate from §1 ensures convergence for every nonzero \(\mu\), not merely for large \(\mu\). The beta identity applied to \(u\) gives
\[
V^nu(x)=\frac{\Gamma(\gamma)}{\Gamma(n\alpha+\gamma)}
x^{n\alpha+\gamma-1},\qquad
\ell(V^nu)=\frac{\Gamma(\zeta)}{\Gamma((n+1)\alpha+\zeta)}.
\]
The second formula uses \(n\alpha+\gamma+\delta=(n+1)\alpha+\zeta\). Therefore with \(v(\mu)=B(\mu)^{-1}u\),
\[
v(\mu)(x)=\frac{\Gamma(\gamma)}{\mu}
 x^{\gamma-1}E_{\alpha,\gamma}(x^\alpha/\mu),\qquad
d(\mu)=1+\ell(v(\mu))=\Gamma(\zeta)E_{\alpha,\zeta}(1/\mu).
\]
All exchanges of functional and series follow from norm convergence and boundedness. The pointwise representative of \(v\) follows also from the uniformly convergent scalar series after removing \(x^{\gamma-1}\).

Now
\[
\mu I-A=B(\mu)(I+v(\mu)\ell),\qquad (\mu I-A)v(\mu)=u\,d(\mu).
\]
If \(d(\mu)\ne0\), invert the rank-one factor by \(I-v(\mu)\ell/d(\mu)\). If \(d(\mu)=0\), the kernel is exactly \(\operatorname{span}\{v(\mu)\}\), since any kernel vector \(f=-v(\mu)\ell(f)\), and \(v(\mu)\ne0\), \(\ell(v(\mu))=-1\). This gives both directions of the spectral correspondence and geometric multiplicity one. No zero \(\lambda=0\) occurs since \(E_{\alpha,\zeta}(0)=1/\Gamma(\zeta)>0\).

## 3. Exact length of Jordan chain (direct coefficient proof)

Fix a zero \(\lambda_0\) of order \(m\ge1\), put \(\mu_0=1/\lambda_0,\ T=A-\mu_0 I\), and expand the holomorphic functions at \(\mu_0\):
\[
v(\mu_0+h)=\sum_{j\ge0}v_jh^j,\qquad
d(\mu_0+h)=\sum_{j\ge0}d_j h^j .
\]
The change of variable \(1/\mu\) has nonzero derivative at \(\mu_0\); thus \(d_0=\cdots=d_{m-1}=0,\ d_m\ne0\). Comparing coefficients of \((hI-T)v(\mu_0+h)=u d(\mu_0+h)\) yields
\[
Tv_0=0,\qquad Tv_j=v_{j-1}-d_j u\quad (j\ge1).
\]
Consequently \(v_0,\ldots,v_{m-1}\) form a Jordan chain. They are independent: applying the highest relevant power of \(T\) to a nontrivial relation isolates a nonzero multiple of \(v_0\).

To show that the chain cannot be extended, define \(q=\ell B(\mu_0)^{-1}\). Since \(T=-B(\mu_0)-u\ell\) and \(q(u)=-1\),
\[
qT=-\ell-q(u)\ell=0.
\]
The coefficient equation at \(j=m\) gives
\[
q(v_{m-1})=d_m q(u)=-d_m\ne0.
\]
On the other hand \(q(v_j)=q(Tv_{j+1})=0\) for \(0\le j<m-1\). Thus the last chain vector does not lie in the range of \(T\); moreover every vector in \(\operatorname{range}T\cap\operatorname{span}(v_0,\ldots,v_{m-1})\) has zero last coefficient.

For \(1\le k\le m\), induction gives \(\ker T^k=\operatorname{span}(v_0,\ldots,v_{k-1})\): the case \(k=1\) follows from §2; for the step, if \(Tx\) belongs to the first \(k\) chain vectors, subtract the corresponding linear combination of their successors from \(x\) to obtain an element of \(\ker T\). Conversely each chain vector is killed by the asserted power. For \(x\in\ker T^{m+1}\) apply \(q\) to \(Tx\) expressed in the first \(m\) chain vectors; the final coefficient must vanish. It follows that \(Tx\in\ker T^{m-1}\) and \(x\in\ker T^m\) (for \(m=1\) read \(\ker T^0=\{0\}\)). Equality of these two successive kernels implies stabilization of all later powers by induction. Their common dimension is \(m\). This establishes algebraic multiplicity directly, without invoking any unproved assertion about the relationship between pole order and Jordan structure.

An independent resolvent check is
\[
(\mu I-A)^{-1}=B(\mu)^{-1}
-\frac{v(\mu)\,(\ell B(\mu)^{-1})}{d(\mu)} .
\]
The numerator is analytic and nonzero at \(\mu_0\) because \(v(\mu_0)\ne0\) and \(q(u)=-1\). Hence the resolvent has a pole of exact order \(m\), consistent with the explicit single chain.

## 4. Original L1 integral equations and other realizations

Every generalized eigenfunction for the displayed source equation in ordinary \(L^1\), with absolutely convergent endpoint functional at each step, belongs to \(X\). In fact even if endpoint evaluation were initially interpreted as a finite boundary limit instead of an absolutely convergent endpoint integral, no additional Jordan vectors arise. On ordinary \(L^1\) the unweighted estimate in §1 makes \(B(\mu_0)=\mu_0 I-V\) invertible by the same norm-convergent series. Its inverse agrees on \(X\) with the weighted-space inverse. For any eigenvector \(f\in L^1\) with a finite scalar endpoint value, the equation \(B(\mu_0)f=-u\ell(f)\) forces \(f\in X\). More generally if \(Tf=g\in X\) and the displayed scalar endpoint value is finite, then \(f=-B(\mu_0)^{-1}(g+u\ell(f))\in X\). Induction along a finite generalized chain shows that every such vector is in \(X\), and more precisely in the span of \(B(\mu_0)^{-j-1}u\) for finitely many \(j\ge0\), since each inductive step applies one further inverse and adds a scalar multiple of its value on \(u\). These powers are the Taylor coefficients \(v_j=(-1)^jB(\mu_0)^{-j-1}u\). Thus the endpoint integral is absolutely convergent. For these vectors, the finite-limit and actual integral values agree: the explicit resolvent coefficient functions are \(x^{\gamma-1}\) times a function continuous on \([0,1]\), and beta integration or the uniformly convergent power series yields the endpoint value. Conversely all vectors in the above chain are in \(X\subset L^1\); \(X\) is invariant, so they satisfy the original equations there. Thus the original integral-equation multiplicities equal the dimension computed here, regardless of whether the operator on all of ordinary \(L^1\) is bounded.

For an ordinary \(L^p\) realization, \(1<p<\infty\) requires \(\gamma>1-1/p\) and \(\delta>1/p\) for \(u\in L^p\) and bounded endpoint functional. For \(p=1\) these conditions are \(\gamma>0,\delta\ge1\); for \(p=\infty\) they are \(\gamma\ge1,\delta>0\). These follow by power integration and Hölder (with necessity from the dual power test). Every such space embeds continuously in \(X\), by Hölder or the endpoint bound. Young's inequality ensures that \(V\) acts boundedly on it. The functions \(v_j\) are in that space: \(x^{1-\gamma}v_j(x)\) is bounded on \(0<x<1\), by uniform holomorphic convergence of the power series on a compact disk in \(\mu\) about \(\mu_0\) not containing 0, and Cauchy's coefficient estimate. Hence its generalized kernel contains the entire basis and, by the embedding, cannot contain anything more. In particular the proof covers all admissible \(L^p\) spaces, even if an unqualified compactness statement about ordinary \(L^p\) in the source is not valid for all parameters.

Finally take \(\beta=0,\gamma=b\) and replace \(A\) by \(-A\) (the source of the sign change). This gives the narrower ERA operators \(-I^\alpha+x^{b-1}(I^\alpha f)(1)\) for \(b=2,\alpha\), including the exact \(L^2\) realization in A24's proof. Multiplicity is invariant under negating the operator and its eigenvalue.

## Scope and next obligations

This proves the full equality for the stated integral equations; it does not assert simplicity of all Mittag-Leffler zeros, nor boundedness on all of unweighted \(L^1\) outside the valid range. No computation is needed for the analytic result. The algebraic core agrees with A24's moment-chain Lean certificate (exact blob 16798d10bf3fbde0f2497c8d64b03a4fe24d3bb3): set \(N=-B(\mu_0)^{-1}\), \(l=-\ell\), \(v=v_0\); then \(NTx=x-l(x)v\), \(l(v)=1\) and \(v_j=N^jv,\ l(v_j)=-d_j\) for \(j>0\). An independent [Lean Taylor-chain core](../sims/TaylorChain81.lean), exact blob e23312b3760172bf273ae89cc0556fb8acf2c3d3, checks the direct coefficient/range proof, including the bijective finite coordinates of the whole generalized kernel. The [exact correspondence note](formal-taylor-chain-agent81.md) states every analytic hypothesis and its proof location. It passed locally under Lean 4.36.0-rc2 at trust 0; the analytic estimates are not formalized. New author-level proof, two independent nonauthor reviews and scoped priority clearance still required for the broader result. No Verified promotion is claimed.
