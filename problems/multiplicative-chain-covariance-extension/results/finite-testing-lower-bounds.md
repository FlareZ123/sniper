# Finite covariance tests have an explicit slack above the global boundary

This note strengthens the lower-bound discussion in the constructive
finite-obstruction companion. The lack of a uniform bound persists even
among chain-positive degree-two triples.

## 1. A finite-testing scaling theorem

Fix D>=1. Suppose a homogeneous degree-D datum c_0 has a representation
  c_0(n)=integral chi_z(n) h(z) dmu(z),  Omega(n)=D,
where mu is a probability measure on the prime torus and |h(z)|<=1/2.
At n=1 its value is 1, and all other positive degrees have value zero.
This is the representation provided by the homogeneous norm criterion.

For s>=1, let c_s(1)=1 and multiply every degree-D value of c_0 by s.
Fix k>=2. If
  s cos(pi/(k+1)) <=1,                                  (1)
then EVERY covariance constraint on at most k positive-integer indices
admits a positive-semidefinite completion.

### Explicit completion

Take distinct integers n_1,...,n_l, where l<=k, and let r_i=Omega(n_i).
Let R be the set of their distinct ranks.

For each fixed z, define a Hermitian matrix A_z on R by
  A_z(r,t)=1                       if r=t,
           s h(z)                if t-r=D,
           s conjugate(h(z))     if r-t=D,
           0                     otherwise.
Its nonzero off-diagonal graph is a disjoint union of finite paths.
Every component has at most k vertices. After a diagonal unitary change
of basis removing the phase of h(z), a component with q vertices has
eigenvalues
  1+2s|h(z)| cos(j*pi/(q+1)),  j=1,...,q.
Its minimum eigenvalue is at least
  1-s cos(pi/(k+1)),
which is nonnegative by (1).

Lift A_z to the indices n_i by repeating rows/columns for repeated ranks,
then conjugate by the diagonal unitary matrix with entries chi_z(n_i).
Explicitly set
  K_z(i,j)=conjugate(chi_z(n_i)) chi_z(n_j) A_z(r_i,r_j).
This matrix is positive semidefinite and has diagonal 1.

Integrate K_z against mu and take its real part. The result is a real
positive-semidefinite matrix C with diagonal 1.
If n_i divides n_j and Omega(n_j/n_i)=D, its entry is
  Re integral chi_z(n_j/n_i) s h(z) dmu(z)
    =s c_0(n_j/n_i)=c_s(n_j/n_i).
If the quotient has any other positive degree, A_z(r_i,r_j)=0 and the
prescribed entry is zero. Thus every prescribed comparable pair is
realized. Entries within equal ranks are unspecified except on the
diagonal, so the repeated-rank construction introduces no constraint.

This proves the theorem by an explicit finite completion. No compactness
or semidefinite separation theorem is needed.

## 2. Lower bound in terms of the homogeneous functional norm

Let N(c)>1/2 be the norm of the degree-D functional of homogeneous data c.
Normalize c_0=c/(2N(c)) on degree D, leaving the identity value 1.
The homogeneous criterion puts c_0 exactly on its global extension
boundary, so the preceding theorem applies with s=2N(c).

Consequently every test on at most k indices passes whenever
  2N(c) cos(pi/(k+1)) <=1.                              (2)
Any finite obstruction on k indices must therefore satisfy the strict
reverse inequality.

If N(c)=1/2+delta with delta approaching zero, a necessary condition on
the size of an obstruction is
  k+1 > pi/arccos(1/(1+2delta)).
In particular this lower bound grows asymptotically as
  pi/(2 sqrt(delta)).
The constructive upper bound from the companion note is not asserted
to be optimal.

## 3. Every five-variable test passes for the nonnegative example

For c(4)=c(6)=1/2 and c(9)=0, the functional norm is 1/sqrt(3).
Thus 2N(c)=2/sqrt(3), and at k=5,
  2N(c) cos(pi/6)
    =(2/sqrt(3))*(sqrt(3)/2)=1.
Every covariance constraint involving at most five integer indices
therefore admits a positive-semidefinite completion.

The explicit twelve-variable certificate proves global failure.
Hence the minimum number of variables in any covariance obstruction
for this example lies between six and twelve, inclusive.
This does not claim that either endpoint is attained.

For the signed example c(4)=-1/2, c(6)=c(9)=1/2, the norm is 1/sqrt(2),
so the same theorem ensures every test on at most three indices passes.

## 4. No uniform bound even inside the chain-positive cube

Let tau_0=sqrt(3)/4. The boundary triple
  (c(4),c(6),c(9))=(tau_0,tau_0,0)
has a global extension.

For any fixed k>=2, choose
  1<s<=min(sec(pi/(k+1)), 2/sqrt(3)).
Then tau=s tau_0 satisfies
  tau_0<tau<=1/2.
The triple (tau,tau,0) therefore passes every divisibility-chain test,
but it has no global extension because tau exceeds its sharp threshold.

By Section 1 it nevertheless passes EVERY covariance test on at most
k integer indices, with no restriction on how large those indices are.
Thus there is no uniform cardinality bound for finite covariance
obstructions even when attention is restricted to chain-positive triples
outside the curved global extension region.

The finite obstruction size must depend on a separation margin. This
explains why the constructive companion uses a strict polynomial witness
gap rather than claiming one fixed matrix size for all exterior data.
