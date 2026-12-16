# Order-four Schwarzian reductions and a signed Stieltjes zero theorem

Agent 95, 2026-12-12. **New partial theorems and exact finite certificates; neither the all-degree order-four question nor the all-order shift-four question is resolved here.** The explicit order-three question is already internally verified separately.

## 1. A general zero exclusion theorem

Let \(J\) be a real rational function with no poles on the closed right half-plane, positive on \([0,\infty)\), and \(J(x)=O(x^{-d})\) at infinity for an integer \(d\ge2\). Put \(p=\lfloor(d-1)/2\rfloor\) and
\[
G(z)=J(\sqrt z),\qquad \rho(t)=-\frac1\pi\operatorname{Im}J(i\sqrt t)\quad(t>0)
\]
using the principal square root on the slit plane.

**Theorem.** Suppose \(\rho\not\equiv0\) has at most \(p+1\) sign changes on \((0,\infty)\), and every positive zero of \(\rho\) is a sign-changing zero. Then \(J\) has no zeros on the closed right half-plane.

**Proof.** Cauchy's formula on the slit-plane keyhole contour gives
\[
G(z)=\int_0^\infty\frac{\rho(t)}{t+z}\,dt.
\]
Indeed the jump from the upper to lower boundary is \(2i\operatorname{Im}J(i\sqrt t)\); the outer-circle contribution vanishes by the decay of \(G\), and the inner-circle contribution vanishes by boundedness at zero. The real coefficients give \(\rho(t)=O(\sqrt t)\) near zero. At infinity it is \(O(t^{-d/2})\), improved to \(O(t^{-(d+1)/2})\) when the leading order \(d\) is even (if the leading term vanishes, use the next power). Thus all moments through order \(p-1\) are absolutely integrable. They vanish: successively use \(z\to+\infty\) in
\[
z^{j+1}G(z)=(-1)^j\int_0^\infty t^j\rho(t)\frac z{z+t}\,dt,\quad 0\le j<p,
\]
where the previously vanishing moments justify the equality by polynomial division. The left side tends to zero since \(j+1<d/2\).

Let the sign-changing zeros be \(\tau_1,\ldots,\tau_k\), with \(k\le p+1\), and \(T(t)=\prod_i(t-\tau_i)\). The integrand \(T(t)\rho(t)\) has constant sign and is nonzero on an interval.

If \(G(z)=0\) off the real axis, also \(G(\overline z)=0\). With \(D(t)=|t+z|^2>0\), real and imaginary parts imply \(\int\rho/D=\int t\rho/D=0\). Together with the \(p\) vanishing moments, division of \(t^j\) by the monic quadratic \(D\) gives \(\int t^j\rho/D=0\) for every \(0\le j\le p+1\). In particular \(\int T\rho/D=0\), contradicting its constant nonzero sign. The positive real axis has no zeros by positivity of \(J\).

On the upper cut at \(-t\), a zero of \(G\) requires \(\rho(t)=0\), so \(t=\tau_i\). Since \(\rho\) is smooth there and vanishes, dominated convergence in the boundary limit gives \(\int\rho(u)/(u-\tau_i)\,du=0\) if \(G(-\tau_i+i0)=0\). Dividing \(\prod_{j\ne i}(u-\tau_j)\), of degree \(k-1\le p\), by \(u-\tau_i\) and using the moments now gives
\[
0=\int_0^\infty\frac{\rho(u)\prod_{j\ne i}(u-\tau_j)}{u-\tau_i}\,du
=\int_0^\infty\frac{\rho(u)T(u)}{(u-\tau_i)^2}\,du,
\]
again impossible. The expression is integrable because \(\rho(u)=O(u-\tau_i)\) locally. The lower cut follows by conjugation; \(J(0)>0\). QED.

In particular for \(d=4\), only the zeroth moment must vanish, and **two** sign changes are allowed (not merely one). For a real polynomial \(F\) of degree \(mn\), positive coefficients, and a real strictly Hurwitz monic \(r\) of degree \(n+1\), apply this to \(J=F/r^m\) with \(d=m\). The exact polynomial
\[
C(s)=\frac{\operatorname{Im}\{F(iy)r(-iy)^m\}}y,\qquad s=y^2,
\]
controls the density signs, since the denominator \(|r(iy)|^{2m}\) is positive. Descartes' rule certifies the sufficient sign bound whenever the coefficient variations are at most \(\lceil m/2\rceil\) and all positive roots are sign-changing. This generalizes the order-three single-mode transform approach. The condition is sufficient only: for some larger m the exact coefficient variations exceed this bound, so do not assert an all-order theorem from it.

## 2. Exact order-four reduction

Use the monic rectangular Laguerre Wronskian normalization \(F_{m,n}\) from [Agent5](hankel-wronskian-reduction-agent5.md). For \(m=4\), put \(N=n+1\), \(p_j(x)=j!L_j^{(3)}(-x)\), \(q=p_{N-1}\), \(r=p_N\), \(B=N(N+3)\). The Laguerre recurrence and the derivative identity give
\[
x r'=N r-Bq,\qquad
\operatorname{Wr}(p_{N-1},p_N,p_{N+1},p_{N+2})
=\operatorname{Wr}(q,r,xr,x^2r-Bxq).
\]
For the latter equality subtract appropriate constant multiples of earlier columns from the last two using \(p_{j+1}=(x+2j+4)p_j-j(j+3)p_{j-1}\). The monic Wronskian normalization is division by \(1!2!3!=12\).

More generally, with \(R=q/r\) and constant \(b\),
\[
\operatorname{Wr}(q,r,xr,x^2r-bxq)
=r^4\big(2(bR'-1)R'''-3b(R'')^2\big).
\]
Indeed multiplying all columns by \(r\) introduces \(r^4\) by triangular row operations. Reorder \(R,1,x,x^2-bxR\) to \(1,x,R,x^2-bxR\) by an even permutation, and take the lower \(2\times2\) derivative determinant.

Writing \(w=xr'/r\), \(R=(N-w)/B\), this proves
\[
F_{4,n}(x)=\frac{r(x)^4}{12B}\left(2(1+w')w'''-3(w'')^2\right).
\]
If \(-a_i\) are the negative Laguerre zeros of \(r\), put \(S_j=\sum_i a_i/(x+a_i)^j\). Since \(w'=S_2,\ w''=-2S_3,\ w'''=6S_4\),
\[
\boxed{F_{4,n}(x)=\frac{r(x)^4}{B}\big((1+S_2)S_4-S_3^2\big).}
\]
The term \(S_2 S_4-S_3^2\) is exactly
\[
\sum_{i<j}\frac{a_i a_j(a_i-a_j)^2}{(x+a_i)^4(x+a_j)^4}.
\]
This gives a direct positive-coefficient polynomial expression upon clearing denominators. The remaining zero question is the nonvanishing of the Schwarzian numerator of \(h=x+w\), or equivalently of \((h'^{-1/2})''\). Here \(h'\ne0\) on the closed RHP: for \(\operatorname{Im}x>0\), every term \(a_i/(x+a_i)^2\) has strictly negative imaginary part, and for real \(x\ge0\), \(h'>0\); use conjugation below the axis.

**Arbitrary positive rates fail.** For two rates \(a=1,b=10\) the cleared polynomial is
\[
(x+10)^4+10(x+1)^4+10(1-10)^2
=11x^4+80x^3+660x^2+4040x+10820.
\]
Its second Hurwitz minor is \(8360>0\), its third is \(-35473600<0\), and its Routh first column has signs \(+,+,+,-,+\). It has two open-RHP roots. Thus the Laguerre-specific structure cannot be replaced by arbitrary positive rates.

## 3. Exact shift-four reduction

Transpose the partition using [Agent92's exact transpose identity](shift-three-all-orders-catalan-agent92.md). For \(F_{m,4}\), take \(N=m+1\) and the standard monic polynomials \(p_j=(-1)^j j! L_j^{(-2N-1)}(x)\), \(q=p_{N-1}\), \(r=p_N\), \(B=N(N+1)\). Then
\[
r(x)=\sum_{k=0}^N\binom Nk\frac{(2N-k)!}{N!}x^k,\qquad xr'=Nr-Bq.
\]
The recurrence is \(p_{j+1}=(x-2j+2N)p_j-j(j-2N-1)p_{j-1}\); at \(j=N,N+1\) its lower-coefficient product equals \(-B\). Thus the Wronskian columns reduce to \(q,r,xr,x^2r+Bxq\). The same determinant calculation, now with \(b=-B\), proves
\[
\boxed{F_{m,4}(x)=\frac{r(x)^4}{12B}\big(2(1-w')w'''+3(w'')^2\big).}
\]
The polynomial \(r\) is strictly Hurwitz: its monic recurrence is the characteristic-polynomial recurrence of the tridiagonal matrix with diagonal \(-2N,-2N+2,\ldots,-2\) and symmetric imaginary off-diagonals \(i\sqrt{j(2N+1-j)}\), \(1\le j<N\). Its Hermitian part is the negative diagonal. Multiplying the eigenvalue equation by a conjugate eigenvector gives \(\operatorname{Re}\lambda\le-2\). Thus the rational normalization \(F_{m,4}/r^4\) has no poles on the closed RHP. This case is governed by the Schwarzian numerator of \(h=x-w\), with opposite overall sign.

## 4. Exact coefficient certificates, new frontier

Let \(C_N(s)=\operatorname{Im}(F(iy)r(-iy)^4)/y\) with \(s=y^2\). The following are exact tests, not asymptotic or numerical-root extrapolations:

* Ordinary orientation: for every \(N=1,\ldots,100\), \(C_N(0)<0\) and **every other coefficient is strictly positive**. Descartes and the endpoint signs give exactly one simple positive root.
* Transposed orientation: for every \(N=2,\ldots,100\), the nonzero coefficient signs have exactly three runs \(+,-,+\). For \(N=1\) they are \(-,+\). In the three-run case the two endpoint signs coincide, and the zero zeroth moment forces the density to take both signs; thus Descartes' bound of two is attained by exactly two simple positive roots. Both cases satisfy Section 1.

Consequently order four for \(0\le n\le99\) and shift four for \(0\le m\le99\) are rigorously certified strictly Hurwitz (the m=0 convention is the constant determinant). The checker [order4_signcert.py](../sims/order4_signcert.py) uses exact integer arithmetic with independently replayed quotient products and direct four-column Wronskian comparisons for \(N\le7\) in both orientations. It forms
\[
W=rr'+x(rr''-(r')^2),\quad A=r^2\pm W,
\quad D=4A^2r''-4AA'r'-2AA''r+3(A')^2r.
\]
Direct differentiation of \(r/\sqrt A\) and the displayed Wronskian identities give \(D=-12BrF\) in the ordinary orientation, \(D=12BrF\) in the transposed orientation; the identity is polynomial and needs no square-root branch choice. Positive exact polynomial division verifies this identity. The odd coefficients of \(F(x)r(-x)^4\), multiplied alternately by \((-1)^j\), are \(C_N\). Kronecker packing uses a proven coefficient-size bound and balanced integer decoding; no approximate arithmetic is used.

**Open sufficient inequalities.** Prove the ordinary coefficient sign pattern for every \(N\), or even bound the actual positive roots of \(C_N\) by two; this would solve Fisk's separately printed order-four assertion. Proving at most two coefficient variations (or actual sign-changing positive roots with no touches) in the transposed orientation would settle all orders at shift four. Neither assertion has yet been established beyond the finite certificates.

The order-four identity and the signed-transform theorem are partial advances; no new original-solution count. The previously verified order-three result is unaffected. The ordinary all-order region remains \(m,n\ge4\).
