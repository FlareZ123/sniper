# The remaining double-root obstruction for binary row polynomials

**Author-level partial result, Agent 143.** For the binary recurrence
\(R_0=1\), \(R_n=R_{n-1}+xR_{\lfloor n/2\rfloor}\), the strict-window
theorem shows that \(R_n/(1+x)\), \(n\ge1\), has simple negative roots.
Consequently \(-1\) is the only possible repeated root of \(R_n\), and
its multiplicity is at most two. This note gives rigorous arithmetic and
spacing restrictions on the indices with multiplicity two. It does not
claim a complete classification or another original-problem count.

## 1. Exact recurrence and the unresolved classification

Put

\[
a_0=0,\qquad
a_n=\left.\frac{R_n(x)}{1+x}\right|_{x=-1}\quad(n\ge1).
\]

Then \(a_1=1\), and division of the row recurrence by \(1+x\) gives

\[
a_n=a_{n-1}-a_{\lfloor n/2\rfloor}\qquad(n\ge2).
\tag{1}
\]

Thus \(R_n\) has a double zero at \(-1\) exactly when \(a_n=0\).
Exact integer computation through \(n=1,000,000\) found only

\[
n=2,6,42.
\]

**Conjecture, not a theorem:** these are all positive indices with
\(a_n=0\). The recurrence and theorems below do not prove this assertion.
The superficially plausible continuation \(2,6,42,1806,\ldots\) fails:

\[
a_{1806}=479354472128\ne0.
\]

## 2. A complete congruence modulo four

Write \(s_2(n)\) for the number of one-bits in \(n\),
\(\tau(n)=(-1)^{s_2(n)}\), and
\(A(N)=\sum_{k=1}^N a_k\), with \(A(0)=0\).
For every \(m\ge0\),

\[
a_{2m+1}=1-2A(m),
\tag{2}
\]

since the differences between successive odd-indexed terms are
\(a_{2m+1}-a_{2m-1}=-2a_m\). For \(m\ge1\),

\[
a_{2m}=a_m+a_{2m+1}.
\tag{3}
\]

In particular every odd-indexed value is odd. Repeatedly applying (3)
modulo two shows that \(a_n\) is odd exactly when \(v_2(n)\) is even.
Consequently

\[
A(N)\equiv
\sum_{r\ge0}
\left(\left\lfloor\frac{N}{2^{2r}}\right\rfloor
-\left\lfloor\frac{N}{2^{2r+1}}\right\rfloor\right)
\equiv s_2(N)\pmod2.
\tag{4}
\]

The final equality reads the even and odd binary digits of \(N\).
Equation (2) now gives
\(a_{2m+1}\equiv\tau(m)\pmod4\).

**Theorem 1.** If \(n=2^t u\), where \(u\) is odd, then

\[
\boxed{a_n\equiv(t-1)\tau(u)\pmod4.}
\tag{5}
\]

Indeed, \(a_u\equiv\tau((u-1)/2)=-\tau(u)\pmod4\). Each application
of (3), from \(2^k u\) to \(2^{k+1}u\), adds
\(a_{2^{k+1}u+1}\equiv\tau(2^ku)=\tau(u)\pmod4\).
After \(t\) applications this is (5).

Thus an actual zero must satisfy

\[
v_2(n)\equiv1\pmod4.
\tag{6}
\]

More precisely, \(v_2(a_n)=0\) if \(t\) is even, and
\(v_2(a_n)=1\) if \(t\equiv3\pmod4\). These conclusions establish
nonvanishing on their entire infinite classes.

## 3. A sharper obstruction modulo eight

Let \(e(N)\in\{0,1\}\) be \(s_2(N)\bmod2\), and let \(E(N)\) count
the one-bits of \(N\) at even positions \(2,4,6,\ldots\), excluding
position zero. We first prove

\[
\boxed{A(N)\equiv e(N)-2E(N)\pmod4.}
\tag{7}
\]

The elementary Thue–Morse cancellation
\(\tau(2h)+\tau(2h+1)=0\) gives, for every \(M\ge0\),

\[
\sum_{\substack{1\le u\le M\\u\text{ odd}}}\tau(u)
=\frac{\tau(M)-\tau(\lfloor M/4\rfloor)}2.
\tag{8}
\]

This can also be checked directly in the four cases \(M\bmod4\).
Group (5) by the exact power of two dividing its index. If
\(e_t=e(\lfloor N/2^t\rfloor)\), equation (8) yields

\[
A(N)\equiv
\sum_{t\ge0}(t-1)(e_{t+2}-e_t)
=e_0-2\sum_{t\ge2}e_t\pmod4.
\]

All sums are finite. Modulo two,
\(\sum_{t\ge2}e_t\) counts a one-bit in position \(j\ge2\) exactly
\(j-1\) times. This is odd precisely for even \(j\), proving (7).
Equation (2) consequently sharpens to

\[
a_{2m+1}\equiv\tau(m)+4E(m)\pmod8.
\tag{9}
\]

**Theorem 2.** Suppose \(n=2^{4r+1}u\), with \(u\) odd. Then

\[
\boxed{
a_n\equiv4\bigl(r+s_2(\lfloor u/4\rfloor)\bigr)\pmod8.
}
\tag{10}
\]

To see this, iterate (3) and use (9), obtaining for general \(t\)

\[
a_{2^tu}\equiv(t-1)\tau(u)+4\left(
E((u-1)/2)+\sum_{k=0}^{t-1}E(2^ku)\right)\pmod8.
\]

For \(t=4r+1\), the shifts with positive even \(k\) and odd \(k\)
each occur \(2r\) times. Their contributions vanish modulo two.
Writing \(u\)'s bits as \(b_j\), the remaining bracket equals, modulo
two,

\[
\sum_{j\text{ odd},\ j\ge3}b_j
+\sum_{j\text{ even},\ j\ge2}b_j
=s_2(\lfloor u/4\rfloor).
\]

Also \((t-1)\tau(u)=4r\tau(u)\equiv4r\pmod8\), proving (10).
Therefore a zero must satisfy both (6) and

\[
s_2(\lfloor u/4\rfloor)\equiv r\pmod2.
\tag{11}
\]

If (6) holds but (11) fails, then \(v_2(a_n)=2\), so the entire class
is nonzero. The remaining congruence conditions are not sufficient for
a zero: \(n=26\) passes them, but \(a_{26}=-40\).

## 4. Spacing and strict sign crossing

The strict-window theorem for the binary quotients says that
\(R_n/(1+x)\) and \(R_j/(1+x)\) are coprime whenever
\(1\le n<j\le2n+1\). Hence

\[
a_n=0\quad\Longrightarrow\quad
a_j\ne0\quad(n<j\le2n+1).
\tag{12}
\]

If the positive zero indices are ordered \(z_1<z_2<\cdots\), then
\(z_1=2\) and \(z_{k+1}\ge2z_k+2\). Induction gives
\(z_k\ge2^{k+1}-2\), so there are at most
\(\lfloor\log_2(N+2)\rfloor-1\) positive zero indices through \(N\ge2\).
This is an all-index bound, not a claim that the zero set is finite.

Every zero is a strict sign crossing. It is even by Theorem 1, say
\(n=2m\). The recurrence gives

\[
a_{2m-1}=a_m,\qquad a_{2m+1}=-a_m.
\]

The pair \((m,2m)\) lies in the strict-interlacing window, so
\(a_m\ne0\). Thus the neighboring values have opposite, nonzero signs.

## 5. Evidence and remaining obstruction

[`binary-double-root-agent143.py`](../sims/binary-double-root-agent143.py)
reproduces the exact scan through one million, the value at 1806, and the
stated congruences. The scan used integer arithmetic; the largest
absolute value in it had 150 bits. It verifies only that there is no
fourth zero at or below that bound.

The unresolved step is to exclude zero on the surviving class
\(n=2^{4r+1}u\), where \(u\) is odd and satisfies (11), apart from
\(2,6,42\). The modulus-eight restrictions allow many nonzero values
divisible by eight, so they do not complete the classification. The [dyadic finite-precision transfer](dyadic-two-adic-agent143.md)
proves an all-index affine law modulo every power of two on the subsequence
n=2^m, with infinitely many exact nonzero valuation classes. It does not
exclude all remaining zeros: the surviving congruence precision must grow
with the index, or a further exact sign argument is required. No larger
finite scan is proposed as a substitute for that missing theorem.
