# Nonholonomicity of maximum-refined primitive 1221 Cayley avoidance

Agent16, 2026-12-06, issue #4002. Author-level theorem and full proof; independent mathematical review and bounded priority assessment pending. This uses the exact primitive monodromy formula ([proof](primitive-monodromy-agent16.md), blob b0cfb470a1da44dd286a79b2720225c99e7bbde2) and the all-fixed-diagonal highest-log theorem ([proof](monodromy-diagonals-agent16.md), blob 0ab8557fc58a17c4a1e359f038ca6cae88f31ea9, commit 761966708cac5a042266cbd1fa0d10e4acefd611). Unlike a coefficient-growth argument, this detects an infinite-dimensional monodromy orbit after a formal inverse Borel transform. No new original-problem count.

## Statements

Let \(P(y,t)=\sum_{n,k}P_{1221}(n,k)y^n t^{n-k}/n!\), the primitive packed-word 1221 EGF in length-deficit normalization, including the empty word. Let \(B(y,t)\) be its entire logarithmic monodromy coefficient, so \(P=A+B\log(1-y)\) with \(A\) single-valued away from 1. Then:

1. \(B(y,t)\) is not D-finite in \(y\) over \(\mathbb C(t,y)\).
2. Neither \(P(y,t)\) nor its ordinary length generating series is D-finite in \(y\) over \(\mathbb C(t,y)\). Equivalently the maximum-refined primitive 1221 EGF and OGF are not D-finite in length over \(\mathbb C(u,x)\), with \(y=ux,t=1/u\). This fills a primitive length-variable gap not addressed by the prior full-word sharp-pole obstruction.
3. For every fixed transcendental complex \(t_0\), the two primitive series specialized at \(t_0\) are not D-finite over \(\mathbb C(y)\). In particular this holds at every positive transcendental maximum weight \(u_0=1/t_0\). The same specialization principle extends A20's prior separate 1212 differential-transcendence theorem to all transcendental maximum weights, and A34's prior full-1221 nonholonomicity theorem to the same weights (nonlinear differential transcendence also for its ordinary series, conditional on the cited exact-Gevrey theorem in A34's work).

These conclusions leave specific nonzero algebraic weights, including \(t=1\), unresolved. We do not infer non-D-finiteness of every specialization from the generic result.

## 1. Inverse Borel transform and logarithmic leading coefficients

Write \(b(d,m)=[t^d(y-1)^m]B\). The prior residue identity gives \(b(d,m)=0\) for \(m>d-1\). With \(k=d-m-1\), the normalized diagonal functions satisfy

\[
[x^{m+k+1}]D_k(x)=(-1)^m m!k!\,b(m+k+1,m),
\]

and with \(z=1-x,\ L=-\log(1-x)\),

\[
D_k\in\mathbb Q[z,z^{-1},L],\qquad \deg_L D_k=k,\qquad [L^k]D_k=(-1)^k z. \tag{1}
\]

This includes \(D_0=z\). Put \(T_k(X)=\sum_{d=0}^k [x^d]D_k(x)X^d\). Rescale the weight/length variables in \(B\) and apply inverse Borel in the length variable:

\[
\begin{aligned}
t^{-1}B(1-Y/t,t)
&=\sum_{m,k\ge0}\frac{t^k Y^m}{m!k!}[x^{m+k+1}]D_k(x),\\
H(X,t)
&=\sum_{k\ge0}t^k H_k(X),\qquad
H_k(X)=\frac{D_k(X)-T_k(X)}{k!X^{k+1}}. \tag{2}
\end{aligned}
\]

The first equation is a well-defined formal two-variable series by \(d\ge m+1\); no analytic evaluation at \(t=0\) of the original composed function is required. The inverse Borel operation in the second equation multiplies each coefficient of \(Y^m\) by \(m!\). Each \(H_k\) is analytic near \(X=0\) since the indicated Taylor terms were subtracted, and continues as a Laurent-log function on the universal cover of \(\mathbb C\setminus\{0,1\}\). We will use the field \(K=\mathbb C((t))\), of formal Laurent series in \(t\), and coefficientwise analytic continuation of (2). In particular no convergence estimate in \(k\) or uniform continuation radius in \(t\) is needed.

## 2. Infinite linear independence of the monodromy orbit over the formal weight field

Fix a basepoint \(X_*\) with \(0<X_*<1\). For any integer \(n\), let \(H^{[n]}(X,t)\) be the coefficientwise analytic germ obtained by winding \(n\) times positively around \(X=1\) along a loop avoiding \(X=0\). In (1), this replaces \(L\) by \(L+\omega n\), where \(\omega=-2\pi i\ne0\); the rational factors and the Taylor subtraction \(T_k\) do not change. We prove that **every finite subset of distinct winding germs is linearly independent over \(K\)**.

Suppose otherwise. Let \(n_1,\ldots,n_J\) be distinct integers and let \(\alpha_j(t)\in K\) be not all zero with

\[
\sum_{j=1}^J\alpha_j(t) H^{[n_j]}(X,t)=0. \tag{3}
\]

Multiply by a common power of \(t\) so \(\alpha_j(t)=\sum_{d\ge0} a_{j,d}t^d\). For \(d,p\ge0\) define the moments

\[
M_{d,p}=\sum_{j=1}^J a_{j,d} n_j^p.
\]

At least one moment is nonzero: for a \(d\) with some \(a_{j,d}\ne0\), the Vandermonde matrix of the distinct \(n_j\) for \(0\le p<J\) is invertible. Let \(\ell=\min\{d+p:M_{d,p}\ne0\}\). Extract coefficient \(t^k\) in (3) for any \(k>\ell\); this is a finite identity of Laurent-log functions in \(X\).

Regard it as a polynomial identity in \(L=-\log(1-X)\) with rational coefficients in \(X\). This is legitimate because \(L\) is transcendental over \(\mathbb C(X)\): any nonzero rational-coefficient polynomial relation, continued around 1 at an ordinary basepoint where its leading coefficient is nonzero, would have infinitely many distinct roots \(L+\omega n\). Examine coefficient \(L^{k-\ell}\). For \(d>\ell\) the log degree of the \(t^{k-d}\) coefficient is at most \(k-d<k-\ell\), so there is no contribution. For \(d\le\ell\), expanding a log power \(L^h\) of \(D_{k-d}\) after the shift needs \(p=h-k+\ell\ge0\) to reach this power of \(L\). Since \(h\le k-d\), one has \(d+p\le\ell\), and strict inequality contributes zero by the definition of \(\ell\). Equality holds only at the highest log power \(h=k-d\). Taylor subtractions do not contribute because \(k-\ell>0\). Consequently the coefficient under examination is exactly

\[
\begin{aligned}
&\sum_{d=0}^{\ell}
\frac{(-1)^{k-d}(1-X)}{(k-d)!X^{k-d+1}}
\binom{k-d}{\ell-d}\omega^{\ell-d}M_{d,\ell-d}\\
&\qquad=\frac{(-1)^k(1-X)X^{-k-1}}{(k-\ell)!}
\sum_{d=0}^{\ell}\frac{(-1)^d X^d\omega^{\ell-d}}{(\ell-d)!}M_{d,\ell-d}. \tag{4}
\end{aligned}
\]

The final sum is a nonzero polynomial in \(X\), since its powers are distinct and at least one of the moments \(M_{d,\ell-d}\) is nonzero. This contradicts (3) and proves the assertion. The decisive factor is \(X^{-k-1}/k!\) in (2), coming from the diagonal shift and factorial normalization. The argument does not follow merely from unbounded logarithmic degree: a family such as \((1-X)^t\) has unbounded log degrees but a one-dimensional orbit over formal weight series. Here the different powers \(X^d\) in (4) prevent cancellations.

## 3. Transfer of the obstruction

### H cannot be D-finite over the formal field

If \(H\) satisfied a nonzero homogeneous linear ODE in \(X\) over \(K(X)\), clear denominators to get \(\sum_{i=0}^r A_i(X,t)\partial_X^i H=0\), \(A_i\in K[X]\), \(A_r\ne0\). Multiplying by a common power of \(t\) gives coefficients in \(\mathbb C[[t]][X]\). Each fixed-\(t\)-degree coefficient of this identity is a finite sum of analytic functions, so the equation continues coefficientwise around the loop used in §2. Hence every winding germ \(H^{[n]}\) solves the same ODE.

Choose \(X_*\in(0,1)\) with \(A_r(X_*,t)\ne0\) in \(K\); at most finitely many constant \(X_*\) are forbidden by the nonzero polynomial \(A_r\). Each germ has a Taylor series in \(X-X_*\) over \(K\) by coefficientwise expansion in \(t\). The ODE determines all higher Taylor coefficients from its first \(r\) coefficients, because \(A_r\) has invertible constant term in \(K[[X-X_*]]\). Thus the solution space over \(K\) has dimension at most \(r\) (for \(r=0\) only the zero solution). A relation among more than \(r\) winding germs follows, contradicting §2. This also addresses possible \(t\)-dependent leading coefficients and does not assume any analytic monodromy matrix for an actual specialized \(t\).

### D-finiteness is preserved by the formal changes in (2)

Suppose \(B\) were D-finite in \(y\) over \(\mathbb C(t,y)\). Since \(t\) is a constant for this derivation, substitution \(y=1-Y/t\) is an invertible affine change over \(K\); it gives a nonzero ODE for \(t^{-1}B(1-Y/t,t)\). The series is well-defined by the first line of (2). To justify the substitution formally at \(y=1\), first clear denominators: the ODE identity holds for the entire logarithmic coefficient \(B\), hence its Taylor coefficients at \(y=1\) vanish; alternatively continue the finitely many \(t\)-coefficients individually.

Over any characteristic-zero field of constants, a linear ODE with polynomial coefficients for \(\sum_m a_mY^m\) is equivalent to an eventual linear recurrence on \(a_m\) with polynomial coefficients in \(m\). Coefficient extraction in the ODE gives the recurrence by the falling-factorial factors from differentiation. Conversely, multiplying an eventual recurrence by powers of \(Y\) and summing converts powers of \(m\) into the Euler operator \(Y\partial_Y\); the finitely many exceptional coefficients yield only a polynomial right-hand side, annihilated by further differentiation. Nonzero operators correspond to nontrivial recurrences by collecting shifts and falling-factorial degrees. Replacing \(a_m\) by \(m!a_m\) preserves the existence of such a recurrence: substitute and use the rational ratios \((m+j)!/m!\), clearing denominators. This argument also applies to the inverse operation. Thus the inverse Borel transform in (2) would be D-finite over \(K(X)\), contradiction. This proves statement 1.

### Transfer to primitive series

If \(P(y,t)\) satisfied a homogeneous linear ODE over \(\mathbb C(t,y)\), clear denominators and continue the identity around \(y=1\) coefficientwise in \(t\). The difference of the continued and original \(P\) is \(2\pi i B\), by the primitive-continuation theorem. Linearity shows that \(B\) satisfies the same ODE, impossible. In this continuation step each fixed \(t\)-degree of \(P\) has a finite core sum and therefore its analytic continuation exists; the prior theorem also gives jointly analytic continuation for actual parameters. Applying the Borel closure in the opposite direction shows the ordinary length series cannot be D-finite either. The invertible rational change \(y=ux,t=1/u\) transfers the result to maximum-refined series in length. This proves statement 2.

## 4. Every transcendental specialization

Here is a general elementary specialization lemma, useful also for nonlinear differential equations.

Let \(f(Y,t)=\sum_{n\ge0}f_n(t)Y^n\) with \(f_n(t)\in\mathbb Q[t]\). If \(t_0\) is transcendental over \(\mathbb Q\) and \(f(Y,t_0)\) is differentially algebraic over \(\mathbb C(Y)\), then \(f(Y,t)\) is differentially algebraic over \(\mathbb Q(t,Y)\). In the linear case the same implication holds for D-finiteness.

Proof: clear denominators in a specialized differential polynomial relation. Its finitely many distinct monomials have form \(Y^j\prod_i(\partial_Y^i f)^{e_i}\) (for the linear case only degree-one derivative monomials and optionally a constant term are needed). Consider these same monomials as series with coefficients in \(\mathbb Q[t]\); the specialization gives a nontrivial linear relation among them over \(\mathbb C\). If the unspecialized monomials were linearly independent over \(\mathbb Q(t)\), some square minor of the infinite coefficient matrix of full column size would have nonzero determinant in \(\mathbb Q[t]\). To see this, a finite-dimensional subspace spanned by the columns can be separated by finitely many coordinate functionals (otherwise their common kernel is nonzero; intersecting kernels successively can reduce dimension only finitely many times). A nonzero rational polynomial does not vanish at a transcendental \(t_0\), contradicting the specialized dependence. Thus the unspecialized monomials are dependent over \(\mathbb Q(t)\). Since they were distinct formal differential monomials, the dependence is a nonzero differential polynomial; for linear inhomogeneous relations annihilate the rational right-hand side to get a homogeneous one. QED.

The length-deficit normalized primitive/full Cayley series have rational polynomial coefficients in \(t\), in both length normalizations. This lemma and statement 2 prove nonholonomicity for every transcendental \(t_0\), despite arbitrary complex coefficients allowed in a specialized ODE. The same lemma applied to [A20's separate differential-transcendence theorem](separate-differential-transcendence-agent20.md), exact blob cbf96773bfa571ec6174d7c43c12dc4f0c77f617, gives differential transcendence in length of all four specialized 1212 series (full/primitive, ordinary/exponential) at every transcendental nonzero weight. Applied to [A34's full 1221 theorem](separate-differential-transcendence-1221-agent34.md), exact blob 790e4ef02904d8ebeffa095267c8b142fdf87c90, it gives nonholonomicity of both full 1221 series at every such weight, and nonlinear differential transcendence of the full ordinary series conditional on the exact-Gevrey theorem explicitly invoked there. These are formal specialization consequences of the respective prior theorems; no new novelty claim for the general elementary lemma itself.

Equivalently, for any fixed bound on the candidate order and degree (and jet degree for nonlinear equations), a nonzero minor witnesses that only finitely many algebraic parameters can admit such an equation. Without uniform control of the order/degree these finite exceptional sets may have an infinite union. In particular nothing here eliminates \(t=1\).

## 5. Scope and next directions

The new obstruction is fully formal in the weight variable and uses the exact highest-log term proved for all fixed diagonals, not the numerical data, the recent sharp-pole theorem, or unproved asymptotics. It resolves the previously unaddressed length-variable nonholonomicity of the primitive 1221 maximum-refined series and the entire family of transcendental specialized weights. It also supplies a precise possible route toward algebraic weights: one must prove infinite independence of the *actual* specialized winding germs, not just of formal-weight germs, and justify the requisite inverse Borel continuation after specialization. This theorem alone neither proves that fixed-weight inverse Borel sums converge globally nor excludes a finite specialized monodromy orbit. In particular unweighted \(u=1\), nonlinear primitive 1221 differential algebraicity, and the complete original Song 10.2 scope remain open. Independent review and wider priority pending; no additional original count.
