# Divisibility-chain covariance: exact finite obstructions and sharp rays

This is an author-team research note for MathOverflow question 516934:
https://mathoverflow.net/questions/516934/positive-definite-functions-on-the-multiplicative-semigroup-of-positive-integers

The question asks whether positive semidefiniteness on every divisibility chain
suffices for a real Gaussian family with
Cov(Y(m),Y(n)) = c(n/m) whenever m divides n.
The elementary counterexample below needs only finite covariance algebra;
the sharp-threshold supplement separately uses harmonic analysis.

## 1. Chain positivity for a homogeneous support

Write Omega(n) for the number of prime factors of n counted with multiplicity.
Suppose c(1)=1, and all nonzero c(n), n>1, have Omega(n)=d, with |c(n)|<=1/2.
On a strict divisibility chain the ranks Omega(k_i) strictly increase. A nonzero
off-diagonal entry joins ranks differing by d. Hence each vertex has at most
one neighbor of higher rank and one of lower rank, and the support graph is
a disjoint union of finite paths.

For a path whose edge covariances are s_i/2, s_i in {-1,1}, its quadratic form is
  sum x_i^2 + sum s_i x_i x_(i+1)
  = (x_1^2+x_r^2)/2 + (1/2) sum (x_i+s_i x_(i+1))^2.
This is positive definite. The general bound |c|<=1/2 follows either from
diagonal dominance or by adding the corresponding edge inequalities.
Repeated entries in a chain produce duplicate rows/columns and preserve
positive semidefiniteness.

For either one-parameter family considered below, every-chain positivity
holds exactly for 0<=tau<=1/2. For necessity use the chain
1,6,6^2,...,6^(N-1) and the alternating coefficient vector:
its quadratic form is N-2 tau(N-1), which is negative for large N if tau>1/2.

## 2. A nonnegative counterexample with only two supported quotients

Set c(1)=1, c(4)=c(6)=1/2, and c(n)=0 otherwise.
Section 1 proves positivity on every finite strict chain.

Assume a real square-integrable family realizes all prescribed covariances;
center it without loss of generality. For t=0,...,5 put
  X_t=Y(2*6^t),  W_t=Y(3*6^t),  Z_t=X_t+i W_t.
Their twelve literal indices are
  2,3,12,18,72,108,432,648,2592,3888,15552,23328.

Every pair at different levels is comparable. At adjacent levels the real
covariance block is
  [[1/2,0],[1/2,1/2]].
All covariance blocks between levels at distance at least two vanish.
Within each level Cov(X_t,W_t) is unspecified, but
  E|Z_t|^2=2,  E[Z_t conjugate(Z_(t+1))]=1+i/2
independently of these unspecified values.

Let zeta=(15+8i)/17, and let (a_0,...,a_5)=(2,3,4,4,3,2).
Since sum a_t^2=58, sum a_t a_(t+1)=52, and
Re[(1+i/2) conjugate(zeta)]=19/17, the variable
  L=sum_(t=0)^5 a_t (-zeta)^t Z_t
satisfies
  E|L|^2 = 2*58 - 2*(19/17)*52 = -4/17,
which is impossible.

For a completely integral finite certificate multiply L by 17^5.
The resulting complex coefficients (real part, imaginary part) are
  (2839714,0),
  (-3758445,-2004504),
  (3163972,4716480),
  (-572220,-5650528),
  (-1615629,3941280),
  (2186850,-1811536).
The real linear form uses coefficient pairs (real,-imaginary); the imaginary
linear form uses (imaginary,real). The sum of their variances is
  -4*17^9.
The companion JavaScript file verifies every prescribed pair using BigInt
and verifies cancellation of every unspecified covariance. The twice-
variance constants of the two forms are respectively
  31444032407516 and -32392735419492;
their sum is -948703011976 = -8*17^9.

This proves that all-chain covariance positivity is insufficient even when
c is nonnegative and has only two nonzero values outside 1. No Gaussian
assumption is needed for the contradiction.

## 3. A smaller eight-variable certificate allowing one negative value

Set c(1)=1, c(4)=-1/2, c(6)=c(9)=1/2, and c(n)=0 otherwise.
Again Section 1 applies. Let
  (X_0,W_0,X_1,W_1,X_2,W_2,X_3,W_3)
have indices (2,3,12,18,72,108,432,648).
Define
  A = X_0-X_1-W_1+2W_2+X_3-W_3,
  B = W_0+X_1-W_1-2X_2+X_3+W_3.
Writing r_t=Cov(X_t,W_t), direct expansion gives
  Var(A)=-1+2r_1-2r_3,
  Var(B)=-1-2r_1+2r_3.
Thus Var(A)+Var(B)=-2. The checker verifies these identities exactly.

## 4. Minimality of two nonzero quotients

If c is supported only at 1 and one integer q>1, write c(q)=a.
Chain positivity forces |a|<=1/2 by the chain of powers of q.
Conversely take independent Haar phases for all primes, giving a random
completely multiplicative character chi. Modify their product Haar law by
the probability density
  1+2a Re chi(q).
This is nonnegative, integrates to 1, and gives
E chi(q)=a and E chi(n)=0 for all other n>1.
The real kernel Re E[chi(n) conjugate(chi(m))] is a positive semidefinite
completion, hence is the covariance of a centered real Gaussian family.
Therefore the two-support counterexample uses the smallest possible number
of nonzero off-diagonal quotient values.

## 5. Sharp-threshold supplement: two-support ray

For tau>=0 define c_tau(1)=1, c_tau(4)=c_tau(6)=tau, and c_tau(n)=0 otherwise.
There is a global real Gaussian extension if and only if
  tau <= sqrt(3)/4.
Combined with Section 1 this yields the exact gap
  sqrt(3)/4 < tau <= 1/2
where all chains pass but global extension fails.

### 5.1. Stationarization lemma, with proof

Suppose a global covariance completion exists and restrict it to the
integers 2^a 3^b, a,b>=0. Let K(alpha,beta) be this kernel on N_0^2.
It is positive semidefinite, has diagonal 1, and |K(alpha,beta)|<=1.
For alpha,beta in Z^2 and sufficiently large N define
  K_N(alpha,beta) =
    (N+1)^(-2) sum_(u in {N,...,2N}^2) K(u+alpha,u+beta).
All arguments of K are then nonnegative. Every fixed finite principal
matrix of K_N is positive semidefinite, because it is an average of such
matrices. By sequential compactness of [-1,1] and a diagonal subsequence
over the countable set of pairs (alpha,beta), obtain pointwise convergence
to a kernel K_infinity on Z^2. It is positive semidefinite with diagonal 1.

For every fixed v in Z^2,
K_N(alpha+v,beta+v) differs from K_N(alpha,beta) by at most
the normalized size of the symmetric difference between the averaging box
and its translate by v; this tends to zero as N tends to infinity.
Therefore K_infinity is translation invariant. Write
  phi(h)=K_infinity(0,h), so K_infinity(alpha,beta)=phi(beta-alpha).

For every h=(a,b) with a,b>=0, the pair u+alpha,u+alpha+h is coordinatewise
comparable, and every summand has the prescribed value c_tau(2^a3^b).
Thus phi(a,b)=c_tau(2^a3^b).

The Herglotz representation theorem for positive definite functions on the
discrete abelian group Z^2 gives a probability measure mu on the two-torus
and unit-circle coordinates z,w such that
  E_mu[z^a w^b]=phi(a,b)
for every a,b in Z. A choice of the conjugate representation convention
does not affect the real prescribed moments. In particular every analytic
moment with a,b>=0 has the prescribed value c_tau(2^a3^b).
This proves the lemma; a completion need not have been stationary initially.

### 5.2. Necessity of tau<=sqrt(3)/4

Under the torus measure from the lemma set
  P(z,w)=(2z^2+4zw-w^2)/(3 sqrt(3)).
For v=z/w=e^(i theta),
  |2v^2+4v-1|^2
    =27-8(cos(theta)-1/2)^2 <=27.
Hence |P|<=1 pointwise. The prescribed moments give
  E P=2 tau/sqrt(3).
For every integer k>=2, P^k is a homogeneous analytic polynomial of total
degree 2k>=4. All its monomial moments vanish, so E P^k=0.

For 0<r<1 the absolutely and uniformly convergent geometric expansion gives
  (1-r^2 |P|^2)/|1+rP|^2
     =1+2 Re sum_(k>=1) (-rP)^k.
The left side is nonnegative. Integrating gives
  0 <= 1-4r tau/sqrt(3).
Letting r increase to 1 proves tau<=sqrt(3)/4.

### 5.3. Explicit extension at and below the threshold

Let V take values exp(i*pi/3), exp(-i*pi/3) with equal probabilities.
Conditional on V=exp(i*pi/3), choose U=exp(i theta) with density
  [1+h exp(-2i theta)+conjugate(h) exp(2i theta)]/(2 pi),
  h=-2i tau/sqrt(3).
Conditional on the other V value, use conjugate(h).
The density is nonnegative exactly when 4 tau/sqrt(3)<=1.

It has E[U^2|V]=h and E[U^k|V]=0 for every positive integer k other than 2.
Define a random completely multiplicative character by
  chi(2)=VU, chi(3)=U,
and take all other prime phases independent and Haar.
Then
  E chi(4)=E[V^2U^2]=tau,
  E chi(6)=E[VU^2]=tau,
  E chi(9)=E[U^2]=0.
Every other n>1 either contains another prime, killed by its Haar phase,
or has total 2,3 degree different from 2, killed by the U moment.
The function E chi(n) therefore equals c_tau(n) at all positive integers.

Finally
  G(m,n)=Re E[chi(n) conjugate(chi(m))]
is positive semidefinite: for real finitely supported coefficients b_n,
  sum b_m b_n G(m,n)=E|sum b_n chi(n)|^2>=0.
It has diagonal 1, and if m divides n then G(m,n)=E chi(n/m)=c_tau(n/m).
A countable centered Gaussian family with covariance G exists.

## 6. Sharp-threshold supplement: three-support ray

For tau>=0 let
  c_tau(4)=-tau, c_tau(6)=c_tau(9)=tau,
with c_tau(1)=1 and all other values zero.
Global extension exists exactly when tau<=1/(2 sqrt(2)).

For necessity let V_t=(X_t,W_t)^T at the levels used in Section 3, now for
arbitrarily many t. Adjacent covariance blocks are tau Q with
  Q=[[1,1],[-1,1]],  R=Q/sqrt(2),
where R is orthogonal. Distant covariance blocks vanish.
For S_N=sum_(t=0)^(N-1) (-1)^t R^t V_t, orthogonality cancels every
unspecified same-level covariance from the trace, and
  E||S_N||^2 = 2N-4 sqrt(2) tau (N-1).
Nonnegativity for every N implies tau<=1/(2 sqrt(2)).

For sufficiency let V=i or -i equiprobably. Conditional on V=i give
U=exp(i theta) the density from Section 5.3 with h=tau(1-i); conditional
on V=-i use conjugate(h). It is nonnegative precisely when
2 sqrt(2) tau<=1. Set chi(2)=VU, chi(3)=U, and other prime phases Haar.
Then E chi(4)=-tau and E chi(6)=E chi(9)=tau; every other moment vanishes.
The real Gram kernel gives the required Gaussian extension as before.

## Verification scope

The JavaScript file checks only exact finite algebra and all unspecified-
covariance cancellations for Sections 2 and 3. Chain positivity is proved
analytically in Section 1. The sharp-threshold necessity in Section 5
uses the stated Herglotz theorem after the complete stationarization
argument; it is not part of the elementary finite certificate.
