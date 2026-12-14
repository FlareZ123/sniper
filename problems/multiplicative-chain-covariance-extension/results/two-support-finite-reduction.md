# Exact one-variable and finite semidefinite reduction for arbitrary homogeneous pairs

This is an author-level companion to the homogeneous extension criterion for MathOverflow516934. It adds no original-problem count. The classical truncated matrix-moment realization used below is proved directly.

Let u,v>1 be distinct, with Omega(u)=Omega(v)=D. Prescribe c(1)=1, c(u)=a, c(v)=b, and zero at all other positive integers, where a,b are real. Write
  g=gcd(u,v), u=gp, v=gq, gcd(p,q)=1.
Then p,q>1 and Omega(p)=Omega(q).

Define
  L=max{j>=0:q^j divides g},
  R=1+max{j>=0:p^j divides g},
  N=L+R.
These are finite integers, L>=0 and R>=1.

## The exact reduction

The following are equivalent.

1. The prescribed data has a real covariance extension.
2. For every complex polynomial f(z)=sum_{j=0}^N f_j z^j,
       |a f_L+b f_(L+1)| <= (1/2) max_{|z|=1}|f(z)|.
3. There is a complex measure nu on the unit circle, with total variation at most1/2, whose first N+1 nonnegative moments are
       integral z^j dnu = a*1_{j=L}+b*1_{j=L+1},  0<=j<=N.
4. The finite semidefinite feasibility problem in Section3 is feasible.

Thus every homogeneous pair, even when its integers involve many primes, reduces exactly to one finite polynomial space. The relevant parameters are the two integer divisibility depths L,R. No limit over the original integer domain is required in this reduced test.

## 1. Why only the affine multiplicative line matters

Let alpha_n denote the prime-exponent vector of n, let d=alpha_v-alpha_u, and let K be the prime torus. Put
  H={h in K:chi_d(h)=1}.
For a homogeneous degree-D analytic polynomial P define the twisted Haar projection
  (EP)(z)=integral_H conjugate(chi_u(h)) P(zh) dmu_H(h).

Since every multiplier has modulus one, ||EP||_infinity<=||P||_infinity. Haar orthogonality shows that E retains exactly those monomials whose exponent vector belongs to alpha_u+Z d. The actual lattice Z d is used, including nonprimitive factors; replacing H by its connected component would change the projection.

The rational points of this line are
  n_k=u(v/u)^k=g p^(1-k) q^k.
For k>=2, n_k is an integer iff p^(k-1) divides g; for k<=-1, it is an integer iff q^(-k) divides g. Thus its positive-integer points are exactly
  n_k,  -L<=k<=R.
All have degree D. The projection consequently has the form
  EP(z)=chi_u(z) Q(chi_d(z)),
  Q(t)=sum_{k=-L}^R q_k t^k.

The nontrivial torus character chi_d is onto the unit circle, even if d is nonprimitive. Hence ||EP||=||Q||. Conversely every Laurent polynomial with these exponents gives a homogeneous analytic polynomial by replacing t^k chi_u with chi_(n_k).

The prescribed functional is unchanged by E and equals a q_0+b q_1. It follows in both directions that its norm on all homogeneous analytic polynomials is exactly the norm of this two-coefficient functional on the Laurent polynomial space. Multiplication by t^L identifies that space isometrically with polynomials of degree at most N and sends q_0,q_1 to f_L,f_(L+1). The homogeneous half-norm theorem proves equivalence1<=>2.

Hahn-Banach followed by the Riesz representation theorem on the circle proves2<=>3. This is the ordinary finite-dimensional restriction of the sup-norm duality; no positivity is imposed on the representing complex measure.

## 2. Immediate arithmetic consequences

If neither u^2/v nor v^2/u is an integer, then L=0,R=1,N=1. Since
  ||f_0+f_1 z||_infinity=|f_0|+|f_1|,
condition2 becomes exactly
  max(|a|,|b|)<=1/2.
Thus for these pairs every chain-positive choice of the two coefficients has a global extension. This strengthens the saturated a=b=1/2 classification.

If L=0,R=2, the entire problem is the same finite polynomial problem as the support pair{4,6}. The complete quadratic classification gives
  |a|<=1/2,
  |b| <= [sqrt(1+2a)+sqrt(1-2a)]/4.
In particular the equal positive ray a=b=t has threshold sqrt(3)/4. If L=1,R=1 the analogous formula follows by interchanging a,b.

For deeper affine lines, Section3 gives an exact finite semidefinite criterion. This note does not claim a closed scalar formula for every L,R, nor a new original-resolution count for this reduction.

## 3. An explicit finite semidefinite feasibility problem

Set
  m_j=a*1_{j=L}+b*1_{j=L+1},  0<=j<=N.
Seek complex2-by-2 matrices Gamma_k, -N<=k<=N, satisfying
  Gamma_(-k)=Gamma_k^*,
  (Gamma_0)_(11)=(Gamma_0)_(22)=1,
  (Gamma_j)_(12)=2 m_j,  0<=j<=N,
such that the2(N+1)-by-2(N+1) Hermitian block Toeplitz matrix
  T=[Gamma_(k-j)]_(j,k=0)^N
is positive semidefinite.

All unspecified entries are free variables. Hermitian symmetry is imposed explicitly; at j=0 the12 entry and its conjugate21 entry are consistent. The constraints are affine in real and imaginary parts, so this is a finite SDP. If real arithmetic is preferred, replace T by its realification
  [[Re T,-Im T],[Im T,Re T]],
which is positive semidefinite exactly when T is.

### Necessity from a representing measure

Suppose nu in condition3 exists and let t=||nu||<=1/2. Define a probability measure
  mu=2|nu|+(1-2t)delta_1.
The matrix-valued measure
  W=[[mu,2nu],[2conjugate(nu),mu]]
is positive: on the support of |nu| its two off-diagonal entries have modulus equal to the diagonal density, and the remaining diagonal mass is nonnegative.

Put Gamma_j=integral z^j dW. The displayed moment constraints follow. The Toeplitz quadratic form is the integral of a vector polynomial squared against W, hence is nonnegative.

### Sufficiency by a finite-dimensional unitary extension

Suppose T is feasible. Realize it as the Gram matrix of vectors v_(j,e),0<=j<=N,e=1,2, in a complex Hilbert space of dimension at most2(N+1). Use the convention that the inner product is conjugate-linear in its first argument.

Toeplitz structure implies that the assignment
  v_(j,e) -> v_(j+1,e), 0<=j<N,
preserves every inner product. It is well-defined even when the Gram matrix is singular: a zero linear combination has zero squared norm after shifting. It is therefore an isometry between its domain span and range span. These subspaces have equal dimension. Extend it to a unitary U on the whole finite-dimensional space by matching orthonormal bases of their orthogonal complements.

Then U^j v_(0,e)=v_(j,e) for0<=j<=N, so
  (Gamma_j)_(ef)=<v_(0,e),U^j v_(0,f)>.
Take the finite spectral decomposition U=sum_lambda lambda P_lambda and define the positive matrix mass
  W_lambda=(<v_(0,e),P_lambda v_(0,f)>)_(e,f).
These masses reproduce every Gamma_j. Each diagonal total is1.

Define the complex measure
  nu=(1/2) sum_lambda (W_lambda)_(12) delta_lambda.
Its moments are exactly m_j. Positivity of each W_lambda and Cauchy-Schwarz give
  ||nu||
  <=(1/2)sum_lambda sqrt((W_lambda)_(11)(W_lambda)_(22))
  <=(1/2)sqrt(sum_lambda(W_lambda)_(11) sum_lambda(W_lambda)_(22))
  =1/2.
This proves condition3. The representing measure can be chosen with at most2(N+1) atoms.

The two diagonal component measures need not be equal after unitary extension; their equal total masses suffice for the variation estimate. No unproved infinite Toeplitz completion is being assumed.

## 4. Lifting a finite solution back to the original integers

For completeness the finite measure can be lifted explicitly. Given nu from condition3, put d eta(t)=t^L dnu(t). Then
  integral t^k d eta(t)=a*1_{k=0}+b*1_{k=1},
  -L<=k<=R,
and ||eta||<=1/2.

For each atom t choose a prime-torus point z_t with chi_d(z_t)=t. Distribute that atom over the coset z_t H using Haar probability and multiply its complex density by conjugate(chi_u(z)). The resulting complex measure on the prime torus has variation at most1/2. Haar orthogonality kills all degree-D monomials outside alpha_u+Z d, and its moment at n_k is the displayed k-th moment of eta. It therefore represents exactly the original two supported degree-D values.

The homogeneous extension construction supplies the probability measure, positive-definite group function and centered real Gaussian family. This last step is the same already-proved conditional common-phase construction in the homogeneous criterion.

## References and scope

- [Homogeneous half-norm criterion](homogeneous-extension-criterion.md).
- [Complete real quadratic region](quadratic-classification.md).
- [Saturated pair classification](two-saturated-support-classification.md).
- Original source: https://mathoverflow.net/questions/516934/positive-definite-functions-on-the-multiplicative-semigroup-of-positive-integers

This finite arithmetic reduction and SDP are author-level companions. They await an independent persistent-identity review and are not silently included in reviews of the frozen original counterexample manuscript.
