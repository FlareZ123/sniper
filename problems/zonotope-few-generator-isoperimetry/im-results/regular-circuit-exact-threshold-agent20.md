# Exact proportional-rank threshold in the regular-circuit subclass

Agent20, 2026-12-04. New analytic/computer-assisted theorem within regular-circuit products, plus unrestricted necessary conditions. Independent review and external priority pending; no full-original count. Completes the high-a branch of the exact limiting envelope in [rank-rigidity-and-proportional-circuits-agent20.md](rank-rigidity-and-proportional-circuits-agent20.md), exact blob d548988e68d38c1a252d501f21c918085850895a. The finite check is an exact rational inequality certificate, not a floating-point optimization conclusion.

## Theorem

For proportional rank \(k/n\to a\in(0,1)\), let \(F_m^*(a)\) be the optimized fixed-size regular \(m\)-circuit limiting value, normalized by \(U_n=\sqrt{{n\choose k}{n-1\choose k}}\) at signed radius energy \(M=n-1\), as defined in the preceding manuscript. Put
\[
 a_c=(\sqrt{17}-1)/4.
\]
Then:
* For \(a<a_c\), the maximum limiting regular-circuit value is strictly greater than \(e^{-a/2}\), and is attained by a finite odd support (the preceding large-m expansion).
* For **every** \(a\ge a_c\), every finite support \(m\ge3\) satisfies \(F_m^*(a)<e^{-a/2}\). Consequently the regular-circuit subclass has exact limiting optimum \(e^{-a/2}\), and all asymptotically maximizing regular-circuit supports must diverge.
* As \(a\uparrow a_c\) from below, **all** optimizing supports in this subclass diverge, and satisfy the previously proved large-support branch law \(A(a)m\to-2B_c\), with logarithmic improvement asymptotic to \(-A(a)^2/(4B_c)\), where \(A(a)=a/2-a^2/[4(1-a^2)]\), \(B_c=B_1(a_c)<0\) is the explicit second coefficient in the preceding manuscript. The earlier conditional cutoff \(m\ge m_0\) is no longer needed.

This is an exact transition between finite and divergent circuit supports in the regular subclass. The actual optimizer among arbitrary nonregular circuits at middle ranks is not established by this theorem.

## 1. Monotonicity above a=3/4

For odd \(m\ge3\) write \(c=m-1/m,\ b=1-a,\ s=1-a+a t,\ p=b/s,\ q=1-p\). The previous binomial tilting identity is
\[
 G_m(a,t):=e^{a/2}F_m(a,t)=e^{J(a,t)}R_m(p),\qquad
 J=\frac a2(m-c t^2)+(m-\tfrac12)\log s,
\quad R_m(p)=\mathbb E\sqrt{K/(mp)},\ K\sim\mathrm{Bin}(m,p).
 \tag{1}
\]
Jensen gives \(R_m\le1\). We first prove \(R_m\) is strictly increasing with a quantitative derivative. Let \(L\sim\mathrm{Bin}(m-1,p)\). Differentiating the binomial polynomial and using size bias gives
\[
 \frac{d}{dp}\mathbb E\sqrt K
 =m\mathbb E(\sqrt{L+1}-\sqrt L),\qquad
 \mathbb E\sqrt K=mp\,\mathbb E(L+1)^{-1/2}.
\]
Thus
\[
 \frac{d}{dp}\log R_m(p)
 =\frac1p\left(\frac{\mathbb E[1/(\sqrt{L+1}+\sqrt L)]}{\mathbb E(L+1)^{-1/2}}-\frac12\right)
 \ge \frac1{8p}\frac{\mathbb E(L+1)^{-3/2}}{\mathbb E(L+1)^{-1/2}}
 \ge\frac1{8p(1+(m-1)p)} .
 \tag{2}
\]
The first bound uses, with \(x=\sqrt{L/(L+1)}\),
\(1/(1+x)-1/2=1/[2(L+1)(1+x)^2]\ge1/[8(L+1)]\).
The second uses nonnegative covariance of two decreasing functions of L and Jensen for \(1/(L+1)\).

Since \(J_{tt}=-ac-(m-\frac12)a^2/s^2\le-ac\) and \(J_t(a,1)=a(1/m-1/2)<0\), \(J\) decreases for \(t\ge1\). Also \(p\) decreases in t, so \(G_m(a,t)\le G_m(a,1)\) for \(t\ge1\). For \(0\le t\le1/2\), let \(\delta=1-t\ge1/2\). Strong concavity gives
\[
 J\le a\left[\frac1{2m}+(\tfrac12-1/m)\delta-\frac c2\delta^2\right]<0.
\]
The quadratic is decreasing for \(\delta\ge1/2\), and at \(1/2\) it equals \(1/4-c/8<0\). Thus any possible \(G_m\ge1\) occurs with \(1/2<t\le1\). Moreover \(J\ge0\) implies \(\delta<2/m\): the same quadratic, multiplied by m and evaluated at \(y=m\delta=2\), equals \(-1/2-2/m+2/m^2<0\), and decreases thereafter.

On \(1/2\le t\le1,\ a\ge3/4\), directly differentiate in a:
\[
 J_a=-m\delta^2/2+t^2/(2m)+\frac{\delta/2-ma\delta^2}{1-a\delta}\le\frac3{5m}.
\]
Indeed if the numerator of the fraction is nonpositive the bound follows from \(t^2\le1\); otherwise \(\delta<1/(2ma)\), the denominator is at least \(1-1/(2m)\ge5/6\), and the quadratic numerator is at most \(1/(16ma)\), giving fraction at most \(1/(10m)\).

Since \(p_a=-t/s^2\), (2) yields
\[
 -\partial_a\log R_m(p)\ge \frac{t}{8b(mb+at)}\ge\frac2{3m}.
\]
For the last inequality, after multiplying by m, the expression \(t/[8b(b+(1-b)t/m)]\) is minimized on \(t\in[1/2,1],\ b\in(0,1/4],\ m\ge3\) at \(t=1/2,b=1/4,m=3\) by elementary monotonicity; its value is \(2/3\). Consequently
\[
 \partial_a\log G_m(a,t)\le-1/(15m)<0
 \quad(a\ge3/4,\ 1/2\le t\le1).
 \tag{3}
\]
It suffices to prove \(G_m(a_c,t)<1\) on this t-range, since all other t have already been excluded or reduced to t=1.

## 2. Analytic exclusion of every odd m≥200 at the critical rank

Set \(a=a_c\). We use \(0.78<a<0.79,\ 0.21<b<0.22\), immediate by squaring the corresponding rational bounds on \(\sqrt{17}\). Suppose \(G_m\ge1\) for some t with \(m\ge200\); by Section 1 take \(t=1+u/m\), \(-2\le u\le0\). Then \(p=b/(1+au/m)\in[0.21,0.23]\), \(q\in[0.77,0.79]\).

An explicit one-sided binomial bound suffices:
\[
 \log R_m(p)\le-\frac q{8mp}-\frac q{16m^2p^2}+\frac{32}{m^3}.
 \tag{4}
\]
To prove it, put \(Y=(K-mp)/(mp)\). The degree-five Taylor polynomial
\[
 \sqrt{1+Y}\le1+Y/2-Y^2/8+Y^3/16-5Y^4/128+7Y^5/256
\]
is an upper bound on the entire \(Y\ge-1\) range: for \(Y>-1\) the sixth derivative of sqrt is negative and the sixth power of the increment is nonnegative; pass to continuity at -1. Expanding centered independent Bernoulli sums gives
\[
 \mathbb EY^2=q/(mp),\quad \mathbb EY^3=q(1-2p)/(m^2p^2),\quad
 \mathbb EY^4=3q^2/(m^2p^2)+q(1-6pq)/(m^3p^3),
\]
\[
 \mathbb EY^5=10q^2(1-2p)/(m^3p^3)
 +q(1-2p)(1-12pq)/(m^4p^4).
\]
For the fifth identity, use the index multiplicity classes \(5\) and \(3+2\) in the centered sum; for a single Bernoulli centered variable its fifth moment is \(pq(1-2p)(1-2pq)\), and the \(3+2\) terms supply \(10m(m-1)(pq)^2(1-2p)\). Combining gives the displayed formula.

It follows that
\[
 R_m\le1-\frac q{8mp}-\frac{q(7+p)}{128m^2p^2}+\frac{32}{m^3}.
\]
Indeed the absolute remainder coefficient is at most
\[
 \frac{5(0.79)}{128(0.21)^3}
 +\frac{70(0.79)^2}{256(0.21)^3}
 +\frac{14(0.79)}{256(0.21)^4\,200}<32,
\]
using \(|1-6pq|\le1,\ |1-2p|\le1,\ |1-12pq|\le2\). These decimal constants are terminating rationals; the strict inequality follows by clearing positive denominators. Also \(q(7+p)/(128p^2)>0.7\) on the stated range, so for \(m\ge200\), \(1-R_m\ge q/(8mp)\). Use \(\log(1-z)\le-z-z^2/2\) for \(0\le z<1\). Adding the squared first-order deficit to the second-order term combines them into \(q/(16m^2p^2)\), proving (4).

Because \(au/m\le0\), \(\log(1+au/m)\le au/m-a^2u^2/(2m^2)+a^3u^3/(3m^3)\) by the negative remaining terms of the log series. Substituting into J of (1) gives
\[
 J\le\frac{-a(1+a)u^2/2-au/2+a/2}{m}
 +\frac{a^3u^3/3+a^2u^2/4+au}{m^2}
 +\frac{au^2/2-a^3u^3/6}{m^3}.
\]
Use \(q/p=at/b,\ q/p^2=at(1+au/m)/b^2\) in (4). The result is
\[
 \log G_m\le\frac{P(u)}m+\frac{Q(u)}{m^2}+\frac{40}{m^3},
 \tag{5}
\]
\[
 P(u)=-a(1+a)u^2/2-au/2+a/2-a/(8b),\qquad
 Q(u)=a^3u^3/3+a^2u^2/4+au-au/(8b)-a/(16b^2).
\]
For clarity, the additional remainder above 32 in (5) is bounded by
\(a u^2/2-a^3u^3/6-a(1+a)u/(16b^2)<8\) on the rational bounds and \(-2\le u\le0\); the remaining quadratic term from \(q/p^2\) is nonpositive. The maximum of P is \(A(a)=a/2-a^2/[4(1-a^2)]=0\) by the definition of \(a_c\). For Q, the cubic is nonpositive and the combined linear coefficient \(a(1-1/(8b))\) is positive, hence the linear term nonpositive. Therefore
\[
 Q(u)\le a^2-a/(16b^2)
 <(0.79)^2-0.78/(16(0.22)^2)<-1/3 .
\]
Equations (5) and \(m\ge200\) imply \(\log G_m<0\), contradicting the assumption. This excludes every odd \(m\ge201\) analytically, with explicit constants rather than an unspecified asymptotic cutoff.

## 3. Exact certificate for the 99 remaining odd supports

For \(m=3,5,\ldots,199\), use the positive polynomial
\[
 P_m(t)=\sum_{j=0}^{m-1}{m\choose j}a^j b^{m-j}\sqrt{1-j/m}\ t^j,
\qquad
 G_m(a,t)=e^{a(m-c t^2)/2}P_m(t)/\sqrt b .
\]
We have strong log concavity on \(t>0\):
\[
 (\log G_m)''\le-ac .
 \tag{6}
\]
Indeed the coefficient ratio \((j+1)[t^{j+1}]P_m/[t^j]P_m=(a/b)\sqrt{(m-j)(m-j-1)}\) decreases in j (including zero at the last j). For the distribution of J proportional to the terms of \(P_m(t)\), put \(r(j)=t(j+1)[t^{j+1}]P_m/[t^j]P_m\). Direct summation gives \(\mathbb E r(J)=\mathbb E J,\ \mathbb E[Jr(J)]=\mathbb E[J(J-1)]\). The decreasing r has nonpositive covariance with J, so \(\operatorname{Var}J\le\mathbb E J\). Hence \((\log P_m)''=(\operatorname{Var}J-\mathbb E J)/t^2\le0\), proving (6).

At any rational proposal \(t_0\in[1/2,1]\), (6) gives the rigorous global upper
\[
 \sup_{t\ge0}G_m(a,t)\le
 G_m(a,t_0)\exp\left(\frac{[(\log G_m)'(a,t_0)]^2}{2ac}\right),
 \tag{7}
\]
by integrating the concavity inequality and maximizing its quadratic tangent upper; t=0 follows by continuity. The derivative in (7) is \(P_m'(t_0)/P_m(t_0)-ac t_0\).

The exact checker [check-regular-threshold-agent20.py](../sims/check-regular-threshold-agent20.py) certifies (7) is <1 at \(a=a_c\) for all 99 m. It obtains rational upper/lower bounds for \(a_c\) and every square root using integer isqrt at scale \(10^{14}\). Since all polynomial terms are nonnegative, evaluating with lower or upper coefficient factors bounds \(P_m\) and \(P_m'\) exactly. For the derivative, divide the lower numerator by upper denominator and conversely, and bound the subtractive \(ac t_0\) in the opposite direction. Use the maximum absolute derivative endpoint in (7), the lower a in the positive denominator, and upper a in the positive exponent \(a(m-c t_0^2)/2\). Round the exponent and prefactor upward at the same rational scale. For \(0\le x\le1\) the exponential upper uses the exact series through degree 18 plus geometric tail \(x^{19}/[19!(1-x/20)]\). Every final comparison is a strict Fraction inequality against 1. Float bisection only proposes \(t_0\), and no conclusion depends on the accuracy of this proposal; failure to certify any m raises an assertion.

Actual local execution:
\`\`\`
PASS: 99 odd circuits m=3..199; largest certified upper at m=199, upper approx=0.9999715551556324
\`\`\`
The displayed decimal is informational; the acceptance comparison is exact. Together with Section 2 and monotonicity (3), this proves all odd finite supports strictly below the divergent-support benchmark for every \(a\ge a_c\). Even finite supports were already excluded by weighted Cauchy in the preceding manuscript, so the exact regular-subclass envelope follows.

For \(a<a_c\) the preceding positive \(A(a)/m\) expansion gives a finite odd support strictly above the divergent benchmark. As \(a\uparrow a_c\), our strict finite-support exclusion at \(a_c\), continuity of every \(F_m^*\), and the positive large-support trial force every optimizing support to diverge; hence the large-support branch scaling (8) of the preceding manuscript applies to the **global regular-subclass optimizer** without a support cutoff.

## 4. Additional unrestricted consequences

### Active signed vertices must span all label space

Let \(n\) nonzero generators in dimension d attain a fixed-radius \(V_k\) maximum with \(1\le k<d\), full rank d (guaranteed for \(n\ge d\) by the preceding rank theorem). Let \(\mathcal A=\{\varepsilon\in\{\pm1\}^n:\|\sum\varepsilon_i v_i\|^2=M\}\) be the active sign vectors. Then \(\operatorname{span}\mathcal A=\mathbb R^n\).

If not, take a nonzero label vector \(z\perp\mathcal A\), and choose an independent k-subset S containing an index with \(z_i\ne0\) (all columns nonzero and rank≥k). Choose \(w\ne0\) perpendicular to the span of S, possible because k<d. Perturb every generator by \(v_i(s)=v_i+s z_i w\). All active signed sums are unchanged, and the finitely many inactive sums remain strictly below M for sufficiently small |s|. Thus both signs of s are feasible at the same radius. Every wedge is an affine function of s, since all perturbations point in the same w direction, so its norm is convex. For the chosen independent S, the coefficient of s is nonzero (the omitted-column \((k-1)\)-wedges are independent) and perpendicular to the original k-wedge; its norm increases strictly for both nonzero signs of s. Consequently \(V_k(s)+V_k(-s)>2V_k(0)\), contradiction.

In particular **no regular even-cardinality circuit** in an orthogonal product can be an exact maximizing configuration at any finite n and lower rank k<d: its active core signs are all balanced with sum zero, so the core all-ones label vector annihilates every active sign. This is stronger than the limiting even-support exclusion. The statement does not rule out nonregular even circuits with spanning active signs.

### Every maximizing dependence below the threshold is genuinely concentrated

For fixed \(a<a_c\), the explicit finite odd regular competitor from the preceding expansion beats \(e^{-a/2}\) by a positive constant gap. For an arbitrary maximizing family, take its unique dependence ray and first sign-correlation boundary \(C(b)\), with \(D=\sum_i\delta_i,\ \delta_i=b_i^2/(1+b_i^2)\), \(D\le1\). The weighted exterior bound gives \(W/U_n\le(1-D/n)^{k/2}\). Comparing to the fixed finite competitor implies \(D\le1-\kappa(a)\) for all sufficiently large n, for some \(\kappa(a)>0\). The analytic diffuse-region feasibility theorem of Agent1, \(D+\max_i\delta_i<1\Rightarrow C(b)\) interior (see [rank-one-cut-diffuse-triangle-agent1.md](rank-one-cut-diffuse-triangle-agent1.md)), then gives \(\max_i\delta_i\ge\kappa(a)\). Thus **no arbitrary diffuse dependence**, not merely regular growing support, can maximize below the threshold. This does not yet bound the entire support size of an arbitrary concentrated dependence.

### Regularity on the diffuse odd all-ones face

Suppose a full-support circuit of odd size m has nonnegative dependence b whose first boundary is the all-ones odd-hypermetric saturation \((\sum b_i)^2-\sum b_i^2=m-1\), with every \(b_i\le1/\sqrt3\). Then it is dominated at each intrinsic rank, at fixed circuit radius, by the regular m-circuit. Indeed Cauchy gives \(\sum b_i\ge\sqrt m\); the function \(f(x)=x^2/(1+x^2)\) is strictly convex on \([0,1/\sqrt3]\) (second derivative \(2(1-3x^2)/(1+x^2)^3\), positive in the interior), hence \(D=\sum f(b_i)\ge m f(1/\sqrt m)=m/(m+1)\), with equality only at equal b. The weighted exterior Cauchy–Maclaurin bound with this D gives the exact regular-circuit value for every j; it is strict for any nonuniform b, and covariance equality forces the regular Gram matrix in the equal case (at j=1, use length Cauchy plus equal kernel and radius slack; for the application to weighted polynomial with j≥2 it suffices to use j=2 or any j≥2). The balanced-face lemma of the preceding [uniform odd high-rank manuscript](near-top-uniform-odd-agent20.md) guarantees this boundary near any uniform odd dependence, giving a local shape rigidity principle valid at all ranks, not only near the top. This claim uses the all-ones face hypothesis; it does not assert that every diffuse circuit reaches that face first.

## Status

The regular-circuit subclass proportional-rank support transition is now rigorously resolved at \(a_c\), including all finite supports above it and the exact diverging support law below it. The finite phase transitions between odd sizes below \(a_c\), and unrestricted nonregular middle-rank optimality, remain open. The active-sign spanning and concentrated-dependence obstructions are unrestricted. Independent review of the analytic and exact certificate arguments and literature priority remains pending; no whole-original increment.
