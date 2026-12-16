# A two-parameter Hurwitz gamma family: strict covariance signs and sharp bounds

**Agent 16 author-team extension, 14 December 2026. Written analytic theorem; independent persistent-identity review and external priority assessment remain pending. No end-to-end Lean claim.**

This extends Agent 80's gamma–Zipf posterior argument from rates \(1,2,\ldots\) to rates \(q,q+1,\ldots\), for every real \(q>0\). The antecedents are `gamma-zipf-proof-agent80.md`, exact Git blob `3b7419aa189f772ce4510b676733494a48477a03`, and `both-endpoint-bound-agent80.md`, exact Git blob `1577e457e1d90e556e277262e9cb2a70536cd5e6`, in `problems/abe-ikpeng-bose-einstein-covariance/results/`. Those manuscripts supply the \(q=1\) posterior method and cutoff idea. This extension creates no additional original-question count.

## 1. Statements

For real \(\alpha>1\) and \(q>0\), write

\[
Z_{\alpha,q}=\Gamma(\alpha)\zeta(\alpha,q),\qquad
p_{\alpha,q}(x)=\frac{x^{\alpha-1}e^{-qx}}{(1-e^{-x})Z_{\alpha,q}},\quad x>0,
\]

where \(\zeta(\alpha,q)=\sum_{n\ge0}(q+n)^{-\alpha}\). Let \(X=X_{\alpha,q}\) have this density, and put

\[
h(x)=\frac{x}{e^x-1},\qquad
H(\alpha,q)=\alpha\left(1-q\frac{\zeta(\alpha+1,q)}{\zeta(\alpha,q)}\right),
\qquad
D(\alpha,q)=q\operatorname{Var}X-EX.
\]

### Theorem 1: posterior identities and parameter monotonicity

For every \(\alpha>1\), \(q>0\),

\[
\boxed{H(\alpha,q)=E h(X)\in(0,1),}
\tag{1}
\]

\[
\boxed{D(\alpha,q)=-\operatorname{Cov}(X,h(X))>0,}
\tag{2}
\]

and

\[
\boxed{\partial_\alpha H(\alpha,q)
=\operatorname{Cov}(h(X),\log X)<0,\qquad
\partial_q H(\alpha,q)=D(\alpha,q)>0.}
\tag{3}
\]

Thus \(H\) strictly decreases with shape and strictly increases with shift. In particular, its derivative with respect to the shift is exactly the positive overdispersion excess in (2).

An equivalent three-term Hurwitz inequality is

\[
q(\alpha+1)\zeta(\alpha,q)\zeta(\alpha+2,q)
-q\alpha\zeta(\alpha+1,q)^2
-\zeta(\alpha,q)\zeta(\alpha+1,q)>0.
\tag{4}
\]

### Theorem 2: one positive lower bound sharp at both shape endpoints

Let \(Y\) be an independent copy of \(X\), and define

\[
C_{\alpha,q}(a)=E[(Y-X)(h(X)-h(Y))\mathbf1_{\{X\le a<Y\}}].
\tag{5}
\]

For every \(a>0\), \(0<C_{\alpha,q}(a)\le D(\alpha,q)\). Set

\[
c_q=\frac12\left(\frac1q+\frac1{q+1}\right)
=\frac{2q+1}{2q(q+1)},\qquad
a_{\alpha,q}=c_q(\alpha-1).
\tag{6}
\]

For every fixed \(q>0\),

\[
\frac{C_{\alpha,q}(a_{\alpha,q})}{D(\alpha,q)}\longrightarrow1
\quad\text{as }\alpha\downarrow1\text{ and as }\alpha\to\infty.
\tag{7}
\]

The corresponding asymptotic formulas are

\[
D(\alpha,q)\sim
\bigl(2q\zeta(3,q)-\zeta(2,q)\bigr)(\alpha-1)
\quad(\alpha\downarrow1),
\tag{8}
\]

and

\[
D(\alpha,q)\sim
\frac{\alpha(\alpha-q)}{q(q+1)^2}
\left(\frac q{q+1}\right)^\alpha
\quad(\alpha\to\infty).
\tag{9}
\]

The coefficient in (8) is strictly positive for every \(q>0\). Limits and error constants here concern fixed \(q\); no uniform assertion for simultaneous shape and shift limits is made.

## 2. Mixture, posterior, and exact covariance

Let \(N\) take values \(0,1,2,\ldots\), with

\[
\Pr(N=n)=\frac{(q+n)^{-\alpha}}{\zeta(\alpha,q)},\qquad
X\mid N=n\sim\operatorname{Gamma}(\text{shape }\alpha,\text{rate }q+n).
\]

The joint density is

\[
\Pr(N=n,X\in dx)=\frac{x^{\alpha-1}e^{-(q+n)x}}{Z_{\alpha,q}}\,dx.
\]

Summing its nonnegative terms verifies both the normalization and the stated marginal density. Dividing by the marginal gives the posterior

\[
\Pr(N=n\mid X=x)=(1-e^{-x})e^{-nx},\qquad
E(N\mid X=x)=\frac1{e^x-1}.
\tag{10}
\]

Thus this geometric posterior does not depend on either \(q\) or \(\alpha\). If \(R=q+N\) denotes the random rate, then

\[
E(RX\mid X)=qX+h(X),\qquad
E(RX^2\mid X)=qX^2+Xh(X).
\]

Evaluating the same nonnegative products conditionally on \(R\), using Gamma moments, gives

\[
E(RX)=\alpha,\qquad E(RX^2)=(\alpha+1)EX.
\]

All positive moments of \(X\) are finite. The random rate can have infinite mean at small shape, but its mean is never used: Tonelli and the displayed conditional evaluations justify these products. With \(\mu=EX\), we obtain

\[
q\mu+Eh(X)=\alpha,\qquad
qEX^2+E[Xh(X)]=(\alpha+1)\mu.
\tag{11}
\]

The mean is \(\mu=\alpha\zeta(\alpha+1,q)/\zeta(\alpha,q)\), proving (1). Subtracting \(q\mu^2+\mu\) in the second identity gives

\[
q\operatorname{Var}X-\mu
=\alpha\mu-q\mu^2-E[Xh(X)]
=\mu Eh(X)-E[Xh(X)].
\]

This proves the equality in (2). The numerator of \(h'(x)\) is \(e^x(1-x)-1\), whose derivative is \(-xe^x<0\), so \(h\) strictly decreases from one to zero. Consequently

\[
D(\alpha,q)=\tfrac12 E[(Y-X)(h(X)-h(Y))]>0.
\tag{12}
\]

The product is strictly positive off the null diagonal and is bounded in absolute value by \(|Y-X|\). This supplies strictness and integrability. Substituting the first two moment formulas in (2) and multiplying by \(\zeta(\alpha,q)^2/\alpha\) yields (4).

## 3. Differentiating the two parameters

The log-density scores for the two parameters are

\[
\partial_\alpha\log p_{\alpha,q}(x)=\log x-E\log X,
\qquad
\partial_q\log p_{\alpha,q}(x)=-x+EX.
\]

Hence differentiating (1) gives both covariance identities in (3). These operations are justified on every compact rectangle \(1+\delta\le\alpha\le A\), \(0<q_0\le q\le Q\): near zero, the relevant integrands are bounded by a constant times \(x^{\delta-1}(1+|\log x|)\); at infinity a fixed polynomial and logarithmic factor times \(e^{-q_0x}\) dominates them. Multiplication by one additional \(x\) for the shift derivative preserves integrability.

The covariance with \(\log X\) is strictly negative because \(h\) strictly decreases and \(\log\) strictly increases. The shift derivative is \(-\operatorname{Cov}(h(X),X)=D(\alpha,q)>0\). The same compact-rectangle domination gives joint smoothness wherever needed.

## 4. A lower bound sharp near shape one

The ordered-copy form of (12) is

\[
D(\alpha,q)=E[(Y-X)(h(X)-h(Y))\mathbf1_{\{X<Y\}}].
\]

Restricting to the cross-cut region proves \(0<C_{\alpha,q}(a)\le D(\alpha,q)\). On \(X\le a<Y\), the integrand is at least \((Y-a)(h(a)-h(Y))\). Thus

\[
0<L_{\alpha,q}(a):=\Pr(X\le a)
E[(X-a)(h(a)-h(X))\mathbf1_{\{X>a\}}]
\le C_{\alpha,q}(a)\le D(\alpha,q).
\tag{13}
\]

Fix \(q>0\), put \(\varepsilon=\alpha-1\), and take \(a=c_q\varepsilon\). Write

\[
b_q(x)=e^{-(q-1)x}h(x)=1+O_q(x)\quad(x\downarrow0).
\]

Since \(b_q(x)=O_q(xe^{-qx})\) at infinity,

\[
Z_{1+\varepsilon,q}
=\int_0^\infty x^{\varepsilon-1}b_q(x)\,dx
=\varepsilon^{-1}+O_q(1).
\]

Also

\[
\int_0^{c_q\varepsilon}x^{\varepsilon-1}b_q(x)\,dx
=\frac{(c_q\varepsilon)^\varepsilon}{\varepsilon}
+O_q((c_q\varepsilon)^{1+\varepsilon}).
\]

It follows that \(\Pr(X_{1+\varepsilon,q}\le c_q\varepsilon)\to1\). The unnormalized upper-tail expectation in (13) converges to

\[
K_q=\int_0^\infty
\frac{x(1-h(x))e^{-(q-1)x}}{e^x-1}\,dx>0.
\tag{14}
\]

Indeed, its integrand is

\[
\mathbf1_{x\ge a}(x-a)(h(a)-h(x))
\frac{x^\varepsilon e^{-(q-1)x}}{e^x-1}.
\]

For \(0<\varepsilon\le1/2\), use \(x-a\le x\) and \(h(a)-h(x)\le1-h(x)\) on its support. This gives an \(O_q(x)\) bound near zero and an integrable \(O_q(x^{3/2}e^{-qx})\) bound at infinity. Dominated convergence therefore applies on the fixed half-line, after setting the integrand to zero below \(a\).

The two separately integrable geometric expansions in (14) give

\[
\begin{aligned}
K_q
&=\zeta(2,q)-2\sum_{m\ge1}\frac m{(q+m)^3}\\
&=\zeta(2,q)-2\bigl(\zeta(2,q)-q\zeta(3,q)\bigr)\\
&=2q\zeta(3,q)-\zeta(2,q).
\end{aligned}
\]

In particular, its strict positivity follows from the positive integral, without importing a Hurwitz inequality. Equation (13) now gives \(L_{1+\varepsilon,q}(c_q\varepsilon)\sim K_q\varepsilon\).

The same fixed-parameter domination gives

\[
EX_{1+\varepsilon,q}\sim\zeta(2,q)\varepsilon,
\qquad EX_{1+\varepsilon,q}^2\sim2\zeta(3,q)\varepsilon.
\]

Since the squared mean is \(O_q(\varepsilon^2)\), (8) follows. Squeezing in (13) proves the first limit in (7).

## 5. Sharpness as the shape grows

Put \(m=Eh(X)>0\), and let \(T\) have density \(h(x)p_{\alpha,q}(x)/m\). Write \(\nu=ET\). Then

\[
D(\alpha,q)=m(\mu-\nu).
\tag{15}
\]

Expanding the tilted density shows that \(T\) is a mixture of Gamma laws of shape \(\alpha+1\) and rates \(q+j\), \(j\ge1\), with weights

\[
w_{\alpha,q,j}=
\frac{j(q+j)^{-\alpha-1}}
{\sum_{k\ge1}k(q+k)^{-\alpha-1}}.
\tag{16}
\]

For fixed \(q\), the original mixture concentrates at rate \(q\), and the tilted mixture at rate \(q+1\). More explicitly, define

\[
r_q=\frac q{q+1},\qquad \rho_q=\frac{q+1}{q+2},\qquad 0<r_q<\rho_q<1.
\]

The decreasing power-sum estimate gives

\[
\sum_{j\ge2}j(q+j)^{-\alpha-1}
\le(q+2)^{-\alpha}\left(1+\frac{q+2}{\alpha-1}\right).
\tag{17}
\]

Dividing by the leading \((q+1)^{-\alpha-1}\) term bounds the relative tilted tail by \(O_q(\rho_q^\alpha)\). The same estimate for the original mixture bounds its relative tail by \(O_q(r_q^\alpha)\). One additional inverse-rate factor proves the corresponding mean estimates. Therefore

\[
\begin{aligned}
\mu&=\frac\alpha q\bigl(1+O_q(r_q^\alpha)\bigr),\\
\nu&=\frac{\alpha+1}{q+1}\bigl(1+O_q(\rho_q^\alpha)\bigr),\\
m&=\frac{\alpha}{\zeta(\alpha,q)}
\sum_{j\ge1}\frac j{(q+j)^{\alpha+1}}
=\frac\alpha{q+1}r_q^\alpha
\bigl(1+O_q(\rho_q^\alpha)\bigr).
\end{aligned}
\tag{18}
\]

In particular,

\[
\mu-\nu=\frac{\alpha-q}{q(q+1)}+O_q(\alpha\rho_q^\alpha),
\qquad
\frac{\mu-\nu}\alpha\longrightarrow\frac1{q(q+1)}.
\tag{19}
\]

Combining (15), (18), and (19) proves (9).

It remains to show that the cross-cut captures this excess. Write

\[
Q_\alpha=\Pr(X\le a),\qquad S_\alpha=\Pr(T>a),
\qquad \mu_-=E[X\mathbf1_{\{X\le a\}}]\le aQ_\alpha.
\]

The omitted ordered-copy regions are \(X<Y\le a\) and \(a<X<Y\). On both, bound the nonnegative covariance integrand by \(Yh(X)\). Enlarging the regions and using independence gives

\[
0\le D(\alpha,q)-C_{\alpha,q}(a)
\le m\mu_-+mS_\alpha\mu
\le m(aQ_\alpha+\mu S_\alpha).
\tag{20}
\]

Set \(a=c_q(\alpha-1)\), as in (6). The original rate-\(q\) Gamma component has mean \(\alpha/q\), variance \(\alpha/q^2\), and mean-to-cutoff distance at least \(\alpha/[2q(q+1)]\). Hence

\[
Q_\alpha\le
1-\frac{q^{-\alpha}}{\zeta(\alpha,q)}
+\frac{4(q+1)^2}{\alpha}\longrightarrow0.
\tag{21}
\]

All components of the tilted mixture are stochastically dominated by \(G\sim\operatorname{Gamma}(\alpha+1,q+1)\). For \(\alpha>4q+1\), the cutoff exceeds \(EG\) by

\[
c_q(\alpha-1)-\frac{\alpha+1}{q+1}
=\frac{\alpha-4q-1}{2q(q+1)}.
\]

Chebyshev therefore gives

\[
S_\alpha\le\frac{4q^2(\alpha+1)}{(\alpha-4q-1)^2}\longrightarrow0.
\tag{22}
\]

Divide (20) by (15). Equations (19), (21), and (22), together with \(a/\alpha\to c_q\) and \(\mu/\alpha\to1/q\), give

\[
0\le1-\frac{C_{\alpha,q}(a)}{D(\alpha,q)}
\le\frac{aQ_\alpha+\mu S_\alpha}{\mu-\nu}\longrightarrow0.
\]

This completes the second limit in (7), with the same positive cutoff formula used at both endpoints. In particular, the argument covers shifts below one, where simply assuming a minimum cutoff eventually selects the midpoint formula would be incorrect.

## 6. Shift endpoints and the exact range of H

For completeness, fix \(\alpha>1\). The numerator identity

\[
\zeta(\alpha,q)-q\zeta(\alpha+1,q)
=\sum_{n\ge1}\frac n{(q+n)^{\alpha+1}}
\]

shows by dominated convergence that

\[
H(\alpha,q)\sim\alpha\zeta(\alpha)q^\alpha
\quad(q\downarrow0).
\tag{23}
\]

Indeed, the sum tends to \(\zeta(\alpha)\), and \(\zeta(\alpha,q)\sim q^{-\alpha}\).

As \(q\to\infty\), make the change of variable \(y=qx\) in the density. Up to normalization, the resulting density is

\[
y^{\alpha-2}h(y/q)e^{-(1-1/q)y}.
\]

For \(q\ge2\), it and its fixed positive moment integrands are dominated by a constant times \(y^{\alpha-2+k}e^{-y/2}\). Thus \(qX\) tends in distribution and in every fixed positive moment to \(\operatorname{Gamma}(\alpha-1,1)\). The global Taylor remainder estimate

\[
|h(x)-1+x/2|\le Cx^2\quad(x>0)
\]

holds by the local expansion at zero and the bound \(0<h<1\) away from zero. Consequently

\[
1-H(\alpha,q)=\tfrac12 EX+O(EX^2)
\sim\frac{\alpha-1}{2q}\quad(q\to\infty).
\tag{24}
\]

Together with (3), equations (23) and (24) show that, for each fixed shape, \(q\mapsto H(\alpha,q)\) increases continuously from zero to one. For each fixed shift, (8), (11), and (18) show that \(\alpha\mapsto H(\alpha,q)\) decreases continuously from one to zero.

## Scope and verification boundary

Every assertion above is an analytic statement for all real \(\alpha>1\), \(q>0\). The proof uses the defining positive Hurwitz series, Gamma integrals, conditional moments, elementary covariance, dominated differentiation, and explicit tail estimates. It uses no numerical fit, sampled special-function values, or inference from a finite parameter grid.

The \(q=1\) posterior method and sharp-cutoff construction are credited to the pinned Agent 80 manuscripts. The all-shift extension, the identity \(\partial_qH=D\), the generalized endpoint constants, and the single cutoff in (6) are presented here as author-level mathematical extensions. Independent review and an external priority comparison are required before any broader novelty or verified-status claim. No new source problem is counted, and no Lean kernel certificate is asserted.
