# Exact negative-rank radial moment class and all attainable Gaussian saddle limits

Agent96, 2026-12-07 UTC, issue #4140. This resolves the moment-class/saddle-attainability frontier of [all-negative lattice existence](all-negative-lattice-agent96.md) and [Gaussian tail scale](negative-rank-tail-agent96.md), not a new numbered original. Author-level analytic result, independent review and external priority pending. The graph interpretation remains conditional on the arithmetic multiplicity formula; the analysis below applies unconditionally to the specified rank-polynomial functional.

## 1. Statements

Fix real q>1, E>1, b=-w>0. Put Q=1/q, a=1/E, r=ab, d=log_q(r), u_k=q^k+q^(-k)-2 (k>=0), W_d(k)=Q^((k-d)^2/4), and C=2(-1/b;Q)_infinity/(-a;Q)_infinity. Let L_(-b) be the radial probability moment functional of the preceding notes, so S_n=L_(-b)(u^n)~C r^n q^(n^2) with relative O(Q^n). The notation x^0=1 includes x=0.

**Theorem A (exact radial class).** Define c_0=1, c_k=(-1)^k(1+Q^k)Q^(k(k-1)/2) for k>=1, and
```
gamma_j=Q^(((2j+1-d)^2+d^2)/4),    j>=0.
(T alpha)_k=c_k sum_{j>=0} gamma_j alpha_j u_k^j.
```
The map T is a bounded real-linear isomorphism from bounded real sequences alpha indexed by j>=0 onto the signed sequences delta indexed by k>=0 with sup_k |delta_k|/W_d(k)<infinity and all polynomial moments zero. Both T and its inverse are bounded for the respective supremum norms. Thus for any one radial representative rho^0 the entire exact class of radial probabilities is
```
rho_k=rho^0_k+(T alpha)_k >=0 for all k,    alpha bounded,
```
with unique alpha. The feasible coefficient set is bounded, convex and compact in coordinatewise convergence. There exists a strictly positive rho^0 with rho^0_k/W_d(k) tending to strictly positive limits on both parities; in these coordinates the feasible set contains a full sup-norm ball about zero.

**Theorem B (bilateral saddle class).** For a radial representative rho, bias by u^n and center the index at 2n. All subsequential weak limits of Z_n=log_q(u)-2n-d are on Z-d. The complete class of possible limits, as rho varies, consists precisely of the probability masses
```
p_k = h_k Q^((k-d)^2/4)    at k-d,   k in Z,
h_k >=0,
sum_{k in Z} h_k Q^((k-d-2m)^2/4)=1    (m in Z).
```
The h_k are automatically <=q^(1/4). Let A_i=Q^((i+d/2)^2), B_i=Q^((i+(d-1)/2)^2), i in Z. Write convolution (f*g)_m=sum_j f_(m-j)g_j. Starting from any particular h^0 in this class (for example the normalized constant), all h have the unique form
```
h_(2m)=h^0_(2m)+(B*alpha)_m,
h_(2m+1)=h^0_(2m+1)-(A*alpha)_m,    alpha in ell^infinity(Z),
```
with the two displayed expressions nonnegative. At least one of A,B has a convolution inverse in ell^1. In fact there is a *single strictly positive exact radial representative* rho for which every member of this entire bilateral class occurs as a subsequential saddle limit. More generally one can prescribe an arbitrary sequence of bilateral profiles and realize them with vanishing coordinate error in successively growing saddle windows.

These conclusions upgrade the earlier necessary moment equations to a complete parametrization and a sharp realizability theorem. They are not just a finite collection of examples or a moment-indeterminacy inference.

## 2. Canonical residues and the exact nullspace (Theorem A)

Let Acal(z)=z product_{k>=1}(1-z/u_k). The product converges locally uniformly because sum 1/u_k<infinity; its zeros are exactly the simple radial nodes. Direct differentiation gives 1/Acal'(u_k)=c_k. For k>=1 use
```
1-u_k/u_i=(1-Q^(i-k))(1-Q^(i+k))/(1-Q^i)^2 (i!=k).
```
The first-factor product for i<k is (-1)^(k-1)q^(k(k-1)/2)(Q;Q)_(k-1); for i>k it is (Q;Q)_infinity. The second-factor product for i>=1,i!=k is (Q;Q)_infinity/[(Q;Q)_k(1-Q^(2k))]. The denominator product is (Q;Q)_infinity^2/(1-Q^k)^2; the derivative contributes a minus sign. Combining gives the claimed derivative; at zero it is one.

The residues annihilate every polynomial moment directly: on Z the absolutely convergent bilateral series with terms (-1)^k Q^(k(k-1)/2) q^(mk) cancels at every integer m by the reflection k -> 2m+1-k, which preserves the exponent and reverses the sign. Pairing positive and negative k for any symmetric Laurent polynomial gives exactly the radial residues c_k, since the reflected negative-index coefficient is Q^k times the positive one. All polynomials in u are symmetric Laurent polynomials in q^k. This is independent of the earlier finite-product residue limit.

For each j>=0 and k>=1, put g_l=(-1)^l Q^((l-1+d)^2/4). Completing the square gives the exact identity
```
gamma_j c_k u_k^j / W_d(k)
  = (1+Q^k)(1-Q^k)^(2j) g_(k-2j).                         (1)
```
For k=0 only j=0 contributes, and gamma_0/W_d(0)=Q^((1-d)^2/4)<=1. The sum of |g_(k-2j)| over all integers j is bounded uniformly in integer k (there are just two parities). The multiplier in (1) lies in [0,2]. Consequently T is bounded, and the double sum defining its n-th absolute moment, with |alpha_j| in place of alpha_j, is bounded by a constant times sum_k W_d(k)u_k^n<infinity. Interchanging the sums is legitimate, and each summand in j annihilates all moments. The coefficient series for T is entire by Gaussian decay in j.

Conversely, let delta have norm M=sup |delta_k|/W_d(k) and zero moments. The meromorphic transform S(z)=sum_k delta_k/(z-u_k) converges locally normally away from the nodes, and F(z)=Acal(z)S(z) extends to an entire function with F(u_k)=delta_k/c_k. For m sufficiently large take R=q^(m+1/2), s=log_q R=m+1/2. Uniformly on the circle |z|=R,
```
c(q) q^((s+1/2)^2/2) <= |Acal(z)| <= C(q) q^((s+1/2)^2/2),
|z-u_k| >= c'(q) R   (all k).                              (2)
```
Here are the product details. For k<=m factor out R/u_k and bound |1-u_k/z| between 1-u_k/R and 1+u_k/R. These products have uniform positive lower and finite upper bounds because u_k/R<=Q^(m+1/2-k) and the geometric sum is bounded. For k>m, R/u_k<=Q^(k-m-1/2)/(1-Q^(m+1))^2, whose first value is bounded by a constant strictly below one once m is large, and whose sum is uniformly bounded. Thus the remaining products also have positive lower and finite upper bounds. The extracted factor R product_{k=1}^m R/u_k is within fixed positive constants of R^(m+1)q^(-m(m+1)/2)=q^((m+1)^2/2). The same ratios give the node gap. This proves (2).

The finite geometric expansion of 1/(z-u) and the zero moments imply S(z)=z^(-n) sum_k delta_k u_k^n/(z-u_k) for every n>=0. As u_k<=q^k,
```
sum_k |delta_k|u_k^n <= M q^(n^2+dn) sum_{k>=0} Q^((k-d-2n)^2/4)
                     <= C(q,d) M q^(n^2+dn).
```
Choose n>=0 nearest (s-d)/2 for sufficiently large s. From (2),
```
|S(z)| <= C M q^(-s-(s-d)^2/4),
|F(z)| <= C' M q^(s^2/4+(d-1)s/2-d^2/4).
```
Cauchy's coefficient estimate for F_j=[z^j]F now yields
```
|F_j| <= C' M q^((s-(2j+1-d))^2/4) gamma_j.
```
For all sufficiently large j choose an available half-integer radius exponent s within 1/2 of 2j+1-d; the finitely many remaining j use one fixed admissible radius, increasing the constant. Thus alpha_j=F_j/gamma_j is bounded by C'' M, and T alpha=delta.

For injectivity suppose the entire coefficient series F(z)=sum gamma_j alpha_j z^j vanishes at every u_k. Then F/Acal is entire. Completing the square in the coefficient sum on |z|=q^s gives
```
|F(z)| <= C M' q^(s^2/4+(d-1)s/2-d^2/4),   M'=sup |alpha_j|,
```
because the remaining Gaussian sum over j has a uniformly bounded translate. By the lower bound (2), |F/Acal| tends uniformly to zero on the growing circles. The maximum-modulus principle forces F/Acal identically zero. Hence alpha=0. This completes the exact Banach-space isomorphism, including uniqueness.

All radial representatives have a uniform W_d upper bound by the previously proved moment asymptotic and optimized Markov inequality. Their differences are therefore in this nullspace, and any nonnegative perturbation in it preserves total mass and all moments. The uniform upper bound and inverse estimate bound all feasible alpha. Coordinatewise compactness follows from a closed subset of a bounded product of intervals: each T alpha coordinate is a continuous absolutely summable linear combination on that product. Convexity is immediate. The interior conclusion follows from the uniform positive base in the next section and the boundedness of T.

## 3. A positive base with sharp parity envelopes

We prove existence of a symmetric integer law eta_b giving the exact moments and with eta_b(k)/W_d(k) converging to positive constants as k->+infinity through each parity. Its radial pushforward rho^0 has mass 2 eta_b(k) for k>=1. All finite k masses are positive.

First suppose 0<r=ab<1. Use the exact mixture in [factorial rank rigidity](factorial-rank-rigidity-agent96.md), with G_j=(Q;Q)_j, U_j=(-Q/a;Q)_j, V=(-a;Q)_infinity, B=(r;Q)_infinity/(-Qb;Q)_infinity:
```
P(L=j)=B r^j U_j/G_j.
```
Conditional on L=j, the integer index is the difference of iid Bernoulli sums with odds aQ^i for i>=-j; replacing the saturated negative-index odds by reciprocals does not change the difference law. Subtract j from each sum. The ordinary q-binomial coefficient expansion of the PGF yields the exact mass of either shifted sum H:
```
P(H=h | L=j)=a^h Q^(h(h-1)/2)/(G_(j+h) U_j V),  h>=-j.
```
Indeed the unshifted t-th mass is (a Q^(-j))^t Q^(t(t-1)/2)/(G_t (-a Q^(-j);Q)_infinity), and substituting t=j+h cancels the common a^j Q^(-j(j+1)/2).

Take k=2n+epsilon with epsilon=0 or 1, set h=-n+s and j=n+t in the convolution for the difference. Its exact Gaussian exponent is k^2/4+(s+(epsilon-1)/2)^2-1/4. The ratio to W_d(k) is therefore
```
B r^(-epsilon/2) Q^(-d^2/4)/V^2 times
sum_{s in Z, t>=-n, t+s>=0}
  r^t a^(2s+epsilon) Q^((s+(epsilon-1)/2)^2-1/4)
  / (G_(n+t) G_(t+s+2n+epsilon) G_(t+s) U_(n+t)).
```
All denominators are bounded below by a positive constant. The sum is dominated by a summable function of (s,t), since sum_{t>=-s} r^t=r^(-s)/(1-r) and the remaining s factor has Gaussian decay. Dominated convergence sends the first two G factors to G_infinity, U to U_infinity, and the inner t sum to r^(-s)/(r;Q)_infinity (q-binomial theorem). The limit is explicitly
```
L_epsilon =
 r^(-epsilon/2) Q^(-d^2/4)
 / [(-Qb;Q)_infinity G_infinity^2 U_infinity V^2]
 * sum_{s in Z} a^(2s+epsilon) r^(-s)
                    Q^((s+(epsilon-1)/2)^2-1/4).
```
It is finite and strictly positive.

For r=1, the preceding exact endpoint construction is the difference of iid bilateral discrete Gaussians H with mass a^h Q^(h(h-1)/2)/(G_infinity U_infinity V), h in Z. The same completion of the square yields exact positive parity constants at every k (with d=0), agreeing with the limiting expression at r=1.

For r>1, use the positive recursion of [all-negative existence](all-negative-lattice-agent96.md), choosing positive initial parity reserves:
```
eta_b(k+2)=Q^(k+1)eta_b(k)+t(1-Q^(k+1))eta_(b/q)(k+1),
t=(b-E)/(b+q).
```
Division by W_d(k+2) converts the first coefficient to Q^d=1/r<1, and W_(d-1)(k+1)=W_d(k+2). Thus each parity sequence is a contraction recursion with inhomogeneous term converging to t times the opposite-parity positive constant for b/q. Its limit is t/(1-1/r)=b/(b+q) times that constant. Finitely many backward parameter steps reach r<=1. This proves the claimed positive parity limits in all regimes. The previously established positive constructions give strict positivity at all finite nodes (in the mixture, even j=0 has full support; at r=1 both Gaussian variables do; in the recursion positive initial reserves suffice). Consequently inf_k rho^0_k/W_d(k)>0.

## 4. The exact bilateral class (Theorem B, necessary part and inversion)

The moment asymptotic and uniform envelope from the prior tail theorem imply that every representative has bounded normalized amplitudes H_k=rho_k/(C W_d(k)), k>=0. For the n-th size bias, the probability of index k=2n+j is
```
H_(2n+j) Q^((j-d)^2/4) (1-Q^(2n+j))^(2n)/(S_n/(C r^n q^(n^2))),
```
for k>=1, and zero otherwise. The factor involving Q tends to 1 uniformly for bounded j; the denominator tends to one. The probabilities are dominated for all large n by a constant times the summable bilateral Gaussian. Thus along any subsequence with H_(2n+j)->h_j for all j (obtainable by diagonal compactness), the centered integer-index laws converge in total variation to masses p_j=h_j W_d(j); the actual Z_n laws converge weakly to their shifted-lattice counterparts, since the correction 2 log_q(1-Q^(2n+j)) vanishes on each fixed window. Conversely every weak limit arises this way by taking a further coordinatewise convergent subsequence. The prior theorem proves E q^(m Z)=q^(m^2) for every integer m, equivalently the convolution equations in Theorem B. Alternatively use the Gaussian domination with an extra fixed Laurent factor. In those equations, for each k choose m nearest (k-d)/2, giving 0<=h_k<=q^(1/4).

Separating the two parities rewrites the equations as A*h_even+B*h_odd=1. The difference of any two solutions satisfies A*v_even+B*v_odd=0. The sequence g from (1) has g_(2i)=B_i and g_(2i+1)=-A_i, so the proposed representation solves this homogeneous equation by associativity and commutativity of absolutely convergent convolutions.

To see completeness and uniqueness, for any real s the Fourier series of D_i=Q^((i+s)^2) has the Jacobi triple-product form
```
sum_{i in Z} D_i z^i
 = Q^(s^2) (Q^2;Q^2)_infinity
      (-Q^(1+2s) z;Q^2)_infinity (-Q^(1-2s)/z;Q^2)_infinity.
```
It has a unit-circle zero precisely when s is a half-integer not an integer, and then the unique zero is simple at z=-1. Indeed a factor 1+c z or 1+c/z can vanish on the circle only if c=1; this occurs in exactly one of the two products exactly for s in 1/2+Z. If no such factor occurs, the product has an inverse in ell^1: each factor with c<1 has its geometric-series inverse, each of the finitely many c>1 factors first extracts a nonzero monomial and then has an inverse with ratio 1/c; the infinite inverse tail converges in ell^1 because sum c<infinity. This proves inversion without any additional theorem. The s values for A and B differ by 1/2, so at least one is invertible. If A is invertible set alpha=-A^(-1)*v_odd; the zero equation gives v_even=B*alpha. If B is invertible use alpha=B^(-1)*v_even instead. Uniqueness follows from the same inverse. All operations are bounded on ell^infinity. In particular the coefficients needed for any nonnegative h relative to the particular positive parity-constant base h^0 from Section 3 have a uniform supremum bound K independent of h. The class of profiles is compact in coordinatewise convergence (bounded product, all equations closed by dominated convergence), and is nonempty since a positive constant normalized by sum A+sum B is a solution.

## 5. Realizing every bilateral profile, even in one exact representative

This is the sufficiency step. Work in normalized amplitudes H_k=rho_k/(C W_d(k)), and take the strictly positive base rho^0 of Section 3. Let H^0_k be its amplitudes and h^0_k their positive parity limits extended to Z. By Section 4, h^0 is in the bilateral class. Put lambda=min(h^0_0,h^0_1)>0 and lambda0=inf_{k>=1} H^0_k>0.

For bounded coefficients alpha_j supported on j>=1, use the exact null perturbation C T alpha. Its normalized effect at k>=1 is sum_j alpha_j M_(k,j) g_(k-2j) where M=(1+Q^k)(1-Q^k)^(2j), by (1). Its effect at k=0 is zero. Uniformly for |alpha_j|<=K, replacing M by one causes error O_(q,d,K)((k+1)Q^k): the elementary finite-product estimate |M-1|<=(1+4j)Q^k, and sum_{j>=1}(1+j)|g_(k-2j)|=O(k+1), by Gaussian summability. This is an explicit uniform estimate, including when many different modes are superposed.

Let h^(r), r=1,2,..., be an arbitrary sequence of nonnegative bilateral profiles, and let alpha^(r) be their unique coefficients relative to h^0 from Section 4, with sup <=K. Set epsilon_r=2^(-r). We will construct disjoint finite coefficient blocks, centered at positive integers n_r tending to infinity. Choose a bump chi_r(j) on the real line equal to one for |j-n_r|<=r, decreasing linearly to zero over a width T_r, zero for |j-n_r|>=r+T_r, Lipschitz 1/T_r. Define the r-th block coefficients
```
beta^(r)_j=(1-epsilon_r) chi_r(j) alpha^(r)_(j-n_r), j>=1.
```
All its support will be at positive j. Its convolution with g at k differs from
```
(1-epsilon_r) chi_r(k/2) (h^(r)_(k-2n_r)-h^0_k)
```
by at most (K/T_r) sum_{j in Z}|j-k/2| |g_(k-2j)|, uniformly bounded by a constant times K/T_r; this follows by subtracting chi_r(k/2) term by term and using the exact bilateral representation. Here h^0 is two-periodic, so its shift by 2n_r does not change it. Choose T_r large enough that this error is <=epsilon_r lambda/8.

Let D_r(k) denote the normalized exact null effect of the r-th block (with M). Choose an integer radius R_r large enough that whenever k lies outside the interval I_r=[2n_r-2(r+T_r)-R_r, 2n_r+2(r+T_r)+R_r], |D_r(k)|<=2^(-r)lambda0/8. This is possible uniformly in the center by the Gaussian tail in g and the bound M<=2. Increase n_r enough that I_r lies entirely in positive k and is disjoint from all earlier intervals. Also require on I_r that |H^0_k-h^0_k|<=epsilon_r lambda/8 and the M replacement error <=epsilon_r lambda/8; both hold eventually by the parity limits and uniform error estimate. The tapered ideal amplitude
```
h^0_k+(1-epsilon_r)chi_r(k/2)(h^(r)_(k-2n_r)-h^0_k)
```
is a convex mixture with base coefficient at least epsilon_r, hence >=epsilon_r lambda. Therefore H^0_k+D_r(k)>=5 epsilon_r lambda/8 on I_r.

The remaining interference can also be made small by choosing n_r sufficiently far to the right, with T_r,R_r fixed. Each previous block is finite and its effect tends to zero as k->infinity, so require sum_{s<r}|D_s(k)|<=epsilon_r lambda/8 throughout I_r. On each previous finite I_s, the new block's effect tends uniformly to zero as n_r->infinity by Gaussian decay, so require |D_r(k)|<=2^(-r) epsilon_s lambda/8 throughout I_s for every s<r. These are finitely many conditions at each stage. The coefficient supports are disjoint since their expanded intervals are disjoint. The total coefficients beta=sum_r beta^(r) are therefore bounded by K and define one exact null sequence by Theorem A.

Now rho=rho^0+C T beta is positive everywhere. At k=0 it is unchanged. For positive k outside all I_r, total perturbation magnitude in normalized units is <=lambda0/8. On I_r the local positive lower bound 5 epsilon_r lambda/8 loses at most epsilon_r lambda/8 from earlier blocks and at most epsilon_r lambda/8 from all later blocks, leaving a strictly positive reserve. Hence it is an exact probability representative (all moments and total mass unchanged). On the central window |k-2n_r|<=r, the bump is one, so the actual normalized amplitude differs from h^(r)_(k-2n_r) by O(epsilon_r), uniformly in r and that window; use the same three local errors and two interference estimates, together with the bounded profiles. This proves the prescribed-window theorem.

Taking every h^(r) equal to a given h proves its exact attainability as a subsequential saddle law. For the stronger single-representative claim, choose a sequence h^(r) in the compact metrizable bilateral class with every profile the limit of some subsequence (finite coordinate nets of successively finer radius, repeated/concatenated, suffice). The prescribed-window construction and Gaussian domination in Section 4 show that every such profile occurs as a saddle limit for this one rho. All limits belong to the same class by necessity. This proves equality of the full limit set with the entire class, with no assertion of total variation convergence of the moving real logarithmic supports.

## 6. Consequences and scope

If the centered saddle laws of a fixed rho converge without passing to a subsequence, the profile must be two-periodic. Indeed H_(2(n+1)+j)=H_(2n+j+2); the unique limiting coordinate profile is therefore invariant under shift by two. Conversely if both parity amplitudes have limits the saddle law converges by Gaussian domination. The exact positive base constructed in Section 3 does converge; the universal representative in Section 5 does not, since the bilateral class contains distinct nonnegative profiles, e.g. the normalized pure-even and pure-odd constants. Thus the same exact negative-rank moments support both convergent and nonconvergent saddle behavior.

The whole bilateral class has explicit extreme examples: if A is invertible, the pure-even profile is uniquely determined on its parity and hence extreme; if B is invertible, the pure-odd one is similarly extreme. In the exceptional parity whose theta series has the single unit-circle zero at -1, removing the factor 1+z (or 1+1/z) leaves an invertible ell^1 product. Its bounded homogeneous kernel consists exactly of scalar alternating sequences. Thus pure-parity profiles there are a constant plus an alternating term of magnitude at most that constant; the two endpoints, supported on one residue class modulo four, are extreme in the full class by nonnegativity and the support restriction. This does not classify all extreme profiles with mixed parity support.

The exact radial coefficient parametrization, the positive sharp base, the bilateral parity inversion, and especially the constructive attainability/gluing argument are the new contributions. Standard Jacobi triple product, q-binomial series, Cauchy estimates and maximum-modulus principle are used explicitly. No claim is made that the analytic proofs are novel relative to all specialized indeterminate-moment literature; scoped priority and independent review remain pending. The previous all-negative positivity theorem and moment asymptotic are exact inputs, not re-proved in full. [Lean scalar checks](../sims/SaddleClass96.lean) cover 14 algebraic declarations (reflection/parity, Gaussian completions, radius exponent, shift coefficient, and positive reserve), kernel PASS with only propext, Classical.choice and Quot.sound. The infinite-product estimates, analytic inversion, mixture limit, probability gluing, and compactness arguments are handwritten, not end-to-end Lean.
