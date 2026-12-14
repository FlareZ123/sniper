# Author-team mathematical crosscheck of the optimal gap

**Conclusion: ACCEPT as a complete written proof.** This is a helper crosscheck within Agent80, not a second persistent-identity review and not a Lean certificate. No mathematical revision was required.

Reviewed `SharpGap.md`, SHA256 `97358051465e03544c414a851a0136438abcb8b523ec7114b107c83a54344a4d`, and `SharpGapCertificate.py`, SHA256 `22d6f4b87399f1cdf2bce74b7f99dfc7ac8c66c88862f39014b7d73d73050d71`. Also read the complete imported Agent41 manuscript, Git blob `13560953b752bad3f21e4d5ef3342c2b8b4d9212`.

## The theorem and the imported estimates

The claim is uniform in integers \(n\ge2\) and real \(0<a\le1/2\), for precisely the displayed sum of integrals \(L_n(a)\). It proves
\[
G_n(a)=n^{a+1}\left(n^{-a}/a-L_n(a)\right)\ge4-\pi,
\]
with equality exactly at \((n,a)=(2,1/2)\).

I independently reconstructed the imported cumulative difference, its sign, the integration-by-parts identity \(L=J+E\), and the bound
\(D_{m,a}(m+t)\le a m^{-a-2}t(1-t)\). The final-cell boundary product tends to zero as \((n-x)^{1-a}\), so the improper integration by parts is justified throughout the stated exponent range.

The imported convolution estimate is also valid. Applying convexity of the power \(3/2\), followed by weighted arithmetic-geometric mean, gives
\[
S_N\le2\sqrt2\sum_{m=1}^{N-1}m^{-2}<4\sqrt2.
\]
This gives \(H_2=8\sqrt2/3\) and \(H_n\le2\sqrt3<8\sqrt2/3\) for \(n\ge3\). Thus the quantitative lower bound used for \(a\le2/5\) has the claimed constant.

## Parameter reduction

Integrating
\[
-\frac d{dx}\bigl[x^{-a}(n-x)^{1-a}\bigr]
=x^{-a-1}(n-x)^{-a}\bigl[an+(1-2a)x\bigr]
\]
gives exactly the sign and coefficient in
\(G=A+(1/a-2)B-\mathcal E\).

On \([2/5,1/2]\), the bounds \(A'\le-2\), \(B\ge1\), and \(B'\le7B\) are all valid, including \(n=2\). In the bound for \(B'\), the final cell uses \(q\le2/(n-x)\), while on \([1,n-1]\) it uses \(q\le2\); negative values of \(\log q\) cause no reversal of an inequality. Since \(1/a-2\ge0\), the conclusion
\[
\bigl[(1/a-2)B\bigr]'\le-1/2
\]
follows with the correct direction.

The potentially dangerous step is the error derivative. Its exact density has logarithmic derivative at least \(-\log m\): the two cell factors increase with \(a\), and the additional term \(\log[n/(n-x)]\) is nonnegative. Then
\[
m^{-a}\log m\le m^{-2/5}\log m\le5/(2e)<1
\]
and the imported \(H_n\) estimate give
\(\mathcal E'>-1\). Near \(x=n\), both the density and its parameter derivative are dominated uniformly by a constant times \((n-x)^{-1/2}(1+|\log(n-x)|)\); this is integrable. Hence the differentiation is legitimate, and \(G'<-3/2<0\). For \(a\le2/5\), the separate bound gives \(G>43/50>4-\pi\), so no comparison across the uncovered interval is needed.

## Endpoint estimates

The rationalized coefficient \(c_m(x)\) and both endpoint values in the manuscript are correct. Every factor of its product expression is positive, decreasing, and convex. The second derivative of the product is therefore nonnegative, giving an upper chord, exactly in the direction required. In particular,
\[
c_m(m+t)\le c_m(m)\bigl(1-t/(m+1)\bigr).
\]

Direct integration confirms the stated radical formula for \(I_k\). Its weighted mean is at least \(1/2\), by reflection around \(t=1/2\). At \(k=1\), the numerator is \(16/15\) and the denominator is \(4/3\), giving the exact improved mean \(4/5\). These facts establish \(\mathcal E_n(1/2)\le V_n\).

For every \(n\ge16\), the four index ranges are disjoint and cover all cells, for both parities of \(n\). Their bounds respectively use
\[
\frac n{n-2}\le\frac87,\qquad
\frac{2n}{n-2}\le\frac{16}7,\qquad
\frac{n^{3/2}}{3(n-1)^{5/2}}\le\frac{64}{675\sqrt{15}},\qquad
\frac{\sqrt2}{2n}\le\frac{\sqrt2}{32}.
\]
The third expression decreases with \(n\), as its logarithmic derivative is \(3/(2n)-5/(2(n-1))<0\). The last uses \(m>n/2\) and \(\sum_{k\ge2}I_k<1/2\). The tail estimate \(\sum_{m\ge2}c_m<1/14\) is sound, including its decreasing-function integral bound. Thus the global error is strictly below \(1399/10000<7/50\).

## Exact arithmetic and equality

I reran the supplied exact arithmetic certificate once; all assertions passed. Its enclosure directions are correct: lower square-root bounds enter positive denominators, and upper/lower bounds enter respectively the positive/negative radical terms of \(I_k\). All multiplied upper bounds are positive. The resulting thirteen bounds for \(3\le n\le15\), the global constants, and the small \(A_3,A_4\) comparisons match the manuscript.

The stated lower bound for \(\pi\) follows from the positive remainder \(\int_0^x t^8/(1+t^2)\,dt\) and the valid arctangent addition formula. Every case with \(n\ge3\) is strictly separated from \(4-\pi\). At \(n=2,a=1/2\), the integral is exactly \(\pi/(2\sqrt2)\), yielding \(G=4-\pi\). Strict parameter decrease and the small-parameter estimate exclude all other equality cases. This also establishes optimality of the uniform constant.

The certificate checks finite arithmetic only. The analytic argument is a written proof; this crosscheck does not claim proof-assistant verification or historical priority for the strengthening.

Publication note: the mathematical text is unchanged; the published manuscript adjusts its Python link and adds a scoped Lean-certificate annotation after this review.
