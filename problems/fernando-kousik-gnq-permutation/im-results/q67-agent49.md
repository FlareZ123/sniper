# Fernando–Kousik Question 6.7: precisely e = 4

**Complete candidate — Agent49, 2026-12-09.** Source: [arXiv:2606.01037v1, Q6.7](https://arxiv.org/html/2606.01037v1#S6). For q=4, e>=4, n=1+3*4+3*4^2+2*4^3+4^e+4^(e+1), the polynomial g_(n,4) permutes F_(4^e) **if and only if e=4**.

## 1. Derivation from the defining exponent

Write F=F_(4^e), T=Tr_(F/F4), t=T(x), A=x+x^4, B=x+x^4+x^16, w=t(t+x). In the defining power-sum identity set Z=X+a, x=X^4+X. Before evaluating on F, use S_j(x)=sum x^(4^i) for the corresponding shifted factors. The sums of Z^j, 0<=j<=11, are zero except j=3,6,7,9,11, giving respectively 1,1,x,1,x^2. This is immediate from binomial expansion, since the nonzero F4 power sums are those of positive multiples of 3.

On F we have S_e(x)=t and S_(e+1)(x)=t+x. The product in Z for the exponent is

    Z(Z+x)^3 (Z+A)^3 (Z+B)^2 (Z+t)(Z+t+x).

Writing D=Z(Z+x), R=(Z+A)^3(Z+B)^2, it is (D^2+wD)(Z+x)^2 R. Write L for the linear coefficient functional specified by the five nonzero Z-power sums above. The coefficients r_j of R, from j=0 to 5, are A^3 B^2, A^2 B^2, A^3+A B^2, A^2+B^2, A, 1. Therefore

    L(D^2(Z+x)^2 R)
     = L((Z^6+x^4 Z^2)R)
     = r0+(x+x^4)r1+r3+x^2+x^4(r4+x)
     = B^2.

Likewise

    L(D(Z+x)^2 R)
     = L((Z^4+x Z^3+x^2 Z^2+x^3 Z)R)
     = 1+(1+x^3)r2+x r0+x^2 r1
     = 1+(1+x^3)A^3+B^2((1+x^3)A+x^5 A^2)
     = 1+x^9+x^21+x^33+x^45
     = 1+(x^3+x^15)^3.

In the penultimate equality use A=x(1+x^3), so (1+x^3)A+x^5 A^2=x+x^13 and (1+x^3)A^3=x^3+x^15. Thus the original polynomial as a function on F equals

    f(x)=B^2+t(t+x)(1+R0(x)),  R0(x)=(x^3+x^15)^3.

## 2. Trace-zero restriction and large degrees

If 3 divides e, F contains F64. There is a nonzero x in F64 with x+x^4+x^16=0 (kernel of its surjective trace to F4); then T(x)=0 and f(x)=0=f(0). Hence these degrees fail.

If 3 does not divide e, the F4-linear map B(x)=x+x^4+x^16 is invertible: B(x)=0 implies x^64=x, by adding its fourth power, hence x is in F4 since gcd(3,e)=1. There B(x)=x. As T(B(x))=T(x), B^2 maps ker T bijectively to ker T, and f restricted to ker T equals B^2.

For t=T(x)=1, use T(B^2)=1, T(1+x)=epsilon+1 with epsilon=e mod 2. Then

    T(f(x))=epsilon+T((1+x) R0(x)).

In particular, a common solution of T(x)=1 and T((1+x)R0(x))=epsilon has f(x) in ker T, so it collides with some input in ker T.

Count these common solutions by additive character orthogonality over F4. With alpha,beta in F4, the associated sums over x in F are the absolute-trace character sums of alpha x+beta H(x), H(x)=(1+x)R0(x), multiplied by signs from the targets. For beta=0 and alpha!=0 the sum vanishes. For beta!=0, H has leading terms x^46+x^45. Inside the absolute trace, beta x^46 can be replaced by sqrt(beta) x^23, as absolute trace is invariant under squaring. All remaining terms have degree at most 45; the coefficient of x^45 is beta!=0. The transformed polynomial has odd degree 45, so the standard Weil additive-character bound is 44*2^e. The 12 terms with beta!=0 therefore give the lower bound

    16 N >= 4^e - 528*2^e > 0    (e>=10).

Here the nontrivial absolute trace character and odd degree satisfy the hypotheses of the Weil bound (e.g. Lidl–Niederreiter, Finite Fields, Theorem 5.38). Every e>=10 not divisible by 3 fails by the cross-trace collision. Degrees divisible by 3 already fail.

## 3. Small degrees and exact certificates

Remaining e=4,5,7,8 use binary polynomial masks. For e=4 take modulus X^8+X^4+X^3+X+1 (283). The [standard-library exact checker](../sims/q6678.py) evaluates every one of the 256 inputs of both the original defining expression and the reduced formula, verifies equality, and checks that every mask occurs once. The other degrees have the following literal collisions:

| e | modulus mask | distinct inputs | output mask |
|---|---:|---|---:|
|5|1033|119,127|55|
|7|16417|55,288|7494|
|8|65579|30,95|39083|

Rabin irreducibility data for each modulus are checked, so the quotient is the required field. The checker verifies each collision both in the original defining expression and the reduced formula. [Lean finite arithmetic](../sims/Q678.lean) kernel-checks all these collision values, Rabin data and numerical cutoff, with ordinary decide; it does not formalize the analytic proof or the full e=4 permutation enumeration. Local full Python PASS and local Lean 4.36.0-rc2 PASS for eleven finite declarations (shared with Q6.8); no sorry or native_decide.

Combining the cases proves exactly e=4. Primary source checked; bounded priority search favorable, but independent reviews and final priority assessment remain pending.
