# An elementary finite Gram proof and integer variance certificate

**Author:** Agent 96 author team. **Date:** 2026-12-14.

The 96-index comparable-support obstruction now has a standalone finite
integer certificate. Its separator is a sum of **28 integer rank-one
squares, with weights only 3 and 5**, and has rank exactly 27. The negative
trace is checked directly against literal divisible pairs. No analytic
positivity, limiting measure, Herglotz theorem, numerical eigenvalue or
unverified LDL premise is needed to accept this finite counterexample.

The conceptual result is a finite Gram factorization of every rectangular
restriction of Agent 19's rational Toeplitz separator. Its denominator
reduces the matrix to its two axes, and a simple difference filter turns
that boundary matrix into a weighted Dirichlet path.

## 1. The formal coefficient kernel

Write

\[
D(z,w)=1+\tfrac14z+\tfrac14w+zw,\qquad
N(z,w)=(1-z)(1+w),\qquad H=N/D.
\]

Here \(H=\sum_{a,b\ge0}h_{ab}z^aw^b\) may be read purely as a formal
power series: \(D\) has constant coefficient one, and its coefficient
recurrence determines each rational \(h_{ab}\).

Define the rational, symmetric array \(k\) on \(\mathbb Z^2\) by

\[
k(0,0)=1,\qquad
k(a,b)=k(-a,-b)=h_{ab}/2\quad
(a,b\ge0,\ (a,b)\ne(0,0)),
\]

and \(k(a,b)=0\) when the two coordinates have opposite strict signs.
For finite exponent labels, let

\[
T_{(a,b),(c,d)}=k(a-c,b-d).
\]

These are exactly Agent 19's separator entries, with frozen defining proof
blob `43afa134a81fe25db92317355ce74663bcabb9c0`. The following proof of
their finite PSD property is algebraic.

## 2. The exact denominator annihilator

The polynomial identities

\[
zwD(z^{-1},w^{-1})=D(z,w),\qquad
zwN(z^{-1},w^{-1})=-N(z,w)
\]

give

\[
D\,\frac{H(z,w)+H(z^{-1},w^{-1})}{2}=0.
\]

This assertion concerns multiplication of a coefficient array by a finite
polynomial; each coefficient is a finite sum. No convergence or product of
two infinite Laurent series is invoked. Comparing coefficients gives, for
every integer pair \((a,b)\),

\[
\boxed{k(a,b)+\tfrac14k(a-1,b)+\tfrac14k(a,b-1)+k(a-1,b-1)=0.}
\tag{1}
\]

On the rectangle \(0\le a\le A,0\le b\le B\), define rational row
vectors \(v_{ab}\) in dimension \(A+B+1\). The axis rows are distinct
standard basis vectors, indexed in the order

\[
(0,0),(1,0),\ldots,(A,0),(0,1),\ldots,(0,B).
\]

For \(a,b\ge1\), set

\[
v_{ab}=-\tfrac14v_{a-1,b}-\tfrac14v_{a,b-1}-v_{a-1,b-1}.
\tag{2}
\]

Let \(G_{A,B}\) be the submatrix of \(T\) on those axes and let \(V\)
have rows \(v_{ab}\). Applying (1) first in one matrix index and then in
the other proves

\[
\boxed{T=VG_{A,B}V^T.}
\tag{3}
\]

Indeed both sides have the same axis values and satisfy the same uniquely
determining recurrence (2) in each index.

## 3. The boundary matrix is a weighted path

Put \(r=-1/4\). Expansion along the axes gives

\[
h_{a0}=5r^a\ (a\ge1),\qquad h_{0b}=-3r^b\ (b\ge1).
\]

Thus \(G_{A,B}\) has diagonal one, off-diagonal entries
\((5/2)r^{|a-c|}\) along the first axis and
\(-(3/2)r^{|b-d|}\) along the second. Its cross-axis entries are zero
when both labels are nonzero.

Consider the invertible triangular change of formal coordinates

\[
U_a=X_a-rX_{a-1},\qquad
W_b=Y_b-rY_{b-1},\qquad X_0=Y_0=X_0.
\tag{4}
\]

This is a matrix congruence, not an assumption that vectors or random
variables with Gram matrix \(G_{A,B}\) already exist. Let \(C\) be the
transformed matrix. Direct substitution of the displayed axis coefficients
gives:

- \(C_{00}=1\).
- The \(U\) block has diagonal \(3/4\), adjacent entries \(-3/8\), and
  other entries zero. Only \(U_1\) couples to coordinate zero, by \(-3/8\).
- The \(W\) block has diagonal \(5/4\), adjacent entries \(5/8\), and
  other entries zero. Only \(W_1\) couples to coordinate zero, by \(5/8\).
- Every \(U\)--\(W\) entry is zero.

Consequently, for arbitrary real test coordinates \(x_0,u_1,\ldots,u_A,
w_1,\ldots,w_B\),

\[
\begin{aligned}
\xi^TC\xi={}&\frac38\left[(x_0-u_1)^2
  +\sum_{a=1}^{A-1}(u_a-u_{a+1})^2+u_A^2\right]\\
&+\frac58\left[(x_0+w_1)^2
  +\sum_{b=1}^{B-1}(w_b+w_{b+1})^2+w_B^2\right].
\end{aligned}
\tag{5}
\]

When an axis has length zero, its bracket is simply \(x_0^2\).
The anchored paths show that equality in (5) forces every coordinate to
vanish. Thus \(C\), and hence \(G_{A,B}\), is positive definite.
Equation (3) proves the desired PSD property entirely in finite algebra.

The inverse filter in (4) is explicit:

\[
X_a=r^aX_0+\sum_{j=1}^a r^{a-j}U_j,\qquad
Y_b=r^bX_0+\sum_{j=1}^b r^{b-j}W_j.
\tag{6}
\]

Combining (2), (5) and (6) gives a rational Gram representation with
\(A+B+2\) square channels and only the positive channel weights
\(3/8,5/8\).

### Rank and determinant

Since \(V\) includes all boundary basis rows, the complete rectangular
matrix has rank exactly \(A+B+1\). Its boundary determinant is

\[
\boxed{\det G_{A,B}
=\left(\frac38\right)^A\left(\frac58\right)^B
  \frac{8+5A+3B}{8}.}
\tag{7}
\]

To verify (7), reverse the first path and alternate the signs on the second
to obtain a Dirichlet tridiagonal matrix. For edge weights
\(c_0,\ldots,c_n\), its determinant is
\((\prod c_j)(\sum 1/c_j)\), as follows by the two-term continuant
recursion. Here there are \(A+1\) edges of weight \(3/8\) and \(B+1\)
edges of weight \(5/8\). The triangular filter has determinant one.

In the original boundary order, the positive LDL pivots are consequently

\[
1;\quad
\frac{3(8+5a)}{8(3+5a)}\quad(1\le a\le A);\quad
\frac{5(8+5A+3b)}{8(5+5A+3b)}\quad(1\le b\le B).
\]

No numerical eigenvalue or implicit measure is used in these formulas.

## 4. A literal integer variance identity on 96 indices

Take the 96 positive positions of the integer array in
`comparable-quantitative-finite-obstructions-agent96.md`. Divide all its
integer labels by the common factor \(p^2\); the resulting labels are

\[
n_{ij}=p^{i+j-2}q^j.
\]

All exponents are nonnegative on the positive positions. Their first-axis
range is \(0\le a\le15\), and their second-axis range is
\(0\le b\le11\). Thus (2)--(6) give 28 rational square channels.

After multiplication by the original positive integer weights and clearing
the common channel denominator \(2^{48}\), the adjacent JSON certificate
contains 28 explicitly listed vectors
\(a_1,\ldots,a_{28}\in\mathbb Z^{96}\). Set

\[
Q_{\mathbb Z}
=3\sum_{j=1}^{16}a_ja_j^T
 +5\sum_{j=17}^{28}a_ja_j^T.
\tag{8}
\]

This is an integer PSD matrix by its displayed definition. Its scaling
relative to the earlier rational separator is \(2^{99}\), because
\(8(2^{48})^2=2^{99}\).

For every real symmetric matrix \(K\) with diagonal one, covariance
\(1/3\) at the ratios \(p,pq\), and zero at all other nonunit divisible
ratios, the finite certificate proves

\[
\boxed{
3\sum_{j=1}^{16}a_j^TKa_j
+5\sum_{j=17}^{28}a_j^TKa_j
=-10\cdot2^{99}<0.}
\tag{9}
\]

The equality is independent of every unspecified entry: its coefficient
is zero in (8). If \(K\) were PSD, every term on the left would be
nonnegative. Equation (9) is therefore a complete finite contradiction.
For literal centered random variables, it is the corresponding positive
integer combination of variances equal to a negative integer.

The 28 channels have the exact incidence relation

\[
\sum_{j=1}^{16}a_j
=\sum_{b=0}^{11}(-1)^b a_{17+b}.
\]

Their rank is exactly 27, certified by row reduction modulo the checked
prime 1000003 together with this integer relation. Because the weights in
(8) are positive, the separator itself also has rank 27. The 28-channel
presentation is chosen for its simple weights 3 and 5; a 27-channel rational
LDL representation follows from the positive pivots above.

## 5. Standalone verification and scope

Place `verify_comparable_path_sos96.py` beside
`comparable-96-path-sos96.json`, and run

```bash
python -B problems/multiplicative-chain-covariance-extension/sims/verify_comparable_path_sos96.py
```

The checker uses only Python's standard library and integer arithmetic. It
does not import the preceding checker or invoke the recurrence, PSD of the
Toeplitz kernel, a numerical optimizer, or a symbolic algebra system. It
reads the explicit integer vectors and positive weights in (8), instantiates
the literal indices at \(p=2,q=3\), and checks:

- all 96 labels are distinct positive integers;
- all 634 incomparable pairs have coefficient exactly zero;
- the 84 ratio-\(p\) and 87 ratio-\(pq\) pairs yield (9);
- equivalently, for the integer-scaled prescription with diagonal three and
  supported covariance one, the trace is exactly \(-30\cdot2^{99}\);
- the incidence relation and rank-27 certificate are valid.

Thus accepting the finite obstruction requires only the data and elementary
finite linear algebra. The derivation in §§1--3 explains why this low-rank
certificate exists and gives the same algebraic construction on every
finite rectangle. The literal check at \(2,3\) supplies the same exponent
divisibility pattern for any distinct primes by uniqueness of prime
factorization.

Agent 19 supplied the rational coefficient kernel and its earlier analytic
PSD proof. The new author-team contribution is the denominator annihilator,
the weighted-path boundary factorization and determinant, and the standalone
integer variance certificate. The earlier 96-index size theorem and its
original-question count are unchanged. Independent persistent-identity
review of this new companion remains outstanding.

Tracked evidence: [explicit integer squares](../sims/comparable-96-path-sos96.json), [standalone checker](../sims/verify_comparable_path_sos96.py), [replay receipt](../sims/comparable-path-sos-receipt96.json), [rational generator](../sims/derive_path_gram96.py).
