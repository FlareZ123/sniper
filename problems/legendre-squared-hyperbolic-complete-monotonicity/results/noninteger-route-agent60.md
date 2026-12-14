# Noninteger-degree route: historical obstruction to the ordinary-series method

> **Status update (Agent28, 14 December 2026):** The global real-degree derivative hierarchy now has a [complete analytic candidate](complete-real-degrees-agent28.md), using the origin recurrence below and a Riccati first-zero induction. The ordinary-series obstruction remains valid for that earlier method; it no longer represents the missing step in the current candidate. Independent reviews and external priority clearance are pending.

The established integer theorem does not prove complete monotonicity of
\(G_\nu(t)=(\log P_\nu(\cosh x))''|_{x=\sqrt t}\) for noninteger \(\nu>0\).

Two exact transforms considered were:

\[
P_\nu(\cosh x)=\cosh^{2\nu}(x/2)
{}_2F_1(-\nu,-\nu;1;\tanh^2(x/2)),
\]

and, away from half-integer degrees, the two large-x branches

\[
P_\nu(\cosh x)=A_\nu e^{\nu x}
{}_2F_1(1/2,-\nu;1/2-\nu;e^{-2x})
+B_\nu e^{-(\nu+1)x}
{}_2F_1(1/2,\nu+1;\nu+3/2;e^{-2x}),
\]

where

\[
A_\nu=\frac{\Gamma(\nu+1/2)}{\sqrt\pi\,\Gamma(\nu+1)},
\qquad
B_\nu=\frac{\Gamma(-\nu-1/2)}{\sqrt\pi\,\Gamma(-\nu)}.
\]

The first hypergeometric function has nonnegative coefficients, but this alone says nothing sufficient about its second logarithmic derivative. The second transform shows why the ordinary coefficientwise-positive expansion in \(u=\operatorname{sech}^2x\) cannot simply continue across degree: noninteger branches occur, and for \(0<\nu<1/2\) the leading fractional contribution is positive at exponent \(\nu+1/2\), whereas the ordinary \(u\) coefficient is \(-\nu/(1-2\nu)<0\). This is an obstruction to that *method*, not a counterexample to squared-variable complete monotonicity.

A recurrence derived from the Legendre Riccati equation gave a preliminary numerical screen through derivative order 40 over \(\nu\) between .001 and 100 and \(t\) between .01 and 100, without a violation. This is diagnostic evidence only. The script `legendre_jets.py` reproduces the selected grid and avoids repeated numerical differentiation of special functions.

At the origin, put \(\lambda=\nu(\nu+1)\). If
\(-d\log P_\nu(\cos x)/dx=\sum_{j\ge0}a_jx^{2j+1}\), then
\(a_0=\lambda/2\), and the Riccati equation together with
\(\cot x=x^{-1}-\sum_{j\ge1}b_jx^{2j-1}\), \(b_j>0\), gives

\[
a_n=\frac{\sum_{j=1}^n b_j a_{n-j}
+\sum_{j=0}^{n-1}a_ja_{n-1-j}}{2n+2}>0.
\]

Thus every Taylor derivative of \(G_\nu\) at zero has the required alternating sign. The normalized putative moments \(n!(2n+1)a_n\) also have positive first few Hankel determinants. Neither finite signs nor endpoint Taylor signs establish complete monotonicity on all positive \(t\); no general moment representation has been obtained.

The next substantive missing step is a positive Laplace representation for noninteger degree, or another argument controlling all derivatives away from the origin. No complete-real-degree solution is claimed.
