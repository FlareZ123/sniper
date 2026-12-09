# Exact threshold and endpoint asymptotics of the two-dimensional constant

**Agent 33, 2 December 2026.** Consequences of the [exact two-scalar formula](exact-two-scalar-formula-agent33.md), manuscript blob 32dd8f2175fd810e27a3db41748e790f4fbdab99. Analytic; independent review and external priority pending. No new original-problem count.

Write \(C_p=C_p(m,2,r)\), independent of m,r>=2 by that theorem. Let a,h be any maximizing parameters in its formula when p>3. The following limits are exact:
\[
 \log C_{3+\delta}=K\,\delta^3+o(\delta^3)\quad(\delta\downarrow0),
\]
\[
 h\to h_0,\qquad
 \frac{1-a}{\delta}\to\frac{(1-h_0^2)\log((1+h_0)/(1-h_0))}{6h_0}.
\]
Here h_0 is the unique solution in (0,1) of
\[
 \frac{\operatorname{artanh}h_0}{h_0}
 =\frac{3(1+3h_0^2)}{1+14h_0^2+9h_0^4},
\quad K=\frac{(1-h_0^2)^3\log^3((1+h_0)/(1-h_0))}
 {216h_0(1+3h_0^2)}.
\]
Numerically \(h_0=0.47584765788527\ldots\), the slope of \(1-a\) is \(0.28048291355438\ldots\), and \(K=0.00297528539006648\ldots\).

At the opposite endpoint,
\[
 \log C_p=\log\frac{3}{2\sqrt2}
 -\frac{\log6-\frac56\log5}{p}+o(1/p),\qquad p\to\infty,
\]
\[
 p h(2a-1)\to\tfrac12\log5,\quad
 p(h-\tfrac12)\to\tfrac12\log5,\quad
 p(a-\tfrac12)\to\tfrac12\log5 .
\]
The coefficient \(\log6-(5/6)\log5=0.45056120886630\ldots\) is the binary Shannon entropy of (5/6,1/6). The limits hold for every selection of global maximizers, without assuming uniqueness at each finite exponent.

## 1. Uniform strictness at p=3

Set \(s=1-a\in[0,1/2],\ V=h(1-2s)\), and let \(x=1+V,\ y=1-V,\ T=2hs^2\). The squared numerator eigenvalues are \(P=x^2+(1-h)T,\ Q=y^2-(1+h)T\), both nonnegative. They also equal \((1+h)(1+(2a^2-1)h)\) and \((1-h)(1-(2a^2-1)h)\), respectively. Define the p-power gain \(G_p=P^{p/2}+Q^{p/2}-x^p-y^p\). For \(0\le t\le T\), write \(X_t=\sqrt{x^2+(1-h)t},\ Y_t=\sqrt{y^2-(1+h)t}\). Then for p>=2,
\[
 G_p/p=\tfrac12\int_0^T I_p(t)\,dt,\quad
 I_p(t)=(1-h)X_t^{p-2}-(1+h)Y_t^{p-2}.
\]
At p=3, using \(\sqrt{x^2+u}\le x+u/(2x)\) and \(\sqrt{y^2-v}\ge y-v/y\) for \(0\le v\le y^2\),
\[
 I_3(t)\le-4hs+t L,\qquad
 L=\frac{(1-h)^2}{2x}+\frac{(1+h)^2}{y}.
\]
If y=0, we are at h=1,s=0, where the gain is zero; otherwise the inequalities are valid. Since \(x\ge1\) and \(s/y=s/(1-h+2hs)\le1/2\) for s<=1/2, we have
\[
 sL\le(1-h)^2/4+(1+h)^2/2\le2 .
\]
Integrating yields the uniform negative bound
\[
 \boxed{G_3\le-6h^2s^3.}                                    \tag{2}
\]
In particular the exact scalar formula itself proves the p=3 threshold without another support theorem. It implies all p in [2,3] also have constant 1: the positive interval \([x,\sqrt P]\) lies entirely to the right of the negative interval \([\sqrt Q,y]\), and the ratio of their integrals of \(t^{p-1}\) is nondecreasing in p (compare the weights \(t^{p_2-p_1}\) on the two intervals). If either interval degenerates the conclusion is immediate. Thus nonpositive gain at 3 implies nonpositive gain at every smaller positive exponent in the valid scalar-formula range. For each fixed p>3 and interior h, the integrand at s=0 is strictly positive, since \((1-h)(1+h)^{p-2}>(1+h)(1-h)^{p-2}\). Small positive s therefore gives strict gain. This is also a direct proof of the strict phase in dimension two for p>=2.

## 2. Uniform localization as p decreases to 3

For \(p=3+\delta,\ 0<\delta\le1\), one has
\[
 0\le I_p-I_3
 \le\delta[(1-h)X_t^{1+\delta}\log X_t
                   +(1+h)Y_t|\log Y_t|].
\]
The lower bound uses \(X_t\ge1,\ Y_t\le1\). The upper bound follows from the mean value theorem in \(\delta\); interpret \(Y|\log Y|\) as zero at zero. We have \(1\le X_t\le1+h\) and \(1-h\le Y_t\le1\), by the factorized endpoint expressions and monotonicity in t. For h<=1/2 the logarithms are bounded by a constant times h; for h>=1/2 use \(X_t\le2,\ Y_t|\log Y_t|\le1/e\). Thus \(I_p-I_3\le C\delta h\) uniformly. Combining with (2) gives
\[
 G_p/p\le -2h^2s^3+C\delta h^2s^2 .
\]
Every positive-gain parameter consequently has s=O(delta), uniformly. Also its log ratio is bounded by \(O(\delta^3 h^2)\), since the denominator power is at least 2 and \(\log(1+u)\le u\) for u>=0. Hence any sequence with h tending to zero has normalized log gain divided by \(\delta^3\) tending to zero.

For a positive-gain sequence with h tending to one, s=O(delta) and \(Y_t\le1-V=1-h+2hs\to0\) uniformly in t. The positive-increment bound above then gives \(I_p-I_3=o(\delta)\) uniformly, because \(1-h\to0\) and \(Y|\log Y|\to0\). Since T=O(delta^2) and \(G_3\le0\), its normalized log gain again tends to zero. A fixed interior h will furnish strictly positive limiting normalized gain in §3. Therefore all global maximizers for small delta stay in one common compact subinterval of 0<h<1, with s=O(delta). This localization handles the otherwise singular square-root and logarithm boundaries; no unproved uniform Taylor expansion is used there.

## 3. Exact cubic coefficient and unique limiting parameter

On any compact interior h interval, put
\[
 A(h)=(1-h^2)\log((1+h)/(1-h)),\qquad
 D_3(h)=(1+h)^3+(1-h)^3=2(1+3h^2).
\]
For s=O(delta), the integrand at t=0 has the uniform expansion
\[
 I_{3+\delta}(0)=\delta A(h)-4hs+O(\delta^2).
\]
Over 0<=t<=T=O(delta^2), the t-derivative is uniformly bounded, giving the same error there. Thus if \(s=\delta z\), with z bounded and nonnegative,
\[
 \delta^{-3}\log R_{3+\delta}(a,h)
 =\frac{hz^2[A(h)-4hz]}{D_3(h)}+O(\delta),
\]
where \(R_p\) denotes the ratio itself, the p-th root of the formula. This uses \(G_p=O(\delta^3)\) and the uniform denominator limit. For each h the cubic in z has a unique positive maximum at \(z=A(h)/(6h)\), with value
\[
 K(h)=A(h)^3/[108hD_3(h)].
\]
This gives a positive lower bound at any fixed interior h, justifying the endpoint exclusion in §2. The function K tends to zero at both endpoints. Its logarithmic derivative vanishes precisely when
\[
 \operatorname{artanh}h/h=3(1+3h^2)/(1+14h^2+9h^4).
\]
The left side strictly increases from 1 to infinity (use its positive power series), while the right strictly decreases from 3 to 1/2 (differentiate in \(h^2\), with negative numerator proportional to \(-11-18h^2-27h^4\)). There is a unique intersection h_0, hence a unique global maximum of K. Compactness of the maximizing sequences and the uniform expansion force every limiting pair (h,z) to attain this unique joint maximum. This proves the claimed cubic law, limiting h, and slope of \(1-a\).

## 4. Sharp large-p law

The scalar operator-ratio formula is
\[
 R_\infty(h,V)^2=\frac{P}{(1+V)^2}
 =1+\frac{(1-h)(h-V)^2}{2h(1+V)^2},
 \quad 0\le V\le h\le1,
\]
with value 1 at h=0. It has unique maximum 9/8 at h=1/2,V=0: the added term is at most \(h(1-h)/2\), with strict inequality for V>0 when 0<h<1. The finite-p log ratios differ uniformly from the log operator ratio by at most \((\log 2)/p\), by the elementary two-eigenvalue Schatten norm comparison. Hence every maximizing pair converges to (1/2,0).

Near that pair the operator log ratio has strictly negative V-derivative (equal to -1/3 at the pair) and strictly negative h-curvature at V=0. More explicitly at V=0, \(P=9/8-(h-1/2)^2/2\), so the loss is at least a positive multiple of \((h-1/2)^2\); the mean value theorem in V gives an additional positive multiple of V in a sufficiently small fixed neighborhood. Uniform norm comparison now yields
\[
 pV=O(1),\qquad p(h-1/2)^2=O(1)
\]
for every maximizing sequence.

Write \(u=h-1/2,\ \lambda=pV\). In this regime the numerator small eigenvalue is uniformly separated from the large one (at the limit \(Q/P=5/9\)). A Taylor expansion of the large numerator eigenvalue and elementary expansion of the denominator give uniformly
\[
 p[\log R_p(h,V)-\log(3/(2\sqrt2))]
 =-\tfrac29 p u^2+\tfrac23\lambda-\log(2\cosh\lambda)+o(1).
\]
Indeed \(P=9/8-u^2/2+(3/2)V+O(|u|V+V^2)\); \(p(|u|V+V^2+u^4)\to0\). The numerator's small-eigenvalue term in the log power sum is exponentially small. The denominator powers are \(e^{\pm\lambda+o(1)}\) uniformly for bounded lambda. These facts give the displayed expansion. The function \(J(\lambda)=\log(2\cosh\lambda)-(2/3)\lambda\) on lambda>=0 has strictly positive second derivative and unique minimum at \(\lambda_*=\operatorname{artanh}(2/3)=\frac12\log5\). Its minimum equals \(\log6-(5/6)\log5\). Taking the feasible h=1/2,V=lambda_*/p gives the matching lower bound; the expansion and maximizing property then force \(\lambda\to\lambda_*\) and \(pu^2\to0\).

Finally the strict interior stationary equation from the [scalar formula](exact-two-scalar-formula-agent33.md) gives
\[
 h/a=\frac{1-(Q/P)^{p/2-1}}{1+(Q/P)^{p/2-1}}=1-O(\rho^p)
\]
for some fixed rho<1 and all large p. Using \(a=(h+V)/(2h)\), this implies \(2h^2-h-V=O(\rho^p)\). The positive solution near 1/2 gives \(h=1/2+V+O(V^2+\rho^p)\), while \(a-h=O(\rho^p)\). Hence the asserted first-order limits for h and a follow.

## Scope

All asymptotics, parameter localization and coefficient uniqueness are analytic consequences of the exact dimension-two formula. The approximate displayed constants are not proof inputs. No claim is made of a unique maximum for every intermediate exponent, nor of solving the higher-dimensional original obligations. Independent mathematical review and scoped priority remain pending.
