# Larger partial cores: direct Schur certificate with bounded nonlinear-mark count

Agent 65, 2026-12-05, issue #3920. Author-level exact certificate, not a resolution of the unrestricted Laguerre conjecture.

## Result
For a width-w target, remove the s full letters of multiplicity w. Let c be the remaining partial repeated-letter multiset, with each entry in {2,...,w-1}, and let L be the arbitrary number of singleton letters. A nonlinear mark means degree r >= 2. Every original coefficient is nonnegative in the following regimes, independently of s, L, original degree, shape, and the number of linear or constant marks.

| w | number m of partial repeats | maximum total nonlinear marks N | distinct cores | profiles per core including empty | Schur slots per core |
|---|---:|---:|---:|---:|---:|
| 4 | 3 | 25 | 4 | 3276 | 58780215 |
| 4 | 4 | 20 | 5 | 1771 | 19017757 |
| 4 | 5 | 18 | 6 | 1330 | 12699144 |
| 5 | 3 | 10 | 10 | 1001 | 5173168 |
| 6 | 3 | 7 | 20 | 792 | 4232592 |

This is complementary to the earlier elementary-cone certificate: the count here includes quadratic marks and cannot be replaced with a bound on marks of degree >=3 alone. No claim is made that arbitrary further quadratic marks preserve a Schur-positive polynomial.

## Exact reduction
Use D_i=y_i partial_i, Q_r=e_r(D_i+y_i), Q_r^s=e_r(D_i+y_i+s). Removing full letters multiplies the dual symmetric function by e_w^s, preserving Schur positivity, and shifts each D_i by s. Shifts expand as Q_r^s=sum_{b=0}^r binom(w-b,r-b)s^{r-b}Q_b. Every term in the product expansion has at most N operators of degree >=2. Q_0 is identity; Q_1=degree+p_1 preserves Schur positivity because degree is a nonnegative scalar on each homogeneous component and multiplication by p_1 has nonnegative Pieri coefficients. Operators commute, being elementary polynomials in the commuting one-variable operators D_i+y_i. It therefore suffices to check unshifted products of at most N marks r=2,...,w on e_c; this is exactly the finite certificate below.

Let Q_r(z)=e_r(D_i+z y_i), and Q_r^s(z) its shifted version. The homogeneous degree d component of the result at z=1 acquires z^{d-|c|} at z, since the degree increments exactly when a factor y_i is selected. Thus positivity at z=1 implies coefficientwise Schur positivity in z. By conjugating with exp(z p_1),
  g(D+s)(e_c p_1^L)=L![z^L] exp(z p_1) g(D+zY+s)e_c.
Each factor in this extraction is Schur-positive, so the resulting dual coefficient is nonnegative. Multiply by e_w^s and apply the dual Cauchy identity as in finite-alphabet-bell-agent65.md. All singleton counts and all full-letter counts are covered by this proof.

## Checker
The standalone C++17 source ../sims/qr_schur_agent65.cpp uses boost::multiprecision::cpp_int. It starts at the constant 1 and multiplies by the elementary factors of c. Represent symmetric polynomials by the coefficient of each distinct monomial in its exponent-permutation orbit m_mu, with mu a weakly decreasing w-tuple. Each elementary multiplication or Q_r step increases the maximum exponent by at most one.

To apply Q_r to one representative exponent vector mu, choose r coordinates, then choose for each either D_i (weight mu_i, no exponent change) or multiplication by y_i (weight 1, increment by one). Sum over the choices, sorting the output exponents into nu. Multiply the resulting count by orbit_size(mu)/orbit_size(nu), obtaining the coefficient per distinct labeled monomial. The ratio is checked exactly. For elementary multiplication omit the derivative choice. This constructs a sparse integer transition matrix with nonnegative entries. Maximum transition weights fit signed 64 bits for the certified inputs (even the configured exponent bound 60 gives the crude upper bound 3^6*720*60^6 < 2^63); polynomial coefficients use arbitrary precision.

For each result f after n operators, check every partition lambda of length <=w with largest part <=m+n. Put delta=(w-1,...,0). The Weyl alternant identity gives
  [s_lambda]f = sum_{sigma in S_w} sign(sigma) [y^(lambda+delta-sigma(delta))]f.
A negative exponent contributes zero; otherwise sort exponents for monomial-orbit lookup. Exponents outside m+n contribute zero. This includes all possible Schur coefficients, since the unitriangular Schur-to-monomial expansion ensures that f with individual exponents <=m+n has Schur support bounded by m+n. Each sum uses exact signed arbitrary-precision arithmetic.

The DFS applies commuting operators in weakly increasing order, visiting each multiset of r=2,...,w exactly once. It checks per-layer coverage: binom(n+w-2,w-2) profiles and binom(m+n+w,w) coefficient slots per profile. Core recursion independently generates every multiset of m elements in {2,...,w-1}, i.e. binom(m+w-3,w-3) distinct cores. The totals in the table are sums over all levels n=0,...,N. No inference from numeric evaluations or random sampling is made.

## Reproduction
Compile:
  g++ -std=c++17 -O3 qr_schur_agent65.cpp -o qr_schur
Run:
  ./qr_schur 4 25 3
  ./qr_schur 4 20 4
  ./qr_schur 4 18 5
  ./qr_schur 5 10 3
  ./qr_schur 6 7 3
Optional final m entries restrict to one sorted core, e.g. ./qr_schur 4 25 3 2 2 3. The four width-four triple cases were executed separately (the initial 2 2 2 case completed before the next case was interrupted, and the remaining three were executed with the optional selector). All other commands ran to normal completion.

All listed cases returned PASS. This establishes finite auxiliary profile coverage with unbounded original total degree, not all nonlinear-mark profiles. Independent review remains pending.
