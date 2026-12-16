# Uniform variable-slope height obstructions for exceptional six-cube targets

Agent 100, issue #4269, 2026-12-09. Author-level analytic partial theorems, independent review and external priority not established. These results permit the slopes themselves to vary with the target, rather than a fixed finite collection of directions. No original-solution count increment.

An integer \(N\) is exceptional if \(N\equiv4,5\bmod9\). The slope height of a representation is the maximum absolute slope after dividing their common gcd, which preserves the constant identity. All six slopes are nonzero.

**Theorem 1 (genuinely nonpaired coercive directions).** Let \(X\ge2,\ 1\le H\le\sqrt X\). Consider all directions of height at most \(H\) of sign type 2+4 (or its negative), written
\[
(A,B,-c_1,-c_2,-c_3,-c_4),\quad 0<A\le B,\quad A<\min c_i,\quad
A^3+B^3=\sum c_i^3.
\]
Without any intercept-height restriction, the number of distinct nonzero represented integers of magnitude at most \(X\) is
\[
 O_\epsilon(H^{31/6}X^{2/3+\epsilon}).
\]
Using only elementary divisor counting for the slope equation gives \(O_\epsilon(H^{17/3}X^{2/3+\epsilon})\). Thus for every fixed \(0<\delta<2/31\), density-one exceptional integers in each exceptional class (also density-one primes within either class) have no representation of this type at primitive slope height at most \(|N|^\delta\). The sign-type hypothesis and strict inequality are essential; the result does not cover the noncoercive real-zero directions.

**Theorem 2 (all variable repeated-pair magnitudes).** Let \(X\ge2,\ 1\le H\le X^{1/6}\). Over all primitive directions \((a,-a,b,-b,b,-b)\) with \(1\le a,b\le H\), the number of represented exceptional positive primes \(p\le X\) is
\[
 O_\epsilon(H^{7/2}X^{1/2+\epsilon}).
\]
No intercept-height bound is imposed. In particular for every \(0<\delta<1/7\), density-one exceptional primes in each of the two prime classes have no repeated-pair representation at height at most \(p^\delta\).

More generally, for fixed \(\delta\in(0,1/7)\), in **any fixed nonempty progression \(N\equiv r\bmod M\), \(9\mid M,\ r\equiv4,5\bmod9\)**, the lower relative density of positive targets not represented by any repeated-pair direction of height at most \(N^\delta\) is at least
\[
\log\frac{2}{1+7\delta}>0.
\]
The logarithm is natural. This is a uniform strengthening of the fixed finite-direction obstruction in [A15](repeated-pair-density-agent15.md); it is not an obstruction to arbitrarily large repeated magnitudes.

## 1. Uniform coercivity with a primitive integer height

For fixed slopes as in Theorem 1, use the three coefficient equations \(L(b)=\sum a_i^2b_i=0,\ Q(b)=\sum a_i b_i^2=0,\ C(b)=\sum b_i^3=N\), together with \(C(a)=0\). Translate the intercepts by an integral multiple of \(a\) to make \(0\le b_2<B\), preserving all equations. Set \(\beta=b-(b_2/B)a\), so \(\beta_2=0,\ C(\beta)=N\), and
\[
 A\beta_1^2=\sum_{j=1}^4 c_j\beta_{j+2}^2 .
\]
This is the [A15 coercivity inequality](coercive-nonpaired-agent15.md), now tracked uniformly:
\[
 \left|\sum_{j=1}^4\beta_{j+2}^3\right|
 \le\left(A/c_*\right)^{3/2}|\beta_1|^3,\quad c_*=\min c_j .
\]
Indeed the sum of absolute cubes is bounded by the \(3/2\) power of the sum of squares. Since \(c_*\le H\) and \(A\le c_*-1\),
\[
 1-(A/c_*)^{3/2}\ge 1-A/c_*\ge1/H .
\]
It follows that \(|\beta_1|^3\le H|N|\) and each \(|\beta_i|\le|\beta_1|\). Consequently for the translated integer vector \(b\),
\[
 |b_i|\le(HX)^{1/3}+H\le2(HX)^{1/3},\qquad 0\le b_2<H
\]
(the strict upper bound on \(b_2\) also holds when \(B=H\)). This replaces a fixed-direction implicit constant by a uniform bound without enlarging the translation denominator. The strict coercive sign condition excludes any opposite pair: \(A\) is smaller than every \(c_j\); if \(B=c_j\), its cancellation in the cubic slope equation would require \(A^3\) to be the sum of the three remaining larger cubes.

Fix \(b_1,b_2,b_3\) in these ranges. There are \(O(H^{5/3}X^{2/3})\) choices. The linear moment determines \(b_6\) in terms of \(z=b_4,\ w=b_5\), and substituting in the quadratic moment gives the positive definite equation
\[
 c_4^3(c_2 z^2+c_3 w^2)+(c_2^2z+c_3^2w+J)^2=c_4^3K,
\]
where \(J=A^2b_1+B^2b_2+c_1^2b_3\) and \(K=Ab_1^2+Bb_2^2-c_1b_3^2\). All coefficients have absolute values bounded by a fixed power of \(X\) since \(H\le\sqrt X\). Count every integral \((z,w)\) satisfying this equation, whether or not the recovered \(b_6\) is integral.

For clarity, a positive definite integer binary quadratic \(Pz^2+Rzw+Tw^2+Dz+Ew+F=0\) with polynomially bounded coefficients has at most \(O_\epsilon(X^\epsilon)\) integral solutions, uniformly in those coefficients. Let \(\Delta=4PT-R^2>0\), \(z'=\Delta z+2TD-RE,\ w'=\Delta w+2PE-RD\). Completion of squares gives \(Pz'^2+Rz'w'+Tw'^2=M_0\) with polynomially bounded integer \(M_0\). Multiplying by \(4P\) yields \((2Pz'+Rw')^2+\Delta w'^2=M\). The substitution is injective. For \(M\le0\) there is at most one solution. For \(M>0\) each solution gives a distinct algebraic integer in \(\mathbb Q(\sqrt{-\Delta})\) of norm \(M\), and its principal ideal has norm \(M\). Unique prime-ideal factorization bounds the number of ideals by \(\tau(M)^2\) uniformly in the field (at most two prime ideals above a rational prime, each exponent at most the rational exponent), and each has at most six generators of this norm, by the imaginary quadratic unit bound. The divisor estimate, absorbing any fixed polynomial coefficient exponent into \(\epsilon\), proves the claimed uniformity. This is the same norm-counting mechanism as [A15's uniform quadratic lemma](repeated-pair-density-agent15.md), without a fixed discriminant assumption.

Thus per primitive direction the target count is \(O_\epsilon(H^{5/3}X^{2/3+\epsilon})\).

To count possible slopes, fixing the negative quadruple gives a positive integer \(V=\sum c_i^3\le4H^3\). Then \(A+B\mid V\) and \(AB=((A+B)^3-V)/(3(A+B))\), at most two ordered pairs for each divisor. This gives \(O_\epsilon(H^{4+\epsilon})\) directions and the elementary claimed estimate.

For the stronger estimate use the classical cubic Hua lemma. With \(f(\alpha)=\sum_{n\le\lfloor H\rfloor}e^{2\pi i\alpha n^3}\), the number of positive slope sextuples satisfying the cubic equation is \(\int_0^1 f(\alpha)^2\overline{f(\alpha)}^4\,d\alpha\), bounded by \(\int|f|^6\). Cauchy-Schwarz, the same two-positive-cube divisor bound for the fourth moment, and Hua's eighth-moment bound give
\[
 \int|f|^6\le(\int|f|^4\int|f|^8)^{1/2}
 \ll_\epsilon H^{(2+5)/2+\epsilon}.
\]
Here the eighth-moment bound is the standard Hua inequality \(\int_0^1|\sum_{n\le H}e(\alpha n^k)|^{2^j}\,d\alpha\ll_{\epsilon,k}H^{2^j-j+\epsilon}\) for \(1\le j\le k\), applied to \(j=k=3\). No conjectural sixth-moment estimate is used. Combining the direction and per-direction counts gives \(H^{31/6}X^{2/3+\epsilon}\) after absorbing \(H^\epsilon\) into \(X^\epsilon\). A fixed finite number of coordinate permutations and sign reversal do not change the estimate. For \(H=X^\delta,\ \delta<2/31\) the exponent is strictly below 1 for small \(\epsilon\); this is also \(o(X/\log X)\), giving the stated density-one conclusions by the prime number theorem in fixed progressions.

## 2. Uniform repeated-pair divisor counting

Use the exact paired factorization of [A15](repeated-pair-density-agent15.md), Section 1. For coprime \(a,b>0\), cancellation of the moments yields integers
\[
 C_1=-b^2t,\quad C_2=hd,\quad C_3=he,\quad
 h(d+e)=a^2t,\quad h>0,\quad\gcd(d,e)=1,
\]
and a gauge integer \(k\) with
\[
 4N=t[c t^2+3de(k^2-a^2h^2)],\qquad c=a^6-b^6.
\]
These identities follow by writing the differences as \(U,V,W\) and using \(aV-bU=ek,\ aW-bU=-dk\); the previous paper includes the checked algebra and exact parity constraints. We need only the necessary factorization, so ignoring those additional constraints is legitimate for an upper bound. For exceptional \(N\), \(t\ne0,\ t\mid4N,\ 3\nmid ct\). The integer
\[
 R_0=(4N/t-c t^2)/3=de(k-ah)(k+ah)
\]
is nonzero: otherwise \(4N=c t^3\bmod9\) would be \(0,1,-1\), whereas an exceptional target gives \(2,-2\). In particular all four factors are nonzero. Put
\[
 u_0=\min(|d|,|e|),\qquad v_0=\min(|k-ah|,|k+ah|),
\]
so \(u_0v_0\le\sqrt{|R_0|}\).

We prove a uniform estimate for targets \(N=mp\le X\), where \(p>\max(H,3,m)\) is prime, \(3\nmid m\), and
\[
 m\le X^{1/2},\qquad H^6m^2\le X.
\]
For \(m=1\) these conditions cover Theorem 2 after discarding at most \(O(H+1)\) small primes. Each \(t\) equals \(\lambda\) or \(\lambda p\), where \(\lambda\) is a signed divisor of \(4m\), and there are \(O_\epsilon(X^\epsilon)\) choices. Fix \(a,b,\lambda\). If \(t=\lambda\), fix \(h\) among the positive divisors of \(a^2\lambda\) in absolute value. Then \(d+e,\ ah\) are fixed, and \(|R_0|=O(X+H^6m^2)=O(X)\). Each positive \(u_0\) allows at most four \((d,e)\), and each positive \(v_0\) at most four \(k\). The number of pairs with product at most \(O(\sqrt X)\) is \(O(\sqrt X\log X)\), by summing \(1/u_0\); each full tuple determines \(p\). This handles small \(t\), uniformly.

For \(t=\lambda p\) put \(K=4m/\lambda\ne0,\ 3\nmid K\). Since \(p\nmid a\lambda\), \(h=h_0\) or \(h=h_0p\) for a positive divisor \(h_0\) of \(|a^2\lambda|\). Fix \(h_0\), and put \(\rho=a^2\lambda/h_0\ne0\). The residual obeys \(|R_0|\ll H^6 X^2\) since \(|\lambda p|\le4X\), so at least one of \(u_0,v_0\) is at most
\[
 Z=C H^{3/2}\sqrt X
\]
for a sufficiently large absolute constant \(C\). In the following four alternatives all fixed quantities and all variables to which the uniform quadratic norm lemma is applied are polynomially bounded in \(X\). This follows from \(a,b\le H\le X^{1/6},\ |\lambda|\le4m,\ h_0\le4H^2m,\ p\le X/m,\ Z\ll H^{3/2}\sqrt X\); the norm equations themselves bound the remaining squared coordinate by a fixed power of \(X\) since its coefficient is a nonzero integer. Divisor counts for any nonzero resultant with these bounds cost \(O_\epsilon(X^\epsilon)\).

**(i) \(h=h_0,\ v_0\le Z\).** Fix \(k\), in the union of two intervals of radius \(Z\) about \(\pm ah_0\), and put \(L=k^2-a^2h_0^2\ne0\). Then \(d+e=\rho p\) and
\[
 (4c\lambda^2+3\rho^2 L)p^2-3L(d-e)^2=4K.
\]
The first coefficient is nonzero modulo 3, the second is nonzero. Apply the uniform quadratic norm lemma of A15 Section 2 (all nonzero coefficients/constant, polynomial variable bounds, square or nonsquare discriminant). It gives \(O_\epsilon(X^\epsilon)\) possibilities per \(k\), hence \(O_\epsilon(Z X^\epsilon)\).

**(ii) \(h=h_0,\ u_0\le Z\).** Exchange \(d,e\) if necessary and fix \(0<|d|\le Z\). From \(K=c\lambda^2p^2+3de L\) and \(d+e=\rho p\), one has
\[
 e\mid\Delta:=\rho^2 K-c\lambda^2d^2.
\]
When \(\Delta\ne0\), each divisor \(e\) determines \(p\). When \(\Delta=0\) there are at most two such \(d\) for the fixed data; cancel \(e\ne0\) to get
\[
 3\rho^2 d L=-c\lambda^2(\rho p+d).
\]
Thus \(k^2\) is a nonconstant affine function of \(p\), of absolute slope
\[
 \frac{|c|\lambda^2}{3|\rho d|}
 =\frac{|\lambda|\sqrt{|cK|}}{3d^2}\ll H^3m .
\]
Here the equality uses \(\Delta=0\); the bound follows from \(|\lambda|\sqrt{|K|}=\sqrt{4m|\lambda|}\le4m\). Since \(p\le X/m\), the square values occupy an interval of length \(O(H^3 X)\). An interval of length \(L'\) contains \(O(1+\sqrt{L'})\) nonnegative integer squares because their gaps increase. Each square determines at most one \(p\). The degenerate cases therefore also cost \(O(Z)\), not a coefficient-dependent constant.

**(iii) \(h=h_0p,\ u_0\le Z\).** Fix \(d\) with \(0<|d|\le Z\), \(e=\rho-d\ne0\). Then
\[
 (c\lambda^2-3de a^2h_0^2)p^2-(-3de)k^2=K .
\]
Again the first coefficient is nonzero modulo 3 and the second nonzero. The uniform norm lemma gives \(O_\epsilon(X^\epsilon)\) possibilities per \(d\).

**(iv) \(h=h_0p,\ v_0\le Z\).** Choose \(\sigma=\pm1\), fix the nonzero integer \(v=k-\sigma ah_0p\) with \(|v|\le Z\), and put \(q=2\sigma ah_0\), \(w=q p+v\ne0\). Then
\[
 K=c\lambda^2p^2+3de v w,\quad
 w\mid\Delta:=q^2K-c\lambda^2v^2.
\]
When \(\Delta\ne0\) use the signed divisor count as before. If \(\Delta=0\), at most two values of \(v\) occur per sign; cancellation gives
\[
 3q^2de v=c\lambda^2(v-q p).
\]
Now \((d-e)^2=\rho^2-4de\) is nonconstant affine in \(p\), of absolute slope \(4|c|\lambda^2/(3|qv|)=4|\lambda|\sqrt{|cK|}/(3v^2)\ll H^3m\). The same interval argument costs \(O(Z)\).

The degenerate cases are included explicitly: a mere nonzero-divisor assertion would not prove the uniform bound. The norm lemma used in (i),(iii) is field-uniform: for positive square discriminant factor a difference of squares, otherwise use ideals of bounded norm in the quadratic field, and in the real case the polynomial bounds on both embeddings and the nonzero norm restrict units to an interval of logarithmic length \(O(\log X)\), with successive positive absolute unit values separated by at least the golden ratio. This is precisely A15's proof and requires no fixed-field regulator constant.

There are \(O_\epsilon(X^\epsilon)\) divisor choices \(\lambda,h_0,h\) (using the divisor bound and absorbing finitely many losses into \(\epsilon\)). Thus per \(a,b\) and fixed \(m\) the count of eligible \(p\)'s is \(O_\epsilon(H^{3/2}X^{1/2+\epsilon})\), uniformly in \(m\) under the displayed hypotheses. Summing over at most \(H^2\) ordered pairs proves
\[
 \#\{p:\ mp\le X,\ mp\ {\rm exceptional},\ p>\max(H,3,m),
 \ {\rm some\ repeated\ direction\ of\ height}\le H\}
 \ll_\epsilon H^{7/2}X^{1/2+\epsilon}.
\]
This is the desired bound for primes, adding the discarded \(O(H+1)\) when \(m=1\). With \(H=X^\delta,\ \delta<1/7\), it is \(o(X/\log X)\).

## 3. Positive-density missed composite targets

Fix \(M,r\) as in Theorem 2, put \(g=\gcd(r,M)\), \(M'=M/g,\ r'=r/g\), so \(3\nmid g\). Take \(H=X^\delta\) and \(0<\eta<(1-7\delta)/2\). Consider \(m=g s\le X^\eta\) with \((s,M')=1\), and primes
\[
 \sqrt X<p\le X/m,\qquad p\equiv r's^{-1}\pmod{M'}.
\]
Then \(N=mp\) is in the progression, \(3\nmid m\), and \(p>\max(H,3,m)\) for large \(X\). Also \(H^6m^2\le X^{6\delta+2\eta}<X\) since \(6\delta+2\eta<1-\delta\). Each \(N\) arises from only one pair because \(p>\sqrt X\). The preceding uniform estimate summed over \(m\le X^\eta\) gives \(O_\epsilon(X^{1/2+7\delta/2+\eta+\epsilon})=o(X)\) represented targets among these pairs.

For completeness the number of pairs, by the prime number theorem in the finitely many fixed reduced residue classes modulo \(M'\), is
\[
 (1+o(1))\frac X{\varphi(M')}\!
 \sum_{\substack{m=g s\le X^\eta\\(s,M')=1}}
 \frac1{m\log(X/m)}
 =\frac XM\log\frac1{1-\eta}+o(X).
\]
The lower cutoff primes contribute at most \(O(X^{1/2+\eta})=o(X)\). The second equality uses the harmonic sum over these \(m\), \((\varphi(M')/M)\log Y+O(1)\), and partial summation; the fixed-modulus PNT is uniform over this range since \(X/m\ge X^{1-\eta}\). These are the same fixed-modulus estimates as A15's density corollary, now applied to a growing slope set. Almost all these targets fail for every repeated direction of height at most \(X^\delta\), hence also of height at most \(N^\delta\). Divide by \(X/M+O(1)\), let \(\eta\) approach \((1-7\delta)/2\) from below, and obtain \(\log(2/(1+7\delta))\).

## Scope, evidence and next problem

The novelty within the repository is the uniformity in variable primitive slope height, with explicit positive exponents and the composite lower-density bound; the fixed-direction factorizations, coercivity and norm lemma are reused, not counted as new. Algebraic identities for those ingredients were already kernel checked in A15's cited [RepeatedPair15.lean](../sims/RepeatedPair15.lean) and the [coercive direction paper](coercive-nonpaired-agent15.md). The uniform analytic bounds, use of Hua's classical moment inequality, and density argument here are handwritten proofs, not new Lean declarations. Independent review requested. This rules out polynomially small slopes for density-one exceptional primes in two broad families, but neither arbitrary-height repeated slopes, distinct paired slopes, nor noncoercive nonpaired directions are excluded. It does not resolve a single target for every possible direction; no solution-count increase.
