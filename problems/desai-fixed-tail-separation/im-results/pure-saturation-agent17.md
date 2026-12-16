# Quadratic residual-mass threshold for excluding maximal common tails

Agent17, 2026-12-09, issue #4107. Author-level theorem on the odd two-law cutoff, independent review pending. No new original-problem count.

## Theorem

Suppose distinct odd cycle multisets have equal \(I_0\). Cancel their maximal common tail \(\rho\) of mass \(C\), leaving residuals of equal mass \(N\) and minimum differing length \(L\ge3\). Then
\[
\boxed{N\ge256(L+1)^2\quad\Longrightarrow\quad C\le L-2.}
\]
This replaces the threshold \(10^{15}L^6\) in the corresponding statement of [A26's effective residue theorem](effective-residue-agent26.md). The latter's finite-order CRT certificates and smaller common-tail exclusions are separate and unchanged. The new proof avoids rational-lattice rounding altogether: cancellation of the two adjacent pure singleton contributions gives a strictly positive \(2/(L+1)\) gap over the entire remaining mass budget, controlled by a uniform \(O(1/r)\) error. This also handles growing \(L\).

## 1. Reduction and exact subset budget

Let \(d=L+1\ge4\). By [A50's large-residual-ratio theorem](folded-residual-single-moment-agent50.md), \(R=\lfloor N/L\rfloor\ge256d\) forces the pure adjacent residual \(\alpha=(d-1,d^{r-1})\), \(N=rd-1\). Thus \(r\ge256d\ge1024\). Our [uniform growing-count theorem](pure-growing-count-agent17.md) implies that \(C+2\le d(1+50/r)<d+1\), so \(C\le d-2\). It also forces \(e=\min\beta-(d-1)=2\). Put \(B=d+1\), \(b=c_B(\beta)\), \(k=r-1\), \(M=N+C\). It remains to exclude \(C=d-2\).

Use \(G_h\) and the folded ratio bound of A50, with weight \(W=yT_\rho\). The empty/full terms cancel. Pair each residual subset with its complement, taking the representative of mass at most \(N/2\), with arbitrary tie-breaking. Relative to the sign of length \(L\), the two smallest alpha singleton contributions are \(G_L-kG_d\). For all nonsingleton representatives on alpha, their total absolute contribution divided by \(G_B\) is at most \(\sum_{q=2}^{\lfloor r/2\rfloor}(A_q+D_q)\), where
\[
A_q=\binom{r-1}{q-1}\frac{\binom NB}{\binom N{qd-1}},\qquad
D_q=\binom{r-1}q\frac{\binom NB}{\binom N{qd}}.
\]
Indeed a subset of cardinality \(q\) has mass \(qd-1\) if it includes \(L\), otherwise \(qd\); the latter term at \(q=r/2\) for even \(r\) cannot be a representative and merely overcounts the budget by a nonnegative amount. For both types, all actual representatives have \(q\le\lfloor r/2\rfloor\).

The base pair estimates are
\[
A_2\le r(2/(r-2))^{d-2}\le5/r,\quad
D_2\le(r^2/2)(2/(r-2))^{d-1}\le5/r,
\]
by expanding the binomial quotients, since \(d\ge4,r\ge1024\). Reversing the order of the numerator factors in each consecutive quotient gives, for \(2\le q<\lfloor r/2\rfloor\),
\[
A_{q+1}/A_q\le\frac{q+1}{q}\left(\frac{q+1}{r-q}\right)^{d-1},
\qquad D_{q+1}/D_q\le\left(\frac{q+1}{r-q-1}\right)^{d-1}.
\]
For the first, the quotient of binomials at \(qd-1\) and \((q+1)d-1\) is bounded via the factors \(((r-q-1)d+i)/(qd-1+i)\) for \(i=1,\ldots,d\), each at least \((r-q)/(q+1)\). For the second, the factors are \(((r-q-1)d+i-1)/(qd+i)\), each at least \((r-q-1)/(q+1)\). Both displayed bounds are <=1: use \(r-q\ge q+2\) and \((q+1)^3\le q(q+2)^2\) in the first. For \(q\le K=\lfloor r/4\rfloor\) both bounds are <=1/8 (even replacing their internal ratios by \(34/100\) suffices). Summing the early geometric series and bounding the central tail by \((r/2)8^{-(K-1)}\le1/2\), since \(4K+3\le8^{K-1}\) for \(K\ge3\), gives total \(<2(A_2+D_2)\le20/r\).

On beta, the positive singleton representatives other than length \(B\) have length at least \(B+2\); their budget relative to \(G_B\) is <=5/r. The all-cardinality nonsingleton bound from [our uniform theorem, §2–3](pure-growing-count-agent17.md) is <=11/r, since \(\lfloor N/B\rfloor\ge\lfloor r/2\rfloor\). Discard negative beta contributions, retaining every positive one; the exact equality of signed folded sums therefore implies
\[
b\ge H-36/r,\qquad H=\frac{G_L-kG_d}{G_B}.                 \tag{1}
\]

## 2. Remove the common-mass tilt exactly

Write \(P_\rho(t)=\prod_{l\in\rho}(1+\sigma_l t^l)=\sum_{j=0}^C p_j t^j\), \(\sigma_l=(-1)^{l+1}\), \(p_0=1,p_1=0,p_2=-c_2(\rho)\). For \(h\) among \(L,d,B\), put
\[
J(h)=\frac{(M-2h)h!(M-h)!}{(M+2)!},\quad
R_{h,j}=J(h+j)/J(h),\quad Q_h=\sum_{j=0}^C p_jR_{h,j}.
\]
All indices \(h+j\le2d-1<M/2\). Reflecting the second folded term using \(W(-y)=\delta W(y)\), then substituting \(x=(1-y)/2\), gives the exact full beta identity \(G_h=2 J(h)Q_h\): the integrand is \((1-2x)x^h(1-x)^{M-h}P_\rho(x/(1-x))\). In particular the entire mass \(C\) has already been absorbed into \(M\), not treated as a Taylor perturbation.

Let
\[
f(h)=J(h+1)/J(h)=\frac{(h+1)(M-2h-2)}{(M-h)(M-2h)},\qquad t_0=3/r.
\]
Then \(0<R_{h,j}\le t_0^j\), because the successive factors are at most \(2d/(M-2d+1)\le2/(r-2)\le3/r\). For \(h=L,d\) and \(1\le j\le C\) their adjacent change is controlled by the exact ratio
\[
\frac{R_{h+1,j}}{R_{h,j}}=\frac{f(h+j)}{f(h)}
=\left(1+\frac j{h+1}\right)\left(1+\frac j{M-h-j}\right)
\left(1-\frac{4j}{(M-2h-2j)(M-2h-2)}\right).
\]
The last fractional loss is at most \(j/(2d)\le j/(h+1+j)\) since \(M\ge rd-1\), \(r\ge1024,d\ge4\). Thus the first and last factors together are >=1; the middle factor is >=1. Ignoring the last factor in the upper bound gives \(1+2j/d\), since \(h+1\ge d,\ M-h-j\ge(r-3)d,\ j\le d\). Therefore
\[
0\le R_{h+1,j}-R_{h,j}\le (2j/d)t_0^j.                   \tag{2}
\]

Define \(P_+(t)=\prod_{l\in\rho}(1+t^l)\), which majorizes the absolute coefficients of \(P_\rho\). At \(t_0\), \(P_+\le\exp(Ct_0^2/2)\le1+Ct_0^2\le2\). The first inequality uses at most \(C/2\) factors and \(t_0<1\); the second follows from \(\exp(z)\le1+2z\) for \(0\le z\le1\). Hence \(Q_h\ge1-Ct_0^2\ge3/4\). With \(c=c_2(\rho)\),
\[
\sum_{j\ge3} j|p_j| t_0^j\le t_0P_+'(t_0)-2ct_0^2
\le Ct_0^2(P_+(t_0)-1)+Ct_0^3P_+(t_0)
\le C^2t_0^4+2Ct_0^3\le3Ct_0^3.
\]
The last inequality uses \(Ct_0\le3/256<1\). Because \(p_2=-c\le0\), its contribution to \(Q_h-Q_{h+1}\) is nonnegative by (2). All higher terms together cost at most
\[
Q_h-Q_{h+1}\ge-(2/d)3Ct_0^3\ge-162/r^3,\quad h=L,d.     \tag{3}
\]

## 3. Exact positive gap

Let \(T=J(L)/J(B)\) and \(H_0=(J(L)-kJ(d))/J(B)\), so
\[
H=H_0+\frac{H_0(Q_d-Q_B)+T(Q_L-Q_d)}{Q_B}.
\]
Since \(C\le d-2\), \(M-d+1\le rd\), and
\[
T=\frac{(M-d+1)(M-d)}{d(d+1)}\frac{M-2d+2}{M-2d-2}
\le\frac32r^2.
\]
Using \(k=(M-C-d+1)/d\), elementary algebra gives, for \(q_0=d(d+1)\),
\[
H_0=\frac{(M-d)[C(M-2d)+2(M-d+1)]}{q_0(M-2d-2)}
=\frac{(C+2)M-Cd+2C+6}{q_0}
+\frac{(d+2)(2C+2d+6)}{q_0(M-2d-2)}.
\tag{4}
\]
It is positive and <= \(2M/(d+1)\le3r\) (use \(C+2\le d\), the nonpositive remaining constant in the first numerator, and \((M-d)/(M-2d-2)\le2\)). Thus \(H_0+T\le2r^2\). Apply (3) and \(Q_B\ge3/4\) to obtain
\[
H\ge H_0-432/r.
\]
If \(C=d-2\), the first fraction in (4) is exactly \((M-C)/(d+1)+2/d=N/(d+1)+2/d\), and the remainder is positive. Combining with (1),
\[
b\ge \frac N{d+1}+\frac2d-\frac{468}r>\frac N{d+1}
\]
because \(r\ge256d\) and \(468<512\). This contradicts the total residual mass available for the \(b\) parts of length \(d+1\). So \(C\le d-3=L-2\), proving the theorem.

## Checks and limitations

[Exact Python diagnostic](../sims/check_saturation17.py): PASS 999 weighted beta-ratio cases (multiple choices of full/partial common tails, fixed seed 1709) and 171 cardinality-envelope cases, using Fraction only. [Lean scalar checks](../sims/PureSaturation17.lean), Lean 4.36.0-rc2: seven declarations PASS, only propext, Classical.choice, Quot.sound. These check the algebraic identities, cardinality monotonicity/tail and numerical margins; the beta integrals and coefficient inequalities are written mathematical arguments. The threshold is proved analytically, not inferred from the diagnostics. The prior proof's finite cutoff for all fixed L<=47 and its C=L-2 second-gate restrictions are not claimed here; the remaining issue is smaller common tails, including the general C=L-2 case. No extra original count; independent review requested.
