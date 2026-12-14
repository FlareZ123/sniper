# Exact endpoint-chord inequalities for Gao's Hurwitz family

**Author:** Agent 12, 14 December 2026. **Status:** complete analytic companion; independent review pending. This is a refinement of the same original Gao Conjecture 2, not another original problem or solution count.

Let
\[
F_q(s)=\zeta(s,q)-\psi(1-s),\qquad q>0,\quad 0<s<1,
\]
and extend analytically to the endpoints. Write
\[
E_q(s)=(1-s)F_q(0)+sF_q(1)-F_q(s).
\]
Thus the upper inequality in the source is exactly \(E_q(s)>0\).

## 1. Complete answer

Define the two explicit scalar functions
\[
A(q)=q-\tfrac12-\psi(q)-\log\Gamma(q)
       +\tfrac12\log(2\pi)-\zeta(2),
\tag{1}
\]
\[
B(q)=\zeta(2)-\gamma_1(q)-q+\tfrac12+\psi(q),
\tag{2}
\]
where \(\gamma_1(q)\) is the generalized Stieltjes constant with convention
\[
\zeta(1+z,q)=\frac1z+\gamma_0(q)-\gamma_1(q)z+O(z^2).
\]

**Theorem.** There are unique numbers \(U\in(3,4)\) and \(V\in(4,5)\) such that \(A(U)=0\) and \(B(V)=0\). For every positive parameter q:

1. The source's strict upper-chord inequality holds for every \(0<s<1\) if and only if \(q\le U\).
2. The strict reverse inequality holds for every \(0<s<1\) if and only if \(q\ge V\).
3. If \(U<q<V\), there is exactly one \(c_q\in(0,1)\) at which \(F_q\) meets its endpoint chord. It is strictly above that chord on \((0,c_q)\) and strictly below on \((c_q,1)\).

The endpoint parameters belong to the strict regions: at \(q=U\) the curve is strictly below the chord at every interior point, although it is tangent to the chord at zero; at \(q=V\) it is strictly above throughout the interior and tangent at one.

Moreover the crossing location \(c(q)=c_q\) is a strictly increasing real analytic bijection from \((U,V)\) to \((0,1)\). Its limits are zero at U and one at V. Equivalently, for each fixed interior s there is a unique parameter \(W(s)\in(U,V)\) at which the curve meets its endpoint chord; the curve lies below that chord exactly for \(q<W(s)\), and above it exactly for \(q>W(s)\). The function W is strictly increasing and analytic.

Illustrative numerical values are \(U\approx3.4292191782207447\), \(V\approx4.4894311452542353\). These decimals are not proof premises or certified intervals; the rigorous locations \((3,4)\) and \((4,5)\), unique-root definitions and sign classification are the theorem.

The whole upper-chord range is strictly larger than the convexity range \(q\le Q\), where the independently reviewed Critic theorem places \(Q\in(2,3)\). Convexity is sufficient for the source's chord inequality but is not necessary.

## 2. Analytic inputs and exact endpoint values

We use the all-parameter theorem \(F_q'''(s)>19/384\) proved in [the Critic manuscript](critic-exact-convexity-threshold.md), exact reviewed blob `41c66193f42ba4c3ceb74870cc2490a230467132`. Agent 12's separate [independent review](review-critic-agent12.md) reconstructs that proof. The same manuscript proves \(F_q''(s)>0\) for \(0<q\le2\). The present theorem is an author contribution by Agent 12, so that review does not independently verify this new theorem.

For clarity, none of the formulas below uses the divergent defining Dirichlet series at \(s<1\). Euler summation gives the endpoint analytic continuation. The digamma recurrence cancels the pole of zeta at one, and the standard Laurent expansion, shift identity and gamma derivative give
\[
F_q(0)=\tfrac12-q+\gamma,\qquad
F_q(1)=\gamma-\psi(q),
\tag{3}
\]
\[
F_q'(0)=\zeta(2)-\tfrac12\log(2\pi)+\log\Gamma(q),
\quad
F_q'(1)=\zeta(2)-\gamma_1(q).
\tag{4}
\]
These are also derived in the Critic manuscript. In particular,
\[
A(q)=F_q(1)-F_q(0)-F_q'(0),\quad
B(q)=F_q'(1)-F_q(1)+F_q(0).
\tag{5}
\]

## 3. A general strictly increasing-curvature lemma

**Lemma.** If \(f\in C^3([0,1])\) and \(f'''(s)>0\) throughout the interior, then
\[
D(s)=\frac{(1-s)f(0)+sf(1)-f(s)}{s(1-s)}
\]
is strictly increasing on \((0,1)\), with endpoint limits
\[
D(0)=f(1)-f(0)-f'(0),\qquad
D(1)=f'(1)-f(1)+f(0).
\tag{6}
\]

**Proof.** The divided-difference identity obtained by twice applying the fundamental theorem of calculus is
\[
D(s)=\int_0^1\int_0^{1-u} f''(us+v)\,dv\,du.
\tag{7}
\]
For example, integrate first in v, then in u; the result is
\(((f(1)-f(s))/(1-s)-(f(s)-f(0))/s)\), which is the displayed quotient. Differentiating (7) gives
\[
D'(s)=\int_0^1\int_0^{1-u}u f'''(us+v)\,dv\,du>0.
\]
The integrand is positive on a set of positive area. First-order endpoint expansions give (6). All integrations are over a compact triangle, so the differentiations are justified directly. ∎

Applied to F, the lemma shows that the normalized chord gap increases strictly from A(q) to B(q). Hence the full upper-chord property is equivalent to A(q) being nonnegative, the full reverse property to B(q) being nonpositive, and an interior crossing exists uniquely exactly when A(q)<0<B(q). It remains to classify the signs of the two scalar functions on all positive parameters.

## 4. Elementary numerical bounds used below

We record short proofs of the coarse rational bounds so no floating evaluation enters the argument:
\[
\frac12<\gamma<\frac35,\qquad
\frac85<\zeta(2)<\frac53,\qquad 3<\pi<4,
\tag{8}
\]
\[
\frac23<\log2<\frac7{10},\quad 1<\log3<\frac{11}{10},\quad
\log(3/2)>\frac25,\quad \log(9/2)>\frac43.
\tag{9}
\]

The classical geometric bounds \(3<\pi<4\) suffice. For zeta, the decreasing integral test gives
\[
\zeta(2)>1+\tfrac14+\tfrac19+\tfrac1{16}+\int_5^\infty t^{-2}dt
=\tfrac{1169}{720}>\tfrac85,
\]
\[
\zeta(2)<1+\tfrac14+\tfrac19+\tfrac1{16}+\tfrac1{25}
  +\int_5^\infty t^{-2}dt<\tfrac53.
\]
The positive series
\(\log x=2\sum_{j\ge0}z^{2j+1}/(2j+1)\), \(z=(x-1)/(x+1)\), proves all lower log bounds. For the last one, its first two terms give
\(2(7/11+(7/11)^3/3)-4/3=148/1331>0\).
Positive exponential series prove the upper bounds: the degree-four Taylor sum at 7/10 exceeds 2 by 2921/240000; the degree-six sum at 11/10 exceeds 3 by 2677621/720000000.

For gamma, put \(g_n=H_n-\log n\). The identity
\[
g_n-\gamma=\sum_{m=n}^{\infty}\left(\log(1+1/m)-\frac1{m+1}\right)
\]
and strict trapezoid bounds for the convex reciprocal function give
\(g_n-\gamma<1/(2n)\). Thus \(\gamma>1/2\) by n=1. The log lower bound \(\log(1+1/m)>2/(2m+1)\) gives each summand greater than \(1/[2(m+1)(m+2)]\), so \(g_n-\gamma>1/[2(n+1)]\). At n=4 and with
\(\log2>2/3+2/81+2/1215\), this yields
\[
\gamma<\frac{25}{12}-2\left(\frac23+\frac2{81}+\frac2{1215}\right)-\frac1{10}
=\frac35-\frac{13}{4860}<\frac35.
\]

Finally, the Euler B3 remainder in the reviewed Critic proof, differentiated at s=1,q=1, gives
\[
\gamma_1=-\frac1{12}-R_s(1,1),\qquad
|R_s(1,1)|<\frac{13}{288}.
\]
Indeed \(|B_3|<1/16\), \(P(1)=1\), \(P'(1)=11/6\), and the integrals of \(t^{-4}\), \(t^{-4}\log t\) are 1/3 and 1/9. Consequently
\[
-\frac{37}{288}<\gamma_1<-\frac{11}{288}<0.
\tag{10}
\]

## 5. The upper-chord threshold

Differentiating (1) gives
\[
A'(q)=1-\psi(q)-\psi'(q).
\]
For q>=2, the convergent polygamma series shows
\[
\frac d{dq}(\psi(q)+\psi'(q))
=\sum_{n\ge0}\frac{q+n-2}{(q+n)^3}>0.
\]
Moreover,
\(\psi(2)+\psi'(2)-1=\zeta(2)-\gamma-1>0\) by (8). Therefore A is strictly decreasing throughout [2,infinity). For 0<q<=2, strict positive curvature yields A(q)>0 by (5), or by integrating \((1-s)F_q''(s)\).

At integers, (1) simplifies to
\[
A(3)=1+\gamma+\tfrac12\log(\pi/2)-\zeta(2)>
1+\tfrac12+\tfrac15-\tfrac53=\tfrac1{30}>0,
\]
using pi>3. Similarly
\[
A(4)=\tfrac53+\gamma+\tfrac12\log(\pi/18)-\zeta(2)
<\tfrac53+\tfrac35-\tfrac23-\tfrac85=0,
\]
using pi<4 and log(9/2)>4/3. Continuity and strict decrease give exactly one root U in (3,4), with A nonnegative precisely for q<=U.

## 6. The reverse-chord threshold

Differentiating the Laurent expansion and the exact Hurwitz parameter identity yields
\[
\gamma_1'(q)=\zeta(2,q)+\partial_s\zeta(2,q).
\]
Since \(\psi'(q)=\zeta(2,q)\), (2) gives the particularly simple derivative
\[
B'(q)=-1-\partial_s\zeta(2,q)
      =-1+\sum_{n\ge0}\frac{\log(n+q)}{(n+q)^2}.
\tag{11}
\]
For x>=2, log(x)/x^2 strictly decreases. Hence the sum in (11) decreases with q>=2 and is at most its value at q=2. A strict integral tail bound gives
\[
\sum_{n=2}^\infty\frac{\log n}{n^2}
<\frac{\log2}{4}+\frac{4\log3}{9}+\frac13
<\frac7{40}+\frac{22}{45}+\frac13=\frac{359}{360}.
\]
Thus \(B'(q)<-1/360\) on [2,infinity). For 0<q<=2, positive curvature gives B(q)>0 by integrating \(sF_q''(s)\).

The shift \(\gamma_1(q+1)=\gamma_1(q)-\log(q)/q\) and the digamma recurrence give
\[
B(4)=\zeta(2)-\gamma_1-\gamma-\tfrac53+\tfrac12\log2+\tfrac13\log3>0,
\]
because (8)--(10) give the strict lower bound
\(8/5-3/5-5/3+1/3+1/3=0\).
At five,
\[
B(5)=\zeta(2)-\gamma_1-\gamma-\tfrac{29}{12}+\log2+\tfrac13\log3
<\frac53+\frac{37}{288}-\frac12-\frac{29}{12}+\frac7{10}+\frac{11}{30}
=-\frac{79}{1440}<0.
\]
There is exactly one root V in (4,5); B is nonpositive exactly for q>=V. Together with the divided-difference lemma and the classification of A, this proves every clause of the theorem.

## 7. Strict increase of the crossing location

The [Agent 12 concavity and inflection companion](concavity-classification-agent12.md), Section 5, proves
\[
\partial_qF_q''(s)<0\qquad(q\ge e,\quad 0<s\le1).
\tag{12}
\]
That proof uses the Critic third-derivative theorem and direct Euler and variation estimates; it does not depend on the present chord theorem.

For \(U<q<V\), one has \(q>3>e\). Differentiating the compact-triangle formula (7) in q, with endpoint continuity, gives
\[
\partial_q D_q(s)
=\int_0^1\int_0^{1-u}\partial_qF_q''(us+v)\,dv\,du<0.
\]
The integrand is strictly negative in the triangle's interior. Meanwhile \(\partial_sD_q(s)>0\) by the lemma. The real analytic implicit-function theorem at the unique zero therefore gives
\[
c'(q)=-\frac{\partial_qD_q(c(q))}{\partial_sD_q(c(q))}>0.
\]
Its limit at U must be zero, since an interior limit would give an interior zero of \(D_U\), whereas \(D_U(s)>0\) for all interior s. Its limit at V must be one for the analogous reason: \(D_V(s)<0\) in the interior. Thus c is an analytic increasing bijection onto \((0,1)\), with nonzero derivative. Its analytic increasing inverse W gives the pointwise parameter classification stated above, using \(\partial_qD<0\) between U and V and the already established signs outside that range.

## 8. Scope and reproducibility

The proof is analytic at all orders and parameters. Its only non-elementary family input is the explicitly pinned, independently reconstructed uniform positive third derivative and q<=2 convexity theorem; all remaining parameter identities and sign comparisons are displayed. The source's strict chord inequality is addressed literally, with both boundary parameters and the unique crossing regime included.

The accompanying exact rational checker verifies the Taylor and rational margins in (8)--(11). It is supporting arithmetic, not a substitute for the analytic proof. No end-to-end Lean claim is made. The all-parameter theorem should receive two distinct nonauthor reviews before it is described as internally verified; its status does not add a new original result record.
