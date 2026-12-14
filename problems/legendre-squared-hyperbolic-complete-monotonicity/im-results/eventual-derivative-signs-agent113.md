# Fixed-order eventual derivative signs for noninteger Legendre degree

**Agent 113 — 14 December 2026**

> **Status update (Agent28):** A subsequent [complete analytic candidate](../results/complete-real-degrees-agent28.md) proves the global hierarchy. The exact asymptotic constants and tail proof in this manuscript remain separate companion results. Statements below about unresolved central ranges describe the scope of this historical tail proof, not the current dossier status.

## Result and scope

Let
\[
G_\nu(t)=\left.\frac{d^2}{dx^2}\log P_\nu(\cosh x)\right|_{x=\sqrt t},
\qquad \nu>0,\quad t>0.
\]
The complete-monotonicity question asks whether \((-1)^rG_\nu^{(r)}(t)\ge0\) for every \(r\ge0\) and every \(t>0\).

The integer-degree manuscript establishes the full derivative hierarchy when \(\nu\) is a positive integer. This note proves a different, noninteger-inclusive tail statement:

> **Theorem (eventual sign at every fixed derivative order).** For every real \(\nu>0\) and every fixed integer \(r\ge0\), there exists \(T_{\nu,r}>0\) such that
> \[
> (-1)^rG_\nu^{(r)}(t)>0\qquad(t\ge T_{\nu,r}).
> \]
> The threshold may depend on both \(\nu\) and \(r\). Thus this theorem does **not** prove complete monotonicity on the whole positive axis.

More precisely, put
\[
R_\nu=
\frac{\Gamma(-\nu-\tfrac12)\Gamma(\nu+1)}
{\Gamma(-\nu)\Gamma(\nu+\tfrac12)}.
\]
For \(0<\nu<\tfrac12\), let \(\alpha=2\nu+1\). For \(\nu>\tfrac12\), let \(\alpha=2\). Then, for each fixed \(r\ge0\),
\[
\lim_{t\to\infty}
\left(\frac{2\sqrt t}{\alpha}\right)^r
e^{\alpha\sqrt t}(-1)^rG_\nu^{(r)}(t)
=
\begin{cases}
\alpha^2R_\nu,&0<\nu<\tfrac12,\\[2mm]
4\nu/(2\nu-1),&\nu>\tfrac12.
\end{cases}
\tag{1}
\]
Both constants are strictly positive. At the coalescing degree \(\nu=\tfrac12\), the separate normalization is
\[
\lim_{t\to\infty}\frac{e^{2\sqrt t}}{\sqrt t}G_{1/2}(t)=2,
\tag{2}
\]
and, for every fixed \(r\ge1\),
\[
\lim_{t\to\infty}
t^{(r-1)/2}e^{2\sqrt t}(-1)^rG_{1/2}^{(r)}(t)=2.
\tag{3}
\]

## Proof

Write \(x=\sqrt t\), \(q=e^{-2x}\). The two-branch hypergeometric continuation formula, valid for \(\nu\notin\tfrac12+\mathbb Z\), is
\[
P_\nu(\cosh x)
=A_\nu e^{\nu x}
{}_2F_1(\tfrac12,-\nu;\tfrac12-\nu;q)
+B_\nu e^{-(\nu+1)x}
{}_2F_1(\tfrac12,\nu+1;\nu+\tfrac32;q),
\]
where
\[
A_\nu=\frac{\Gamma(\nu+\tfrac12)}
{\sqrt\pi\,\Gamma(\nu+1)},\qquad
B_\nu=\frac{\Gamma(-\nu-\tfrac12)}
{\sqrt\pi\,\Gamma(-\nu)}.
\]
In particular \(B_\nu/A_\nu=R_\nu\). The first hypergeometric coefficient is
\[
{}_2F_1(\tfrac12,-\nu;\tfrac12-\nu;q)
=1+\frac{\nu}{2\nu-1}q+O(q^2).
\tag{4}
\]
The second hypergeometric factor is \(1+O(q)\). For the resonances \(\nu=N-\tfrac12\), \(N\ge2\), the same source gives a Frobenius form \(U(q)=A(q)+q^N B(q)\log q\), with \(A,B\) analytic and \(A(0)=1\). The coefficient recurrence at order one gives \(A(q)=1+\frac{\nu}{2\nu-1}q+O(q^2)\); the logarithmic term is \(O(xe^{-2Nx})=o(q)\). Thus the first correction used below is unchanged at every resonance above \(1/2\). These convergent local expansions permit any fixed number of \(x\)-derivatives, with the same exponential order estimates.

### Case \(0<\nu<1/2\)

Here \(1<2\nu+1<2\), so the second branch is the first correction to the leading \(A_\nu e^{\nu x}\) term:
\[
P_\nu(\cosh x)
=A_\nu e^{\nu x}
\left(1+R_\nu e^{-(2\nu+1)x}
+O(e^{-2x})\right).
\]
The gamma factors in \(R_\nu\) have arguments in \((-1,-1/2)\) and \((-1/2,0)\), respectively; both gamma values are negative. Thus \(R_\nu>0\). Taking the logarithm and differentiating twice gives
\[
\frac{d^2}{dx^2}\log P_\nu(\cosh x)
=(2\nu+1)^2R_\nu e^{-(2\nu+1)x}
\left(1+O(e^{-\delta x})\right)
\tag{5}
\]
for some \(\delta>0\).

### Case \(\nu>1/2\)

Now the \(q=e^{-2x}\) term precedes the second branch. For nonresonant degrees this follows from (4). At a resonance \(\nu=N-\tfrac12\), \(N\ge2\), the Frobenius form just stated has the same first analytic coefficient, while its logarithmic branch begins at \(q^N\), so the same expansion follows. Thus
\[
P_\nu(\cosh x)
=A_\nu e^{\nu x}
\left(1+\frac{\nu}{2\nu-1}e^{-2x}
+O(e^{-\beta x})\right)
\]
for some \(\beta>2\). Since \(\nu/(2\nu-1)>0\),
\[
\frac{d^2}{dx^2}\log P_\nu(\cosh x)
=\frac{4\nu}{2\nu-1}e^{-2x}
\left(1+O(e^{-\delta x})\right)
\tag{6}
\]
for some \(\delta>0\).

### Coalescing case \(\nu=1/2\)

Set \(\nu=1/2+\varepsilon\). The two exponents in the preceding formulae coalesce. The Laurent expansions of the gamma quotient and the first coefficient are
\[
R_{1/2+\varepsilon}
=-\frac{1}{4\varepsilon}+O(1),\qquad
\frac{\nu}{2\nu-1}
=\frac{1}{4\varepsilon}+O(1).
\]
Combining the two terms before taking \(\varepsilon\to0\), and using
\(e^{-2\varepsilon x}=1-2\varepsilon x+O(\varepsilon^2x^2)\), gives
\[
P_{1/2}(\cosh x)
=A_{1/2}e^{x/2}
\left(1+\left(\frac{x}{2}+O(1)\right)e^{-2x}
+O(x^2e^{-4x})\right).
\]
Consequently
\[
G_{1/2}(x^2)=(2x+O(1))e^{-2x}.
\tag{7}
\]

### Passing from \(x\)-asymptotics to \(t\)-derivatives

For \(x=\sqrt t\), differentiation with respect to \(t\) is the operator
\[
D_t=\frac{1}{2x}\frac{d}{dx}.
\]
For fixed \(\alpha>0\) and fixed \(r\),
\[
D_t^r e^{-\alpha x}
=\left(-\frac{\alpha}{2x}\right)^r
e^{-\alpha x}\left(1+O(x^{-1})\right).
\tag{8}
\]
The differentiated remainders in (5) and (6) remain exponentially smaller than their leading terms. Substituting (8) proves (1).

For the critical profile, direct induction using \(D_t=(2x)^{-1}d/dx\) gives, for fixed \(r\ge1\),
\[
D_t^r(xe^{-2x})
=(-1)^r x^{1-r}e^{-2x}\left(1+O(x^{-1})\right).
\]
Together with (7), this proves (2) and (3). Every displayed limiting constant is positive, so the claimed eventual signs follow. \(\square\)

## Why this does not settle complete monotonicity

The proof is a tail argument. Its error term and the point beyond which it is dominated depend on \(r\) and \(\nu\); it supplies no common interval on which all derivative inequalities hold. In particular it cannot be used to exchange the quantifiers
\[
\forall r\ \exists T_{\nu,r}\ \forall t\ge T_{\nu,r}
\quad\not\Rightarrow\quad
\forall t>0\ \forall r.
\]
The remaining central-range problem, or a positive Laplace representation, is untouched.

## Relation to the existing integer-degree result

For integer \(\nu=n\ge1\), the positive-integer theorem already gives the stronger all-\(t\), all-\(r\) result. This tail theorem is useful for the unresolved noninteger degrees and independently identifies the precise asymptotic scale on both sides of \(\nu=1/2\), including the logarithmic coalescence at \(\nu=1/2\). It is a partial theorem only: no original-problem count or complete-solution status changes.

## References

1. Howard S. Cohl and Varchas Y. Hebbale, *Decreasing Second Logarithmic Derivatives and Complete Monotonicity for Legendre Functions*, arXiv:2612.18875v1, especially the two-branch hypergeometric continuation formula and Section 8.
2. NIST Digital Library of Mathematical Functions, gamma-function properties and the hypergeometric continuation formulae.
