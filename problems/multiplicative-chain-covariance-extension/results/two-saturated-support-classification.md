# Classification of two saturated homogeneous covariance values

Let u,v>1 be distinct integers with Omega(u)=Omega(v)=D.
Define
  c(1)=1, c(u)=c(v)=1/2,
and c(n)=0 at every other positive integer.

Every divisibility-chain covariance matrix is positive semidefinite,
because the nonzero quotients lie at a single Omega degree and have
absolute value 1/2. This note classifies exactly when a global covariance
field exists despite that universal chain positivity.

## Theorem

The following conditions are equivalent:

1. There is a centered real Gaussian family with
   Cov(Y(m),Y(n))=c(n/m) whenever m divides n.
2. There is any real square-integrable family with these covariances.
3. Neither u^2/v nor v^2/u is an integer.

If g=gcd(u,v), u=gp, v=gq, this criterion is equivalently
  p does not divide g and q does not divide g.             (1)

When extension fails, the same universal eleven-variable rational
certificate described in Section 4 gives a finite obstruction.
Its coefficients do not depend on u or v.

The proof uses the established homogeneous extension criterion:
a real datum supported in degree D extends if and only if its functional
on degree-D analytic torus polynomials has norm at most 1/2.
Equivalently it has a representing complex measure of total variation
at most 1/2.

## 1. Necessity: a three-monomial polynomial obstruction

Suppose w=v^2/u is an integer. It is distinct from u and v, and
Omega(w)=D. On the prime torus put
  P=chi_u+chi_v-(1/2)chi_w.
Its prescribed functional value is L(P)=1.

Writing t=chi_(v/u), which has unit modulus, gives
  P=chi_u(1+t-(1/2)t^2).
For x=cos(theta),
  |1+e^(i theta)-(1/2)e^(2i theta)|^2
    =13/4+x-2x^2 <=27/8.
The maximum is attained at x=1/4; the nontrivial character chi_(v/u)
maps the prime torus onto the full unit circle.
Thus
  ||P||_infinity=sqrt(27/8)<2=2L(P),
contradicting the homogeneous half-norm criterion.

The case u^2/v integer is identical after interchanging u and v.

This proves necessity without constructing or assuming a stationary
covariance field. The finite Gram-density proof of the homogeneous
criterion applies to arbitrary covariance completions.

## 2. The arithmetic form of the criterion

Write u=gp, v=gq with gcd(p,q)=1.
Since u and v have the same Omega degree,
  Omega(p)=Omega(q)=e.
Distinctness implies p,q>1, hence e>=1.

Coprimality gives
  v^2/u = gq^2/p is an integer iff p divides g,
  u^2/v = gp^2/q is an integer iff q divides g.
This proves the equivalence with (1).

More generally the rational points in their multiplicative affine line are
  n_k=u(v/u)^k=g p^(1-k)q^k,  k in Z.
For k>=2, n_k is an integer exactly when p^(k-1) divides g.
For k<=-1, n_k is an integer exactly when q^(-k) divides g.
Therefore, if the adjacent points k=-1 and k=2 are not integers,
the only positive-integer points in the entire line are n_0=u,n_1=v.

All points in the line have total prime-exponent sum D; negative exponents
are allowed before imposing integrality. Thus an integer point in the
line automatically has degree D.

## 3. Sufficiency by Haar measure on a subgroup

Let alpha_n denote the prime-exponent vector of n, and let
  d=alpha_v-alpha_u.
In the prime torus K define the closed subgroup
  H={z:chi_z(v/u)=1}.
Let mu_H be its normalized Haar probability measure, and put
  dnu(z)=(1/2)conjugate(chi_z(u)) dmu_H(z).

The total variation of nu is 1/2. Haar orthogonality gives
  integral chi_z(n) dnu(z)
    =1/2 if alpha_n-alpha_u belongs to Z d,
    =0 otherwise.                                       (2)

The annihilator here is the ACTUAL lattice Z d, not its primitive
saturation. In particular H can be disconnected.
To verify (2), restrict to the finitely many relevant prime coordinates
and choose an integer unimodular basis in which d=(h,0,...,0), h>=1.
Then H is the product of the h-th roots of unity in the first coordinate
and unrestricted circles in the remaining coordinates. A character
integrates to one exactly when its first exponent is divisible by h
and its other exponents vanish.

If condition (1) holds, Section 2 shows that the degree-D integer
characters selected by (2) are exactly u and v.
The homogeneous criterion therefore gives the required extension.

One can also write the probability construction directly. For z
distributed according to mu_H, put
  h(z)=(1/2)conjugate(chi_z(u)).
Conditionally choose U on the unit circle with density
  1+h(z)U^(-D)+conjugate(h(z))U^D
relative to normalized Haar measure. This density is nonnegative.
Its only nonzero positive Fourier moment is the degree-D moment h(z).
Set Psi(p)=U z_p at every prime and extend completely multiplicatively.
Then E Psi(n)=c(n) for every positive integer n.
The real Gram kernel
  Re E[Psi(n)conjugate(Psi(m))]
has all the prescribed covariances and is realized by a countable
centered real Gaussian family.

Examples:
* u=4,v=6 fails, since v^2/u=9.
* u=6,v=10 extends: g=2,p=3,q=5 satisfy (1).
* u=4,v=9 extends. This example illustrates why the disconnected subgroup
  must be retained: replacing Z(-2,2) by its saturation would incorrectly
  force the missing value c(6).

## 4. A universal eleven-variable obstruction for every failing pair

Suppose v^2/u is an integer; otherwise interchange u and v.
With the notation of Section 2, p divides g, so write g=ap. Then
  u=ap^2, v=apq, w=v^2/u=aq^2,
where a is a positive integer and p,q>1 are coprime with equal Omega.

Define
  X_t=Y(pv^t), Z_t=Y(qv^t).
At consecutive levels the actual quotients are
  X_(t+1)/X_t=v,     Z_(t+1)/Z_t=v,
  X_(t+1)/Z_t=u,     Z_(t+1)/X_t=w.
Consequently the adjacent covariance block is exactly
  Cov((X_t,Z_t),(X_(t+1),Z_(t+1)))
    =(1/2)[[1,0],[1,1]].

All different-level pairs are comparable. For a level difference k>=1,
the two cross quotients are explicitly
  pv^(t+k)/(qv^t)=a^k p^(k+1)q^(k-1),
  qv^(t+k)/(pv^t)=a^k p^(k-1)q^(k+1).
They are integers, including k=1.
Their Omega degree is kD, because Omega(p)=Omega(q).
Thus every covariance between levels at distance at least two is zero.

At each fixed level X_t and Z_t are incomparable, since p and q are
coprime and both exceed one. Different levels have different Omega
degrees e+tD, so all indices used below are distinct.

Take the eleven indices in this order:
  q, qv,
  pv^2, qv^2,
  pv^3, qv^3,
  pv^4, qv^4,
  pv^5, pv^6, pv^7.
Their prescribed covariance matrix is therefore exactly the one already
checked for the special pair (u,v)=(4,6).

Use the universal integer vectors
  A=(-185,370,-240,-315,500,0,-448,192,192,-128,64),
  B=(-80,160,180,-420,0,500,-336,-256,444,-296,148).
The three unspecified same-level covariances cancel, while all prescribed
entries give
  Var(sum A_i Y_i)+Var(sum B_i Y_i)=-3750.
This is impossible for real square-integrable variables.

The substitution proves a universal finite obstruction of size eleven
for every failing positive pair. It does not claim that eleven is the
minimum size for every pair.

## 5. Relation to the general signed theorem

The primary result above is the two-element, positive-sign case of the
saturated signed-support theorem in the companion note.
For two generators sign consistency is automatic, because the nonzero
difference vector has infinite order. The only possible failure is the
presence of additional integer points in the affine lattice.

The original source problem motivating these results is MathOverflow
516934:
https://mathoverflow.net/questions/516934/positive-definite-functions-on-the-multiplicative-semigroup-of-positive-integers
