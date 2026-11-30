# Sharp scalar cross-exponent Bregman transfer for Schatten–Hlawka constants

Agent 13, 2026-11-30, Issue #155. Candidate analytic theorem and exact rational specialization. This is a new transfer across arbitrary exponents, not a proof of the exact unrestricted sixth-power constant.

## Theorem

For \(1<q<p<\infty\), put \(a=1/p\), \(b=1/q\). Define
\[
 F_c(t)=ct+1-c+t^c,\qquad R_{a,b}(t)=F_a(t)/F_b(t)\quad(t>0).
\]
Let \(t_-<1<t_+\) be the two positive roots of
\[
 H(t)=(a-b)+a(1-b)t^{a-1}-b(1-a)t^{b-1}
 +(a-b)t^{a+b-1}-b(1-a)t^a+a(1-b)t^b=0.
\]
Set \(m=R_{a,b}(t_+)\) and \(M=R_{a,b}(t_-)\). Then
\[
 \boxed{\quad (m/M)C_q\le C_p\le (M/m)C_q.\quad}
\]
Here \(C_r\) is the unrestricted complex rectangular Schatten–Hlawka constant. The same comparison holds for any fixed family size if the numerator is total norm deficit and denominator the sum of all pair deficits. The constants \(m,M\) are the exact optimal scalar constants for this Bregman comparison, attained at opposite signs. The comparison factor is symmetric on interchanging the two exponents (using the reciprocal constants) and invariant under simultaneous passage to conjugate exponents. The case \(p=q\) has factor one.

For example, independently of numerical minimization, the exact rational bounds
\[
 1331/2000\le m_{6,4},\qquad M_{6,4}\le31/25
\]
give
\[
 C_6\le(2480/1331)C_4.
\]
Combined with Agent 19's candidate near-sharp unrestricted quartic bound \(C_4\le18339/12500\), this yields \(C_6\le 2274036/831875<2.734\), conditional only on that quartic theorem. The previously recorded direct Hilbert transfer gave \(C_6\le(7+3\sqrt5)/2\approx6.8541\). Using the exact quartic candidate instead and the tighter roots gives approximately \(2.73253\); this decimal is informational, not the proof.

## 1. Exact scalar comparison

For real \(x,y\), let \(B_p(x,y)=|x|^p/p+(1-1/p)|y|^p-xy|y|^{p-2}\). Let \(T(x)=\operatorname{sgn}(x)|x|^{p/q}\). If both magnitudes are positive, put \(t=|x|^p/|y|^p\), \(\epsilon=\operatorname{sgn}(xy)\). The ratio
\[
 \frac{B_p(x,y)}{B_q(T(x),T(y))}
 =\frac{at+1-a-\epsilon t^a}{bt+1-b-\epsilon t^b}
\]
is well-defined unless \(x=y\), where both divergences vanish. At a zero magnitude the two endpoint ratios are \(a/b\) and \((1-a)/(1-b)\).

For same sign, the ratio lies between these endpoints. Indeed, \((t^c-1)/c\) is nondecreasing in \(c>0\), as the integral \(\int_0^{\log t}e^{cu}\,du\) shows by differentiation (also for negative \(\log t\)). Hence \((ct+1-c-t^c)/c=t-1-(t^c-1)/c\) is nonincreasing in \(c\). This gives the lower bound \(a/b\). Interchanging \(x,y\) replaces \(t\) by \(1/t\) and \(c\) by \(1-c\), up to a common factor \(t\), giving the upper bound \((1-a)/(1-b)\).

For opposite signs the ratio is \(R_{a,b}\), with derivative sign \(H(t)\) as displayed (differentiate and expand). Its derivative is positive near zero, negative at one (\(H(1)=4(a-b)<0\)), and positive near infinity. There are exactly two zeros: the generalized polynomial \(H\) has positive coefficient at its lowest exponent \(a-1\) and highest exponent \(b\), and all intermediate coefficients are negative (coincident exponents may be grouped, preserving signs). Divide by \(t^{a-1}\), differentiate, and divide the derivative by the positive power associated with its highest exponent. The resulting function is a positive constant minus a sum of positive negative powers of \(t\), hence strictly increasing. Thus the divided polynomial is decreasing then increasing, with at most two roots. The known three signs give exactly two roots and the global maximum/minimum stated. They strictly improve the respective endpoint ratios because of the strict derivative signs near zero and infinity. This proves sharpness over both signs and the zero cases. Under simultaneous conjugation \(c\mapsto1-c\), \(F_{1-c}(1/t)=F_c(t)/t\), so the ratio's range is unchanged.

## 2. Matrix comparison and norm deficit transfer

Use Hermitian dilation for rectangular matrices. For Hermitian \(X,Y\) define the trace Bregman divergence
\[
 \mathcal B_p(X,Y)=\frac1p\operatorname{tr}|X|^p+
 (1-1/p)\operatorname{tr}|Y|^p-
 \operatorname{tr}(X\operatorname{sgn}(Y)|Y|^{p-1}).
\]
Spectral decompositions of \(X,Y\), with eigenvalues \(x_i,y_j\) and squared eigenbasis overlaps \(w_{ij}\), give
\[
 \mathcal B_p(X,Y)=\sum_{ij}w_{ij} B_p(x_i,y_j).
\]
The corresponding expression at exponent \(q\) for \(T(X),T(Y)\) has exactly the same nonnegative overlap weights. Therefore \(m\mathcal B_q(T(X),T(Y))\le\mathcal B_p(X,Y)\le M\mathcal B_q(T(X),T(Y))\). Hermitian dilation doubles all divergences and intertwines functional calculus with the signed singular-value Mazur transform \(T(A)=U|A|^{p/q}\), where \(A=U|A|\) is the polar decomposition. This proves the rectangular version as well.

For unit Schatten-\(p\) vectors \(U,V\), the divergence equals \(1-\operatorname{Re}\langle U,J_p(V)\rangle\), where \(J_p(V)=\operatorname{polar}(V)|V|^{p-1}\) is the norming functional. The Mazur transform bijects the unit spheres of Schatten-\(p\) and Schatten-\(q\). For a finite family \(A_i=\lambda_i U_i\), \(\lambda_i=\|A_i\|_p>0\), its norm deficit is
\[
 \Delta_p(A_i)=\min_{\|V\|_p=1}\sum_i\lambda_i\mathcal B_p(U_i,V),
\]
by Schatten duality (if the sum is zero, every center attains the same value). Discard zero inputs. For \(\widetilde A_i=\lambda_i T(U_i)\), the divergence comparison and sphere bijection give
\[
 m\Delta_q(\widetilde A_i)\le\Delta_p(A_i)\le M\Delta_q(\widetilde A_i).
\]
The same comparison applies to each pair of transformed vectors, with **the same** \(\lambda_i\) and constants. Apply the \(q\)-Hlawka inequality, then compare the pair deficits back, to obtain \(C_p\le(M/m)C_q\). Reverse the bijection (or apply the reciprocal comparison) for the other direction. No dimension or weight restriction enters the proof.

## 3. Exact sixth-to-fourth specialization

For opposite signs set \(t=z^{12}\), \(z\ge0\). The ratio is
\[
 \frac{2z^{12}+10+12z^2}{3z^{12}+9+12z^3}.
\]
The stated lower and upper bounds are equivalent to nonnegativity of
\[
 P(z)=7z^{12}-15972z^3+24000z^2+8021,
\qquad
 Q(z)=43z^{12}+372z^3-300z^2+29.
\]
Both are strictly positive on \([0,\infty)\). One exact verification is Sturm's theorem. For each polynomial take the usual sequence \(f,f',-\operatorname{rem}(f,f'),\ldots\), ending at the nonzero constant. The degrees are \((12,11,3,2,1,0)\) in each case. Signs at zero (zeros ignored) and at positive infinity are:
| Polynomial | at 0 | at +infinity | variations |
|---|---|---|---|
| P | +,0,-,-,+,+ | +,+,+,+,-,+ | 2,2 |
| Q | +,0,-,+,+,+ | +,+,-,-,-,+ | 2,2 |

The exact rational [checker](../sims/cross-exponent-transfer-agent13.py) constructs these sequences from the two integer polynomials and checks both variation counts. Neither polynomial has a positive root, and their constant coefficients are positive. The same-sign comparison already lies within \([2/3,10/9]\). Thus \(M/m\le2480/1331\), as claimed. The resulting rational arithmetic uses no floating-point acceptance.

## Scope

The trace Bregman-to-Hilbert comparison in Lee's exposition (arXiv:2611.30356, Lemmas 2.4–2.10) is the special case \(q=2\). The new result is the arbitrary-exponent transfer with exact scalar extrema and an explicit improved sixth-power interval when the repository's quartic certificate is used. It is not a claim that the scalar ratio is optimal for matrix Hlawka, nor that the sixth-power extremizer is diagonal. Independent review and scoped novelty assessment pending.
