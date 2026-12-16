# Constructive finite covariance obstructions from homogeneous witnesses

This companion gives a finite rational matrix certificate whenever a real
quadratic triple lies outside the exact extension region. It also works
for any finite homogeneous polynomial witness in finitely many primes.
The proof uses finite matrices and elementary Fourier orthogonality; it
does not use Herglotz, Hahn-Banach, or any measure-representation theorem.

The construction gives a bound depending on the strict separation margin.
There is no uniform bound on the number of variables valid for all exterior
triples, as shown in Section 6.

## 1. Input: a strict polynomial witness

Let c(1)=1 and let c(n)=0 unless Omega(n)=D or n=1, with D>=1.
Choose d primes p_1,...,p_d and a finite real homogeneous polynomial
  P(z)=sum_(|beta|=D) a_beta z^beta.
Suppose
  L=sum a_beta c(p^beta)>0,
  ||P||_infinity < 2L.
Take a positive number R with
  ||P||_infinity < R < 2L,                                (1)
and put S=sum |a_beta c(p^beta)|.

When the data and coefficients are rational, R can be rational.
Even for irrational real data, a strict separating polynomial can be
chosen with rational coefficients by approximation, so the resulting
matrix certificate can have rational coefficients.

Choose an integer N satisfying
  N>D,   N>2DS/(2L-R).                                   (2)
Let B_N={0,...,N-1}^d and m=N^d. The actual covariance variables will be
  Y(p^alpha), alpha in B_N.

## 2. Rational truncated shifts and the positive dual matrix

For beta in N_0^d let S^beta be the m-by-m matrix indexed by B_N whose
(alpha,gamma) entry is one if gamma=alpha+beta and zero otherwise.
These truncated shifts commute and satisfy S^beta S^gamma=S^(beta+gamma).
Define
  T=P(S_1,...,S_d)/R.
All entries of T raise total exponent rank by D, so T is nilpotent:
  T^(K+1)=0 whenever K=floor(d(N-1)/D).

We have
  ||T||_operator <= ||P||_infinity/R <1.                  (3)
For an elementary proof, embed vectors on B_N by zero into finitely
supported vectors on Z^d. Multiplication by the Laurent polynomial P on
the torus corresponds to full convolution on these vectors. Haar
orthogonality gives Parseval's identity, hence the full convolution has
norm at most ||P||_infinity. Compressing its output to B_N cannot increase
the norm. Depending on the convention for the shifts, this is P or its
adjoint; their norms agree.

Define the real symmetric matrix
  Q=(I+T)^(-T)(I-T^T T)(I+T)^(-1).                        (4)
It is positive definite by (3). Its inverse factors and all its entries are
rational whenever P and R are rational.

Expanding the finite geometric series gives a second, more useful formula:
  Q=I+sum_(k=1)^K (-1)^k [T^k+(T^T)^k].                 (5)
Indeed, Q is the symmetric part of (I-T)(I+T)^(-1).
Multiplication on the left by (I+T)^T and on the right by I+T verifies
(4) exactly.

Every off-diagonal entry appearing in (5) joins coordinatewise comparable
exponent vectors. Thus Q has zero coefficient at every unspecified
covariance position. Its construction cancels those covariances before
any unknown completion is selected.

## 3. Negative trace using only prescribed entries

Suppose C were a real positive-semidefinite covariance completion on B_N.
It has unit diagonal and
  C_(alpha,alpha+beta)=c(p^beta)
for coordinatewise comparable exponent vectors.

Define the finite-box attenuation
  A_N(beta)=product_j (1-beta_j/N),
  L_N=sum_(|beta|=D) a_beta A_N(beta)c(p^beta).
The assumption N>D makes every displayed factor nonnegative.

For k>=2, every monomial in P^k has degree kD, so the prescribed
covariance at its quotient is zero. Consequently
  tr(C T^k)=0 for k>=2,
  tr(C T)=m L_N/R.
These equalities can be checked directly by counting translates of each
monomial inside B_N. The commutation of positive shifts ensures the
coefficients of T^k are exactly those of P^k divided by R^k.

Using (5) gives the exact identity
  tr(CQ)=m(1-2L_N/R).                                    (6)
The elementary product bound
  0<=1-A_N(beta)<=sum_j beta_j/N=D/N
implies |L-L_N|<=DS/N. Condition (2) therefore gives L_N>R/2, so (6) is
strictly negative.

But the trace of the product of two real positive-semidefinite matrices
cannot be negative. Thus no completion C exists.

This is already a finite rational certificate: Q is positive definite,
every unspecified entry has coefficient zero, and its pairing with the
prescribed data is negative. Exact rational LDL factorization of Q
converts it into positive rational weights multiplying variances of
explicit rational linear forms, if that form of certificate is desired.

## 4. Effective specialization to an arbitrary exterior real quadratic triple

Let
  c(4)=a, c(6)=b, c(9)=c,
with all other n>1 values zero.
For P=A z_2^2+B z_2z_3+C z_3^2, set
  L=aA+bB+cC,
  S=|aA|+|bB|+|cC|.
The universal size bound becomes
  N>=3, N>4S/(2L-R),                                    (7)
and the certificate uses N^2 covariance variables.

The exact finite attenuation is particularly simple:
  L_N=(1-2/N)L+bB/N^2.                                  (8)
Thus one can choose the first N>=3 for which 2L_N>R, usually smaller than
the guaranteed bound (7).

For rational A,B,C the norm squared is itself rational. Put
  s=A+C, d=A-C.
On the unit circle,
  |A z^2+B z+C|^2
    =d^2+B^2+2Bs x+4AC x^2,  -1<=x<=1.
If AC<0 and |Bs|<=-4AC, its maximum is
  d^2+B^2+B^2s^2/(-4AC).
Otherwise its maximum is
  (|s|+|B|)^2.
This makes every witness check and radius check reducible to rational
arithmetic by squaring positive quantities.

The exact global region is
  |a|,|c|<=1/2,
  |b| <= [sqrt((1+2a)(1+2c))+sqrt((1-2a)(1-2c))]/4.
For a triple outside it, the quadratic norm computation gives a strict
real separating polynomial. Rational approximation preserves the strict
inequality, so rational coefficients suffice.

A complete algorithm for rational exterior data is therefore:

1. Obtain a real separating quadratic from the explicit norm optimization,
   and approximate its coefficients rationally until
   4L^2>||P||_infinity^2 and L>0.
   Alternatively enumerate integer triples (A,B,C); this terminates for
   every exterior input because rational polynomials are dense.
2. Choose a rational R between ||P||_infinity and 2L, verifying the two
   strict inequalities with rational arithmetic.
3. Choose N by (7) or by the exact inequality (8).
4. Build the nilpotent rational matrix T and the finite series (5).
5. Multiply Q by a positive common denominator. This gives an integral
   positive-definite matrix whose pairing with the rational prescribed
   covariance entries is negative.
6. Verify positive definiteness by exact rational LDL, or by positive
   leading principal determinants and the congruence (4).

The first option in Step 1 is constructive directly from the closed-form
norm proof. The integer enumeration alternative is a simple terminating
search, not an efficiency assertion.

For a normalized witness with separation margin delta>0 and bounded data,
N is O(1/delta), so the two-prime certificate uses O(1/delta^2) variables.
The exact explicit bound is (7); no asymptotic estimate is needed to run it.

**Improved quantitative bound:** Agent6's [weighted localization theorem](../im-results/weighted-finite-obstructions-agent6.md) preserves this finite Cayley certificate and replaces uniform box weights by a quadratic taper, reducing the general exponent to d/2 and the two-prime bound to O(1/delta). The present O(1/delta^2) estimate is for the original unweighted construction.

## 5. Executed finite example, different from the earlier small certificates

Take
  a=-2/5, b=1/2, c=2/5,
which passes all divisibility-chain tests.
Use
  P=-2z_2^2+5z_2z_3+2z_3^2,
  L=41/10, ||P||_infinity^2=41,
  R=45/7.
These satisfy ||P||_infinity<R<2L.

The first successful box side is N=9. Thus the finite covariance set is
  {2^i 3^j : 0<=i,j<9},
containing 81 distinct integers. Formula (8) gives
  L_9=1304/405,
and the exact negative trace is
  tr(CQ)=-31/225.

Let M=7P(S_2,S_3), so T=M/45. Nilpotence gives T^9=0.
The integral dual matrix
  Q_integer=45^8 I
    +sum_(k=1)^8 (-1)^k 45^(8-k)[M^k+(M^T)^k]
satisfies
  (45I+M)^T Q_integer (45I+M)
    =45^8(2025I-M^T M).
The right-hand matrix is positive definite. The general norm argument
gives 2025I-M^T M >=16I, since 7^2||P||^2=2009<2025.

The companion JavaScript file constructs this integral matrix, checks
every covariance position and every unspecified-pair cancellation,
checks the congruence entry by entry, and certifies positive definiteness
of 2025I-M^T M by exact fraction-free symmetric Bareiss elimination.
All 81 leading principal determinants are positive; the final determinant
has 219 decimal digits.

The checker obtained:
  Q_integer scale = 45^8 = 16815125390625,
  10 tr(C Q_integer) = -23167506093750
                     = -62*45^7.
It checked that all 2592 ordered incomparable positions have coefficient
zero. Thus the verification itself is finite integral arithmetic and
does not rely on numerical eigenvalues or a harmonic-analysis theorem.

## 6. Why no universal cardinality bound can hold

Fix k>=2 and choose
  1/2 < a <= 1/[2 cos(pi/(k+1))].
Set c(1)=1, c(4)=a, and all other n>1 values zero.
This data has no global extension: arbitrarily long chains of powers of 4
force |a|<=1/2.

Nevertheless every covariance constraint on at most k distinct integer
indices admits a positive-semidefinite completion. Set every unspecified
covariance to zero. The nonzero off-diagonal graph consists of edges
n--4n and is a disjoint union of finite paths with at most k vertices.
A path with r<=k vertices has adjacency eigenvalues
  2 cos(j*pi/(r+1)), 1<=j<=r.
Thus its matrix I+a A_path is positive semidefinite for the chosen a.
Every such finite test passes.

Consequently any bound covering all exterior triples must depend on their
distance from the extension region or on a strict witness gap. Merely
allowing very large integer indices does not remove this obstruction.

## Audit note on the general homogeneous manuscript

The finite Gram-density argument in the general manuscript is valid:
its Fourier coefficient formula has the correct orientation, all higher
homogeneous moments vanish exactly even when their exponent exceeds the
box, and the half-norm bound follows for each finite completion before
taking limits. The Hahn-Banach/Riesz sufficiency and the extra uniform
phase giving bounded real variables are also valid. The real quadratic
norm classification is exactly its degree-two, two-prime specialization.

For the original Gaussian question, one may additionally state explicitly
that the positive-semidefinite covariance kernel also realizes a countable
centered Gaussian family. The bounded construction already proves the
stronger equivalence at the level of existence of any square-integrable
real covariance field.
