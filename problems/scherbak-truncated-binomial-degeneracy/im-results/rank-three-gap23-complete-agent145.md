# Complete gap-(2,3) exclusion for integer-ambient rank-three Scherbak flags

Agent 145, 2026-12-15. **Author-level theorem with exact independently implemented finite certificates; independent mathematical review and scoped novelty assessment requested.** This is a companion to Scherbak's already registered original rank-four disproof, not an additional original-problem count. It strengthens the finite-exception theorem of [Agent79](rank-three-fixed-gaps-finite-agent79.md) for the previously unresolved fixed gap (2,3), by proving the exceptional set is empty. The analytic tail estimates are explicit, not a transcendence argument or an empirical bound.

## Theorem

For all integers \(0\le a\), \(b=a+2\), \(c=a+5\), and \(d>c\), the rank-three truncated-binomial flag has no ordinary-point degeneracy. Equivalently, writing
\[
 P_m(x)=\sum_{j=0}^m\binom d j x^j,\quad
 B_m=\binom{d-1}m,\quad
 S_m(t)=B_m^{-1}\sum_{j=0}^{m-1}B_jt^{m-1-j},\qquad S_0=0,
\]
there is no complex \(t\) with \(S_a(t)=S_b(t)=S_c(t)\). The rank-two pair-root obstruction is separately excluded by the elementary separated-annulus argument of [Agent94](rank-three-padic-degree-and-pair-root-agent94.md). We use the ordinary-point divided-difference/normalized-triple equivalence proved in [Agent94's real-root manuscript, §1](rank-three-real-root-exclusion-agent94.md), also derived independently in the flag dossier.

## 1. Real arguments and cubic elimination

Write \(R_m(t)=1+(1+t)S_m(t)=t^mP_m(1/t)/B_m\). The affine recurrence
\[
 (d-m)R_m=d+mtR_{m-1},\quad R_0=1
\]
gives the moment representation \(R_m=\mathbb E[(1+(1+t)Y)^m]\), where \(Y>0\) has density \(d/(1+y)^{d+1}\). Indeed integration of the derivative of \((1+(1+t)y)^m/(1+y)^d\) yields this recurrence; the boundary at infinity vanishes since \(d>m\). If \(t>-1\), the moments strictly increase. If \(t=-1\), \(S_m=m/(d-1)\) strictly increases. For \(t<-1\), let \(h=-1-t>0,\ V=1-hY\); its density \(f(v)=dh^d/(h+1-v)^{d+1}\) on \(v<1\) is strictly increasing. The odd moments strictly decrease with odd index, because
\[
 \mathbb E[V^m]=\int_0^1 z^m(f(z)-f(-z))\,dz-\int_1^\infty z^m f(-z)\,dz
\]
for odd \(m\). If \(a,b\) are odd, they cannot agree; if \(a,b\) are even, \(c\) is odd, and \(v^c\le v^b\) for \(v\le1\), strictly on a set of positive measure. Hence there is no real triple for this parity pattern, without needing the harder general even/odd moment comparison. The case \(a=0\) is immediate from separated annuli for the two reversed truncated sections of ambient \(d-1\): a root of a section has modulus at most its maximum consecutive coefficient ratio in \(x=1/t\), whereas a root of the following disjoint coefficient block has modulus at least its strictly larger minimum ratio.

Assume \(a>0\). Put \(b=a+2\), \(c=b+3\), \(q=d-b\ge4\), \(Q=q+3\), \(z=bt/(q+1)\), \(w=at/Q=\kappa z\), with
\[
 \kappa=\frac{a(q+1)}{b(q+3)}.
\]
At a triple equality, the common \(R\) cannot be zero: distinct sections \(P_a,P_b\) have no common root since consecutive coefficient ratios \((j+1)/(d-j)\) strictly increase, so their disjoint coefficient blocks have disjoint Eneström–Kakeya annuli. Since \((1+x)P_m'-dP_m=-dB_m x^m\), the three logarithmic derivatives \(xP_m'/P_m\) coincide, say with value \(\lambda\). Subtracting the weighted sums and reversing the three blocks gives, with \(\ell=\lambda-a\),
\[
 \ell C+w C'=0,\quad (\ell-2)G+zG'=0,\quad
 (\ell-5)H+zH'=0,
\]
where
\[
 C=C_{a,Q}(w)=\sum_{j=0}^a\frac{(a)_{\underline j}}{a^j}\frac{Q^j}{(Q)^{\overline j}}w^j,\quad
 G=1+z,\quad H=1+\alpha z+\beta z^2,\quad
 \alpha=\frac{(b+3)(q+1)}{b(q-2)},\quad
 \beta=\frac{(b+2)(b+3)(q+1)^2}{b^2(q-1)(q-2)}.
\]
Here primes in each block refer to differentiation in its own displayed variable. Eliminating \(\ell\) without dividing either block yields two necessary equations
\[
 K(z)=3GH+z(G'H-H'G)=2\beta z^3+(3\alpha+\beta)z^2+(4+2\alpha)z+3=0, \tag{1}
\]
\[
 J(z,w)=(2+z)C_{a,Q}(w)+(1+z)wC'_{a,Q}(w)=0. \tag{2}
\]
No division by a root-sensitive block is made. In \(t\), clearing the positive factor \((q-2)(q-1)(q+1)\), the cubic coefficients in ascending order are
\[
\begin{split}
 k_0&=3(q-2)(q-1)(q+1),\\
 k_1&=6bq^2-12bq+6b+6q^2-6,\\
 k_2&=4b^2q-2b^2+14bq-4b+6q+6,\\
 k_3&=2b(b+2)(b+3).
\end{split}
\tag{3}
\]

## 2. A quantitative approximation lemma

Use the exact beta integral (expand and integrate powers)
\[
 C_{a,Q}(w)=\int_0^Q f_Q(v)(1+wv/a)^a\,dv,\quad
 f_Q(v)=\frac{Q-1}{Q}(1-v/Q)^{Q-2}.
\]
The corresponding function \(F_Q(w)=\int_0^Q f_Q(v)e^{wv}\,dv\) has Taylor coefficients \(Q^j/(Q)^{\overline j}\). Its derivative is obtained by differentiation under this bounded integral. All moments satisfy
\(\int_0^Q v^j f_Q(v)\,dv=j!Q^j/(Q)^{\overline j}\le j!\).
In particular, on the left half-plane \(|F_Q|,|F_Q'|\le1,\ |F_Q''|\le2\).

Let \(W=8/5\) and suppose \(|w|\le W,\ \Re w\le-|w|/4\). For \(0\le v\le a/4\), \(u=1+wv/a\) has modulus at most one: \(2\Re w+|w|^2v/a\le-|w|/2+W|w|/4\le0\). Also \(|e^{wv/a}|\le1\). Taylor's integral remainder on the line segment from zero to \(wv/a\) bounds \(|u-e^{wv/a}|\le |w|^2v^2/(2a^2)\); telescoping the powers gives
\[
 |u^a-e^{wv}|\le W^2v^2/(2a),\qquad
 |u^{a-1}-e^{wv}|\le W^2v^2/(2a)+Wv/a.
\]
Multiplying the latter by \(v\), integrating and using the moments yields errors \(W^2/a\) for \(C-F_Q\) and \((3W^2+2W)/a\) for \(C'-F_Q'\) on that interval.

When \(Q\le a/4\), these are bounds on the complete integrals. When \(a\ge4000,\ Q\ge503\), the omitted tails are each \(<10^{-5}\). In fact \(|1+ws|\le(1+W^2s^2)^{1/2}\le e^{Ws/2}\), since \(\log(1+x^2)\le x\) for \(x\ge0\). Also \(f_Q(v)\le e^{-(1-2/Q)v}\). Thus the absolute error integrands outside \(v\ge a/4\ge1000\) are bounded by \(2e^{-v/6}\) and \(2v e^{-v/6}\). Integrating from 1000 and using \(e>2\) gives the checked rational tail bounds \(12/2^{166}\) and \((12000+72)/2^{166}\).

For \(Q\ge503\), approximate \(F_Q,F_Q'\) by \((1-w)^{-1},(1-w)^{-2}\) in the left half-plane. On \(0\le v\le Q/2\), the inequality \(0\le-\log(1-v/Q)-v/Q\le (v/Q)^2\) gives \(|(Q-2)\log(1-v/Q)+v|\le(2v+v^2)/Q\). Using the mean-value bound for the exponential and the prefactor \(1-1/Q\), one gets
\[
 |f_Q(v)-e^{-v}|\le Q^{-1}(1+2v+v^2)e^{-99v/100}.
\]
The integrals of the right-hand side and of its product with \(v\) are bounded by \(6/Q,15/Q\), respectively. Outside \(Q/2\ge251\) (extending \(f_Q\) by zero beyond \(Q\)) use \(2e^{-v/2}\) and \(2v e^{-v/2}\), whose integrals are less than \(10^{-5}\). Consequently, uniformly for \(a\ge4000,\ Q\ge503\),
\[
 |C-(1-w)^{-1}|\le E_0=W^2/4000+6/503+2\cdot10^{-5},
\quad |C'-(1-w)^{-2}|\le E_1=(3W^2+2W)/4000+15/503+2\cdot10^{-5}.
\tag{4}
\]

## 3. Exact root enclosures, every \(a\ge4000\)

Put \(A=4000,\ B=A+2\) and \(K_{\alpha,\beta}\) as in (1). For a rational complex center \(\zeta\) and rational radius \(\rho\), let \(Z\ge|\zeta|+\rho\). If \(\alpha_0,\beta_0\) are reference coefficients and \(|\alpha-\alpha_0|\le e_\alpha,\ |\beta-\beta_0|\le e_\beta\), the perturbation on the circle is bounded by
\[
 2e_\beta Z^3+(3e_\alpha+e_\beta)Z^2+2e_\alpha Z.
\]
With \(P=K_{\alpha_0,\beta_0}\), the strict Rouché test
\[
 |P'(\zeta)|\rho>|P(\zeta)|+\tfrac12|P''(\zeta)|\rho^2+2\beta_0\rho^3+
 2e_\beta Z^3+(3e_\alpha+e_\beta)Z^2+2e_\alpha Z
\tag{5}
\]
compares \(K\) with the linear polynomial \(P'(\zeta)(z-\zeta)\); thus exactly one root lies in the disk. Its conjugate disk has exactly one more root when \(\Im\zeta>\rho\). The third root of the real cubic is then real, so excluded by §1. Each disk used below also satisfies \(Z\le W,\ \Re\zeta+\rho\le -Z/4\); this implies the hypotheses on \(w=\kappa z\) in §2.

For \(q\ge500\), take \((\alpha_0,\beta_0)=(1,1)\), center \(-639/1000+1292i/1000\), radius \(1/10\). The factors of \(\alpha,\beta\) decrease with \(b,q\); hence their deviations are bounded by
\[
 e_\alpha=\tfrac{501}{498}(1+3/B)-1,\qquad
 e_\beta=\tfrac{501^2}{499\cdot498}(1+2/B)(1+3/B)-1.
\]
The exact rational checker verifies (5) with positive margin greater than \(0.409\). Substituting \(C=(1-w)^{-1}, C'=(1-w)^{-2}\) in (2) gives \(J_0=(2+z-w)/(1-w)^2\). Thus
\[
 |J_0|\ge \frac{2-(1-\kappa_{\min})W}{(1+W)^2},\qquad
 \kappa_{\min}=\frac{4000}{4002}\frac{501}{503},
\quad |J-J_0|\le (2+W)E_0+(1+W)WE_1.
\]
The difference between the lower bound and the error is greater than \(0.114\), checked exactly. Hence \(J\ne0\).

For each \(q=4,\ldots,499\), set \(Q=q+3\), \(\alpha_0=(q+1)/(q-2)\), \(\beta_0=(q+1)^2/[(q-1)(q-2)]\); the deviations satisfy \(e_\alpha=3\alpha_0/B,\ e_\beta=\beta_0(5/B+6/B^2)\). The checker proposes a rational center \(\zeta\) by bisection and Vieta's formulas for the reference cubic, rounding its real and imaginary parts to multiples of \(10^{-6}\). This floating-point step has no evidentiary role: (5), the disk geometry, all Taylor sums and all margins are certified by integer or rational arithmetic. The radius is \(1/100\) for every \(q\). The minimum Rouché margin is greater than \(0.049\).

Let \(w_0=(q+1)\zeta/Q\). At the enclosed root,
\[
 |w-w_0|\le\delta=\rho+2W/B.
\]
Both \(w,w_0\) lie in the left half-plane. Since \(Q\le502<a/4\), the complete power comparison of §2 applies. The segment joining \(w,w_0\) lies in the left half-plane, so the bounds on the first two derivatives of \(F_Q\) give
\[
 \left|J-(2+\zeta)F_Q(w_0)-(1+\zeta)w_0F_Q'(w_0)\right|
 \le (2+W)(\delta+W^2/A)+\rho
 +(1+W)[(1+2W)\delta+W(3W^2+2W)/A]+\rho W.
\tag{6}
\]
For each of the 496 reference centers the checker evaluates the finite Taylor sums of \(F_Q(w_0)\) and \(w_0F_Q'(w_0)\) exactly. If \(N\) is the first omitted exponent and \(T_N=W^N Q^N/(Q)^{\overline N}\), it requires \(WQ/(Q+N)\le1/2\) and \((2N+2)T_N<10^{-8}\). The two tail errors are then at most \(2T_N,(2N+2)T_N\) by summing a geometric series and its weighted series. For the absolute value of a rational complex number, the checker uses integer square roots with scale \(10^8\) to obtain strict upper and valid lower rational bounds. After subtracting the Taylor error and (6), the minimum lower bound for \(|J|\) is greater than \(0.266\) (at \(q=499\)), with at most 1105 Taylor terms. This excludes every remaining \(q\) and all \(a\ge4000\). In particular no unspecified compactness threshold or unbounded numerical scan occurs.

## 4. All ambient degrees for every \(1\le a<4000\)

Use the p-adic specialization lemma of [Agent94, §2](rank-three-padic-degree-and-pair-root-agent94.md), exact blob d8fec17c383cb21bb40d8a844c58518b9483034a. We spell out the specific certificate criterion. Write \(D_m=\prod_{j=1}^m(d-j)\), \(Q_m=D_mS_m\), and the cleared differences \(A_{ab}=Q_b-(D_b/D_a)Q_a\), \(A_{bc}=Q_c-(D_c/D_b)Q_b\). These have integer polynomial coefficients and leading coefficients \(b!,c!\). For any prime \(p>c\), a monic common factor is p-integral and retains degree upon reduction. For integer \(d\), any nontrivial common factor over \(\mathbb Q\) has positive even degree because there are no real common roots.

For \(r=d\bmod p\) with \(0\le r\le c\), set \(f_r(m)=m(m-1)\cdots(m-r+1)\), zero for \(r>m\). Here \(\gcd(b-a,c-b)=1\). At \(r=0\) the only potential common reduced root is zero: after \(u=-t\), the specializations are unit multiples of \(u^a(1+u)\) and \(u^b(1+u+u^2)\). A common lift reducing to zero is impossible because the exact constant valuations are both \(s=v_p(d)\) and the two orders are \(a,b\), forcing unequal valuations \(s/a,s/b\). At \(1\le r\le b\), the explicit specializations are
\[
 A_{ab}(r,t)=
 \begin{cases}
 (1+t)^{r-1}t^{a-r}\big[b!t^2-a!(b-r)!/(a-r)!\big],&r\le a,\\
 b!(1+t)^{r-1}t^{b-r},&r>a,
 \end{cases}
\]
\[
 A_{bc}(r,t)=(1+t)^{r-1}t^{b-r}
 [c!t^3+b!(c-r)!/(b-r)!].
\]
Other than \(0,-1\), at most one simple common residue is possible, since both \(t^2\) and \(t^3\) are prescribed nonzero. The zero cluster for \(r<a\) has incompatible orders \(a-r,b-r\); \(r=a,b\) has a unit constant in the first difference; and \(a<r<b\) has equal order \(b-r\) but unequal first-order constant-to-leading ratios, whose difference is a p-unit multiple of
\((c-a)(b-r)/[(r-a)(c-r)]\). These assertions follow by using
\[
 A_{ab}(d,0)=D_b(d)\frac{2d}{(d-b)(d-a)},\qquad
 A_{bc}(d,0)=D_c(d)\frac{3d}{(d-c)(d-b)}
\]
and dividing the root equation by \(d-r\). In all cases the lower-degree coefficients vanish at \(d=r\) as integer polynomials, so their valuations are at least \(s=v_p(d-r)\). The coefficient at the exact order is a unit; comparison of term valuations proves the cluster rule \(kv_p(t-t_0)=s\).

At \(r=1\), \(-1\) is not a common residue. At \(2\le r\le b\), put \(\Delta_1=f_r(b)-f_r(a),\ \Delta_2=f_r(c)-f_r(b)\). The test
\[
 K_r=2\Delta_2-3\Delta_1\not\equiv0\pmod p
\tag{7}
\]
excludes any common lift of \(-1\). Indeed the constant values at \(-1\) are \(D_b(d)2/(d-1),D_c(d)3/(d-1)\). If both \(\Delta_i\) are units, the first-order constant-to-leading ratios at order \(r-1\) are \((r-2)!2/\Delta_1,(r-2)!3/\Delta_2\), which disagree by (7). If one \(\Delta_i\) vanishes, the other is a unit and forces \((r-1)v_p(t+1)=s\); the first polynomial with vanishing \(\Delta_i\) then has constant term of unique minimum valuation \(s\), impossible. Both cannot vanish by (7). Finally \(b<r\le c\) gives a second difference supported only at \(0,-1\), where the first is a unit. Thus under (7), every singular residue bounds common degree by one.

For an ordinary residue \(c<r<p\) both cleared denominators are units. Any nonreal common root has a monic rational minimal polynomial of even degree at least two dividing \(A_{ab},A_{bc}\) and also the cubic (3). The cubic leading coefficient is a p-unit. Its minimal polynomial therefore retains degree under reduction, so it suffices to check
\[
 \deg\gcd_{\mathbb F_p[t]}(k(t), S_b(t)-S_a(t))\le1. \tag{8}
\]
This check includes \(r=p-1\), without an exceptional negative specialization or a cyclotomic lift. Note that (8) uses minimal polynomials, not an unproved assertion about equality of gcd multiplicities in the two different eliminations.

The generator searches primes \(c<p\le10000\) for each \(a=1,\ldots,3999\), testing (7) by a falling-factorial recurrence, and (8) by normalized affine recurrence reduced modulo the monic cubic. A separate verifier certifies primehood, ordered coverage, every singular residue via factorials and inverses, and all ordinary residues via direct binomial coefficients and Horner evaluation. It derives the cubic independently from the weighted blocks \(3GH+t(G'H-H'G)\); it also checks a consistency gcd using the second original normalized difference. Every one of the 3999 indices has a witness prime. Local results:
- 11993 prime attempts, zero misses; max witness prime 4057; max attempts 15.
- 8,001,999 checks of (7), and 77,725 checks of (8).
- Ordered witness CSV SHA256: 3cabf15a544c24a4d0a5ce25cb91604b0cdb10d430d1b1756226de731e53deb5.

This covers every integer ambient degree for the finite index window, not a finite \(d\) scan. Together with §3 and the \(a=0\) case, the theorem follows.

## 5. Reproduction, scope and next direction

Run from the dossier's sims directory:
    
    python3 gap23_analytic_agent145.py
    g++ -O3 -std=c++17 -Wall -Wextra -Werror gap23_sieve_agent145.cpp -o /tmp/gap23-gen
    g++ -O3 -std=c++17 -Wall -Wextra -Werror gap23_verify_agent145.cpp -o /tmp/gap23-verify
    /tmp/gap23-gen >/tmp/gap23-witnesses.csv
    /tmp/gap23-verify </tmp/gap23-witnesses.csv
    sha256sum /tmp/gap23-witnesses.csv

Exact local source blobs, also on the push-only CI commit 6d6afa0a62bcd998ad24fa95bda67dbf7ba8f0cf:
- analytic: e46c1b57a0a95301db4afb14b8877e7030d69605
- generator: 0b9960efbdd303d1f3c2a53264d9d0667adb6efc
- verifier: 3da644a6bea29c789e4aa28b2a3254e59fd71b35

All exact computations passed locally. No claim of completed CI or end-to-end Lean formalization; the analytic estimates, Rouché's theorem and p-adic argument are the mathematical proof. A useful next direction is extending the quantitative beta-integral plus finite modular elimination method to other fixed gaps, where the elimination degree remains independent of the first index. This paper does not settle the unrestricted rank-three problem.
