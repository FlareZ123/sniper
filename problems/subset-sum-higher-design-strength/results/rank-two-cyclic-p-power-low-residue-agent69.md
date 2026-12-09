# Low-residue exclusion in the rank-two \(C_p\times C_{p^e}\) singleton problem

**Status:** author-level rigorous partial theorem; independent review pending; not a complete classification.

## 1. Statement

Let \(p\ge5\) be prime, \(e\ge2\), and
\[
G=C_p\times B,\qquad B=C_{p^e}.
\]
Let \(a\) generate the \(C_p\) factor, put \(U=G\setminus\{-a,a\}\), and write a target as \(x=(Xa,x_B)\) with \(x_B\in pB\), equivalently \(\bar x\in\langle\bar a\rangle\subseteq G/pG\). For \(y\in U\), let \(r_x(y)\) be the singleton replication number in the family of \(k\)-subsets of \(U\) with sum \(x\).

Assume the complement-reduced range
\[
p\le k\le (|G|-3)/2,\qquad k=ps+r,\quad 0\le r<p.
\]

**Theorem.** The replication numbers are nonconstant in the following cases:
- If \(p\ge7\): \(r=2,3\) for every \(X\); \(r=1\) when \(X\ne\pm1\); and \(r=4\) when \(X\ne\pm2\).
- If \(p=5\): \(r=1,2\) when \(X\ne\pm1\), and \(r=3\) when \(X\ne0\).

The previously established small-size argument excludes \(2\le k<p\) as well. In particular, for the original target \(0\) after midpoint normalization, \(X=-k\pmod p\), so every reduced size with \(k\equiv2,3\pmod5\) is excluded for \(p=5\), and every reduced size with \(k\equiv2,3,4\pmod p\) is excluded for \(p\ge7\).

By A81's general odd-p-group necessary condition, a design target must already have class in the deleted-difference line. Hence, for each of the listed size/target-residue cases, the combined results exclude every target in (G), not merely the line targets handled directly here.

This advances the rank-two boundary \(C_p\times C_{p^e}\), where no order-\(p\) element outside \(pG\) exists and the two-independent-order-\(p\) theorem does not apply. Residues \(0,p-1\), and the exceptional target classes in residues \(1,4\), are not settled here.

## 2. Fiber-average reduction

For \(u\in\mathbb F_p\setminus\{\pm1\}\), all points \((u,b)\), \(b\in B\), lie in \(U\). Define
\[
\bar r(u)=\frac1{|B|}\sum_{b\in B}r_x((u,b)).
\]
A \(1\)-design would make \(\bar r(u)\) constant on the \(p-2\) allowed values of \(u\).

Write a character of \(G\) as \(\chi=(\alpha,\psi)\), where \(\alpha\in\widehat{C_p}\) and \(\psi\in\widehat B\). In the standard character expansion of \(r_x((u,b))\), the forced-point factor expands as
\[
\frac{z\alpha(u)\psi(b)}{1+z\alpha(u)\psi(b)}
=\sum_{t\ge1}(-1)^{t-1}z^t\alpha(u)^t\psi(b)^t.
\]
Averaging over \(b\in B\) kills this term unless \(\psi^t=1\). If \(\psi\ne1\), its order is a positive power of \(p\), so every surviving \(t\) is divisible by \(p\), and therefore \(\alpha(u)^t=1\). All nontrivial-\(\psi\) contributions are consequently independent of \(u\). The trivial-\(\psi\), trivial-\(\alpha\) term is also independent of \(u\).

Thus the entire \(u\)-dependence comes from the \(p-1\) characters \(\alpha_j\) with \(\alpha_j(a)=\omega^j\), \(1\le j<p\), where \(\omega\) is a primitive \(p\)-th root of unity. Put \(m=|B|=p^e\). Their deleted-set product and forced-point factor give, up to the nonzero common factor \(1/|G|\),
\[
[z^k](1+z^p)^m
\sum_{j=1}^{p-1}
\frac{z\omega^{j(u-X)}}
{(1+z\omega^j)(1+z\omega^{-j})(1+z\omega^{ju})}.
\tag{1}
\]
The \(x_B\)-coordinate contributes only to the \(u\)-independent terms.

For \(u\ne\pm1\), the three roots \(\omega^j,\omega^{-j},\omega^{ju}\) are distinct. Using
\[
\prod_{v\in\mathbb F_p}(1+z\omega^v)=1+z^p,
\]
the \(u\)-dependent polynomial in (1) is
\[
F_u(z)=z(1+z^p)^{m-3}
\sum_{j=1}^{p-1}\omega^{j(u-X)}
\prod_{v\notin\{j,-j,ju\}}(1+z\omega^v).
\tag{2}
\]
The inner product has degree \(p-3\). If \(k=ps+r\) with \(1\le r\le p-2\), the coefficient of \(z^k\) in (2) is exactly
\[
\binom{m-3}{s}D_{r-1}(X;u),
\]
where \(D_t(X;u)\) is the coefficient of \(z^t\) in the inner sum. The binomial factor is positive because \(s\le(m-1)/2\) and \(m\ge p^2\ge49\). Hence uniform replication forces \(D_t(X;u)\), and therefore the subset count below, to be constant on \(\mathbb F_p\setminus\{\pm1\}\).

## 3. Low-degree subset counts

After substituting \(v=jw\) in the product coefficient and summing over \(j\ne0\),
\[
D_t(X;u)=pN_t(X;u)-\binom{p-3}{t},
\]
where
\[
N_t(X;u)=
\#\left\{T\subseteq\mathbb F_p\setminus\{1,-1,u\}:
|T|=t,\ \sum_{v\in T}v=X-u\right\}.
\]
Thus it suffices to show \(N_t(X;u)\) is nonconstant for \(t=0,1,2,3\) in the stated cases.

Let \(A_q(c)\) count \(q\)-subsets of all of \(\mathbb F_p\) with sum \(c\). For \(1\le q\le p-1\), translation by \(d\) sends a \(q\)-subset sum \(c\) to \(c+qd\); since \(q\) is invertible modulo \(p\), \(A_q(c)\) is independent of \(c\). Also \(A_0(c)=\mathbf1_{c=0}\). Inclusion-exclusion for the three deleted residues \(\{1,-1,u\}\) now gives:
\[
\begin{aligned}
N_0(X;u)&=\mathbf1_{u=X},\\
N_1(X;u)&=C_1-\mathbf1_{u=X-1}-\mathbf1_{u=X+1}-\mathbf1_{u=X/2},\\
N_2(X;u)&=C_2+\mathbf1_{u=X}
+\mathbf1_{u=(X-1)/2}+\mathbf1_{u=(X+1)/2},\\
N_3(X;u)&=C_3-\mathbf1_{u=X/2},
\end{aligned}
\tag{3}
\]
where \(C_1,C_2,C_3\) are independent of \(u\).

For \(p\ge7\), let \(D=\mathbb F_p\setminus\{\pm1\}\), so \(|D|\ge5\).
- For \(t=0\), the indicator is nonconstant on \(D\) unless \(X=\pm1\).
- For \(t=1\), at most three points are exceptional. At least one of \(X-1,X+1\) lies in \(D\), while at least one point of \(D\) lies outside the exceptional set. Hence \(N_1\) is nonconstant.
- For \(t=2\), at most three points are exceptional. If \(X\in D\), then \(u=X\) is exceptional; if \(X=\pm1\), one of \((X-1)/2,(X+1)/2\) is \(0\in D\). Again some point of \(D\) is exceptional and some is not, so \(N_2\) is nonconstant.
- For \(t=3\), the indicator is nonconstant precisely when \(X/2\in D\), i.e. \(X\ne\pm2\).

For \(p=5\), the allowed set is \(D=\{0,2,3\}\). The formulas (3) give:
- \(t=0\): nonconstant unless \(X=\pm1\);
- \(t=1\): if \(X=\pm1\), the three exceptional residues are exactly \(D\); for each of \(X=0,2,3\), exactly one exceptional residue lies in \(D\), so the function is nonconstant;
- \(t=2\): if \(X=0\), the three exceptional residues \(X,(X-1)/2,(X+1)/2\) are exactly \(D\); for each of \(X=1,2,3,4\), the exceptional set meets \(D\) in a nonempty proper subset, so the function is nonconstant.

This proves the theorem.

## 4. Scope and next obstruction

The argument is deliberately only a low-residue theorem. For \(t\ge4\), all four subset-sum terms arising in inclusion-exclusion have positive subset size, and each is translation-uniform on \(\mathbb F_p\); this fiber average then carries no \(u\)-variation. A stronger statistic or a deeper \(p\)-adic filtration is required to handle residues \(k\bmod p\ge5\), as well as \(0,p-1\).

The rank-two case is structurally different from \(C_p^2\times H\): the second quotient direction is represented by an element of order \(p^e\), not by an order-\(p\) lift. Averaging over the full \(B\)-fiber makes its higher-character contributions \(u\)-independent, but leaves only the first four low-degree coefficients sensitive to \(u\).
