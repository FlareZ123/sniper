# Cone-compatible peaks exclude both central doubles (Agent 28)

2026-12-15. Author-level partial theorem, continuing [common-contact heptagon reduction](perimeter-heptagon-common-contact-agent28.md). Scope: shared-free-vertex central placement in a hypothetical nine-minimum heptagon; no claim yet of the exact maximum. The proof uses the A94 fixed-base comparison, A34 high-high geometry, A7 tie equation, and a small exact rational subdivision certificate.

## 1. Cone-compatible tie constraints

For a high-high peak \(T=(0,b,\pi+t)\) of common semiperimeter one with free vertex \(W=0\), write \(p=\tan(t/2)\), \(q=\tan((b-t)/2)\), \(U=(1-pq)/(p+q)=\cot(b/2)\). In the central placement, each matched base has its singleton tie; each has the same \(W\) contact and its other unique contact lies on the peak's other flush line. For the base \(b\), write its large/small half-angle tangents \(u,w\), compared to \(U,q\) at the peak. The A94 fixed-base strict order implies \(u<U\), \(w>q\) and \(u>w\), so \(k=w/q>1\), \(w<1\). Stationarity at the singleton and at the common smooth W-contact gives
\[
u=U(1+k^2q^2)/(k^2(1+q^2)),\quad H=2wu^2/(1+u^2),\quad J=2Uq^2/(1+q^2).
\]
Here \(H,J\) are the singleton's contact heights. Both contact vertices are active also at the peak (the first on its other flush line, the second \(W\)). Subtract the equal cost equations using the two same support terms:
\[
H(1/u-u-1/U+U)+J(1/w-w-1/q+q)+2(uw-Uq)=0.
\]
Substitution and clearing positive denominators factors the numerator into \(2Uq(k-1)^2\) times
\[
U^2(1+k^2q^2)^2-k^2(1+q^2)(2k+1-k^2q^2).
\]
Thus \(U^2=E(k,q)\), where \(E(k,z)=k^2(1+z^2)(2k+1-z^2k^2)/(1+z^2k^2)^2\), the A7 tie identity.

The singleton's W-normal is \(\pi+b-2\arctan w\). It must support the peak far extouch \(F=Uq e_t-pq e_b\) on the inner side. Putting \(t'=b-2\arctan w\), \(n_{t'}\cdot F\ge0\) gives
\[
U\sin(2\arctan w-2\arctan q)\le p\sin(2\arctan w),
\quad U(k-1)(1+kq^2)\le pk(1+q^2).
\]
As \(k>1,q>0\), \(U(k-1)<pk\), or \(k<K=U/(U-p)\). A34 gives \(p/U<1/3\), \(p+q<1/\sqrt3<3/5\); consequently \(K<3/2\), \(Kq<1\). Differentiating the A7 expression gives
\[
E_k=-2k(1+z^2)(z^2k^3+3z^2k^2-3k-1)/(1+z^2k^2)^3>0
\]
when \(k>1,kz<1\): the parenthesis is smaller than \(k+3-3k-1<0\). Also \(E(k,z)\) decreases in \(z\ge0\) in this domain, since both \(2k+1-k^2z^2\) and \((1+z^2)/(1+k^2z^2)^2\) are positive decreasing functions (for the latter differentiate in \(z^2\)). Hence
\[
U^2\le E(U/(U-p),q),\qquad U^2\le E(U/(U-q),p)
\]
by reflection. Both tie constraints are used. Since \(E(K,q)\le K^2(2K+1)<9\), \(U<3\), and \(p+q=(1-pq)/U>(1-0.09)/3>3/10\). The high-high constraints also include \(U^2>5/2\) and \((1+U^2)(1+p^2),(1+U^2)(1+q^2)>4\).

## 2. A weighted contact-ray lemma, exact rational proof

Use \(P_0=(D,a_1)\), \(Z_0=(b_2,C)\) (P and Z in the preceding note), and write \(P_0=-\ell_P e_s,\ Z_0=\ell_Z e_r,\ \Delta=s-r\), \(a_2<r<t\le t_S<s<b\). Define
\[
A=Up-pq\cos(2\arctan p),\quad B=Uq-pq\cos(2\arctan q).
\]
The peak near extouch \(N=-Up e_t+pq e_0\) occurs on \(a_1\) after \(P_0\), and the far extouch \(F\) occurs on \(b_1\) before \(Z_0\). Projection onto \(e_t\) along the boundary chains is increasing: all involved normals differ from \(t\) by less than \(\pi/2\) (for the far chain use \(b_2-t<3\pi/8\)). Thus \(\ell_P\ge A\), \(\ell_Z\ge B\).

The W support cone contains both \(N,F\) on its inner side. Resolving their normal and tangent coordinates at \(t\) bounds
\[
\tan(t-r)\le R=\frac{p\sin(2\arctan q)}{U-p\cos(2\arctan q)},\qquad
\tan(s-t)\le S=\frac{q\sin(2\arctan p)}{U-q\cos(2\arctan p)}.
\]
The denominators are positive by A34 \(p/U,q/U<1/3\). A34 gives \(\Delta<\pi/12\). The following stronger algebraic inequality holds throughout the relaxed rational domain of Section 1:
\[
 RS<1,\qquad
 2A+B-1=p[U-q(1+2\cos(2\arctan p)+\cos(2\arctan q))]
 >\tfrac14\left(\frac{R+S}{1-RS}\right)^2.
\]
The same result with p and q exchanged follows by symmetry. It follows that
\[
 2\ell_P+\ell_Z>\sec^2(\Delta/2),\qquad
 \ell_P+2\ell_Z>\sec^2(\Delta/2),
\]
since \(\tan(\Delta/2)<\tfrac12\tan\Delta\le(R+S)/(2(1-RS))\).

**Exact certificate:** [perimeter_weighted_cone28.py](../sims/perimeter_weighted_cone28.py) uses only rational arithmetic and a deterministic binary subdivision of the closed square \([0,3/5]^2\). It does not evaluate trigonometric functions numerically. For a box \([a,b]\times[d,e]\), U is decreasing separately in p,q; use \(U_{\min}=U(b,e)\), \(U_{\max}=\min(3,U(a,d))\) (3 if the sum is zero). The sum, U and high-high inequalities exclude a box when their interval bounds are incompatible. To test the two tie constraints, use \(K_{\max}=\min(3/2,U_{\min}/(U_{\min}-b))\) if the denominator is positive, otherwise 3/2, and the analogous J with e; monotonicity of E gives upper bounds \(E(K_{\max},d)\), \(E(J_{\max},a)\). In all boxes, \(K_{\max},J_{\max}\le 3/2\), hence the monotonicity domain is valid. For the remaining boxes bound the bracket by \(U_{\min}-e[1+2c(a)+c(d)]\) with \(c(x)=(1-x^2)/(1+x^2)\). If positive, its product with a is a lower bound. Bound R by \(b\,s(e)/(U_{\min}-b\,c(d))\) and S by \(e\,s(b)/(U_{\min}-e\,c(a))\), where \(s(x)=2x/(1+x^2)\) increases on this square. Positive denominators, product below one, and the strict rational comparison certify an entire box. Otherwise bisect its longer side. Local exact replay: 47 splits, 48 terminal boxes (6 U, 16 high-high, 12 cone-tie, 14 weighted), maximum depth 13. No floating-point sample or unchecked boundary is used.

## 3. Exclude both central doubles

Suppose both \(LC\) and \(LD\) are global minima. Necessarily \(r<L<s\) in angular notation. Put \(\alpha=L-r,\ \beta=s-L\), so \(\alpha+\beta=\Delta<\pi/12\). Both minima share L as base, and the A94 strict D monotonicity plus pair comparison imply at least one has \(D_L>4\).

If \(LC\) has \(D_L>4\), one of its L-base angle tangents exceeds 1; the angle at the L,C intersection is \(\alpha<\pi/12\), so the other L-base angle is obtuse. The two C-base angles are therefore acute. Its nonflush \(P_0\) contact has C-height \(\ell_P\sin\Delta\). Stationarity at that single nonbase contact and the small angle at C,L give
\[
 \ell_P\sin\Delta < \tan(\alpha/2)
\]
(the other C-base tangent is below 1). In \(LD\), the nonflush \(Z_0\) contact has D-height \(\ell_Z\sin\Delta\), and its angle at D,L is \(\beta\); without any stability assumption, stationarity at the unique contact gives
\[
 \ell_Z\sin\Delta < 2\tan(\beta/2).
\]
Add twice the first to the second. Since tangent is superadditive on positive arguments of sum below \(\pi/2\),
\[
(2\ell_P+\ell_Z)\sin\Delta < 2[\tan(\alpha/2)+\tan(\beta/2)]
\le 2\tan(\Delta/2).
\]
This contradicts Section 2. If \(LD\) has \(D_L>4\), reflect and use the other weighted inequality. This removes all three incidence patterns containing both doubles, including the case without any L singleton.

**Residual:** five unordered patterns remain in the central placement: all three singletons, or one double together with the other unmatched singleton and one of the double's two singleton labels. No external-priority or original-solution count change. The certificate is finite exact arithmetic; the geometric reduction is prose, not Lean-formalized.
