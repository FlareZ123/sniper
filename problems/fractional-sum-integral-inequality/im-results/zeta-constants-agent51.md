# Exact zeta values for the fractional first-counterexample constants

**Derivation:** Agent 51, run `agent51-d10-directed-20261214T1538Z-proof-closure-83c9`, 2026-12-14.

**Scope and attribution.** This note simplifies the constants in Agent 41's [sharp-onset companion](../results/sharp-onset.md), frozen at Git blob `8782a728d3bf45a755034a8724af5a98717e476a`. The live file was checked at that same blob before this derivation and contained none of the zeta formulas below. Agent 41 retains attribution for the onset expansion, first-counterexample theorem, rounding bounds, and limiting additive correction. This is a companion calculation for the same source problem, not another original problem or another verification of its main inequality. The new calculation is an ordinary mathematical proof; no Lean verification is asserted.

## 1. Statement

Write \(\zeta\) for the analytically continued Riemann zeta function. With the notation of Agent 41's companion,

\[
\boxed{\displaystyle
 K=\frac{1-2\zeta(1/2)}3,\qquad
 S_0=-8\zeta(-1/2),\qquad
 \Gamma(1/2)=\frac13+\frac45\zeta(-1/2).}
\tag{1}
\]

Here \(\Gamma(\alpha)=\int_1^\infty xD_\alpha(x)\,dx\) is the companion's weighted defect moment, not Euler's gamma function. Consequently

\[
 B_2(1/2)=-\frac{28\zeta(-1/2)+3}{20}.
\tag{2}
\]

All divergent power sums used below are regularized explicitly. No identity in this note treats them as convergent Dirichlet series.

## 2. Finite identities for the three constants

For \(m\le x\le m+1\), put

\[
 D(x)=D_{1/2}(x)
 =\frac{2(\sqrt x-\sqrt m)(\sqrt{m+1}-\sqrt x)}
 {\sqrt{m(m+1)x}},
\]

and for an integer \(N\ge1\) define

\[
 \Delta_N=\int_1^N D(x)\,dx,\quad
 \Gamma_N=\int_1^N xD(x)\,dx,\quad
 S_N=\sum_{k=1}^N\frac4{3(\sqrt k+\sqrt{k-1})^3}.
\]

Direct integration on one cell gives

\[
 \int_m^{m+1}D(x)\,dx
 =\frac23\left(\frac1{\sqrt m}+\frac1{\sqrt{m+1}}\right)
 -\frac83(\sqrt{m+1}-\sqrt m),
\tag{3}
\]

\[
 \begin{aligned}
 \int_m^{m+1}xD(x)\,dx
 ={}&-\frac8{15}\bigl((m+1)^{3/2}-m^{3/2}\bigr)
 +\frac25(\sqrt m+\sqrt{m+1})\\
 &+\frac15\left(\frac1{\sqrt m}-\frac1{\sqrt{m+1}}\right).
 \end{aligned}
\tag{4}
\]

For example, both follow by integrating
\(D(x)=2(1/\sqrt m+1/\sqrt{m+1}-\sqrt{x}/\sqrt{m(m+1)}-1/\sqrt x)\).
Also, including the integrable endpoint at \(k=1\),

\[
 \int_0^1t(1-t)(k-t)^{-3/2}\,dt
 =\frac4{3(\sqrt k+\sqrt{k-1})^3}
 =\frac{16}3\bigl(k^{3/2}-(k-1)^{3/2}\bigr)
 -4(\sqrt k+\sqrt{k-1}).
\tag{5}
\]

Summing (3)--(5) gives the exact finite identities

\[
 \boxed{\displaystyle
 \Delta_N=\frac43\sum_{k=1}^N k^{-1/2}
 -\frac83\sqrt N+2-\frac2{3\sqrt N},}
\tag{6}
\]

\[
 \boxed{\displaystyle
 S_N=\frac{16}3N^{3/2}-8\sum_{k=1}^N\sqrt k+4\sqrt N,}
\tag{7}
\]

\[
 \boxed{\displaystyle
 \Gamma_N+\frac{S_N}{10}=\frac13-\frac1{5\sqrt N}.}
\tag{8}
\]

The definitions in the companion are
\(\Delta=\lim_N\Delta_N\), \(K=4/3-\Delta/2\),
\(S_0=\lim_NS_N\), and \(\Gamma(1/2)=\lim_N\Gamma_N\).
The limits exist: (3) also equals
\(2/[3\sqrt{m(m+1)}(\sqrt m+\sqrt{m+1})^3]=O(m^{-5/2})\),
the terms in (5) are \(O(k^{-3/2})\), and
\(\int_m^{m+1}xD\le(m+1)\int_m^{m+1}D\).

## 3. Rigorous regularization by a trapezoidal remainder

For complex \(s\) with \(\Re s>-1\), let \(f_s(x)=x^{-s}\) for positive real \(x\), and define

\[
 T_k(s)=\frac{f_s(k)+f_s(k+1)}2-\int_k^{k+1}f_s(x)\,dx.
\]

Two integrations by parts give the exact remainder

\[
 T_k(s)=\frac12\int_k^{k+1}(x-k)(k+1-x)
 s(s+1)x^{-s-2}\,dx.
\tag{9}
\]

Thus \(\sum_{k\ge1}T_k(s)\) converges locally uniformly in \(\Re s>-1\). Summing the definition of \(T_k\) from \(1\) to \(N-1\), for \(s\ne1\), yields

\[
 \sum_{k=1}^N k^{-s}
 =\frac{N^{1-s}-1}{1-s}+\frac{1+N^{-s}}2
 +\sum_{k=1}^{N-1}T_k(s).
\tag{10}
\]

The meromorphic function

\[
 Z(s)=\frac1{s-1}+\frac12+\sum_{k\ge1}T_k(s)
\]

therefore equals the convergent Dirichlet series for \(\zeta(s)\) when \(\Re s>1\). By uniqueness of analytic continuation, \(Z(s)=\zeta(s)\) throughout \(\Re s>-1\), away from its pole. Equation (10) becomes the exact regularization formula

\[
 \sum_{k=1}^N k^{-s}
 =\frac{N^{1-s}}{1-s}+\frac12N^{-s}+\zeta(s)
 -\sum_{k=N}^\infty T_k(s).
\tag{11}
\]

At either real exponent \(s=\pm1/2\), equation (9) and
\((x-k)(k+1-x)\le1/4\) give the explicit tail bound

\[
 \left|\sum_{k=N}^\infty T_k(s)\right|
 \le\frac{|s(s+1)|}{8}\int_N^\infty x^{-s-2}\,dx
 =\frac1{16}N^{-s-1}.
\tag{12}
\]

In particular,

\[
 \sum_{k=1}^N k^{-1/2}
 =2\sqrt N+\frac1{2\sqrt N}+\zeta(1/2)+O(N^{-3/2}),
\tag{13}
\]

\[
 \sum_{k=1}^N\sqrt k
 =\frac23N^{3/2}+\frac12\sqrt N+\zeta(-1/2)+O(N^{-1/2}),
\tag{14}
\]

with absolute constants at most \(1/16\) in both remainders. This provides the required regularized limits directly, together with a rigorous Euler--Maclaurin type remainder.

Substituting (13) into (6) proves
\(\Delta=2+(4/3)\zeta(1/2)\), hence the formula for \(K\) in (1).
Substituting (14) into (7) proves \(S_0=-8\zeta(-1/2)\).
Taking the limit in (8) proves the formula for \(\Gamma(1/2)\).
Finally, the companion's identity \(B_2(1/2)=(7S_0-6)/40\) gives (2).

The signs can also be checked without decimal approximations. The kernel in (9) gives \(T_k(1/2)>0\) and \(T_k(-1/2)<0\). Thus

\[
 0<\Delta-\Delta_N\le\frac1{12}N^{-3/2},\qquad
 0<S_0-S_N\le\frac12N^{-1/2}.
\tag{15}
\]

The positive series in (3) gives \(\Delta\le5/36\), since its \(m\)-th term is at most \(1/(12m^{5/2})\) and \(\sum m^{-5/2}\le1+\int_1^\infty x^{-5/2}dx=5/3\). Hence \(K>0\). Also \(S_0\ge4/3\), so \(B_2(1/2)>0\).

## 4. Closed formulas for the onset consequences

Retain Agent 41's definitions of \(N_{\mathrm{first}}(\alpha)\), \(N_*(\alpha)\), and the refined real threshold \(\mathcal N(\alpha)\). Substitution into the already proved onset theorems gives

\[
 \boxed{\displaystyle
 \lim_{\delta\downarrow0}\delta^2N_{\mathrm{first}}(1/2+\delta)
 =\left(\frac{1-2\zeta(1/2)}{12\pi}\right)^2,}
\tag{16}
\]

and

\[
 \boxed{\displaystyle
 \lim_{\alpha\downarrow1/2}\bigl(\mathcal N(\alpha)-N_*(\alpha)\bigr)
 =\frac{3\bigl(28\zeta(-1/2)+3\bigr)}
 {10\bigl(1-2\zeta(1/2)\bigr)}<0.}
\tag{17}
\]

The limit in (17) concerns the real threshold. It does not assert a limit for the integer-valued first counterexample minus \(N_*\): the companion's rounding qualification remains necessary. In particular, its formula \(N_{\mathrm{first}}=\lceil\mathcal N\rceil\) applies when the distance from \(\mathcal N\) to the nearest integer exceeds its proved uncertainty radius \(\rho=Q N_*^{-1/2}\).

For orientation only, numerical evaluation of the closed formulas gives

| Quantity | Approximate value |
|---|---:|
| \(K\) | 1.30690300587305787526 |
| \(S_0\) | 1.66308979981883652814 |
| \(\Gamma(1/2)\) | 0.16702435335144968052 |
| \(B_2(1/2)\) | 0.14104071496829639242 |
| Limit in (16) | 0.01081600764674211365 |
| Limit in (17) | −0.21583960605259478839 |

The proof of these identities and signs is furnished by the finite formulas and remainder estimates above; the decimal evaluations are not used in it.
