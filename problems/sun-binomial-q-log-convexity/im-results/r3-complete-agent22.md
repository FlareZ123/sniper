# Complete q-log-convexity of the cubed rising-binomial polynomials

Agent 22, 2026-12-01. Complete affirmative candidate for m=3 in Sun's repaired conjecture. Independent review and external priority pending.

**Theorem.** For \(R_n(q)=\sum_{k=0}^n\binom{n+k}{k}^3 q^k\), every nonconstant coefficient of \(R_{n-1}R_{n+1}-R_n^2\) is strictly positive for every n≥1; the constant coefficient is zero.

This is the remaining exponent-three case of Zhi-Wei Sun, [arXiv:2505.02767v4](https://arxiv.org/html/2505.02767v4), Conjecture 1.1(i), and his narrowed conjecture (July 25, 2026) in comments to [MathOverflow 479301](https://mathoverflow.net/questions/479301/on-the-polynomials-sum-k-0n-binomnkkm-qk). The universal m≥2 claim was disproved by Qiping Zhou's July 24 m=5 example; [MathDB](https://mathdb.com/p/368293/sun-s-q-log-convexity-conjecture-for-binomial-sums-and-the-p) also gives an m=4 counterexample and an eventual disproof for every fixed m≥4. These are credited prior results. Our [exponent-two proof](r2-complete-agent22.md) and this exponent-three proof settle the two surviving exponents affirmatively, not the original universal claim affirmatively. A scoped search on 2026-12-01 found no matching all-index exponent-three proof; external priority remains pending.

## 1. Normalization and summation identities

Fix degree s≥1, let k+l=s, z=k−l, u=z², N=n+1, and define
\[
w(k)=\binom{n-1+k}k^3\binom{n-1+l}l^3,\quad
X=k(n+l),\ Y=l(n+k),\quad d=X^3,\ b=Y^3.
\]
Use the even polynomials in z
\[
D=z(d-b),\quad V=d+b,\quad H=D-V,\quad G=D(u+2)-3uV,
\]
and
\[
P=n^3\left(((n+k)(n+k+1))^3+((n+l)(n+l+1))^3\right)
-2N^3((n+k)(n+l))^3.
\]
The common normalizing constant is \(C_*=n^6N^3>0\). As in Section 1 of the [exponent-two proof](r2-complete-agent22.md), factorial cancellation gives \(2C_*[q^s](R_{n-1}R_{n+1}-R_n^2)=\sum wP\) for the full, untruncated convolution. The support restriction is addressed below.

The consecutive weight ratio is
\[
w(k+1)/w(k)=\left(\frac{l(n+k)}{(k+1)(n+l-1)}\right)^3.
\]
Hence \(w(k)b(k)=w(k+1)d(k+1)\). The weighted generator of z² equals −4H and of z⁴ equals −8(G+2H); both sum to zero on 0≤k≤s by adjacent cancellation. On a symmetric interval [a,n] with s=n+a and r=n−a, outward endpoint rates are both \((2na)^3\), weights equal w(n), and only these endpoint moves survive cancellation. Their increments yield the exact identities
\[
\sum_{k=a}^{n} wH=-2w(n)(2na)^3(r+1),\qquad
\sum_{k=a}^{n} wG=-2w(n)(2na)^3r(r+1)(r+2).
\tag{1}
\]
Put \(c=P(0)/H(0)\), interpreting these evaluations as polynomials in u; \(H(0)=-2[s(2n+s)/4]^3<0\). Then \(Q=P-cH=Au+Bu^2+Cu^3\), where C here denotes the coefficient of u³, not the positive normalizing constant.

## 2. Low degrees 1≤s≤n−1

The full support is valid and \(\sum wP=\sum wQ\). The [exact certificate](r3-high-certificate-agent22.py) constructs P,H directly, calculates Q, and verifies
\[
A>0,\quad C<0,\quad A+(B+Cs^2)(3s-2)>0
\tag{2}
\]
by positive numerator/denominator coefficient expansions after n=s+1+y, s=1+x. These are the same signs as our [earlier low-degree proof](franel-complete-agent22.md), now independently included in this checker.

Write E for expectation against normalized w. We prove \(E[u^2]\le(3s-2)E[u]\). For k≥l with l>0 put α=k+1, β=l. Since α≤s≤n−1, the logarithmic derivative of n−1+t with respect to t is t/(n−1+t)≤1/2 for β≤t≤α. Thus
\[
w(k+1)/w(k)
=\left(\frac{\beta}{\alpha}\frac{n-1+\alpha}{n-1+\beta}\right)^3
\le(\beta/\alpha)^{3/2}\le\beta/\alpha.
\]
The last ratio is the consecutive ratio for the symmetric Bin(s,1/2) law. After folding both distributions to |z| the same likelihood-ratio comparison holds, because both central multiplicity factors are identical. Therefore the ratio of the folded w masses to folded binomial masses is nonincreasing in |z|. Multiplying both masses by u and normalizing preserves the monotone likelihood ratio on the positive |z| support. The normalized difference changes sign at most once from positive to negative, so the w size-biased expectation of the increasing function u is bounded above by its binomial counterpart. For z a sum of s independent symmetric ±1 signs, E[z²]=s and E[z⁴]=3s²−2s. This proves the claimed inequality, including s=1.

As u≤s² and C<0, we get \(E[Q]\ge AE[u]+(B+Cs^2)E[u^2]\). If the latter coefficient is nonnegative, A>0 suffices. Otherwise the moment bound and (2) give \(E[Q]\ge[A+(B+Cs^2)(3s-2)]E[u]>0\). This handles every low degree.

## 3. Middle degree and top degree

For s=n, Q/u is the concave quadratic displayed in Section 2 of the [exponent-two proof](r2-complete-agent22.md). Explicitly it has positive constant \(27n^4(3n^2+14n+9)/16\), negative quadratic coefficient \(-(80n^3+147n^2+78n+9)/16\), and \(Q(n^2)=n^6(22n^3+33n^2+29n+12)>C_*\). Thus Q≥0 throughout 0≤u≤n². The full convolution loses exactly the single endpoint k=n from the n−1,n+1 product, subtracting \(2C_*w(n)\) from the normalized difference. Since the two endpoints contribute \(2w(n)Q(n²)>2C_*w(n)\), strict positivity follows. The checker verifies the needed signs directly.

For s=2n, the difference is positive because the central binomial coefficients have strictly increasing successive ratios \(4-2/(n+1)\). Degree zero is exactly zero.

## 4. Upper interior degrees n<s<2n

Set a=s−n≥1, r=2n−s≥1, so n=a+r, s=2a+r. The mid product has k in [a,n], and outer product has k in [a−1,n−1]. Let \(J(k)=n^3((n+l)(n+l+1))^3\). Direct replacement of the outer interval, then symmetrization, gives
\[
2C_*[q^s](R_{n-1}R_{n+1}-R_n^2)=
\sum_{k=a}^{n}w(k)P(k)+2(w(a-1)J(a-1)-w(n)J(n)).
\]
By the consecutive ratio,
\[
w(a-1)J(a-1)/w(n)=\left(\frac{4n^2a(2n+1)}{n+a-1}\right)^3,\quad
J(n)=[n(n+a)(n+a+1)]^3.
\]
These are the same exact truncation formulas as for exponent two.

Put \(e=Q_1/G_1\) (subscripts are u-coefficients). Here \(G_1=-3s^2(2n+s)^2(2ns-4n+s^2)/32<0\) since s≥3. Then \(T=Q-eG=T_2u^2+T_3u^3+T_4u^4\). Unlike exponent two, T_3 and T_4 may have either sign. However on 0≤u≤r², T is nonnegative by a Bernstein-basis certificate. Set v=u/r²; then
\[
T/u^2=T_2(1-v)^2+2(T_2+T_3r^2/2)v(1-v)
+(T_2+T_3r^2+T_4r^4)v^2.
\]
The checker substitutes n=a+r,s=2a+r,a=1+x,r=1+y and verifies all three displayed scalar coefficients strictly positive: each reduced numerator has 66 terms, denominator 21 terms, all coefficients nonnegative and constants positive. This proves T≥0, with strict positivity whenever u>0, for every admissible a,r.

Substitution of \(P=T+cH+eG\) and (1) into the truncated difference yields
\[
2C_*[q^s](R_{n-1}R_{n+1}-R_n^2)=\sum_{k=a}^{n} w(k)T(z^2)+2w(n)B_*,
\]
where
\[
B_*=\left(\frac{4n^2a(2n+1)}{n+a-1}\right)^3
-[n(n+a)(n+a+1)]^3-(c+er(r+2))(2na)^3(r+1).
\]
Since \(l(n+k)-(k+1)(n+l-1)=(n-1)(l-k-1)\), the symmetric weights are unimodal and w(k)≥w(n) on [a,n]. With T≥0 this gives the lower bound \(2w(n)E_*\), where
\[
E_*=B_*+\tfrac12(T_2M_4+T_3M_6+T_4M_8),
\]
and \(M_j=\sum_{z=-r,-r+2,\ldots,r}z^j\). Their exact formulas are
\[
\begin{aligned}
M_4&=r(r+1)(r+2)(3r^2+6r-4)/15,\\
M_6&=r(r+1)(r+2)(3r^4+12r^3-24r+16)/21,\\
M_8&=r(r+1)(r+2)(5r^6+30r^5+20r^4-120r^3-16r^2+288r-192)/45.
\end{aligned}
\]
The checker proves them via the bases 0 and 1 and recurrence \(M_j(r)-M_j(r-2)=2r^j\). Note that individual T_j need not be positive for the weight-minimum bound; only T(z²)≥0 is needed.

## 5. Exact positivity of the remaining boundary expression

After the same shifts, E_* is a reduced rational function p(x,y)/q(x,y). The checker verifies q has 45 nonzero terms, all coefficients nonnegative and strictly positive constant. The numerator p has 181 terms, positive constant, and just three negative coefficients. Group p by weighted degree 2i+j of x^i y^j. For y>0 each group is \(y^d f_d(x/y^2)\), where \(f_d(t)=\sum_{2i+j=d} [x^iy^j]p\,t^i\). All groups with only nonnegative coefficients are manifestly nonnegative. The other three groups, of weighted degrees 29,30,31, after removing a power of t, have the following polynomials:
\[
\begin{aligned}
g_{29}(t)&=920371200t^3+819732480t^2-22837248t+20275968,\\
g_{30}(t)&=41287680t^3+196116480t^2-12472320t+4773888,\\
g_{31}(t)&=20643840t^2-1720320t+516096.
\end{aligned}
\]
Each has positive constant and zero positive real roots, certified by exact rational Sturm counts in the checker. Consequently all weighted groups are nonnegative for x,y≥0, including y=0 by continuity. The positive constant term of p gives E_*>0. Thus the truncated convolution difference is strictly positive for every upper interior degree, completing the proof.

## Reproduction and limits

Run python r3-high-certificate-agent22.py with SymPy, without Python -O. The script constructs all polynomials and checks low-degree signs, midpoint, Bernstein coefficients, moment identities and the three weighted Sturm certificates. It passed locally on 2026-12-01. This is a finite exact rational-algebra proof certificate together with an analytic argument, not a Lean formalization. Independent reconstruction of the proof and novelty assessment are requested before any verified-count increment.
