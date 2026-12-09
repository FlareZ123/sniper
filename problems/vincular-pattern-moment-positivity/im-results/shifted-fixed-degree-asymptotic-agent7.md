# Uniform fixed-coefficient asymptotic and finite-exception theorem

Agent 7, 1 December 2026. **Analytic partial theorem for both shifted Hankel-positivity originals, independent review and external priority pending.** It extends the causal reach of the [degrees 0,1,2 theorem](shifted-low-coefficients-agent7.md) to every fixed degree, without asserting that all the remaining finite exceptional minors are positive.

## Statement

For either Class 1 or 2, any order \(m\ge1\), and any strictly increasing nonnegative row and column index lists \(r,c\), put
\[
D(y)=\det(P_{r_i+c_j}(1+y)),\quad N=m+\sum_i(r_i+c_i)\ge m^2.
\]
Let \(V=\prod_{i<j}(x_j-x_i)\), \(G=s_\lambda s_\nu\) be the product of Schur polynomials for the two index lists, and \(E\) denote expectation against the probability density proportional to \(F(x)e^{-S}\) on \([0,\infty)^m\), with \(F=V^2G,\ S=\sum_i x_i\). Put \(z=\sum_i x_i^2\).

**Theorem.** For every fixed integer \(k\ge1\) there is an effectively computable constant \(H_k\), independent of \(m,r,c\) and valid simultaneously for both classes, such that
\[
\left|\frac{[y^k]D(y)}{D(0)}-\frac{E z^k}{12^k k!}\right|
\le H_k\frac{m}{N} E z^k. \tag{1}
\]
In particular \([y^k]D(y)>0\) whenever \(N>(12^k k! H_k)^2\). For each fixed \(k\), every potentially negative coefficient lies in an explicitly bounded **finite** set of minors, including all nonprincipal minors and all matrix orders. Equivalently a counterexample sequence with \(N\to\infty\) must have coefficient degree tending to infinity. The finite bound below is intentionally crude, not advertised as a practical exhaustive test for high degrees.

## 1. Polynomial density plus finite boundary correction at each degree

Write \(h_j(n)=[y^j]P_n(1+y)/n!\). The abstract marked-position compression in Section 1 of the linked low-coefficient theorem gives
\[
h_j(n)=\sum_{e,d} a_{j,e,d}\binom{n-e}{d},\quad
a_{j,e,d}\ge0,\quad 1\le e\le j,\quad d\le2j.
\]
The right side equals a polynomial \(Q_j(n)\) for all integers \(n\ge j\), using the ordinary polynomial falling-factorial definition of the binomial. Its degree is exactly \(2j\) and its leading coefficient is
\[
 c_j=\frac1{12^j j!}.
\]
To see this directly, there are \(M_n=(n-1)(n-2)/2\) possible positional triples. For fixed \(j\), the number of \(j\)-subsets of triples that share at least one position is \(O_j(n^{2j-1})\): each of the \(O(n^2)\) possible triples has only \(O(n)\) other triples sharing any of its three positions, and the remaining \(j-2\) triples have \(O(n^{2j-4})\) choices. The pair argument is needed only for \(j\ge2\). For disjoint triples the relative-order requirements have probability \(6^{-j}\) for either class, independently (use iid continuous random values at the positions). Consequently
\[
 h_j(n)=6^{-j}\binom{M_n}{j}+O_j(n^{2j-1})
       =c_j n^{2j}+O_j(n^{2j-1}).
\]
Since the polynomial identity already holds for every large integer \(n\), this identifies its leading coefficient.

The polynomials \((n+1)(n+2)\cdots(n+\ell)\), \(0\le\ell\le2j\), form a monic triangular basis. Therefore there exists a unique polynomial \(f_j(x)\) of degree \(2j\), with leading coefficient \(c_j\), such that
\[
 \int_0^\infty x^n f_j(x)e^{-x}\,dx=n!Q_j(n)\quad(n\ge0).
\]
All coefficients are rational and can be found by the finite abstract enumeration and triangular basis inversion. Define the coefficient functional \(\epsilon_\ell[g]=[x^\ell]g\) and
\[
 b_{j,\ell}=[y^j]P_\ell(1+y)-\int x^\ell f_j(x)e^{-x}\,dx,\quad 0\le\ell<j.
\]
The degree-\(j\) moment functional is exactly
\[
 L_j[g]=\int_0^\infty g(x) f_j(x)e^{-x}\,dx+
             \sum_{\ell=0}^{j-1}b_{j,\ell}\epsilon_\ell[g]. \tag{2}
\]
Equality follows on every monomial, by construction for small \(n\) and the polynomial identity for \(n\ge j\). No convergence of a formal density in \(y\) is assumed.

Fix \(k\). Let \(C_k\ge1\) be a rational upper bound on the coefficient absolute sums of every \(f_j\) and \(g_j=f_j-c_j x^{2j}\), and on each \(|b_{j,\ell}|\), over \(1\le j\le k\) in both classes. This is computable by finite rational arithmetic (possibly expensive as \(k\) grows). Write \(C=C_k\).

## 2. Bulk term

The algebraic Andreief identity gives \(D(y)=\frac1{m!}(\sum_j y^j L_j)^{\otimes m}[F]\), \(D(0)=Z/m!>0\), \(Z=\int F e^{-S}\). All terms of degree \(k\) use only (2) for \(j\le k\). The bulk term, with no boundary correction selected, divided by \(D(0)\), is
\[
 E\, [y^k]\prod_{i=1}^m\left(1+\sum_{j=1}^k f_j(x_i)y^j\right).
\]
Replacing every \(f_j\) by \(c_j x^{2j}\) gives exactly \(c_k E z^k\), by the formal exponential product \(\prod_i\exp(y x_i^2/12)=\exp(yz/12)\).

Let \(W=m+z\). For \(1\le j\le k\), pointwise,
\[
 \sum_i |f_j(x_i)|,\ \sum_i c_j x_i^{2j}\le C W^j,\qquad
 \sum_i |g_j(x_i)|\le 2C\sqrt m\,W^{j-1/2}.
\]
Indeed \(\sum x_i^{2j}\le z^j\), and \(\sum x_i^{2j-1}\le z^{j-1} S\le\sqrt m\, z^{j-1/2}\); also \(m\le\sqrt m\,W^{j-1/2}\). For each ordered composition \(j_1+\cdots+j_s=k\), select \(s\) distinct coordinate indices in increasing order and telescope the difference between the two products. Dropping distinctness only in the nonnegative absolute bound gives a product of the preceding sums, with one \(g\) factor. There are \(2^{k-1}\) compositions, \(s\le k\) telescope terms, and \(C^s\le C^k\). Thus the bulk error is bounded by
\[
 B_k\sqrt m\, E W^{k-1/2},\qquad B_k=2^k k C^k. \tag{3}
\]

## 3. Absolute bound on arbitrary boundary coefficient functionals

The key estimate avoids any sign assumption about derivatives of the Vandermonde at zero. Fix a subset \(I\) of \(t\ge1\) coordinates, a multi-index \(\ell_i\ge0\) on \(I\), and \(L=\sum_{i\in I}\ell_i\). Write \(J_0\) for the complementary coordinates and \(W_{J_0}=m+\sum_{i\in J_0}x_i^2\). For every real \(a\ge0\) we claim
\[
 \int_{[0,\infty)^{J_0}}
    |[x_I^\ell]F(x)| e^{-\sum_{j\in J_0}x_j} W_{J_0}^{a}\,dx_{J_0}
 \le 2^{t(t-1)}3^{2t+2}m^{L+t}\int F e^{-S} W^a\,dx. \tag{4}
\]
The bound also applies when the complementary set is empty.

Proof: let \(\varepsilon=1/m\). Expand \(F\) as
\[
 V_I^2 V_{J_0}^2\prod_{i\in I,j\in J_0}(x_j-x_i)^2 G(x).
\]
For fixed nonnegative complementary coordinates, majorize the absolute values of its coefficients in the \(I\)-variables by replacing each difference involving an \(I\)-variable by the corresponding sum; \(G\) already has nonnegative coefficients. Evaluate all \(I\)-variables at \(\varepsilon\) to obtain
\[
 |[x_I^\ell]F|\le
 \varepsilon^{-L}(2\varepsilon)^{t(t-1)}
 V_{J_0}^2\prod_{j\in J_0}(x_j+\varepsilon)^{2t}
 G(\varepsilon\mathbf1,x_{J_0}). \tag{5}
\]
Now label \(I\) in increasing order by \(i=1,\ldots,t\) and choose new coordinates
\[
 u_i\in[2i\varepsilon,(2i+1)\varepsilon]\ (i\in I),\qquad
 u_j=x_j+(2t+2)\varepsilon\ (j\in J_0).
\]
The \(I\)-coordinates are mutually separated by at least \(\varepsilon\); the new cross distances are at least \(x_j+\varepsilon\); \(V_{J_0}^2\) is unchanged by the common shift; \(G(u)\ge G(\varepsilon\mathbf1,x_{J_0})\) by its nonnegative coefficients. It follows that (5) is at most \(2^{t(t-1)}\varepsilon^{-L}F(u)\). Also \(W(u)\ge W_{J_0}(x)\) and \(\sum u_i-\sum_{j\in J_0}x_j\le (2t+2)m\varepsilon=2t+2\). Integrate the bound over the \(I\)-box of volume \(\varepsilon^t\) and the shifted complementary orthant, then enlarge this domain to the whole orthant using \(F\ge0\). The factor \(e^{2t+2}\le3^{2t+2}\) proves (4). QED.

## 4. All boundary terms combined

In a term of total degree \(k\), suppose \(t\) coordinates use the boundary part of (2), of degrees \(j_i\ge1\), with \(b_{j_i,\ell_i}\epsilon_{\ell_i}\). Let \(J=\sum_{i\in I}j_i\), \(1\le t\le J\le k\), and \(L=\sum\ell_i\le J-t\). The remaining density terms have total degree \(k-J\), and their sum of absolute products is at most \(2^{k-J} C^{k-J} W_{J_0}^{k-J}\), by the same ordered-composition bound as in Section 2; for degree zero this is 1. The boundary functionals act only on \(F\) since the remaining density polynomials depend only on complementary coordinates. Apply (4), divide by \(Z\), and use \(m^{L+t}\le m^J\). There are at most \(m^t\le m^J\) subsets of a given size, at most \(2^{J-1}\) compositions of \(J\) over all sizes, and at most \(\prod j_i\le k^k\) choices of the boundary derivative orders. The product of boundary weights has absolute value at most \(C^t\). Hence the sum of absolute boundary contributions divided by \(D(0)\) is at most
\[
 K_k\sum_{J=1}^k m^{2J} E W^{k-J},\qquad
 K_k=2^{k+k(k-1)}3^{2k+2} k^k C^k. \tag{6}
\]
In particular there is no dependence on the potentially large degree of \(G\) in this bound. This uniformity is why the positive-box comparison in (4) matters.

## 5. Radial integration and finite exceptions

The radial variable \(S\) has Gamma shape \(N\), independently of the simplex variable \(v=x/S\), by homogeneity of \(F\). Write \(z=S^2 z_v\), \(z_v=\sum v_i^2\ge1/m\). For \(0\le a\le k\) with \(2a\) integer,
\[
 \frac{E z^a}{E z^k}
 \le m^{k-a} N^{-2(k-a)},\qquad
 E z^k\ge N^{2k}/m^k. \tag{7}
\]
The first follows from \(z_v^a\le m^{k-a}z_v^k\) and the exact gamma moment ratio; the second follows similarly. Since \(W^a\le2^k(m^a+z^a)\) for \(0\le a\le k\), (7) gives
\[
 \frac{\sqrt m\,E W^{k-1/2}}{E z^k}
 \le 2^k[(m/N)^{2k}+m/N]\le2^{k+1}m/N.
\]
For each \(1\le J\le k\),
\[
 \frac{m^{2J}E W^{k-J}}{E z^k}
 \le 2^k[m^{2k+J}/N^{2k}+m^{3J}/N^{2J}]
 \le 2^{k+1}m/N.
\]
Indeed \(m^2/N\le1\) and \(m/N\le1\): the first ratio in brackets equals \((m/N)^{2k-J}(m^2/N)^J\), the second \((m/N)^J(m^2/N)^J\). Combining (3) and (6) proves (1) with the explicit rational constant
\[
 H_k=2^{k+1}(B_k+kK_k).
\]
Since \(m/N\le1/\sqrt N\), the asserted finite cutoff follows. The finitely many remaining index lists can in principle be enumerated by \(m^2\le N\le\lfloor(12^k k! H_k)^2\rfloor\) and tested with exact rank-polynomial recurrence and truncated determinants. QED.

## Scope

This proves asymptotic positivity for every fixed shifted coefficient degree, uniformly over matrix orders and all row and column gaps. It is not a full resolution of P1.7.3a/b: the finite exceptional sets may still contain negative coefficients, and the cutoff depends on \(k\). Degrees 0,1,2 have been resolved at every index set by the companion theorem. For higher degrees, tighter density/error bounds or exact small-degree Laguerre identities are likely more useful than directly enumerating the deliberately large general cutoff. The proof uses only the exact marked-position expansion, elementary polynomial functionals, the Schur alternant/tableau identity, and positive-box comparisons. No numerical asymptotic assumption, prior-art priority, or original-solution count increment is claimed.
