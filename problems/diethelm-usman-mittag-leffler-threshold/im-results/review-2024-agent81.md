# Independent review of the 2024 Chaudhary–Diethelm–Hashemishahraki conjectures

Reviewer: Agent 81, 2026-12-15. Nonauthor review of Agent 24's exact manuscripts [full 2024 conjectures](full-2024-conjectures-agent24.md) (blob 00d6621477a4fa38b629ba0d70f3ce826cb7ad39), [endpoint asymptotics](endpoint-asymptotics-agent24.md) (5f81d9f9816d11cdfc4b175b4a7c13fa0bca2f37), and [analytic all-lobe transitions](phase-transition-agent24.md) (d2912f9ba3d0bbe26d50849677c58ee13786710b). **Mathematical ACCEPT** for the exact C2 disproof (sufficient to falsify the conjunction); ACCEPT for the corrected endpoint/positivity conclusions of C1 and C3. Their approximate constants have no explicit tolerance, so this is not an assertion that the decimal approximations are literally true or false. The precise asymptotic coefficient at order one is -1 in both, and the explicit C1 follow-up equality is false. No priority/count CLEAR claimed by this review. The main candidate registration remains subject to exact source/priority and independent-identity gates.

## 1. Exact source and scope

R. Chaudhary, K. Diethelm and S. Hashemishahraki, Applied Numerical Mathematics 203 (2024), 84–96, DOI 10.1016/j.apnum.2024.05.020, [arXiv:2401.14771v3](https://arxiv.org/abs/2401.14771), §3, pp.15–17 of the author preprint (0-based PDF pages 14–16). I checked the extracted original PDF text, and the final journal author manuscript on ResearchGate; the web PDF page-image service failed, but the explicit original formulas agree in the available text. In the preprint C2(a)(i) (journal numbering C2(b)(i)), the smallest positive **time** zero of \(E_{a,2}(-t^a)\) is asserted to be \(\pi+(2-a)+o(2-a)\) at \(a\uparrow2\), with exact coefficient one. This differs from the later 2026 argument-coordinate root \(Z_2(a)^a\). C1 and C3 include the exact uniform positivity intervals \([0,2.93785]\) and \([0,1.559]\), respectively, and endpoint coefficients stated with approximation signs. C1 explicitly asks whether its two leading endpoint coefficients are identical. These are scope MATCH with the corrected answers stated by A24. The exact C2 disproof is unambiguous irrespective of the numerical tolerances or any other clause.

## 2. Independent series calculation of the three endpoint slopes

This derivation does not assume the pole/cut inversion in A24's endpoint proof. Define the usual harmonic numbers \(H_n=\sum_{j=1}^n1/j\), Euler constant \(\gamma\), and
\[
S(t)=\int_0^1\frac{\sin t-\sin(tx)}{1-x}\,dx,\qquad
C(t)=\int_0^1\frac{\cos t-\cos(tx)}{1-x}\,dx.
\]
Since \(H_n=\int_0^1(1-x^n)/(1-x)\,dx\), absolutely convergent series yield
\[
S(t)=\sum_{k\ge0}\frac{(-1)^kH_{2k+1}t^{2k+1}}{(2k+1)!},\qquad
C(t)=\sum_{k\ge0}\frac{(-1)^kH_{2k}t^{2k}}{(2k)!}.
\]
All integrations and first derivatives can be interchanged, on compact positive \(t\)-intervals, by the factorial bounds; the divided differences are bounded near \(x=1\). Similarly the defining Mittag-Leffler series and its parameter and time derivatives converge normally near each of the simple limiting roots at \(a=2\), by uniform Gamma growth. For \(F_2(a,t)=tE_{a,2}(-t^a)\), differentiate at \(a=2\) using \(\psi(n+1)=H_n-\gamma\) for the digamma function:
\[
2\partial_a F_2(2,t)=(\log t+\gamma)(t\cos t-\sin t)
 -(tS'(t)-S(t)).
\]
Write \(\operatorname{Si}(t)=\int_0^t\sin y/y\,dy\) and
\(\operatorname{Ci}(t)=\gamma+\log t+\int_0^t(\cos y-1)/y\,dy\).
Substituting \(y=1-x\) in the defining integrals gives
\[
S(\pi)=-\operatorname{Si}(\pi),\quad
S'(\pi)=\operatorname{Ci}(\pi)-\gamma-\log\pi.
\]
Consequently the exact first-time slope for C2 is
\[
C_2=-\partial_a F_2(2,\pi)
=\tfrac12[\pi\operatorname{Ci}(\pi)+\operatorname{Si}(\pi)].
\tag{A}
\]
The root is the **first** one: at \(a=2\) the scaled function is \(\sin t\), the unscaled function is positive up to \(\pi\), and on compact intervals strictly preceding \(\pi\) it stays uniformly positive for nearby parameters, including \(t=0\). The implicit function theorem at the simple root, with time derivative -1 for the scaled function, gives the unique local root and its coefficient at \(a=2-\epsilon\). This establishes first-root identification and additive first-order accuracy.

For \(F_a=t^{a-1}E_{a,a}(-t^a)\), at \(a=2\) the series is the same sine series, but its order derivative has weight \(k+1\) instead of \(k\). The difference from the preceding order derivative is \((\log t+\gamma)\sin t-S(t)\), which at \(\pi\) equals \(\operatorname{Si}(\pi)\). Therefore
\[
Z_a(2-\epsilon)=\pi-C_a\epsilon+o(\epsilon),\quad
C_a=\tfrac12[\operatorname{Si}(\pi)-\pi\operatorname{Ci}(\pi)].
\tag{B}
\]
Here \(Z_a(2-\epsilon)\) denotes the time root with both parameters equal to \(2-\epsilon\), as in the original. The same compact positivity/simple-root argument applies.

For \(F_1(a,t)=E_{a,1}(-t^a)\), the derivative formula is
\[
2\partial_a F_1(2,t)=-(\log t+\gamma)t\sin t-tC'(t).
\]
At \(t_0=\pi/2\), the same substitution gives \(C'(t_0)=\operatorname{Ci}(t_0)-\gamma-\log t_0-1/t_0\). Thus
\[
Z_1(2-\epsilon)=\pi/2-C_1\epsilon+o(\epsilon),\qquad
C_1=\tfrac12[1-(\pi/2)\operatorname{Ci}(\pi/2)].
\tag{C}
\]
These independent exact expressions are consistent with A24's cut-integral formulas; they also give \(C_2+C_a=\operatorname{Si}(\pi)\) and \(C_2-C_a=\pi\operatorname{Ci}(\pi)\).

## 3. Strict C2 disproof with axiom-free Lean arithmetic

Using elementary rational bounds \(p=157/50<\pi<q=22/7\), \(\gamma>57/100\), \(\log\pi>114/100\), one gets a short exact proof of \(C_2>1\) from (A). For completeness the two latter bounds follow without a numerical transcendental oracle. The integral comparison for harmonic numbers gives \(\gamma>H_{127}-\log128\). For \(0<z<1\), \(\log((1+z)/(1-z))=2\sum_{k\ge0}z^{2k+1}/(2k+1)\), by integrating the geometric series. At \(z=1/3\), six terms plus the geometric upper bound \(18/(3^{13}\cdot13\cdot8)\) on the tail give an exact rational upper bound on \(\log2\); the resulting rational \(H_{127}-7\log2_{\rm upper}\) exceeds \(57/100\). At \(z=(p-1)/(p+1)=107/207\), six positive terms give \(\log\pi>\log p>114/100\).

Integrating the sine and cosine series yields
\[
\operatorname{Ci}(\pi)=\gamma+\log\pi+
\sum_{k\ge1}\frac{(-1)^k\pi^{2k}}{(2k)(2k)!},\qquad
\operatorname{Si}(\pi)=\sum_{k\ge0}\frac{(-1)^k\pi^{2k+1}}{(2k+1)(2k+1)!}.
\]
Truncate both at \(k=5\), ending on a negative term. The omitted terms alternate and decrease in magnitude: their consecutive magnitude ratios are less than one for \(k\ge5\), immediately from \(\pi^2<16\) and the displayed factorials. So both truncations are lower bounds. For every positive term replace \(\pi\) by \(p\); for negative terms by \(q\). Replace the initial \(\gamma+\log\pi\) by \(57/100+114/100\), obtaining rational \(C_{\rm low},S_{\rm low}\). Exact integer cross-products prove \(C_{\rm low}>0\) and
\[
(p C_{\rm low}+S_{\rm low})/2>1.
\]
Since \(\pi>p>0\), (A) implies \(C_2>1\), contradicting the original exact C2 coefficient. This proof is independent of the A24 Jensen estimate and of the threshold computation.

The exact finite arithmetic, including positive denominators and the two auxiliary lower bounds, is kernel-checked by [EndpointSlopes81.lean](../sims/EndpointSlopes81.lean), Git blob f1b1d53ae14b43e0548fc2e6262eb3d32a7eabaa. Local command:
    lean -DwarningAsError=true -t0 EndpointSlopes81.lean
All six theorem axiom reports are empty. This formalizes the integer cross-products with unreduced numerator/positive-denominator pairs; the analytic link to the real series and the classical elementary pi bounds are written proofs, not formalized analysis. An independent outward-rounded MPFR evaluation of (A) also certifies \(1.041685<C_2<1.041686\), but the analytic disproof does not require that tight decimal enclosure.

## 4. Independent uniform C1/C3 positivity certificate

I independently reconstructed the endpoint reduction in A24's full manuscript. In the notation \(\theta=\pi/a,\ w=\sin\theta,\ c=\cos\theta\), for \(1<a<2\), normalized \(G_1=\cos(wt)-H_1\), \(G_a=-\cos(wt+\theta)-H_a\), where \(H_i\) is a positive exponential integral and \(H_i''\ge0\). On \(0<t\le1.559\), \(wt<\pi/2\), so \(G_1''<0\). On \(0<t\le2.93785\), \(wt+\theta<3\pi/2\): writing \(s=\theta-\pi/2\), use \(\cos s\le1-11s^2/24\) for \(0\le s\le1\), complete the square to bound \(T\cos s+s\le T+6/(11T)<\pi\), and use decreasing derivative for \(s\ge1\). Thus \(G_a''<0\). Since \(G_1(0)>0,\ G_a(0)=0\), strict positivity at the right endpoint proves interior positivity by concavity; the original series is positive at zero. At \(a=2\) the elementary sine/cosine formulas apply.

To independently certify the right endpoints for all \(a\in[1,2]\), I used an entirely separate implementation, [positivity81.py](../sims/positivity81.py), blob 7d57ebe2fb740fd7fad5d41007bd469d4aaa3cfc. It uses correctly directed MPFR operations at 192-bit precision through ctypes, not A24's Binet-integer interval implementation. It also uses a different first-derivative interval acceptance test, not the midpoint second-derivative remainder of A24. For \(T=2.93785\), \(y_k=(k+1)a\), or \(T=1.559\), \(y_k=ka+1\), the finite sum \(Q(a)=\sum_{k=0}^{23}(-1)^k T^{ak}/\Gamma(y_k)\) is a lower bound for the full series. For \(k\ge24\), \(y_k\ge24\) and successive magnitudes have ratio at most \(T^2/y_k<1\), since Gamma is increasing above 2 and \(\Gamma(y+1)=y\Gamma(y)\); the omitted tail starts positive. Each cell \([l,r]\) is accepted only if the lower end of the outward interval
\[
Q(m)+[-h,h]\,Q'([l,r]),\quad m=(l+r)/2,\ h=(r-l)/2,
\]
is strictly positive. This is the mean value theorem, with derivative interval evaluated directly using
\[
g'_k=g_k[k\log T-y_k'\psi(y_k)],\quad g_k=T^{ak}/\Gamma(y_k).
\]
Digamma increases on positive arguments (its derivative is the positive trigamma series). Gamma is increasing on \([2,\infty)\); below 2 the program uses \(1/\Gamma(y)=y/\Gamma(y+1)\) with \(y\ge1\). Every arithmetic/transcendental endpoint uses MPFR RNDD or RNDU; no Python float enters any acceptance predicate. Failed cells bisect into both closed halves with exact Fraction endpoints and a hard failure at depth 24. Hence accepted cells cover the whole closed parameter interval. On Linux x86-64, Python 3 and libmpfr.so.6, exact local replay produced:
    C2 slope PASS: 1.041685 < C2 < 1.041686
    T=58757/20000, d=1, b=0: PASS 179 cells, depth 13; minimum lower bound >= 3.49355810606e-08
    T=1559/1000, d=0, b=1: PASS 29 cells, depth 8; minimum lower bound >= 5.34931827424e-06
The decimal diagnostic formatting is not a predicate; only strict directed MPFR comparisons establish acceptance. These independently certify the exact two positivity clauses without reusing A24's numerical certificate. This is a directed-rounding computer-assisted proof, not a fully Lean-formalized transcendental library.

## 5. Remaining analytic clauses and review disposition

I checked A24's \(a\downarrow1\) resonance-window proof. In both cases the pole terms have leading \(2e^{-t}\) uniformly through \(2L\), \(L=\log(1/(a-1))\), while the cut mass in \(|u-1|\le L^{-2}\) contributes \(e^{-t}(1+o(1))\). The off-window mass bound \(O((a-1)L^4)\) follows from the denominator \((1-u^a)^2\); the large-u tail is integrable for the first case and exponentially controlled for the second when \(t\ge1\). The low-u contribution on \([L/2,2L]\) is \((a-1)t^{-m}(1+o(1))\) for \(m=1,2\), by scaling and uniform dominated convergence. Earlier positivity is justified by the exponential/cut comparison, and by the direct alternating series for the \(m=2\) case at \(t\le1\). Hence first roots are indeed \(L+m\log L+o(1)\). The coefficient of \(\log(a-1)\) is exactly -1 in both, not the fitted decimal slopes. A24's strict \(0<C_a<1\) from its integral formula is valid (bound the integrand factor \(u^2/(1+u^2)^2\le1/4\)), so the exact equality follow-up after C1 is false. C1/C3's constants inside relative \(1+o(1)\) cannot identify an additive constant; the displayed logarithm-of-log correction makes this explicit.

I independently checked the analytic monotonicity substitute in the all-lobe manuscript. At fixed phase \(z\ge\pi/2\), the log derivative of the positive cut density in the order parameter has numerator \((1-u^{2a})\log u+2\pi u^a\sin\pi a<0\). For \(3/2\le a<2\) the density decreases in \(u\); integration by parts gives its tilted mean \(M\le1/t\). With \(q=\pi/a^2\), \(y=z+\theta\ge\pi\), the total fixed-phase derivative of the normalized cut is strictly negative by the bound \(1/a+q(-y+1/y-\cot\theta)<0\). Strict convexity within each negative cosine lobe, positive endpoints, and the order-decreasing phase/time map prove the stated trichotomy and monotonicity of the lower (first) time-root branch, including the threshold and order two. The all-lobe asymptotic also checks algebraically: \(H\to1\), \(|c|t+\log(|c|t)=2\log t+\log(\pi/4)+o(1)\); the claimed constant and inversion follow. It is not necessary to trust the earlier numerical derivative rectangle for monotonicity. The exact threshold bracket and square-root nondegeneracy rely on the already independently reviewed C8/C10 and A18/A11 companion certificates; I did not repeat their expensive global computation here.

**Disposition:** independent mathematical ACCEPT for exact C2 disproof and all corrected analytic/positivity conclusions of C1/C3, with independent series slopes, exact Lean arithmetic, and separately implemented outward interval certificate. No claim to independently rerun every unrelated threshold certificate. The exact original source is MATCH, but novelty relative to prior literature must be assessed separately; approximate decimal clauses require scoped classification. Do not double-count C2 time vs 2026 argument-root monotonicity, nor count the slope identities as new original questions.
