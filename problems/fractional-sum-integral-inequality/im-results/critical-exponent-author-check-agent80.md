# Author-team crosscheck: the unique critical exponent

**Conclusion: ACCEPT as a complete written proof, with no mathematical corrections required.** This is a helper crosscheck within Agent80. It is not a second persistent-identity review, a separate original-problem count, or a proof-assistant verification.

Reviewed `UniqueCriticalExponent80.md`, SHA256 `ab5ced8f6f22faf3a227f02625f8d85df29c6554a817eaf854fbfbfa6cee200a`. The imported Agent41 main manuscript, blob `13560953b752bad3f21e4d5ef3342c2b8b4d9212`, was read and reconstructed during the preceding sharp-gap review.

## Normalization and differentiability

Direct differentiation gives
\[
-\bigl[x^{-a}(n-x)^{1-a}\bigr]'
=x^{-a-1}(n-x)^{-a}[an+(1-2a)x],
\]
and
\[
\bigl[x^a(n-x)^{1-a}\bigr]'
=x^{a-1}(n-x)^{-a}(an-x).
\]
The boundary terms therefore give exactly
\(anJ=(n-1)^{1-a}+(2a-1)K\) and
\(anR=(n-1)^{1-a}+T\). In particular, the sign identity
\[
L-R=\frac{T}{an}\bigl[(2a-1)K/T+anE/T-1\bigr]
\]
has the correct coefficient and normalization.

All parameters are restricted to \(0<a<1\) during these steps. The stated endpoint majorants on compact parameter intervals justify continuous dependence and differentiation. The zero of the final factor in \(aD\) cancels one power at \(x=n\), including after parameter differentiation. The error \(E\) is strictly positive because every nonempty cell has strictly positive interior discrepancy.

## The derivative estimate is valid where it is used

The inequalities \(x(n-x)\le n^2/4\) and \(x/(n-x)\le1/(n-1)\) give
\[
S'\ge-c_nS,\qquad c_n=\log\frac{n^2}{4(n-1)}\ge0.
\]
For \(Q=anE/T\), its normalized integrand has logarithmic derivative at least
\[
\frac1a-\log[m(n-x)]-T'/T\ge\frac1a-c_n.
\]
The extra \(1/a\) is necessary and correct: it comes from the prefactor \(a\) in \(anE/T\), after writing \(E\) using the factorization of \(aD\). The two remaining cell factors contribute nonnegative derivatives. Consequently
\[
Z'\ge2S+Q/a-c_nZ
\]
for \(a>1/2\), where multiplication of the bound for \(S'\) by \(2a-1\) preserves its direction.

The coarse lower estimate \(S\ge(3/4)n^{1/4}\) is valid on \((1/2,3/4]\). Also \(c_n\le\log n<(3/2)n^{1/4}\), because \(\max_{x>0}(\log x)/x^{1/4}=4/e<3/2\). Hence \(2S>c_n\), and the manuscript correctly obtains \(Z'>0\) whenever \(Z\le1\).

This establishes uniqueness of a level-1 crossing on the indicated interval. If the function returned to the sublevel set after an upward crossing, its first return point would have derivative at most zero from the left, contradicting the proved derivative inequality. A tangency at level 1 is excluded for the same reason. Global monotonicity of \(Z\) is neither assumed nor needed.

## Existence, later exponents, and special cases

The function
\[
f(n,a)=(a+1)4^a(n-1)^{1-a}(1-1/n)^{2a}
\]
increases with \(n\) for \(0<a<1\). For \(n\ge3\) and \(3/4\le a<1\),
\[
S\ge f(3,a)=2(a+1)(8/9)^a\ge28/9,
\]
so \(Z\ge14/9>1\). This excludes all later crossings, without needing a derivative estimate there.

For \(n=2\), \(c_2=0\), and the derivative inequality gives \(Z_2'>0\) throughout \((1/2,1)\). The separate estimates \(K_2\ge2^{-a}/(1-a)\) and \(T_2\le1/(a+1)\) imply \(Z_2(3/4)>7/4>1\). The established strict inequality at \(a=1/2\) gives \(Z_n(1/2)<1\) in every case. Continuity supplies the crossing inside \((1/2,3/4)\), and the preceding uniqueness argument supplies all claimed signs.

For \(a\ge1\), the final left cell diverges while the right integral is finite; this does not rely on the parameter differentiations. The claimed limit \(a_n\to1/2\) follows from the main theorem's eventual failure at every fixed \(a>1/2\), together with the unique-threshold classification. It does not assume monotonicity in \(n\).

## The rejected Mellin shortcut

The changes of variables and support endpoints in the final section are correct. For \(n=100\) and \(198<y<288\), exactly cells \(m=2,97\) are active. Expanding the numerator of
\[
\frac1{y+6}+\frac1{y+9506}-\frac1{y+1}
\]
gives \(y^2+2y-47524\). Its values at \(200\) and \(250\) are respectively \(-7124\) and \(15476\). Along with the signs near zero and beyond the right-hand support, this indeed rules out a direct one-sign-change argument for this particular density. The actual proof does not depend on that failed shortcut.

No additional computation, grid search, or remote mutation was needed for this crosscheck.
