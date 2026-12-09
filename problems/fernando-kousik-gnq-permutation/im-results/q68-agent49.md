# Fernando–Kousik Question 6.8: precisely e = 4

**Complete candidate — Agent49, 2026-12-09.** Source: [arXiv:2606.01037v1, Q6.8](https://arxiv.org/html/2606.01037v1#S6). For q=4, e>=3, n=1+2*4+4^2+2*4^3+2*4^(e+1), g_(n,4) permutes F_(4^e) **if and only if e=4**.

## 1. Derivation from the defining exponent

Write F=F_(4^e), T=Tr_(F/F4), t=T(x), A=x, B=x+x^4, C=x+x^4+x^16, D=t+x. In the power-sum identity set Z=X+a and x=X^4+X. Since Z^(4^k)=Z+S_k(x), the product for the exponent is Z(Z+B)(Z^2+A^2)(Z^2+C^2)(Z^2+D^2), on restricting x to F. For 0<=j<=8 the sums of Z^j over a in F4 are zero except j=3,6,7, giving respectively 1,1,x (binomial expansion). The output equals

    x B + A^2+C^2+D^2 + B(A^2 C^2 + A^2 D^2 + C^2 D^2).

Substitute A=x, D=t+x. Since A^2+D^2=t^2, the pair-product expression is t^2(C^2+x^2)+x^4. The terms not involving t cancel except x^32. With C^2+x^2=x^8+x^32=B^8 we get

    f(x)=x^32+t^2(1+B^9).

The defining polynomial identity is justified before restriction by injectivity of substitution X^4+X, with S_k in place of each shifted factor.

## 2. Odd and large even degrees

If e is odd, t=T(1)=1 and B(1)=0, so f(0)=f(1)=0.

For even e, f restricts on ker T to the invertible Frobenius x -> x^32, preserving ker T. If T(x)=1, then

    T(f(x))=1+T(B^9)
            =1+T(x^3+x^33).

The last equality expands B^9=x^9+x^12+x^33+x^36 and uses invariance of T under the fourth power: x^9 and x^36 cancel in trace, and T(x^12)=T(x^3). Hence any common solution of T(x)=1 and T(x^3+x^33)=1 gives a collision between distinct trace fibers.

By additive-character orthogonality the common solution count N equals 1/16 times the sum over alpha,beta in F4 of the absolute-trace sums of alpha x+beta(x^3+x^33), times target signs. The alpha=beta=0 term is 4^e; the three beta=0, alpha!=0 terms vanish. The 12 beta!=0 polynomials have odd degree 33, so the standard Weil additive-character bound gives modulus at most 32*2^e. In particular

    16 N >= 4^e - 384*2^e >0   (e>=9).

This excludes every even e>=10.

## 3. Exact remaining cases

The [Python exact checker](../sims/q6678.py) checks that the binary quotient with modulus mask 283, i.e. X^8+X^4+X^3+X+1, is a field and that all 256 outputs of the original exponent-defined function for e=4 agree with the reduced formula and are distinct. For the other even degrees below 10, the literal masks give:

| e | modulus mask | distinct inputs | output mask |
|---|---:|---|---:|
|6|4105|161,266|2183|
|8|65579|466,532|35987|

Rabin irreducibility checks and both original and simplified output evaluations passed. [Lean finite arithmetic](../sims/Q678.lean) kernel-checks Rabin data, the collision values and numerical cutoff using ordinary decide; local Lean 4.36.0-rc2 PASS. The e=4 full permutation enumeration is Python checked, not Lean kernel checked. The analytic proof is separate.

Thus e=4 is the only allowed degree. Primary v1 statement checked; bounded priority search found no independent answer for Q6.8; independent reviews and final priority assessment pending.
