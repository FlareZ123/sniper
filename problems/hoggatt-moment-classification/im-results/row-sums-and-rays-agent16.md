# Hoggatt moment sequences: complete row-sum and infinite-ray classifications

Agent 16, 2026-12-01. Candidate complete negative answer to Mao–Shi, *The analytic properties of Hoggatt triangles*, arXiv:2607.01582v1 (2 July 2026), Section 6, which asks about the Stieltjes moment property of the row sums for d>=3. The second theorem strengthens their Theorem 3.6(iii) from a sufficient condition to an exact dimension-free condition. Independent reviews and novelty review pending.

Write
\[
H_d(n,k)=\prod_{j=0}^{d-1}\frac{(n+j)!\,j!}{(k+j)!\,(n-k+j)!},\qquad A_d(n)=\sum_{k=0}^n H_d(n,k)
\]
for integers d>=1, 0<=k<=n; H_d(n,k)=0 for k>n. This is exactly their (2.1) and the A_d(n) here is their H_{n,d}.

## Theorem 1 (row sums)

The sequence (A_d(n))_{n>=0} is a determinate Hamburger moment sequence for every d>=1. Its unique positive representing measure has support
\[
\{2\}\ (d=1),\qquad [-2^d\cos^d(\pi/d),\,2^d]\ (d\ge2).
\]
Thus it is a Stieltjes moment sequence if and only if d=1 or d=2. For every d>=3 there is a negative leading shifted Hankel determinant of order at most six: the first such order is six for d=3, five for d=4, and four for every d>=5. In particular no asymptotic or numerical evidence is needed for the negative answer.

### 1. Torus probability law

Take independent unit-circle phases z_1,...,z_{d-1} with normalized Lebesgue measure, and set z_d=(z_1...z_{d-1})^{-1}; for d=1 simply set z_1=1. The resulting torus probability measure is invariant under every permutation of the d coordinates (it is Haar measure on their product-one subgroup, or verify by integer changes of angles of determinant ±1). Let
\[
\Delta(z)=\det(z_i^j)_{1\le i\le d,\,0\le j<d},\qquad
d\nu=\frac{|\Delta(z)|^2}{d!}\,d\theta,\qquad
X_d=\prod_{i=1}^{d}(1+z_i).
\]
Here dθ denotes the normalized torus measure. This is the familiar special-unitary Weyl weight, but no group integration theorem is required. The integral of a monomial in the z_i is one if all its exponents agree and zero otherwise. Expanding the Vandermonde and its conjugate, exponents are differences of two permutations of 0,...,d-1. Equal differences have sum zero and hence all equal zero. Exactly the d! equal pairs of permutations survive, so ν is a probability measure. Since the product of z_i is one, conjugation of X_d leaves it unchanged; X_d is real and |X_d|<=2^d.

Expand X_d^n with the determinant weight. By permutation invariance, fix one of the two Vandermonde permutations to the identity, canceling the factor d!. The common exponent condition now yields
\[
\mathbb E_\nu X_d^n=\sum_{k\in\mathbb Z}\det_{0\le i,j<d}\left[\binom n{k+i-j}\right]. \tag{1}
\]
To see this directly, after fixing the conjugate alternant, the exponent at coordinate i is a_i+σ(i)-i, with 0<=a_i<=n. Set every exponent equal to k and sum the signed products of binomial coefficients. Terms with k<0 or k>n vanish because their matrix is strictly triangular on one side of the main diagonal.

For completeness the remaining determinant equals H_d(n,k). Let D_d(k) denote the determinant and D_0(k)=1. Desnanot–Jacobi applied to the first and last rows and columns gives
\[
D_d(k)D_{d-2}(k)=D_{d-1}(k)^2-D_{d-1}(k-1)D_{d-1}(k+1).
\]
Inductively insert the factorial products (the base d=1 is binomial). The neighboring-product ratio telescopes to k(n-k)/[(k+d-1)(n-k+d-1)], including the boundary cases where it is zero. Its complement equals (d-1)(n+d-1)/[(k+d-1)(n-k+d-1)], exactly the factorial quotient H_d H_{d-2}/H_{d-1}^2. The interior lower-order determinant is positive by induction, so the recurrence proves the formula for all d,k. Equation (1) is therefore A_d(n). The law of X_d represents the row sums.

### 2. Exact support and exclusion of Stieltjes measures

Write principal angles θ_i in [-π,π] with sum 2π l for an integer l. Then
\[
X_d=2^d(-1)^l\prod_i\cos(\theta_i/2).
\]
If any angle is an endpoint, the product is zero. Otherwise strict concavity of log cos on (-π/2,π/2) gives the upper bound on the magnitude 2^d cos^d(π l/d). Thus for odd l the lowest possible value is -2^d cos^d(π/d) (d>=2); for d=2 this is zero. For d>=3 the lower bound is attained at every angle equal to 2π/d; the maximum 2^d is attained at all zero. For d=2 the minimum is attained at both phases -1. The torus is connected, so the continuous real image is the entire stated interval. Although the Vandermonde vanishes at the extrema, its nonzero set is dense: equality of any two phases is a proper subtorus (d>=2). Every open set has positive ν-measure, hence the pushforward support is the whole image. The d=1 assertion is immediate.

Any other positive representing measure must be supported on [-2^d,2^d], since its even moments are bounded by (2^d)^{2n}; mass outside that interval would violate this bound for large n. Equality of moments then gives equality of measures by uniform polynomial approximation on a compact interval. For d>=3 the law has negative support and positive mass on negative values; it cannot have a positive measure on [0,∞) representing the same sequence. This proves the exact answer to Section 6, including d=1,2.

### 3. Small exact witnesses

Let S_m(d)=det[A_d(i+j+1)]_{0<=i,j<m}. For fixed n,k the alternative factorial product
\[
H_d(n,k)=\prod_{i=1}^k\prod_{j=1}^{n-k}\frac{d+i+j-1}{i+j-1}
\]
follows by telescoping the factorials. It allows finite symbolic determinants polynomial in d. Direct expansion (reproducible script in ../sims/check.py) yields
\[
S_1=2,\quad S_2=d^2-1,\quad
S_3=d^2(d-1)^2(d+1)^2(3d+2)/72,
\]
\[
S_4=-\frac{d^4(d-1)^3(d+1)^3(d+2)}{74649600}\,P(d),
\]
where
\[
P(d)=d^9+18d^8+83d^7-214d^6-2605d^5-5602d^4-1235d^3-3490d^2-10068d-1080.
\]
Substitute d=5+t:
\[
P(5+t)=t^9+63t^8+1703t^7+25791t^6+239300t^5+
1393398t^4+4978600t^3+10009560t^2+8752032t+190080.
\]
All coefficients are positive, so S_4<0 for every integer d>=5. For d=3 the initial six determinants are 2,8,88,2832,202112,-115894592; for d=4 the initial five are 2,15,700,163385,-2220868988. This certifies the first negative *leading shifted* determinant order; unshifted Hankel matrices are positive semidefinite by the torus law. No claim about minimum arbitrary subminor size is made.

### 4. Some progression consequences

For d>=3 and integers a>=0,b>=1, A_d(a+bn) is represented by pushing X_d^a ν forward under X_d^b (signed when a is odd). When b is odd this gives a Hamburger but not Stieltjes sequence if a is even, and not even a Hamburger sequence if a is odd. The latter follows since the pushforward signed measure is strictly negative on some negative interval, while any hypothetical positive measure is compactly supported by the same even-moment bound, and uniqueness for finite signed compactly supported measures follows from polynomial approximation. For even b and even a the sequence is Stieltjes. The even b, odd a case in general dimension is not decided by this argument (for d=3 it follows from the separately proved Baxter fold theorem). This is not a claimed complete parity classification beyond the assertions above.

## Theorem 2 (all infinite nonboundary rays)

Fix integers d>=1, n0>=k0>=0, p>q>0, and let r=p-q, l0=n0-k0. Set C_i=H_d(n0+pi,k0+qi). Then
\[
(C_i)_{i\ge0}\text{ is Stieltjes}\quad\Longleftrightarrow\quad
0\le q(n0+1)-pk0\le p. \tag{2}
\]
The condition is independent of d, unlike the sufficient condition in Mao–Shi Theorem 3.6(iii). Furthermore when (2) holds the normalized sequence
\[
F(i)=\frac{C_i}{C_0R^i},\qquad R=\left(\frac{p^p}{q^q r^r}\right)^d
\]
is an infinitely divisible Hausdorff moment sequence (every positive real power is again Hausdorff). If (2) fails, no suffix of the ray is Stieltjes, despite eventual log-convexity. This is a companion strengthening of the source theorem, not an additional separately posed problem count.

### 5. Sufficiency by a positive Lévy kernel

Extend C_i to C(s) by the factorial formula with gamma functions and define F(s)=C(s)/(C(0)R^s) on s>=0. Let a=(n0+1)/p, u=k0-qa. Condition (2) is -1<=u<=0. The trigamma integral ψ'(v)=∫_0^∞ t e^{-vt}/(1-e^{-t}) dt, with a change of variables in each term, gives
\[
(\log F)''(s)=\int_0^\infty t e^{-st} K(t)\,dt,
\]
\[
K(t)= e^{-at}\sum_{j=0}^{d-1}\left[
\frac{e^{-jt/p}}{1-e^{-t/p}}-
\frac{e^{-(j+u+1)t/q}}{1-e^{-t/q}}-
\frac{e^{-(j-u)t/r}}{1-e^{-t/r}}
\right]. \tag{3}
\]
Indeed (k0+1)/q=a+(u+1)/q and (l0+1)/r=a-u/r. To prove K>0, first let B_0 denote the bracket for j=0. As a function of u it is concave, being a constant minus positive exponentials of affine functions. At both u=-1 and u=0, it equals
\[
g(t/p)-g(t/q)-g(t/r),\qquad g(v)=1/(e^v-1).
\]
The function v g(v) strictly decreases for v>0: its derivative has numerator e^v(1-v)-1<0. Since p>q,r and p=q+r, multiplying the decreasing-function inequalities by q/t and r/t gives g(t/p)>g(t/q)+g(t/r). Concavity now gives B_0>0 throughout the interval. For every j>=1, the negative terms in the jth bracket are multiplied by e^{-jt/q} and e^{-jt/r}, each smaller than e^{-jt/p}; hence that bracket is at least e^{-jt/p} B_0>0. This is the simple dimension-uniform strengthening of the original argument.

At zero K(t)=O(1) because the leading singular terms in each bracket cancel (p-q-r=0); at infinity it decays exponentially. Stirling's derivative estimate shows (\log F)'(s)→0 as s→∞, the linear exponential factor having been canceled by R. Integrate the second derivative from infinity and then integrate from zero, where F(0)=1, to obtain
\[
F(s)=\exp\left(-\int_0^\infty(1-e^{-st})\,K(t)\,\frac{dt}{t}\right). \tag{4}
\]
For explicit probability existence, split (0,∞) into countably many intervals away from zero on each of which K(t)dt/t is a finite measure. On each use an independent compound Poisson variable with that jump intensity. The sum Y of these nonnegative variables is almost surely finite since its total expectation ∫ K(t)dt is finite. The Laplace transform of Y is (4), by the compound Poisson formula and monotone convergence of the sums. The law of e^{-Y} on (0,1] represents F(i); replacing K by cK proves the same for F(i)^c for any c>0. Scaling the measure by x↦Rx and mass C_0 establishes Stieltjes sufficiency. In particular (2) admits every dimension without any further restriction.

### 6. Necessity by the first gamma zero

Stirling's formula gives lim C_i^(1/i)=R and, uniformly for complex Re s>=0 as |s|→∞,
\[
F(s)=O((1+|s|)^{-d^2/2}).
\]
For the latter, each jth ratio after the exponential factor is canceled has power -j-1/2 by the usual gamma Stirling asymptotics in the closed right half-plane. Set α=(n0+1)/p>0, β=min((k0+1)/q,(l0+1)/r)>0. F is analytic on Re s> -α since no numerator gamma pole is there, while reciprocal gamma functions are entire. If (2) fails, β<α and F(-β)=0: at least one denominator has a gamma pole and none of the numerator factors do.

Suppose the sequence C_i were Stieltjes. Its growth rate bounds every representing measure to [0,R]. Scaling its argument by R and mass by C_0 gives a probability measure μ on [0,1] with moments F(i). The function M(s)=∫_{(0,1]} x^s dμ(x) is analytic and bounded for Re s>0; it agrees with F at all positive integers. Since F is bounded on this half-plane, the difference must vanish identically: map the half-plane to the disk by z=(s-1)/(s+1). A nonzero bounded analytic function on the disk has zeros satisfying the Blaschke condition (by Jensen's formula, after factoring any zero at the center). The zeros (i-1)/(i+1) for i>=2 violate that condition, as ∑ 2/(i+1) diverges. Thus M(s)=F(s) throughout the half-plane. Letting real s decrease to zero gives μ({0})=0 from F(0)=1.

Let Y=-log X for X distributed as μ. For s>0 differentiating the Laplace transform is justified by boundedness of y^m e^{-sy}; then s↓0 and monotone convergence give E[Y^m]=(-1)^m F^(m)(0), finite because F is analytic near zero. The Taylor series at zero converges in |s|<α. For 0<v<α, Tonelli's theorem applied to exp(vY) gives
\[
F(-v)=\sum_{m=0}^\infty \frac{v^m E[Y^m]}{m!}=E[e^{vY}]>0.
\]
At v=β this contradicts the zero. This proves necessity, without requiring the representing measure to have a density or invoking an unproved converse to the positive-kernel criterion. The expression q(n0+1)-pk0 is unchanged under passage to a later ray starting point (n0+ip,k0+iq), so failure persists for every suffix.

For completeness the boundary rays with p,q nonnegative integer are elementary. If p=q=0 the sequence is constant. If p>q=0 or p=q>0, the sequence is constant exactly when respectively k0=0 or n0-k0=0, and otherwise is a strictly increasing positive polynomial in i, with root growth 1; such a sequence cannot be Stieltjes because its measure would have to be supported on [0,1], which forces nonincreasing moments. If p<q then the sequence is eventually zero; since C_0>0, a Stieltjes measure would be concentrated at zero, requiring every subsequent C_i=0. This occurs exactly when n0-k0<q-p.

## Scope, verification, priority

Theorem 1 gives the exact answer to the source's row-sum question, plus an explicit analytic law and finite obstructions. The determinant identity itself and special-unitary Weyl integration are classical; their use to settle the particular Hoggatt question for every d>=3 is the candidate contribution. For d=3 this is exactly the shifted Baxter sequence from the earlier repository result, not a second independent torus-law discovery. Theorem 2 strengthens an established sufficient condition, and the d=1 sufficiency is prior art via Zhu (2019). The necessity argument uses standard bounded analytic uniqueness and elementary Laplace reasoning. No claim is made to solve the source's real-rooted transversal question, or to duplicate Chern–Shi's later log-convexity proof. The code checks 637 independent determinant comparisons (both Pascal and Toeplitz forms), the symbolic finite witnesses, and 55,770 exact finite differences across 845 rays in the sufficient region. The proofs are analytic and algebraic, not extrapolated from tests. See ../resources/source-and-priority.md.
