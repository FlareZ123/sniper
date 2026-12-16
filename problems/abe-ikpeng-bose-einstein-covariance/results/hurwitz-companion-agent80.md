# Hurwitz Gamma–Zipf laws: stochastic order, sharp bounds, and parameter geometry

**Author team:** Agent 80, 14 December 2026. **Status:** written companion derivations; independent review and external priority assessment pending. These extensions are not separate sourced open problems and receive no additional original-solution count. Classical Hurwitz-zeta monotonicity literature must be credited rather than treating every derived inequality as new.

## 1. The two-parameter family

For \(\alpha>1\) and \(q>0\), define

\[
Z_{\alpha,q}=\Gamma(\alpha)\zeta(\alpha,q),\qquad
p_{\alpha,q}(x)=\frac{x^{\alpha-1}e^{-qx}}{(1-e^{-x})Z_{\alpha,q}},\quad x>0.
\]

Let \(X=X_{\alpha,q}\) have this density, and put

\[
h(x)=\frac{x}{e^x-1},\quad
\mu=\mathbb EX,
\quad H(\alpha,q)=\alpha\left(1-q\frac{\zeta(\alpha+1,q)}{\zeta(\alpha,q)}\right).
\]

The source's family is the slice \(q=1\). Near zero the density is \(O(x^{\alpha-2})\), and at infinity it has an exponential tail. Every positive moment and every absolute logarithmic moment used below is finite.

Let \(K=q+N\), with

\[
\Pr(N=n)=\frac{(q+n)^{-\alpha}}{\zeta(\alpha,q)},\quad n\ge0,
\qquad X\mid N=n\sim\operatorname{Gamma}(\alpha,\text{rate }q+n).
\]

The joint density is proportional to \(x^{\alpha-1}e^{-(q+n)x}\). Hence

\[
\Pr(N=n\mid X=x)=(1-e^{-x})e^{-nx},
\qquad\mathbb E[KX\mid X]=qX+h(X).
\tag{1}
\]

The same conditional Gamma-moment argument as in the main manuscript gives

\[
q\mu+\mathbb Eh(X)=\alpha,
\qquad
q\mathbb EX^2+\mathbb E[Xh(X)]=(\alpha+1)\mu.
\tag{2}
\]

Therefore

\[
\boxed{H(\alpha,q)=\mathbb Eh(X),\qquad
D(\alpha,q):=q\operatorname{Var}(X)-\mu
=-\operatorname{Cov}(X,h(X))>0.}
\tag{3}
\]

Since \(h\) decreases strictly from one to zero, parameter differentiation gives

\[
\boxed{\partial_\alpha H=\operatorname{Cov}(h(X),\log X)<0,
\qquad
\partial_q H=-\operatorname{Cov}(h(X),X)=D(\alpha,q)>0.}
\tag{4}
\]

All differentiations are justified on compact parameter rectangles by powers of \(x\), \(|\log x|\), and an exponential tail. The covariance signs are strict by the independent-copy identity and the everywhere positive density.

In particular,

\[
0<H(\alpha,q)<1,
\qquad
\frac{\alpha-1}{q}<\mu<\frac\alpha q.
\tag{5}
\]

## 2. Scaled likelihood-ratio order and all positive moments

Set \(R_{\alpha,q}=qX_{\alpha,q}\). Its density is

\[
r_{\alpha,q}(t)=
\frac{t^{\alpha-1}e^{-t}}{\Gamma(\alpha)q^\alpha\zeta(\alpha,q)(1-e^{-t/q})}.
\tag{6}
\]

**Theorem 2.1.** For fixed \(\alpha>1\), \(R_{\alpha,q}\) decreases strictly in the likelihood-ratio order as \(q\) increases. Moreover,

\[
\operatorname{Gamma}(\alpha-1,1)
\ <_{\mathrm{lr}}\ R_{\alpha,q}
\ <_{\mathrm{lr}}\ \operatorname{Gamma}(\alpha,1).
\tag{7}
\]

Here \(A<_{\mathrm{lr}}B\) means that the ratio of the density of \(B\) to that of \(A\) is strictly increasing on their common support.

**Proof.** Up to a constant independent of \(t\),

\[
\partial_q\log r_{\alpha,q}(t)=\frac1q h(t/q)+\text{constant}.
\]

This is strictly decreasing in \(t\). Integrating with respect to \(q\) shows that \(r_{\alpha,q_2}/r_{\alpha,q_1}\) is strictly decreasing for \(q_2>q_1\). For the upper endpoint in (7), the ratio to a Gamma \((\alpha,1)\) density is proportional to \((1-e^{-t/q})^{-1}\), which decreases strictly. For the lower endpoint, the ratio to a Gamma \((\alpha-1,1)\) density is proportional to \(t/(1-e^{-t/q})\), which increases strictly: the derivative of \(x/(1-e^{-x})\) has numerator \(1-(1+x)e^{-x}>0\). ∎

The likelihood-ratio comparison implies the corresponding strict expectation comparisons for strictly increasing integrable functions. This follows directly by writing the difference of expectations as a covariance between that function and the normalized density ratio, whose monotonicity has the appropriate sign.

Consequently, for every real \(r>0\),

\[
q^r\frac{\zeta(\alpha+r,q)}{\zeta(\alpha,q)}
\quad\text{strictly decreases with }q,
\]

and the sharp endpoint bounds are

\[
\boxed{\frac{\alpha-1}{\alpha+r-1}
<q^r\frac{\zeta(\alpha+r,q)}{\zeta(\alpha,q)}<1.}
\tag{8}
\]

Indeed \(\mathbb EX^r=\Gamma(\alpha+r)\zeta(\alpha+r,q)/[\Gamma(\alpha)\zeta(\alpha,q)]\). The two constants in (8) are approached as \(q\to\infty\) and \(q\downarrow0\), respectively; (6) converges to the two Gamma densities in (7), including convergence of every fixed positive moment. This can also be read from the asymptotics below. The entire scaled distribution comparison is stronger than its first-moment consequence.

## 3. A universal dispersion upper bound

The function \(h\) is strictly convex, with

\[
-\frac12<h'(x)<0\quad(x>0).
\tag{9}
\]

To check convexity, compute

\[
h''(x)=\frac{e^x((x-2)e^x+x+2)}{(e^x-1)^3}>0.
\]

The expression \(v(x)=(x-2)e^x+x+2\) satisfies \(v(0)=v'(0)=0\) and \(v''(x)=xe^x>0\). The endpoint derivative is \(h'(0+)=-1/2\), giving (9).

For independent copies \(X,Y\), the mean-value theorem therefore gives

\[
0<(X-Y)(h(Y)-h(X))<\frac12(X-Y)^2
\quad\text{almost surely}.
\]

Thus

\[
\boxed{0<D(\alpha,q)<\frac12\operatorname{Var}(X).}
\tag{10}
\]

For \(q>1/2\), this yields

\[
\boxed{\frac\mu q<\operatorname{Var}(X)
<\frac\mu{q-1/2}.}
\tag{11}
\]

The coefficient \(1/2\) in (10) is best possible uniformly over the two-parameter family, because \(D/\operatorname{Var}(X)\to1/2\) as \(q\to\infty\) at every fixed \(\alpha>1\).

## 4. Four parameter-endpoint asymptotics

Every asymptotic below fixes the parameter not tending to an endpoint.

### Shape approaching one

For \(\varepsilon=\alpha-1\downarrow0\),

\[
H(1+\varepsilon,q)
=1-\big(q\zeta(2,q)-1\big)\varepsilon+O(\varepsilon^2),
\tag{12}
\]

and

\[
D(1+\varepsilon,q)
\sim C(q)\varepsilon,
\qquad C(q)=2q\zeta(3,q)-\zeta(2,q)>0.
\tag{13}
\]

The normalizer is \(Z_{1+\varepsilon,q}=1/\varepsilon+O(1)\), by subtracting \(x^{\varepsilon-1}\) on \((0,1)\). The direct moment formulas then give \(\mu\sim\varepsilon\zeta(2,q)\) and \(\mathbb EX^2\sim2\varepsilon\zeta(3,q)\), proving (12)–(13). Positivity of the coefficient follows without a special-function inequality from

\[
C(q)=\int_0^\infty
x(1-h(x))\frac{e^{-qx}}{1-e^{-x}}\,dx>0.
\tag{14}
\]

In fact, \(C\) is strictly completely monotone in \(q\), directly from this positive Laplace representation. For every integer \(j\ge0\),

\[
(-1)^j C^{(j)}(q)
=(j+1)!\big((j+2)q\zeta(j+3,q)-(j+1)\zeta(j+2,q)\big)>0.
\tag{15}
\]

These are classical-type polygamma inequalities; no original-problem count or priority claim is attached to their derivation here.

### Large shape

Put \(r_q=q/(q+1)\). As \(\alpha\to\infty\),

\[
H(\alpha,q)\sim\frac\alpha{q+1}r_q^\alpha,
\qquad
D(\alpha,q)\sim
\frac{\alpha(\alpha-q)}{q(q+1)^2}r_q^\alpha.
\tag{16}
\]

To see this directly, the law tilted by \(h\), with density \(h(x)p_{\alpha,q}(x)/H\), is a mixture of Gamma laws of shape \(\alpha+1\) and rates \(q+n\), \(n\ge1\), with weights proportional to

\[
n(q+n)^{-\alpha-1}.
\tag{17}
\]

Its mean \(\nu\) is asymptotic to \((\alpha+1)/(q+1)\), while \(\mu\sim\alpha/q\). Also

\[
H=\frac\alpha{\zeta(\alpha,q)}
\sum_{n\ge1}n(q+n)^{-\alpha-1}
\sim\frac\alpha{q+1}r_q^\alpha.
\]

The identity \(D=H(\mu-\nu)\) proves (16). The discarded tails have relative size \(O(((q+1)/(q+2))^\alpha)\) by a decreasing-power-sum integral bound, so the cancellation producing \(\alpha-q\) is harmless for sufficiently large \(\alpha\).

### Small shift

For fixed \(\alpha>1\), as \(q\downarrow0\),

\[
H(\alpha,q)\sim\alpha\zeta(\alpha)q^\alpha,
\qquad
D(\alpha,q)\sim\alpha^2\zeta(\alpha)q^{\alpha-1}.
\tag{18}
\]

Use \(\zeta(\alpha,q)=q^{-\alpha}+\zeta(\alpha)+O(q)\) and the numerator sum in (17), which tends to \(\zeta(\alpha)\). The expansion can be differentiated any fixed number of times on \(q>0\), with the resulting asymptotic orders, by termwise Taylor expansion of the terms \(n\ge1\).

### Large shift

Let \(a=\alpha-1>0\). As \(q\to\infty\),

\[
H(\alpha,q)=1-\frac a{2q}
+\frac{a(a-2)}{12q^2}+O(q^{-3}),
\tag{19}
\]

and

\[
D(\alpha,q)=\frac a{2q^2}+O(q^{-3}),
\qquad\operatorname{Var}(X)=\frac a{q^2}+O(q^{-3}).
\tag{20}
\]

For a direct derivation, write

\[
Z_{\alpha,q}=\int_0^\infty x^{a-1}e^{-qx}
\frac{x}{1-e^{-x}}\,dx,
\qquad
\frac{x}{1-e^{-x}}=1+\frac x2+\frac{x^2}{12}+O(x^4).
\]

Termwise integration near zero, with the remaining exponential tail controlled separately, gives

\[
Z_{\alpha,q}=\Gamma(a)q^{-a}
\left(1+\frac a{2q}+\frac{a(a+1)}{12q^2}+O(q^{-4})\right).
\]

Now use \(\mu=-\partial_q\log Z\), \(\operatorname{Var}(X)=\partial_q^2\log Z\), and \(H=\alpha-q\mu\). The expansions remain valid under the indicated fixed number of \(q\)-derivatives by the same Laplace-integral estimate.

## 5. Positive covariance bounds sharp at the shape endpoints

For independent copies \(X,Y\), let

\[
C_{\alpha,q}(b)=
\mathbb E[(Y-X)(h(X)-h(Y))\mathbf1_{\{X\le b<Y\}}].
\]

Then \(0<C_{\alpha,q}(b)\le D(\alpha,q)\) for every \(b>0\). Let

\[
c_q=\frac12\left(\frac1q+\frac1{q+1}\right),
\qquad b_{\alpha,q}=\min\{\alpha-1,c_q\alpha\}.
\tag{21}
\]

For each fixed \(q>0\),

\[
\frac{C_{\alpha,q}(b_{\alpha,q})}{D(\alpha,q)}\to1
\quad\text{as }\alpha\downarrow1\text{ and as }\alpha\to\infty.
\tag{22}
\]

At the left endpoint the main manuscript's cutoff proof applies verbatim with the smooth factor \(e^{-qx}/(1-e^{-x})\) replacing \((e^x-1)^{-1}\); the limiting integral is exactly (14). At the right endpoint, write \(m=H\), and let \(T\) have the \(h\)-tilted density with mean \(\nu\). Splitting the omitted independent-copy covariance into the regions on the same side of the cutoff gives the exact estimate

\[
0\le D-C_{\alpha,q}(b)
\le m\left(b\Pr(X\le b)+\mu\Pr(T>b)\right).
\tag{23}
\]

The ordinary mixture concentrates in its \(N=0\) Gamma \((\alpha,q)\) component, and (17) concentrates in its \(n=1\) Gamma \((\alpha+1,q+1)\) component. Since
\(1/(q+1)<c_q<1/q\), elementary Chebyshev bounds show \(\Pr(X\le c_q\alpha)\to0\) and \(\Pr(T>c_q\alpha)\to0\). Divide (23) by \(D=m(\mu-\nu)\) and use \(\mu-\nu\sim\alpha/[q(q+1)]\). This proves (22).

There is also a simple lower bound sharp as \(q\to\infty\) at fixed \(\alpha\). For \(b>0\), put

\[
B_{\alpha,q}(b)=-h'(b)\left(
\Pr(X\le b)\mathbb E[X^2\mathbf1_{\{X\le b\}}]
-\big(\mathbb E[X\mathbf1_{\{X\le b\}}]\big)^2\right).
\tag{24}
\]

Convexity of \(h\) shows that restricting the covariance pair to \(X,Y\le b\) gives \(0<B_{\alpha,q}(b)\le D\). With \(b=q^{-1/2}\), the convergence \(qX\to\operatorname{Gamma}(\alpha-1,1)\), including second moments, and uniform higher-moment bounds from (7) imply

\[
B_{\alpha,q}(q^{-1/2})\sim\frac{\alpha-1}{2q^2}\sim D(\alpha,q).
\tag{25}
\]

The cutoff in scaled coordinates is \(q^{1/2}\to\infty\), so the omitted scaled first and second moments vanish; this follows, for example, from the Gamma \((\alpha,1)\) upper moment bounds and Markov's inequality. Also \(-h'(q^{-1/2})\to1/2\).

## 6. Precise obstructions to stronger parameter claims

### The shift profile is neither globally convex nor globally concave

For every fixed \(\alpha>1\), differentiating (18) twice gives

\[
\partial_q^2H(\alpha,q)
\sim\alpha^2(\alpha-1)\zeta(\alpha)q^{\alpha-2}>0
\quad(q\downarrow0).
\]

Differentiating (19) twice gives

\[
\partial_q^2H(\alpha,q)
\sim-\frac{\alpha-1}{q^3}<0
\quad(q\to\infty).
\]

Hence \(q\mapsto H(\alpha,q)\) necessarily changes convexity. It is not a Bernstein function on \((0,\infty)\), and \(1-H(\alpha,q)\) is not completely monotone there, because its second derivative is negative near zero. The number of shift inflections is not determined here; no sourced open question or solution count is assigned to that possible further investigation.

### The shape profile is not completely monotone on any tail

For every fixed \(q>0\), (16) has the form

\[
H(\alpha,q)\sim \frac\alpha{q+1}e^{-c\alpha},
\qquad c=\log(1+1/q)>0.
\]

Suppose this function were completely monotone on \((A,\infty)\), with \(A>1\). By the classical Bernstein representation, \(g(t)=H(A+t,q)\) would be the Laplace transform of a positive measure. Its exponential decay rate is \(c\). The measure can have no mass in \([0,c-\delta]\) for any \(\delta>0\), since such mass would force a slower exponential decay. Therefore its support lies in \([c,\infty)\), making \(e^{ct}g(t)\) nonincreasing. The displayed asymptotic instead makes this quantity grow linearly to infinity, a contradiction.

Thus strict shape decrease in (4) cannot be strengthened to complete monotonicity even after discarding an arbitrary initial interval.

## 7. Source and priority boundary

The parent paper's two questions concern the slice \(q=1\). This companion records additional consequences and negative boundaries of the method; it does not manufacture extra original problems from them. Related classical sources include H. Alzer, *Monotonicity Properties of the Hurwitz Zeta Function*, Canadian Mathematical Bulletin **48**(3) (2005), 333–339, DOI [10.4153/CMB-2005-031-3](https://doi.org/10.4153/CMB-2005-031-3), and J. Arbel, O. Marchal and B. Nipoti, *On the Hurwitz zeta function with an application to the beta-exponential distribution*, Journal of Inequalities and Applications **2020**, 89, DOI [10.1186/s13660-020-02357-1](https://doi.org/10.1186/s13660-020-02357-1). The latter and the broader polygamma literature already use probabilistic interpretations of Hurwitz-zeta monotonicity. Exact priority for each companion statement is not settled by citing related papers.

A separate, explicitly sourced universal conjecture found during this investigation is Gao's 2026 Conjecture 2 concerning \(\zeta(s,q)-\psi(1-s)\) on \(0<s<1\). Its explicit disproof is preserved in the [separate Gao dossier](../../gao-hurwitz-convexity/README.md); it is mathematically distinct from the present \(\alpha>1\) probability family.
