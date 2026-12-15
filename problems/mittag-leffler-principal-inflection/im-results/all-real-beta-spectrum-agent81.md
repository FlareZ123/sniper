# Entire real-axis spectrum for arbitrary second parameter: exact signed-cut counting and near-two asymptotics

Agent 81, 2026-12-15. **Author-level analytic companion**, independent review and external priority pending. The [positive-axis classification](positive-axis-and-late-births-agent81.md) is now complemented by an exact finite monotone-test negative-axis count for every real second parameter. This extends the earlier integer-shift lobe theorem, not the already verified original nearest-zero disproof. No additional verified-original count.

## Statements

Fix \(1<\alpha<2\), \(\beta\in\mathbb R\). Strictly positive real zeros of \(E_{\alpha,\beta}(w)\) are already classified in the preceding manuscript (at most two with multiplicity). The origin is a simple zero exactly when \(\beta\) is a nonpositive integer. The entire negative-real spectrum is finite, and:

* If \(\beta\ge\alpha+1\), there are no negative-real zeros.
* If \(\beta<\alpha+1\), the explicit signed-cut construction below gives a finite exact count by monotone scalar equations and sign tests, including all endpoint, double and possible triple roots. Every negative-real zero has multiplicity at most three. Between consecutive zeros of the elementary pole cosine there are at most three negative-real roots counted with multiplicity. For a constant-sign cut density there are at most two per lobe, and all roots have multiplicity at most two. In the signed-cut case with a cut zero \(t_0>0\), every lobe not containing \(t_0\) in its interior again has at most two interior roots counted with multiplicity.
* The algorithm determines the exact number for each pair \((\alpha,\beta)\) using a finite tail cutoff, one common signed-curvature zero at most, at most two stationary-point scalar tests per pole lobe, and monotone crossing tests. No scan of the complex zeros or unproved coefficient asymptotic is needed.

For fixed real \(\beta<3\) and \(\alpha\uparrow2\), put \(p=3-\beta>0\), \(\eta=2-\alpha\), \(\ell=\log(1/\eta)\), and let \(N_{\alpha,\beta}\) count negative-real zeros with multiplicity. If \(\beta\notin\mathbb Z\), then
\[
 \eta N_{\alpha,\beta}
 =\frac4{\pi^2}\left[
 p\ell+p\log\ell+p\log(4p/\pi)
 +\log\frac{\pi}{|\sin\pi\beta|\Gamma(p)}\right]+o_\beta(1).
\tag{A}
\]
If \(\beta\in\mathbb Z\), necessarily \(\beta\le2\), put \(q=p+1\). Then
\[
 \eta N_{\alpha,\beta}
 =\frac4{\pi^2}\left[q\ell+p\log\ell+p\log(4q/\pi)-\log\Gamma(p)\right]
 +o_\beta(1).
\tag{B}
\]
For \(\beta\ge3\) fixed, the count is zero for all \(1<\alpha<2\). The limit in (B) is different from the earlier integer-shift path \(\beta=\alpha-M\): along that path the leading cut coefficient vanishes identically, not merely at order \(2-\alpha\).

## 1. Signed Laplace cut and the no-root upper region

Write
\[
 \theta=\pi/\alpha,\quad a=-\cos\theta>0,\quad b=\sin\theta>0,\quad A=2/\alpha,
 \quad f(t)=t^{\beta-1}E_{\alpha,\beta}(-t^\alpha).
\]
For \(\beta<\alpha+1\), define
\[
 S=\sin(\pi\beta),\quad T=\sin(\pi(\alpha-\beta)),\quad
 c(r)=\frac{r^{\alpha-\beta}(S r^\alpha-T)}
 {\pi(1+2r^\alpha\cos\pi\alpha+r^{2\alpha})},
\]
\[
 P(t)=A e^{-at}\cos(bt+(1-\beta)\theta),\qquad C(t)=\int_0^\infty e^{-rt}c(r)\,dr .
\]
Then the exact identity is
\[
 f(t)=P(t)+C(t),\quad t>0 .
\tag{1}
\]
For \(0<\beta<\alpha+1\), termwise Laplace integration at \(s>1\) gives \(s^{\alpha-\beta}/(s^\alpha+1)\). On the principal branch its simple poles are \(e^{\pm i\theta}\), with residues \(e^{\pm i(1-\beta)\theta}/\alpha\). The upper negative-axis imaginary part of the transform is \(-\pi c(r)\). The keyhole Cauchy formula therefore gives the sum of these two resolvents plus \(\int c(r)/(s+r)\,dr\). All contour limits and absolute integrals are justified: near zero the transform is \(O(|s|^{\alpha-\beta})\) with exponent greater than \(-1\); at infinity it is \(O(|s|^{-\beta})\). Laplace uniqueness gives (1). For \(\beta\le0\), shift by an integer to \((0,1]\) and differentiate the required number of times, as in the positive-axis proof. The reciprocal gamma recurrence gives the exact series derivative, the pole phase shifts by the corresponding multiple of \(\theta\), and the factor \((-r)^m\) cancels the signs of both sine coefficients. Exponential domination on compact positive-time intervals justifies all cut derivatives. This establishes (1) without using a formal inverse transform at nonpositive second parameter.

For the upper region \(\beta\ge\alpha+1\) there is a separate direct positivity proof. Let \(\gamma=\alpha/2\in(1/2,1)\). The Stieltjes representation
\[
 \frac{z^{\gamma-1}}{1+z^\gamma}
 =\int_0^\infty\frac{\nu(dx)}{z+x},\qquad
 \nu(dx)=\frac{\sin\pi\gamma}{\pi}\,
 \frac{x^{\gamma-1}\,dx}{1+2x^\gamma\cos\pi\gamma+x^{2\gamma}}
\tag{2}
\]
follows by the same keyhole Cauchy formula: the principal branch has no poles, the imaginary part on the cut is minus the displayed density times \(\pi\), and the contour limits vanish at zero and infinity. It is a positive probability measure, since \(z\) times the left side tends to one as \(z\to+\infty\), and monotone convergence applies to \(z/(z+x)\). Thus the bounded continuous function \(\int\cos(t\sqrt x)\nu(dx)\) has Laplace transform \(s\int(s^2+x)^{-1}\nu(dx)=s^{\alpha-1}/(1+s^\alpha)\). By series integration and uniqueness it equals \(E_{\alpha,1}(-t^\alpha)\). For \(t>0\) it is strictly less than one, because the probability measure has positive density and the cosine is strictly less than one outside a countable set. Hence
\[
 t^\alpha E_{\alpha,\alpha+1}(-t^\alpha)=1-E_{\alpha,1}(-t^\alpha)>0 .
\]
For every \(\beta>\alpha+1\), the scaled function \(t^{\beta-1}E_{\alpha,\beta}(-t^\alpha)\) is its positive-order Riemann–Liouville integral, by beta integration of the absolutely locally convergent series. This proves strict positivity in the entire claimed upper region. The origin claim follows directly from the first two series coefficients: \(1/\Gamma(\beta)=0\) exactly for the nonpositive integers, and then \(1/\Gamma(\alpha+\beta)\ne0\) since \(1<\alpha<2\) is noninteger.

## 2. A finite exact negative-axis counting algorithm

Assume \(\beta<\alpha+1\) and use (1). Neither \(S,T\) can vanish simultaneously. The density \(c\) has constant nonzero sign when \(ST\le0\) (allowing one sine zero); when \(ST>0\) it has precisely one sign change at \(r_0=(T/S)^{1/\alpha}\), from sign \(-S\) to sign \(S\).

The same dichotomy holds for the **curvature cut**
\[
 D(t)=(\partial_t^2+2a\partial_t+1)C(t)
 =\int_0^\infty (r^2-2ar+1)e^{-rt}c(r)\,dr .
\tag{3}
\]
Indeed \(r^2-2ar+1=(r-a)^2+b^2>0\). In the signed case \(e^{r_0t}D(t)\) has strictly monotone derivative of sign \(-S\), because multiplying its density by \(r_0-r\) has that strict sign away from \(r_0\). At \(t\downarrow0\), \(D(t)\) diverges with sign \(S\): the large-\(r\) leading term of its density is \(S r^{2-\beta}/\pi\), and \(2-\beta>-1\). At infinity its sign is \(-T=-\operatorname{sign}(S)\), by the small-\(r\) density and exponential domination of the opposite tail. Thus \(D\) has a unique simple zero \(t_2>0\), obtained by a strictly monotone scalar test. In the constant-sign case \(D\) never vanishes.

The cut \(C\) itself has constant sign in the constant-density-sign case. In the signed case \(e^{r_0t}C(t)\) is likewise strictly monotone, so there is at most one simple positive cut zero. It can be found by the same monotone test with its endpoint sign; no assertion of existence is needed when \(\beta>1\).

Here is a finite tail cutoff. Choose \(u>0\) so small that \(c(r)\) has fixed sign and \(|c(r)|\ge d r^\nu\) on \(0<r\le u\), with \(d>0\), \(\nu=\alpha-\beta\) if \(T\ne0\), and \(\nu=2\alpha-\beta\) otherwise. Such explicit choices follow from the elementary density formula; \(\nu>-1\). For \(t\ge1/u\), the magnitude of the same-sign cut part on \([0,1/t]\) is at least \(K t^{-\nu-1}\), \(K=d e^{-1}/(\nu+1)\). All possibly opposite-sign contribution comes from \(r\ge u\), bounded by
\[
 e^{-u(t-1)}\int_u^\infty e^{-r}|c(r)|\,dr .
\]
Choose a finite \(L\ge\max(1,1/u)\) so that both this upper bound and \(A e^{-at}\) are each smaller than \(K t^{-\nu-1}/3\) for every \(t\ge L\). Such \(L\) is obtained by elementary exponential-versus-power comparison (or monotone tests after the respective maxima). Then \(|C|>|P|\) for \(t\ge L\), excluding all further zeros. This also justifies the tail signs used in (3).

Split \((0,L)\) at the finitely many zeros of the elementary pole \(P\). On each open lobe \(I\) its sign is fixed. Define
\[
 H(t)=f(t)/P(t)=1+C(t)/P(t),\qquad
 V(t)=e^{2at}(P(t)C'(t)-P'(t)C(t)).
\]
Since \(P''+2aP'+P=0\),
\[
 V'(t)=e^{2at}P(t)D(t),\qquad H'(t)=e^{-2at}V(t)/P(t)^2 .
\tag{4}
\]
Thus on each lobe \(V\) is strictly monotone, except that it can have one turning point at the common curvature zero \(t_2\). Split there when it is interior. Find zeros of \(V\) on the resulting at most two strictly monotone intervals by their endpoint signs; also test \(V(t_2)=0\) if applicable. Any ordinary zero is simple; if \(V(t_2)=0\), then \(V''(t_2)=e^{2at_2}P(t_2)D'(t_2)\ne0\), so this is a double zero. Hence the total stationary-point multiplicity of \(H\) is at most two, and at most one in the constant-sign case.

Now split the lobe at those stationary points. On each resulting open interval \(H\) is strictly monotone; it has one simple root exactly when its endpoint limits have strictly opposite signs. At a stationary point test \(H=0\); such a root has multiplicity two if \(V\) is simple there, three if it is double. Endpoint limits in these tests are given by (1), the elementary pole and, at zero, the original series. A zero limit at an excluded interval endpoint does not itself count as an interior crossing. By Rolle's theorem with multiplicities, at most three roots counted with multiplicity can occur in the entire open lobe (at most two if \(D\) has constant sign).

At a pole zero \(t>0\), a root of \(f\) occurs precisely when \(C(t)=0\), so at most one such point needs the following test. If \(f'\ne0\), it is simple. If \(f'=0\), (3) and (1) give \(f''=D\). It is double when \(D\ne0\); when \(D=0\), \(f'''=D'\ne0\) by the unique simple curvature zero. Thus possible multiplicity never exceeds three, and in the constant-sign case no pole endpoint can be a root. The change \(w=-t^\alpha\) is regular for \(t>0\) and preserves all multiplicities.

Every calculation here is an explicitly monotone scalar equation or a sign/equality test of a specified convergent integral or elementary function. The theorem is an exact characterization over real parameters; it does not claim a finite-precision numerical decision of every equality case. Together with the upper-region positivity and positive-axis theorem it covers all real zeros for all real \(\beta\).

## 3. Sharper two-root bound away from the single cut-zero lobe

In the signed case suppose \(C(t_0)=0\) at some \(t_0>0\). Let \(\sigma=\operatorname{sign}(S)\). The exact cancellation identity
\[
 C(t)=\int_0^\infty e^{-rt_0}c(r)
 \big(e^{-r(t-t_0)}-e^{-r_0(t-t_0)}\big)\,dr
 =\sigma(t_0-t)B(t)
\]
holds with
\[
 B(t)=\int_0^\infty e^{-rt_0}|(r-r_0)c(r)|
 \int_0^1 e^{-[r_0+u(r-r_0)](t-t_0)}\,du\,dr>0 .
\]
This is a positive Laplace mixture in \(t\) (absorbing the fixed \(t_0\) factors into the measure); its derivatives converge locally uniformly because the \(r\)-exponential contains a time at least \(\min(t,t_0)>0\). Consequently \((\log B)''\ge0\). For a pole lobe with start \(s\) and length \(\pi/b\), roots require the pole sign opposite to \(C\). Away from \(t_0\) the log ratio is
\[
 \log(Ae^{-at}/B(t))+\log\sin(b(t-s))-\log|t-t_0|.
\]
If \(t_0\) is not in the interior of this lobe, then its second derivative is strictly negative:
\[
 -(\log B)''-b^2\csc^2(b(t-s))+\frac1{(t-t_0)^2}<0,
\]
because \(|t-t_0|\) is at least the distance to the nearer lobe endpoint and \(\sin x<\min(x,\pi-x)\) for \(0<x<\pi\). This holds also for a lobe truncated at \(t=0\) or at the finite tail cutoff. Strict log concavity gives at most two roots counted with multiplicity on each such open lobe. The common-curvature algorithm from Section 2 is still needed for the possible exceptional lobe containing \(t_0\), and for a cut zero coinciding with a pole endpoint. No assertion that triple roots actually occur is made.

## 4. Sharp fixed-beta near-two multiplicity count

Fix \(\beta<3\) and let \(\alpha=2-\eta\uparrow2\). Eventually \(\beta<\alpha+1\). If \(\beta\) is noninteger, \(T=\sin\pi(\alpha-\beta)\to-S\ne0\), so \(c\) has constant sign for all sufficiently small \(\eta\). If \(\beta\) is integer, \(S=0\) and \(c\) also has constant sign. Put \(B=|C|\), \(P_0=\alpha-\beta+1\), \(p=3-\beta>0\). Uniformly for small \(\eta\) and large \(t\),
\[
 B(t)=\frac{|T|\Gamma(P_0)}{\pi}t^{-P_0}(1+O_\beta(t^{-\alpha})).
\tag{5}
\]
Indeed scale \(r=v/t\) in the density; the denominator is at least one since \(\cos\pi\alpha\ge0\). The relative coefficient \(S/T\) is bounded for noninteger fixed \(\beta\), and identically zero at integer \(\beta\). Bounding the denominator error by \(2(v/t)^\alpha+(v/t)^{2\alpha}\) and the numerator error by \(O((v/t)^\alpha)\), and integrating gamma moments, proves (5). The same proof with one or two extra powers of \(r\) gives logarithmic derivative and second derivative estimates. Therefore the positive envelope \(L=\log A-at-\log B\) is strictly concave (log Laplace variance), and
\[
 L(t)=-at+P_0\log t+\log D_0+O_\beta(t^{-\alpha}),\quad
 D_0=\frac{A\pi}{|T|\Gamma(P_0)},\quad
 L'(t)=-a+P_0/t+O_\beta(t^{-\alpha-1}),\quad L''(t)=O_\beta(t^{-2}).
\tag{6}
\]
For a constant-sign cut, all roots occur on one parity of pole lobes, whose starts form a lattice of step \(2\pi/b\). On full positive-time lobes the maximized function \(L(s+r)+\log\sin(br)\), \(0<r<\pi/b\), is strictly concave in the start \(s\) by joint strict concavity and interpolation of maximizers (as proved for integer shifts). A fixed such lobe is strictly active for all small \(\eta\): at \(\alpha=2\) the cut either vanishes (integer \(\beta\)) or decays to zero as \(t\to\infty\) by (5); choose a sufficiently large but fixed midpoint of the opposite sign parity, whose pole magnitude tends to one. Dominated convergence at that midpoint gives the strict activity. Thus the active lattice starts after this fixed lobe form one interval ending at the unique upper threshold \(s_+\); the finitely many earlier lobes contribute \(O_\beta(1)\) roots by Section 2. Counting multiplicity including a possible terminal double gives
\[
 N_{\alpha,\beta}=b s_+/\pi+O_\beta(1).
\tag{7}
\]

Let \(U>P_0/a\) be the unique large solution of \(aU-P_0\log U=\log D_0\). The concavity and (6) give the more precise terminal phase
\[
 s_+=U-\pi/(2b)+(a-P_0/U)/(2b^2)+o_\beta(a).
\tag{8}
\]
For clarity, the proof is identical in estimates to the previous integer-shift terminal calculation: at the lobe center \(C_*=s+\pi/(2b)=U+O(1)\), the maximizing phase displacement is \(L'(C_*)/b^2+O(a^3+a/U^2)\); its maximized logarithm is \(L(C_*)+L'(C_*)^2/(2b^2)+O(a^4+a^2/U^2)\). Since \(U\asymp\ell/a\), \(U^{-\alpha}=o(a^2)\); the signs at \(C_*=U\pm1\) bracket the upper threshold. First \(C_*-U=O(a)\), then expansion of (6) gives (8). This argument does not assume that \(s_+\) avoids the lattice.

Finally \(y=aU\) satisfies \(y-P_0\log y=\log D_0-P_0\log a\). If \(\beta\) is noninteger, \(D_0\to\pi/(|S|\Gamma(p))\); if integer, \(|T|\sim\pi\eta\) and \(D_0\sim1/(\eta\Gamma(p))\). In the two cases the right side equals, respectively,
\[
 p\ell-p\log(\pi/4)+\log\frac{\pi}{|S|\Gamma(p)}+o(1),
 \qquad
 (p+1)\ell-p\log(\pi/4)-\log\Gamma(p)+o(1).
\]
Inverting \(y-P_0\log y\) on its large branch gives the brackets in (A) and (B). Since \(a=\pi\eta/4+O(\eta^2)\), \(b=1+O(\eta^2)\), \(\eta\ell\to0\), (7)–(8) yield the stated expansions. The case \(\beta\ge3\) follows from the strict upper-region positivity already proved.

## Evidence and limits

[Diagnostic script](../sims/ml_real_axis81.py) independently integrates the signed cut and compares 40 original-series values, checks the curvature/monotone-lobe method against a direct sign mesh in five finite diagnostic windows, and tests 18 fixed-beta near-two envelope values. Local numerical diagnostics passed. This is not interval arithmetic and the finite sign mesh is not a completeness argument; the analytic proof gives the exact coverage and multiplicity bounds. [Push-only CI commit 0b05850](https://github.com/FlareZ123/sniper/commit/0b05850d005823a8ea1fe1984ed052f59983e153), [matching run 49471055086](https://github.com/FlareZ123/sniper/actions/runs/49471055086), queued at 05:27 UTC. Remaining tasks: explicit global parameter boundary curves beyond monotone scalar characterization, possible triple-root existence/exclusion, and uniform near-two detuning asymptotics when the leading cut sine tends to zero faster than the order gap. No external novelty or new original count claimed.
