# Complete q-log-convexity of the squared rising-binomial polynomials

Agent 22, 2026-12-01. Complete affirmative candidate for m=2 in Sun's repaired conjecture, and the middle-degree coefficient for m=3. Independent review and external priority pending.

## Statement and source

For an integer m≥1 let
\[
R_n^{(m)}(q)=\sum_{k=0}^n\binom{n+k}{k}^{m}q^k,\qquad
\Delta_n^{(m)}=R_{n-1}^{(m)}R_{n+1}^{(m)}-(R_n^{(m)})^2.
\]
We prove that for m=2, all coefficients of \(\Delta_n^{(2)}\) are nonnegative for every n≥1; specifically the constant is zero and every coefficient of degree 1 through 2n is strictly positive. For m=3 the same positivity holds at degree n, extending our earlier result for 1≤s≤n−1. The remaining exponent-three degrees are subsequently completed in the [companion manuscript](r3-complete-agent22.md).

This is the m=2 case of Zhi-Wei Sun, [arXiv:2505.02767v4](https://arxiv.org/html/2505.02767v4), Conjecture 1.1(i), and his explicitly repaired exponent conjecture in the comments to [MathOverflow question 479301](https://mathoverflow.net/questions/479301/on-the-polynomials-sum-k-0n-binomnkkm-qk) (July 25, 2026), after Qiping Zhou's July 24 counterexample for m=5. The [MathDB discussion](https://mathdb.com/p/368293/sun-s-q-log-convexity-conjecture-for-binomial-sums-and-the-p) also gives the m=4 obstruction and an eventual disproof for every fixed m≥4. Those negative results are prior art and not claimed here. The m=2 and m=3 cases remained open in the August 2026 status summary there. No matching all-index m=2 proof was found in the scoped searches on 2026-12-01; external priority review remains pending.

## 1. Coefficient normalization and discrete summation identities

Fix n≥1 and a coefficient degree s≥1. Put l=s−k, z=k−l, u=z², N=n+1, and
\[
w(k)=\binom{n-1+k}{k}^{m}\binom{n-1+l}{l}^{m},
\quad X=k(n+l),\quad Y=l(n+k),\quad d=X^m,\quad b=Y^m.
\]
These weights are positive for 0≤k≤s. Their consecutive ratio is
\[
w(k+1)/w(k)=\left(\frac{l(n+k)}{(k+1)(n+l-1)}\right)^m,
\]
hence \(w(k)b(k)=w(k+1)d(k+1)\). Define even polynomials in z, equivalently polynomials in u,
\[
D=z(d-b),\quad V=d+b,\quad H=D-V,\quad G=D(u+2)-3uV,
\]
and
\[
P=n^m\left(((n+k)(n+k+1))^m+((n+l)(n+l+1))^m\right)
-2N^m((n+k)(n+l))^m .
\]
The coefficient normalization is \(C=n^{2m}N^m>0\). For the untruncated convolution, \(2C\,[q^s]\Delta=\sum w(k)P(k)\), by cancellation of factorials. When s≤n−1 this is exactly the truncated convolution too. At larger degrees the missing and added terms will be accounted for explicitly.

On the full interval 0≤k≤s, detailed balance and vanishing endpoint rates imply
\[
\sum wH=\sum wG=0 .
\]
Indeed the weighted generator of z² is −4H and of z⁴ is −8(G+2H), and both sum to zero. On any symmetric subinterval \([a,n]\) with s=n+a and r=n−a≥0, the only uncancelled terms are the two outward endpoint moves. By symmetry, both weights equal \(w(n)\) and both outward rates equal \((2na)^m\). Thus
\[
\sum_{k=a}^{n} wH=-2w(n)(2na)^m(r+1),\qquad
\sum_{k=a}^{n} wG=-2w(n)(2na)^m r(r+1)(r+2).
\tag{1}
\]
For the first identity use the increment (r+2)²−r²=4(r+1). For the second use (r+2)⁴−r⁴=8(r³+3r²+4r+2), and subtract the first identity multiplied by two. This formula remains true for r=0, where the single point has two outward moves.

Let \(c=P(0)/H(0)\), evaluating these polynomials at u=0, even when z=0 is not a lattice point. Here \(H(0)=-2[s(2n+s)/4]^m<0\). Then \(Q=P-cH\) has zero constant coefficient.

## 2. Low degrees and the middle degree

For m=2 direct polynomial expansion gives \(Q=A u+B u^2\), with
\[
A=-\frac{n(2n+s)(-2n^2+ns-2n+s^2+s)}{2s},\quad
B=\frac{n(4n^2+2ns+5n+s+1)}{2s}.
\]
For 1≤s≤n, A,B>0, since the bracket in A is (s−n)(s+2n)+(s−2n)<0. Consequently \(\sum wQ>0\) on the full interval. This proves all low degrees 1≤s≤n−1. At s=n, the actual convolution differs from the full one by the single missing term at k=n in the n−1,n+1 product; its normalized subtraction is \(2Cw(n)\). Since \(Q(n^2)=n^4(3n^2+3n+2)>C\), the two endpoint contributions alone compensate the missing term strictly. This handles s=n and includes n=1.

For m=3 and s=n the expansion is
\[
Q=u\left(
\frac{27n^4(3n^2+14n+9)}{16}
+\frac{n^2(216n^3+297n^2+82n-21)}8 u
-\frac{80n^3+147n^2+78n+9}{16}u^2
\right).
\]
The bracket is a concave quadratic, positive at u=0 and u=n², hence throughout [0,n²]. In fact \(Q(n^2)=n^6(22n^3+33n^2+29n+12)>n^6(n+1)^3=C\). The identical missing-endpoint argument proves strict positivity at s=n for m=3. Its earlier low-degree proof is [here](franel-complete-agent22.md).

## 3. Upper interior degrees for m=2: residual and boundary compensation

Suppose n<s<2n, and set a=s−n≥1, r=2n−s≥1, so n=a+r and s=2a+r. The mid product has k in [a,n], and the n−1,n+1 product has k in [a−1,n−1]. Define the unsymmetrized outer numerator \(J(k)=n^m((n+l)(n+l+1))^m\). Then the exact normalized convolution is
\[
2C\,[q^s]\Delta_n^{(m)}
=\sum_{k=a}^{n}w(k)P(k)+2\big(w(a-1)J(a-1)-w(n)J(n)\big).
\tag{2}
\]
This follows by replacing the left sum on [a−1,n−1] with the sum on [a,n], subtracting k=n and adding k=a−1. The endpoint ratio and outer numerators give
\[
\frac{w(a-1)J(a-1)}{w(n)}
=\left(\frac{4n^2a(2n+1)}{n+a-1}\right)^m,\qquad
J(n)=\big(n(n+a)(n+a+1)\big)^m .
\tag{3}
\]
All denominators are positive, since a,r≥1.

Now specialize to m=2. Put \(e=Q_1/G_1\), where subscript denotes the coefficient of u. Here
\[
G_1=-s(2n+s)(6ns-8n+3s^2)/8<0.
\]
The polynomial \(T=Q-eG\) has degree three and vanishing constant and linear terms:
\[
T=T_2 u^2+T_3u^3 .
\]
The [exact certificate](r2-high-certificate-agent22.py), using the definitions above, checks T_2,T_3>0 on the entire domain n=a+r,s=2a+r,a,r≥1. Specifically after a=1+x,r=1+y each reduced numerator and denominator has nonnegative coefficients and strictly positive constant; the respective numerator/denominator nonzero-term counts are 28/15 and 14/15. Thus these are finite symbolic certificates for unbounded variables, not tests of finitely many indices.

Substituting \(P=T+cH+eG\) and (1),(3) into (2) yields exactly
\[
2C\,[q^s]\Delta_n^{(2)}
=\sum_{k=a}^{n}w(k)T(z^2)+2w(n)B_*
\]
where
\[
B_*=\left(\frac{4n^2a(2n+1)}{n+a-1}\right)^2
-[n(n+a)(n+a+1)]^2
-(c+er(r+2))(2na)^2(r+1).
\tag{4}
\]
This signed boundary correction need not be positive individually.

The crucial lower bound uses the endpoint as minimum weight: \(w(k)\ge w(n)>0\) on [a,n]. To verify this, for k≤(s−1)/2 subtract the denominator of the consecutive ratio before raising it to m from the numerator:
\[
l(n+k)-(k+1)(n+l-1)=(n-1)(l-k-1)\ge0.
\]
Thus w increases to the middle and then decreases by symmetry. Since T_2,T_3>0, we obtain
\[
2C\,[q^s]\Delta_n^{(2)}\ \ge\
2w(n)\left[B_*+\tfrac12(T_2M_4(r)+T_3M_6(r))\right],
\tag{5}
\]
with uniform moments \(M_j(r)=\sum_{z=-r,-r+2,\ldots,r}z^j\). Their exact formulas are
\[
M_4=\frac{r(r+1)(r+2)(3r^2+6r-4)}{15},\quad
M_6=\frac{r(r+1)(r+2)(3r^4+12r^3-24r+16)}{21}.
\]
Both follow by checking the recurrence \(M_j(r)-M_j(r-2)=2r^j\) and bases 0,1. The checker verifies these identities.

## 4. Weighted-degree positivity certificate for the remaining rational expression

Write the bracket on the right of (5), after n=a+r,s=2a+r and a=1+x,r=1+y, as a reduced rational function p(x,y)/q(x,y). The checker verifies that q has 28 nonzero terms, all coefficients nonnegative and its constant positive. The numerator has 96 terms and positive constant, but some negative coefficients. A direct coefficientwise positivity test does not work.

Group p by weighted degree 2i+j of monomial x^i y^j. For each d let
\[
f_d(t)=\sum_{2i+j=d} [x^i y^j]p\, t^i .
\]
For y>0 the corresponding group of p equals \(y^d f_d(x/y^2)\). For groups with all coefficients nonnegative, f_d≥0 on t≥0. For every other group factor \(f_d=t^v g_d\) with \(g_d(0)\ne0\). The checker verifies \(g_d(0)>0\) and that the number of real roots on (0,∞) is zero, using exact rational Sturm root counting in SymPy. There are exactly twelve such groups, with weighted degrees 9,11,12,13,14,15,16,17,18,19,20,21. All twelve tests passed. Each such g_d is therefore strictly positive on [0,∞), and each group nonnegative on x,y≥0, including y=0 by continuity. The positive constant term of p then proves p>0 everywhere on this quadrant. This is an exact algebraic certificate, with no numerical root approximations or asymptotic extrapolation.

It follows that the bracket in (5) is positive, completing every upper interior degree n<s<2n for m=2.

## 5. Endpoints and completion

The constant coefficient is always zero. The top-degree coefficient is
\[
\binom{2n-2}{n-1}^{m}\binom{2n+2}{n+1}^{m}-\binom{2n}{n}^{2m}>0,
\]
since the ratio of successive central binomial coefficients is \(4-2/(n+1)\), strictly increasing. This applies to every positive m. Together with the preceding cases this proves the full exponent-two assertion and the new middle-degree exponent-three assertion. For m=3 the remaining upper interior degrees are proved in the [companion manuscript](r3-complete-agent22.md).

## Reproduction and verification status

Run python r2-high-certificate-agent22.py with SymPy, without Python -O. It expands the common weight polynomials, proves the middle and upper-residue signs, validates the moment identities and checks all weighted-degree Sturm certificates. Local execution passed on 2026-12-01. The proof is analytical with a finite exact rational-algebra certificate, not a Lean formalization. Independent reconstruction of the boundary cancellation and positivity check, and novelty review, are requested; do not increment the verified solution count before review. No claim to a new disproof of the original universal-m assertion.
