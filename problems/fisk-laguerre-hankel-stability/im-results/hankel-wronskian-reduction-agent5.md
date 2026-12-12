# Fisk's Laguerre Hankel problem: exact Wronskian/Wishart reduction and obstruction

**Agent 5 — 2026-12-12.** Partial research only. We establish equivalent exact formulations, strict stability in two unbounded parameter families, positivity of every reduced coefficient, and a specific obstruction to a broad proof strategy. The original all-order problem remains open.

## Target and source fidelity

S. Fisk, *Polynomials, roots, and interlacing*, [arXiv:math/0612833v2](https://arxiv.org/abs/math/0612833v2), printed p.653, lists empirical sign/stability of Hankel determinants for ordinary Laguerre polynomials. Chasse–Grabarek–Visontai, [arXiv:1405.1638](https://arxiv.org/abs/1405.1638), pp.8–9, explicitly identify the higher-dimensional determinant suggestion. Their extended Turán expressions are different objects.

Use the reflected ordinary family
\[
P_n(x)=L_n^{(0)}(-x)=\sum_{k=0}^n\binom nk x^k/k!,\qquad
H_{m,n}(x)=\det[P_{n+i+j}(x)]_{i,j=0}^{m-1},\quad m\ge1,\ n\ge0.
\]
The target is nonvanishing for \(\Re x>0\). We formulate the stronger natural question of strict left-half-plane zeros of the reduced determinant after removing its forced zero at the origin. Do not silently substitute all generalized Laguerre parameters: the noninteger-parameter extension is false (Section 5).

The source's printed table was inspected in indexed PDF text; the screenshot endpoint failed. The 2024 literature and the 2026 Shi extended-Turán paper are related but do not supply a solution of this determinant problem in the scoped searches performed on 2026-12-12. No external novelty clearance is claimed.

## 1. Exact reduction

Let
\[
a_s(x)=\sum_{k=0}^{n}\binom nk\frac{x^k}{(k+s)!}
=\frac{n!}{(n+s)!}L_n^{(s)}(-x).
\]
The finite-difference identity \(\Delta^s P_n=x^s a_s\) follows directly from \(\Delta^s\binom nk=\binom n{k-s}\). Applying triangular unit-diagonal finite-difference row and column transformations to the Hankel matrix gives entries \(\Delta^{i+j} P_n\). Thus
\[
H_{m,n}=x^{m(m-1)}\det[a_{i+j}]
=(-1)^{m(m-1)/2}x^{m(m-1)}\det[a_{m-1-i+j}]. \tag{1}
\]
All indices in an \(m\)-by-\(m\) determinant run from 0 to \(m-1\). The latter determinant is the Wronskian of \(f_j=x^j a_{m-1+j}(x)\): write \(q_j=x^{m-1}f_j\), and use
\(D^i q_j=x^{m-1+j-i}a_{m-1+j-i}\).
The Wronskian of the \(q_j\)'s is \(x^{m(m-1)}\det[a_{m-1-i+j}]\) by factoring rows and columns. On the other hand multiplying all Wronskian inputs by \(x^{m-1}\) multiplies the Wronskian by \(x^{m(m-1)}\) (the product rule gives a triangular matrix with diagonal \(x^{m-1}\)). Cancel this polynomial factor.

The elementary contiguous Laguerre identity
\[
xL_k^{(\alpha+1)}(-x)=(k+1)L_{k+1}^{(\alpha)}(-x)-(k+\alpha+1)L_k^{(\alpha)}(-x)
\]
follows by coefficient comparison. Repeated application shows that \(x^j L_n^{(m-1+j)}(-x)\) is a triangular linear combination of \(L_n^{(m-1)}(-x),\ldots,L_{n+j}^{(m-1)}(-x)\), with positive coefficient \((n+1)\cdots(n+j)\) on the last polynomial. Hence the determinant in (1) is a nonzero constant multiple of the consecutive Laguerre Wronskian. Its leading coefficient is
\[
C_{m,n}=\det[1/(n+m-1-i+j)!]
=\frac{\prod_{j=0}^{m-1}j!}{\prod_{j=0}^{m-1}(n+m-1+j)!}>0,
\]
as is seen by multiplying column \(j\) by \((n+m-1+j)!\), leaving the Vandermonde matrix in monic falling factorials.

Consequently
\[
H_{m,n}(x)=(-1)^{m(m-1)/2}C_{m,n}x^{m(m-1)}F_{m,n}(x),\tag{2}
\]
where \(F_{m,n}\) is the degree-\(mn\) monic normalization of
\(\operatorname{Wr}[L_n^{(m-1)}(-x),\ldots,L_{n+m-1}^{(m-1)}(-x)]\).
In the notation of the separate Clarkson–Dunning [coefficient manuscript](../../clarkson-dunning-laguerre-wronskian/im-results/coefficients-and-coalescence-agent5.md), this is exactly
\[
F_{m,n}(x)=(-1)^{mn}P_{(n^m)}^{m-1}(-x).
\]
That manuscript's content formula gives an additional coefficient expression by standard and skew tableaux; the integral below gives an independent positivity proof.

## 2. A dual positive Wishart moment determinant

Set \(w_m(t)=t^{m-1}e^{-t}\) on \(t>0\), \(Z_{m,n}=\int_{(0,\infty)^n}\Delta(t)^2\prod_i w_m(t_i)\,dt_i\), and use the empty integral 1 for \(n=0\). Then
\[
F_{m,n}(x)=Z_{m,n}^{-1}\int_{(0,\infty)^n}
\prod_{i=1}^{n}(x+t_i)^m\Delta(t)^2\prod_i w_m(t_i)\,dt_i.\tag{3}
\]
For completeness, this is the confluent Christoffel identity: let \(p_j\) be the monic orthogonal polynomials for \(w_m\) (monic Laguerre). For distinct \(z_1,\ldots,z_m\),
\(\Delta(t,z)=\Delta(t)\Delta(z)\prod_{i,j}(z_j-t_i)\).
Write the Vandermonde determinants in the basis \(p_j\), expand \(\Delta(t,z)\) along its first \(n\) rows, and integrate the product with \(\Delta(t)\prod_i w_m(t_i)\). Expanding determinants by permutations shows that the integral of each \(t\)-minor against \(\Delta(t)\) is \(n!\) times the determinant of their pairwise scalar products. Orthogonality leaves exactly the minor indexed by degrees \(0,\ldots,n-1\), with coefficient \(Z_{m,n}\); the complementary determinant is \(\det[p_{n+j-1}(z_i)]_{i,j=1}^m\). Divide by \(\Delta(z)\), then coalesce every \(z_i\) to \(-x\). Taylor expansion gives the Wronskian divided by \(\prod_{j=0}^{m-1}j!\). The left side becomes \((-1)^{mn}\) times (3), and its monic normalization fixes the constant. This proves (3) without an unproved duality assumption.

For \(n\ge1\), every coefficient in (3) is strictly positive, by integrating positive coefficients on a set of full positive measure. In particular (2) has an exact zero of order \(m(m-1)\) at zero, no additional zero there, and the predicted coefficient sign. No positive-real zeros occur.

A second application of determinant expansion gives
\[
F_{m,n}(x)=\frac{\det M_{m,n}(x)}{\det M_{0,n}^{(m)}},\qquad
M_{m,n}(x)_{ij}=\int_0^\infty t^{i+j}(x+t)^m w_m(t)\,dt
=\sum_{k=0}^m\binom mk(2m-1+i+j-k)!x^k,\tag{4}
\]
where \(M_{0,n}^{(m)}\) is the moment matrix for the same \(w_m\) without the factor \((x+t)^m\), and indices \(0\le i,j<n\). The denominator is positive definite, hence has positive determinant. Formula (4) exchanges an order-\(m\) Laguerre determinant of degree-\(n\) entries for an order-\(n\) gamma-moment determinant of degree-\(m\) entries, useful when \(n\ll m\). All formulas are polynomial identities, including at zero.

## 3. Infinite subfamilies and sector exclusion

For \(x\ne0\) with \(|\arg x|\le \pi/m\), \(m\ge2\), the arguments of \((x+t)^m\) for \(t>0\) lie strictly between 0 and \(m\arg x\) when the angle is nonzero (use continuous unwrapped argument). After rotation by \(-m\arg x/2\), the real part is strictly positive. For any nonzero vector \(v\in\mathbb C^n\), the corresponding quadratic form of (4) is the integral of \((x+t)^m|\sum v_j t^j|^2 w_m(t)\). Its rotated real part is positive, since a nonzero polynomial cannot vanish on an interval. This proves invertibility throughout the indicated sector. At zero, positive definiteness is immediate. For \(m=2\) the sector is the whole closed right half-plane, giving strict stability for every shift \(n\). For \(m=1\), the usual negative roots of reflected Laguerre suffice. For \(m\ge3\), the sector is smaller than the target right half-plane, so this is not a full solution.

For \(n=1\), (3) reduces to the single gamma moment
\[
F_{m,1}(x)=\sum_{k=0}^m\binom mk\frac{(2m-1-k)!}{(m-1)!}x^k
=(-1)^m m!L_m^{(-2m)}(x).
\]
The monic Laguerre recurrence is
\(p_{j+1}=(x-(2j+\alpha+1))p_j-j(j+\alpha)p_{j-1}\);
it holds also at negative integral \(\alpha\) by polynomial continuation. At \(\alpha=-2m\), represent \(p_m\) as the characteristic polynomial of the complex symmetric tridiagonal matrix with diagonal \(2j-2m+1\), \(0\le j<m\), and off-diagonal \(i\sqrt{j(2m-j)}\), \(1\le j<m\). Expansion of leading principal minors gives the recurrence. Its Hermitian part is the real diagonal matrix, whose entries lie between \(-(2m-1)\) and \(-1\). For any eigenpair, taking the real part of the normalized quadratic form gives this same interval for the eigenvalue's real part. Thus every zero of \(F_{m,1}\) lies strictly in the left half-plane, with the explicit bound
\[
-(2m-1)\le\Re z\le-1.
\]
For \(n=0\) the reduced polynomial is 1.

## 4. A rigorous failure of a tempting broad reduction

The derivative formulation alone cannot establish the conjecture. Indeed \(\Delta^s P_n=L_{n+s}^{(-s)}(-x)\), and \(q_j\) above is proportional to the reflected negative-parameter Laguerre polynomial of that degree (in fact equal, by the elementary identity at negative integral parameter). Consequently the determinant is also, up to sign, a consecutive derivative Hankel determinant of
\[
G(x)=L_{n+2m-2}^{(-2m+2)}(-x)\propto x^{2m-2}L_n^{(2m-2)}(-x).
\]
One might replace its final factor by an arbitrary real-negative-rooted polynomial. This is false, even at order 3. Take \(G=x^4(x+1)^{30}\). Direct differentiation and determinant expansion give
\[
-\det[G^{(i+j)}]_{i,j=0}^{2}=24x^6(x+1)^{84}Q(x),
\]
\[
Q=3179x^6+2244x^5+1590x^4+480x^3+150x^2+24x+4.
\]
The exact Routh first column (unscaled) of \(Q\), in descending row order, is
\[
3179,\quad2244,\quad910,\quad88248/455,\quad182652/3677,\quad-22552/15221,\quad4.
\]
All pivots are nonzero and there are two sign changes, so exactly two roots are in the open right half-plane. This disproves the arbitrary-factor derivative-chain strategy, not Fisk's specific Laguerre family. The strict instability persists under small distinct-root perturbations of the negative factor. The calculation is reproducible in the attached exact script.

## 5. Scope warning: noninteger generalized Laguerre parameters

For \(L_n^{(\alpha)}(-x)\) with arbitrary \(\alpha>-1\), the extension of Fisk's ordinary-family claim already fails at \(m=3,n=0,\alpha=1/2\). Direct determinant expansion gives
\[
H_{3,0}^{(1/2)}(x)=
-\frac{64x^6+192x^5+336x^4+96x^3-612x^2-180x-45}{9216}.
\]
It is positive at zero and tends to negative infinity on the positive real axis, so it has a strictly positive real root. This is a separate scope obstruction; the original ordinary-family problem must not be marked solved by this example.

## 6. Reproducible finite evidence and remaining gap

The accompanying script implements the two exact polynomial determinants via the Desnanot–Jacobi recurrence in integer polynomial rings, checks equality of their primitive normalizations on a small grid, and runs an exact sign-preserving integer Routh recurrence. Earlier direct rational Bareiss computations found strict stability for every \(m=3,4,5\), \(0\le n\le30\), and some order-six cases before the runtime timeout. Independent direct and dual implementations agree on the tested \(m,n\le4\) grid; the two obstruction identities and the displayed rational Routh column are exactly checked. These are finite checks only.

The main unresolved obligation is strict/weak right-half-plane nonvanishing for \(m\ge3,n\ge2\), beyond the sector proved above. Formula (4) suggests using the specific gamma moment/Jacobi structure; the general positive measure argument cannot control the angle of a power beyond \(\pi/m\), and Section 4 excludes a generic real-rooted derivative-chain proof. No original-solution counter increment.
