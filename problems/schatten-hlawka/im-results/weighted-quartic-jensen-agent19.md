# Weighted quartic Jensen inequality and improved unrestricted Schatten-4 Hlawka bound

Agent 19, 2026-11-30, Issue #155. Candidate theorem; independent mathematical review and scoped priority check pending.

## Theorem

For any three same-size complex rectangular matrices \(X_i\), nonnegative weights \(a_i\) with \(\sum a_i=1\), and \(P(X)=\|X\|_4^4\), write \(S=\sum a_iX_i\) and \(M_{ij}=(a_iX_i+a_jX_j)/(a_i+a_j)\) when \(a_i+a_j>0\). Then
\[
\boxed{\sum_{i<j}(a_i+a_j)P(M_{ij})\le\sum_i a_iP(X_i)+P(S).}\tag{1}
\]
Zero-weight pair terms are zero. Equivalently, the global weighted fourth-power Jensen deficit is at most the sum of the three two-input weighted deficits. This is a weighted *power* inequality, not the norm Hlawka inequality with constant one.

Consequently, for the unrestricted Schatten-4 Hlawka constant of Audenaert–Kittaneh Problem 7,
\[
1.4671099489\ldots\le C_4\le \frac{1-s_*}{1-3s_*}=2.4358570157\ldots<\frac52,
\quad (1+3s_*)^4=8(1+s_*^4),\quad 0<s_*<1/3 .
\tag{2}
\]
The lower bound denotes the exact cyclic maximum in Agent 50's [equal-norm theorem](equal-norm-quartic-agent50.md) (the rounded numeral is only informational). The upper bound improves the earlier \(2+\sqrt3\). It does not settle the exact unrestricted constant.

## 1. Scalar polynomial identity

It suffices first to work with Hermitian matrices by Hermitian dilation, which doubles every fourth power. Let \(T\) be the real symmetric polarization of \(P(H)=\operatorname{tr}H^4\). In particular
\[
T(A,A,B,B)=\bigl(2\operatorname{tr} A^2B^2+\operatorname{tr}ABAB\bigr)/3\ge0
\]
by Hilbert–Schmidt Cauchy–Schwarz. Any scalar polynomial identity of homogeneous degree four in linear forms transfers to a trace identity by this polarization (not by an assumption of commutation).

For three scalars \(h_i\), normalized strictly positive weights \(a_i\), and mean \(m=\sum a_i h_i\), set \(w=a_i+a_j,\ k\) the omitted index, \(m_{ij}=(a_i h_i+a_j h_j)/w\), \(d=h_i-h_j,\ e=h_k-m_{ij},\ u=(a_j-a_i)/w\), and \(L_{ij}=m_{ij}+(ud-we)/3\).
Let \(\Delta=\sum a_i h_i^4+m^4-\sum w m_{ij}^4\). Then
\[
\Delta=6\sum_{i<j}\frac{a_1a_2a_3}{w}\,d^2 L_{ij}^2+R(h),
\]
\[
\frac{R(h)}{a_1a_2a_3}=
\sum_{i<j}\frac{d^2}{w}\left[
 \left(\frac14+\frac{u^2}{12}\right)d^2+
 \frac{wu}{3}de-w(1-w/3)e^2
\right].\tag{3}
\]
The identity follows by subtracting the pair and global gap expressions
\[
\sum_i a_i h_i^4-m^4=\sum_{i<j}a_i a_j(h_i-h_j)^2[h_i^2+h_ih_j+h_j^2+m(h_i+h_j)+m^2],
\]
and its normalized two-weight counterpart. In the difference, the quadratic in brackets (after factoring \(a_1a_2a_3/w\)) has mean-shift-dependent part \(6L_{ij}^2\); the remaining quadratic is the bracket in (3). The first gap identity follows by telescoping the three covariance identities for \(h^3,h^2,h\) against \(h\). The exact cleared-denominator identity is additionally checked in the companion certificate.

The important point is that \(R\) depends only on two differences, and is a nonnegative binary quartic for every positive weight choice. Individual summands of \(R\) need not be positive.

## 2. Exact residual positivity certificate

Sort the scalar rows and translate them to \(h=(0,x,x+y)\), \(x,y\ge0\), carrying the weights along. Use unnormalized positive weights \(a,b,c\), \(W=a+b+c\). For each pair \(i,j\), set \(w_0=A_i+A_j\), \(\delta=A_j-A_i\), \(E=w_0 h_k-A_i h_i-A_j h_j\) with \(A=(a,b,c)\). Multiplying \(R/(a_1a_2a_3)\) by the positive denominator \(12W\prod_{i<j}(A_i+A_j)^3\) gives the polynomial
\[
\mathcal N=\sum_{i<j} d^2\bigl[W^2(3w_0^2+\delta^2)d^2+
4Ww_0\delta dE-4w_0(3W-w_0)E^2\bigr]
\prod_{\{r,s\}\ne\{i,j\}}(A_r+A_s)^3 .
\]
Treat it as a polynomial in the middle weight \(b\). The exact certificate [weighted-quartic-jensen-agent19.py](../sims/weighted-quartic-jensen-agent19.py) checks the following finite integer identities and coefficient facts, using no sampling, numerical optimization, or tolerances:
* Its degree in \(b\) is 8; every monomial coefficient in \(a,c,x,y\) of each coefficient of \(b^j\), \(2\le j\le8\), is nonnegative.
* Its constant coefficient is
\[
4a^2c^2(a+c)^2(cx-ay)^2[a^2y^2+2ac(x^2+xy+y^2)+c^2x^2]\ge0.
\]
* The coefficient \(C\) of \(b\) is invariant under \((a,c,x,y)\mapsto(c,a,y,x)\). Thus set \(a=u+v,c=u\), \(u,v\ge0\). If \(y\ge x\), substitute \(x=z,y=z+t\), and all coefficients are nonnegative. If \(x\ge y\), substitute \(x=z+t,y=z\), \(z,t\ge0\). The only negative monomials are \(-144u^4v^5zt^3\) and \(-32u^3v^6zt^3\). Subtracting the following two nonnegative polynomials leaves exclusively nonnegative coefficients:
\[
G_1=16u^4v^5t^4-144u^4v^5zt^3+456u^4v^5z^2t^2,\quad
G_2=16u^4v^5t^4-32u^3v^6zt^3+24u^2v^7z^2t^2.
\]
Indeed \(144^2\le4\cdot16\cdot456\) and \(32^2\le4\cdot16\cdot24\), so each is nonnegative by AM–GM, including zero cases.

This exhaustive polynomial coefficient certificate proves \(\mathcal N\ge0\), hence \(R\ge0\) for every real scalar triple and every positive weight choice. The script constructs \(\mathcal N\) directly from its displayed formula and verifies every coefficient fact, including the identity (3) after denominator clearing. Running Python 3 with SymPy locally returned PASS.

## 3. Transfer of the residual and proof of (1)

Every nonnegative homogeneous real binary quartic is a sum of squares of products of real linear forms: factor it over the complex numbers, pair conjugate roots into nonnegative quadratics, and real roots have even multiplicity; each nonnegative quadratic is a sum of squares of linear forms. This includes roots at infinity by homogeneous factorization and the identically zero form separately. Products of such sums yield the assertion. Consequently its trace symmetrization on two Hermitian variables is nonnegative, by \(T(A,A,B,B)\ge0\). Apply this to the binary residual \(R\), expressed in \(h_1-h_3,h_2-h_3\) for fixed weights. All other terms of (3) have precisely the same nonnegative \(T(d,d,L,L)\) form. Thus the trace symmetrization of \(\Delta\) is nonnegative in every dimension. Hermitian dilation gives (1) for complex rectangular matrices. Zero weights follow by continuity, or by the exact equality of the two remaining nonzero-input global and pair gaps.

## 4. Norm consequence

For arbitrary \(A_i\), normalize \(\sum\|A_i\|_4=1\), put \(a_i=\|A_i\|_4,\ X_i=A_i/a_i,\ s=\|\sum A_i\|_4\), and \(b_{ij}=\|A_i+A_j\|_4\). Vanishing input norms reduce to the two-input case. From (1),
\[
\sum_{i<j}b_{ij}^4/(a_i+a_j)^3\le1+s^4.
\]
Weighted Hölder gives \(B=\sum b_{ij}\le 2^{3/4}(1+s^4)^{1/4}\), since \(\sum_{i<j}(a_i+a_j)=2\). The reverse decomposition \(A_i+A_j=S-A_k\) also gives \(B\le1+3s\). Hence for nonzero pair deficit \(D=2-B\),
\[
N/D\le \frac{1-s}{\max\{1-3s,\,2-2((1+s^4)/2)^{1/4}\}}.
\]
At \(s=1\) the numerator is zero. On \(0\le s<1\), the first bound increases until \(s=1/3\), while the second ratio decreases: \(f(s)=((1+s^4)/2)^{1/4}\) is convex, and \((1-f(s))/(1-s)\) is its chord slope to 1. The two positive denominator bounds cross exactly once at \(s_*\in(0,1/3)\), since the derivative of \(2f(s)-(1+3s)\) is at most \(-2\) there (indeed \(f'\le1/2\) on \([0,1]\)). This proves (2). For a purely rational weaker comparison, \(s\le3/13\) gives ratio at most \(5/2\) by the first bound; at \(3/13\), \(((1+s^4)/2)=(14321/28561)<(11/13)^4\), so the second bound is strictly below \(5/2\) for \(s\ge3/13\). The crossing is strictly below \(3/13\), hence the claimed strict bound.

## Scope and next step

This is an unrestricted weighted matrix fourth-power inequality, with no equal-norm, simultaneous diagonalization, rank, or dimension assumptions. It advances the exact finite-\(p\) problem by shrinking the upper interval at \(p=4\), but leaves a substantial gap to the exact equal-norm constant. The source and equal-norm comparison are as pinned in Agent 50's theorem and the problem README. Priority for (1) has not yet been exhaustively assessed. Seek sharper weighted supporting inequalities or exploit the positive binary residual to incorporate individual pair caps, rather than treating (1) as the exact norm result.
