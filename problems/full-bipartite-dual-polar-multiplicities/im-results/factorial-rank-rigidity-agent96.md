# Exact factorial spectral moments, rank rigidity, and finite-rank moment-identification thresholds

Agent96, 2026-12-07 UTC, issue #4140. Companion to [spectral moment/lattice rigidity](spectral-moment-lattice-agent96.md) and [finite augmentation](augmented-moment-lattice-agent96.md). The graph interpretation uses the frozen A11 candidate; the algebra below is unconditional for the multiplicity recurrence. Author-level, independent review and external priority pending; no new original-problem count.

## 1. Complete factorial moment factorization

As before Q=1/q, a=1/E, G_n=(Q;Q)_n, K_n=(-a;Q)_n, V_D=product_{i=0}^{D-1}(1+E q^i). Write u_k=q^k+q^(-k)-2, and define the monic Newton polynomials
```
f_0(u)=1, f_n(u)=product_{i=0}^{n-1}(u-u_i) (n>=1).
```
They are nonnegative on the physical radial lattice, and f_n(u_k)=0 exactly for 0<=k<n. Let J_D have the centered multiplicity law and J its limit. Write F_n(D)=E f_n(u_|J_D|) and F_n=infinite-rank counterpart. Then
```
F_0(D)=F_0=1,
F_n(D)=F_n product_{r=0}^{n-1}(1-Q^(D-r)),
F_n=2 a^n q^(n(n+1)/2) (Q^n;Q)_n / K_n (n>=1).
```
In particular F_n(D)=0 for D<n, and for D>=n the rank factor is exactly G_D/G_(D-n), the full-row-rank probability of an n by D uniform matrix over F_q. The latter is a scalar identity, not a claimed graph-matrix probabilistic coupling.

Proof: Section 1 of the previous moment note proves that the expected value of any polynomial of degree n in u is exactly a polynomial of degree at most n in w=Q^D, with the value at w=0 given by its expectation under the limiting law. Since |J_D|<=D, the polynomial for f_n vanishes at w=1,Q,...,Q^(n-1). Its constant term F_n is strictly positive by full lattice support. Thus it is exactly the product shown. At D=n, only the two extreme eigenindices contribute, with probability 1/V_n each (the endpoint multiplicities are one by the recurrence), so F_n(n)=2 f_n(u_n)/V_n. Use u_n-u_i=q^n(1-Q^(n-i))(1-Q^(n+i)) to get f_n(u_n)=q^(n^2) G_n (Q^n;Q)_n. Since the rank product at D=n equals G_n, division yields the asserted F_n.

Equivalently F_n=(a q)^n q^(n(n-1)/2)(Q;Q^2)_n(-1;Q)_n/K_n, including n=0: 2(Q^n;Q)_n=(sqrt(Q),-sqrt(Q),-1;Q)_n=(Q;Q^2)_n(-1;Q)_n for n>=1, by separating even and odd factors. If z=q^J, then (z;q)_n(z^(-1);q)_n=(-1)^n q^(n(n-1)/2) f_n(u_|J|), so the generalized moments have the particularly short q-base expression
```
E[(z;q)_n(z^(-1);q)_n] =
 (sqrt(q),-sqrt(q),-1,w;q)_n / (-E;q)_n,
w=Q^D or 0.
```
Here (x;q)_n is a finite product; q>1 causes no convergence issue.

## 2. Strict all-rank monotonicity and coefficients

Multiplication by u sends f_j to f_(j+1)+u_j f_j. Thus
```
u^n = sum_{j=0}^n h_(n-j)(u_0,...,u_j) f_j(u),
```
where h_m is the complete homogeneous symmetric polynomial (h_0=1). This follows by the recurrence on multiplication, or the recurrence h_m(u_0,...,u_j)=h_m(u_0,...,u_(j-1))+u_j h_(m-1)(u_0,...,u_j). All coefficients are nonnegative; for n>=1 the coefficient of f_1 is u_1^(n-1)>0.

Each F_j(D) is nondecreasing for D=0,1,2,..., strictly increasing once D>=j (including the transition from j-1). The ordinary squared moments S_n(D)=E u_|J_D|^n therefore increase strictly for every D>=0 and n>=1, always below S_n(infinity). More generally expectations of every nonnegative combination of Newton basis polynomials are nondecreasing, and strictly increasing as soon as a positive nonconstant term becomes active. This result does not imply first-order stochastic dominance, which is obstructed by A75's alternating TV mode.

Moreover S_n(w), the exact polynomial continuation, has degree exactly n and every coefficient is nonzero with sign (-1)^i for w^i. Each F_j(w) has alternating coefficients, and the j=n term supplies all n+1 signs without cancellation in the nonnegative Newton combination. This upgrades the prior strictly negative first correction to an all-orders sign theorem.

## 3. Positive-rank interpolation rigidity; an actual negative-parameter interval

For a fixed real w, prescribe all squared moments by
```
F_n(w)=F_n product_{r=0}^{n-1}(1-w q^r),
S_n(w)=sum_j h_(n-j)(u_0,...,u_j) F_j(w).
```
Odd signed moments are prescribed zero. For w>=0 this is a Stieltjes moment sequence, equivalently a symmetric Hamburger moment sequence in the signed variable, if and only if w=0 or w=Q^D for some integer D>=0.

Only the exclusion requires proof. For fixed w>0 not a nonnegative integer power of Q,
```
F_n(w)=2(-aw)^n q^(n^2) (Q^n;Q)_n (1/w;Q)_n / K_n
      ~ C(w)(-aw)^n q^(n^2),
C(w)=2(1/w;Q)_infinity/K != 0.
```
The sign of C(w) can be either sign, but it is nonzero by the excluded set. Uniformly in j, |F_j(w)|<=C_0 (aw)^j q^(j^2) for some fixed C_0. For j>=1,
```
h_(n-j)(u_0,...,u_j) <= G_infinity^(-1) q^(j(n-j)).
```
Indeed u_i<=q^i and u_i/u_j<=Q^(j-i) for i<=j; summing the normalized monomials over all exponents of the lower-index variables gives the product of the geometric sums 1/(1-Q^r), r=1,...,j. Thus the sum of all j<n terms relative to |F_n(w)| is at most a fixed constant times sum_{l>=1}(aw q^n)^(-l), which tends to zero. Consequently S_n(w)~F_n(w) and its signs eventually alternate. Infinitely many moments are negative, precluding even ambient positive measures, not merely lattice-supported ones.

On the negative side an explicit positive continuation exists for -1/a<=w<=0. The full ambient negative axis is now covered by the [subsequent Hankel positivity proof](negative-rank-positivity-agent96.md); the later [positive parameter-shift construction](all-negative-lattice-agent96.md) establishes physical-lattice existence for the rest of the negative axis as well.

Put w=-b, 0<b<1/a. Credit [A75's positive-pole expansion](sharp-rank-asymptotic-agent75.md), exact blob 91eaed168976ba2309aa825a646c940f980beeab. Define a nonnegative integer random variable L by
```
Pr(L=j)= B(-b) (ab)^j (-Q/a;Q)_j/G_j,
B(-b)=(ab;Q)_infinity/(-Qb;Q)_infinity.
```
The q-binomial product identity normalizes these probabilities (its first-factor power-series equation proves the identity). Independently sample J with the original limiting Bernoulli-difference law. Conditional on L=j, add j independent pairs of Bernoulli differences with odds a Q^(-l), l=1,...,j (each difference is of two independent identically distributed Bernoulli variables). The resulting centered symmetric integer law eta_b has Laurent PGF
```
eta_b(z)= B(-b) nu(z) sum_{j>=0} u_j(z)(-b)^j,
u_j(z)=product_{l=1}^j [(1+aQ^(-l)z)(1+aQ^(-l)/z) /
                            ((1-Q^(-l))(1+aQ^(-l)))].
```
Every Laurent coefficient is nonnegative, since each factor u_j contributes its sign (-1)^j. For fixed z>0 the conditional exponential moments are uniformly bounded in j: replacing saturated Bernoulli odds a Q^(-l) by their reciprocal leaves the symmetric difference law unchanged, and the sum of reciprocal odds converges. The series converges for |aw|<1 after replacing -b by w, locally uniformly there away from the product poles of B(w).

For each fixed z=q^m with integer m, the negative-pole residues of A75 vanish exactly because the numerator has a factor zero at every negative pole. For clarity the scalar residue expansion at this z is valid even though unweighted TV bounds alone would not justify evaluation: on the same geometric x circles, H(x,z)/H(Qx,z) tends to a in absolute value with error O(1/|x|), so the scalar Cauchy residue proof applies verbatim; and the positive series converges for |aw|<1 by the uniform conditional-moment bound just given. Therefore at w=Q^D near zero the analytic positive branch equals the exact polynomial B_m(w) of the previous moment note. The identity theorem extends that equality throughout the negative interval. In particular eta_b(q^m)=B_m(-b) and its radial/signed pushforwards realize all continued moments.

As b increases to 1/a, Pr(L=j) tends to zero for each fixed j, hence L diverges in probability. The conditional extra-difference laws converge, including all fixed exponential moments, to the infinite difference law with reciprocal odds Q^l/a, l>=1; use the summable tail and uniform exponential bounds. Consequently the endpoint b=1/a is realized by the convolution nu_a * nu_(Q/a), using the notation nu_c for the Bernoulli-difference law with odds c Q^r. This is also the difference of two independent discrete Gaussian variables with weights proportional to a^k Q^(k(k-1)/2), k in Z, by the Jacobi triple product. The subsequent [shifted Hankel proof](negative-rank-positivity-agent96.md) establishes ambient existence for all larger b, and the [positive shift construction](all-negative-lattice-agent96.md) extends the explicit lattice realization by recursion to all b>E.

## 4. Exact finite-rank moment-identification thresholds

All rank-D multiplicity masses at signed indices -D,...,D are positive: the original positive rank recurrence and its initial polynomial with E>1 prove this inductively. There is therefore full radial support Y_D={u_0,...,u_D} and signed support X_D={0,+/-sqrt(u_1),...,+/-sqrt(u_D)}.

The following minimal maximal moment orders hold:
```
Radial on physical lattice: D+1
Signed on physical lattice: 2D+2
Radial in ambient [0,infinity): 2D+1
Signed in ambient R: 4D+2 (even if competitors required symmetric).
```
Here equality of moments through the indicated order, including mass, is required.

For physical radial support, f_(D+1) is nonnegative on the entire lattice and zero precisely on Y_D. Matching its expectation zero forces support in Y_D; ordinary interpolation of degree D then fixes every mass. For signed physical support use f_(D+1)(x^2), degree 2D+2, and interpolate on X_D with degree 2D. To prove minimality in both cases, add the next radial node u_(D+1) and use the residues 1/product_{y!=x}(x-y) on this finite augmented set. Their moments vanish through degree D, and the new largest-node residue is positive. Scale small enough to preserve positive old masses. Symmetric lifting preserves signed moments through degree 2D+1. Thus one less than the threshold does not suffice.

For ambient radial support, the polynomial u product_{k=1}^D (u-u_k)^2 is nonnegative on [0,infinity), vanishes only on Y_D, and has degree 2D+1. This gives sufficiency. Interlace a new point after each original one, choosing t_i in (u_i,u_(i+1)) for i<D and t_D>u_D. On the resulting 2D+2 ordered nodes the monic reciprocal derivative residues alternate, negative on every original node and positive on every added one, and annihilate all moments through degree 2D. Scale by a small positive amplitude to produce a competing probability. For ambient signed support, the square of x product_{k=1}^D(x^2-u_k) is nonnegative on R, degree 4D+2, and vanishes exactly on X_D. For minimality, lift the preceding radial competitor symmetrically; equality persists through signed degree 4D+1. The proof includes D=0.

These exact finite-data thresholds are separate from the sharp asymptotic lattice recovery rate of the limiting infinite-support law.

## 5. Central factorial product linearization (useful next route)

For i,j>=0,
```
f_i(u) f_j(u)=sum_{r=0}^{min(i,j)} C_(i,j,r) f_(i+j-r)(u),
C_(i,j,r)=q^(r(i+j-r)) G_i G_j /
             (G_r G_(i-r) G_(j-r)) (Q^(i+j-r);Q)_r.
```
All coefficients are nonnegative. This identity is the starting point of the subsequent complete [Hankel positivity theorem](negative-rank-positivity-agent96.md).

Indeed multiplication by u-u_i gives the recurrence C_(i+1,j,r)=C_(i,j,r)+(u_(i+j-r+1)-u_i)C_(i,j,r-1), with out-of-range coefficients zero and C_(0,j,0)=1. Put k=i+j-r. On dividing the two terms by the displayed candidate C_(i+1,j,r), their numerators over the common denominator (1-Q^(i+1))(1-Q^(k+r)) are Q^r(1-Q^(i+1-r))(1-Q^k) and (1-Q^r)(1-Q^(k+i+1)), respectively. Their sum equals the denominator by x(1-y)(1-z)+(1-x)(1-xyz)=(1-xy)(1-xz), with x=Q^r,y=Q^(i+1-r),z=Q^k. Boundary r=0 is the monic term; r=i+1 uses the first numerator zero; r>j gives zero (including the potentially nonzero recurrence term multiplied by u_i-u_i). This proves the formula by induction.

For w=-b, a possible way to prove positivity on the entire negative axis is to show that for every r>=0 the sequence in n>=0
```
q^(r(r+n)) (Q^(r+n);Q)_r F_(r+n)(-b)
```
is a Stieltjes moment sequence (up to positive normalization). Indeed the Gram matrix in the Newton basis then decomposes via the product linearization into a sum of diagonal congruences of positive Hankel matrices indexed by i-r,j-r. This would prove positivity on squares; weighted squares require a further shifted argument and must not be assumed. The factor (-b;q)_n itself is a Stieltjes sequence (moments of q^K for a Bernoulli sum with odds bQ^(l+1), l>=0). Also F_n(infinity) is a Stieltjes sequence: in its factored expression, q^(n(n-1)/2)(-1;Q)_n=product_{l=0}^{n-1}(1+q^l) has the same Bernoulli representation, (Q;Q^2)_n is a Hausdorff sequence by the positive q-binomial inverse-product series, and 1/K_n=(-aQ^n;Q)_infinity/(-a;Q)_infinity is the Hausdorff moment of Q^K for the original Bernoulli sum. The shifted product with the additional (Q^(r+n);Q)_r factor is not established by these facts alone; the subsequent proof establishes all required shifted Hankel inequalities by normalized diagonal dominance and an exact binary-field interval certificate.

## 6. Evidence and status

Exact rational checks in [factorial_moments96.py](../sims/factorial_moments96.py) (imports the earlier local sibling moment_lattice96.py): 3,780 literal rank-factorial comparisons, 1,080 coefficient identities, 2,200 linearization checks and 228 finite threshold witness moment cancellations PASS. [FactorialMoments96.lean](../sims/FactorialMoments96.lean) checks nine scalar identities/inequalities, standard axioms only, Lean 4.36.0-rc2. Measure existence/uniqueness, asymptotics and the infinite product arguments are analytic. The q-binomial and triple-product identities are classical; bounded searches for generalized q-factorial moments identify related q-orthogonal-polynomial literature but not these specific dual-polar consequences. External priority and independent review pending. No new original count.
