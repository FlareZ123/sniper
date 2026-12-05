# Every order has a rank-two logarithmic intermediate-power obstruction

Author-level theorem, Agent24, 5 December 2026. Extends the exact TP4/TP5 affine-jet calculation in [rank-two-affine-jets-agent24.md](rank-two-affine-jets-agent24.md). Independent nonauthor review and external priority remain open.

## Statements

For every integer n >= 5:

1. There are n-by-n TP matrices A with rational logarithms of rank two such that every positive Hadamard power is TP_(n-1), every sufficiently small positive power is TP, but the full determinant is negative at an intermediate power. The adjacent logarithmic difference matrix has rank two, positive entries and strictly positive 2-minors (hence TN).
2. There are symmetric (n+1)-by-(n+1) TP matrices A with rational rank-two PSD logarithms, all principal minors strictly positive at every positive power, every positive power TP_(n-1), and full TP at sufficiently small positive powers, but a negative n-minor at an intermediate power. Their adjacent logarithmic difference matrix is rank-two PSD TN with positive entries and strictly positive 2-minors. The dimension is n+1, not two disjoint n-point clusters. In particular these are full small-power TP counterexamples, not merely small-power TP_n counterexamples in an oversized matrix.
3. In each of these restricted classes there are all-power TN boundary matrices with a positive last failure, approximated by ETP matrices inside the same rank-two logarithmic class. Scaling one such boundary realizes thresholds throughout (0,1), and all but finitely many values in (1,infinity); threshold zero is also realized. The possibly exceptional finite ratios in >1 are not asserted eliminated by this argument. Exact full range in rectangular dimension five and six has separate unique-tangency proofs.

Here TP_s denotes strict positivity of all minors of sizes <=s, and ETP denotes strict TP at every positive power. The threshold is the infimum of exponents after which all powers are strict TP. All existence proofs below are finite and constructive; no numeric conjecture or unproved asymptotics is used.

## 1. Centered feature jets

Take polynomial graph curves U(x)=(x,f(x)), V(y)=(y,g(y)). For the kernel K_t=exp(t U(x)·V(y)), let H_r(x,y;t) be the determinant of the r-by-r mixed Taylor coefficient matrix at x,y of exp(t (U(x+z)-U(x))·(V(y+w)-V(y))). Multiplication by the omitted positive one-variable factors is triangular with positive diagonal in the mixed jet; replacing derivatives by Taylor coefficients also multiplies the determinant by positive factorial factors. Thus H_r has exactly the sign of the initial mixed Wronskian of K_t.

Use the monomial expansion
```
exp(t (X1 Y1+X2 Y2)) = sum_(i,j>=0) t^(i+j) X1^i X2^j Y1^i Y2^j/(i!j!).
```
The constant monomial contributes the leading row and column of H_r; only monomials of total degree <=r-1 affect the remaining block. Let m_r be the minimum weight of r-1 distinct nonconstant monomials, giving a degree-d monomial weight d, and D_r=r(r-1)/2. More explicitly, choose all degrees 1 through D-1 and as many degree-D monomials as needed, where D is the smallest integer with sum_(d=1)^D(d+1)>=r-1. Thus m_r is the sum of those weights. Cauchy-Binet shows H_r is a polynomial supported in powers from m_r to D_r. For the upper bound, in every nonzero feature determinant there is an assignment of distinct monomials to rows l=1,...,r-1 with total degree at most l, because each centered coordinate vanishes at zero. Equality of total weight forces degree l in every row. Summing these leading terms gives coefficient of t^D_r equal to
```
prod_(l=1)^(r-1) (U'(x)·V'(y))^l/l!.
```
This is strictly positive whenever a=U'·V'>0.

At x=y=0, identical feature rows on the two sides give a Gram determinant, all coefficients nonnegative. It is positive for every t>0 because the pure first-coordinate powers z,z^2,...,z^(r-1) already have independent coefficient rows.

We also need the first possible coefficient to be strictly positive for the baseline f(s)=e^s-1-s. For the space of monomials in s and e^s, take all monomials of total degree less than D, and extend by enough degree-D monomials to obtain r functions. For each exponent j of e^s, select the polynomial factors s^i contiguously from i=0 upwards (the degree-D addition just adds the next power for that j). The r-by-r derivative matrix at zero has columns consisting of derivatives in lambda of the vector (1,lambda,...,lambda^(r-1)) evaluated at distinct integers j, with all orders 0,...,q_j for each selected exponent. Its invertibility follows from Hermite interpolation: a polynomial of degree <r having those zeros with total multiplicity r is zero. Changing variables from e^s to f(s)=e^s-1-s is an invertible affine polynomial-coordinate change, preserving degree filtrations. All lower-degree columns therefore remain independent and enough degree-D columns extend them to rank r. This proves there is a feature set of weight m_r with nonzero determinant (include constant 1, which has zero higher derivative entries). In the Gram expansion its square contributes a strictly positive coefficient. The argument only uses derivatives through order r-1; the appropriate Taylor truncation of f has the same property.

## 2. A top-row direction with a provably changing preferred parameter

Put k=n-1 >=4 and c_j=1/j! for 2<=j<=k-1. Define
```
f_mu(s)= sum_(j=2)^(k-1) c_j s^j + mu s^k.
```
All feature Taylor coefficient rows 1,...,k-1 are independent of mu, and the k-th row is q+mu v, where q is the row for mu=0 and v has a 1 only in the normal-coordinate monomial y. Indeed changing the coefficient of s^k in f can affect a monomial s^i f(s)^j at order k only for i=0,j=1. Use the same lower rows on both sides. Let A(t),N(t),C(t) be the central determinants formed with the last rows respectively (v,v), (q,v), (q,q) on the two sides. Multilinearity gives
```
H_n(0,0;t)=F(mu,nu;t)=C(t)+(mu+nu)N(t)+mu nu A(t).
```
Here A,C are sums of squares in their Cauchy-Binet expansion. A(t)>0 since the lower pure x^1,...,x^(k-1) and v's y column yield an invertible feature minor; C(t)>0 because the pure x^1,...,x^k do so. Cauchy-Schwarz in the weighted feature-subset expansion gives N(t)^2<=A(t)C(t). Also the diagonal F(mu,mu;t)>0 for every real mu and t>0. All polynomials are rational.

Crucial fact: xi(t)=N(t)/A(t) is nonconstant. To prove this without guessing its behavior near zero, let
```
D = 1+k(k-1)/2,  W = 1/prod_(l=1)^(k-1) l!.
```
Any feature set contributing to A or N must contain y, since its column-side last row is v. Delete that row and column. The surviving lower rows have a nonzero assignment of monomials x^i y^j to rows l with i+2j<=l, because f starts at degree two. Hence the total weight is at most D. Equality forces all remaining monomials x^l, l=1,...,k-1; the A coefficient is W, while N vanishes there because q is zero in every such column, including y.

At weight D-1, exactly one row l has assigned degree l-1. A pure x^(l-1) is already present (or constant if l=1); a y factor allows only x^(l-2)y, with l>=3 since y is already present. Thus the possible sets are precisely the pure powers with x^l replaced by x^(l-2)y, 3<=l<=k-1, plus y. Order columns by increasing pure-power row position, putting y last. The lower+v determinant equals c_2. The lower+q determinant equals -c_l c_(k-l+2): expand all the other pure columns, leaving rows l,k and the replacement column and y. Their 2-by-2 matrix has entries (c_2,c_l; c_(k-l+2),0). Factorial weights are positive. Therefore
```
A(t) = W t^D + lower terms,
N(t) = -W c_2 (sum_(l=3)^(k-1) l(l-1)c_l c_(k-l+2)) t^(D-1) + lower terms.
```
Every c_j used is strictly positive and the sum is nonempty for k>=4. This proves xi(t) tends to zero from below at infinity and is not constant.

## 3. Choose parameters with strict small-power leading coefficient and a negative middle jet

Let a0 and c0 be the orders of vanishing of A and C at zero. By Cauchy-Schwarz, ord N >= (a0+c0)/2. The Gram at mu=nu=1/k! is the baseline from Section 1, so min(a0,c0)=m_n.

If c0<a0, choose mu=R, nu=-R for sufficiently large rational R. F=C-R^2 A has strictly positive coefficient at t^m_n, independent of R, and is negative at t0=1 for large R.

If c0>=a0, then a0=m_n. Both xi=N/A and Q=C/A have finite limits xi0,Q0 at zero, with Q0>=xi0^2. Choose a positive rational t0 with xi(t0)!=xi0 (an integer t0 suffices, since a nonzero rational polynomial has finitely many zeros). Choose rational mu strictly between -xi0 and -xi(t0). Then mu+xi0 and mu+xi(t0) have opposite nonzero signs. Since
```
F(mu,nu;t)/A(t) = Q(t)+mu xi(t)+nu(mu+xi(t)),
```
taking rational nu with sufficiently large magnitude and the sign of mu+xi0 makes the limit at zero strictly positive and the value at t0 strictly negative. In either case the central t^m_n coefficient is strictly positive, and F(mu,nu;t0)<0. The central diagonals at mu and nu also have strictly positive first coefficients, by Cauchy-Schwarz applied to that individual feature weight. More precisely, the weight-m_n bilinear coefficient is the inner product of two finite feature-determinant vectors; positive cross inner product implies both squared norms positive. Its bilinearity in mu,nu then gives strictly positive coefficient uniformly for *every pair* alpha,beta in the closed interval with endpoints mu,nu: the four corner values are positive, and other values are convex combinations.

## 4. Rectangular finite matrices and uniform lower orders

Use U(x)=(x,f_mu(x)), V(y)=(y,f_beta(y)), where beta varies along the segment from mu to nu. At (0,0) every H_r for r<n is independent of beta and is a strictly positive Gram for t>0 with positive coefficients at both endpoint degrees m_r,D_r (Section 1). The coefficient functions depend continuously on x,y,beta. The normalized polynomial H_r/t^m_r/(1+t)^(D_r-m_r) extends continuously to t=0 and infinity, and has a positive minimum on the compactified axis at the center. Uniform continuity supplies a single sufficiently small rectangle on which these lower jets are positive for every t>0 throughout the parameter segment. For H_n, the first coefficient is uniformly positive at the center by Section 3 and the last is positive independently of beta; after shrinking the rectangle the same endpoint argument gives uniform positivity for all sufficiently small and sufficiently large t. At beta=mu, the entire normalized central polynomial is strictly positive, so another shrink gives positivity at all powers there. At beta=nu the central top jet is negative at t0.

Positive initial mixed Wronskians imply strict TP of the corresponding order on intervals: first apply the univariate initial-Wronskian determinant criterion to the y-functions partial_x^i K(x,y), then to the resulting x-functions K(x,y_j). The criterion follows by dividing by the positive first function, differentiating the remaining ratios, and inducting using consecutive row differences and multiple integrals over ordered disjoint intervals; the Wronskians of the derivative ratios are the next Wronskians divided by positive powers of the first function. Conversely a negative mixed jet implies negative evaluation determinants on sufficiently close increasing row and column nodes by the confluent Vandermonde limit.

Choose rational equally spaced n-point row and column sets sufficiently near zero so the top evaluation determinant is negative at beta=nu,t0. For the whole parameter segment, all lower minors are strictly positive at all powers, and full TP holds uniformly near zero and infinity. At beta=mu all powers are TP. The log matrix U_i·V_j is rank two, since both graph point arrays span dimension two; both curves are strictly convex for sufficiently small intervals (f''(0)=1), so ordered increment determinants are positive and adjacent log differences are inner products of consecutive increments. Their entries are positive and their 2-minors are products of positive increment determinants; rank two gives all higher minors zero. All these conditions persist along the segment. Choose a positive rational small or large base exponent at the negative-witness parameter to obtain a TP base with rational logs and an intermediate failure. This proves assertion 1.

## 5. Symmetric dimension n+1, with full small-power TP

The simple two-cluster argument would give 2n nodes and would not control the higher small-power minors. Instead use n+1 nodes s_i=h u_i, u_i=i/n, 0<=i<=n. Put B=nu-mu, S=sum_(i=0)^(n-1) u_i=(n-1)/2 and define a single polynomial graph
```
f_h(s)=sum_(j=2)^(k-1) c_j s^j + (mu-B S)s^k + (B/h)s^(k+1).
```
For a parameter family replace B by lambda B, 0<=lambda<=1. Although the coefficient of s^(k+1) scales as 1/h, on [0,h] every derivative of order <=k-1 converges uniformly to the corresponding baseline derivative at zero as h tends to zero, uniformly in lambda. Derivatives of order k are uniformly bounded. Consequently for every r<n all normalized lower-jet coefficients converge uniformly to the central Gram coefficients. By the same compactification as Section 4, every lower-order minor is strictly positive at every power for sufficiently small fixed h. Also f_h''>0 and the adjacent log-difference matrix has positive entries, strictly positive 2-minors, rank two and PSD. The principal minors of the exponential Gram matrix are strictly positive for every t>0: the feature expansion is a sum of Gram matrices, and the pure first-coordinate powers 0,...,r-1 on any r distinct nodes form a full-rank Vandermonde.

We analyze all n-minors using divided differences. For any increasing n-tuple R of these n+1 nodes, the usual triangular Newton row transform sends evaluation rows to successive divided differences of orders 0,...,k, and divides their determinant by the positive Vandermonde of the nodes. An identical column transform applies. For the normal-coordinate feature f_h the order-k divided difference is exactly
```
theta_R = mu + lambda B (sum_(i in R) u_i-S).
```
Indeed the order-k divided difference of s^k is 1 and that of s^(k+1) is the sum of its k+1 nodes (e.g. polynomial interpolation). For R the first n nodes theta_R=mu; for the last n nodes theta_R=mu+lambda B. All other theta_R lie in between. Lower divided differences converge to the baseline Taylor coefficients; the order-k difference of every feature other than f_h converges to its coefficient for the baseline truncated at k-1. To see the latter, substitute s=h u. Each term involving either top coefficient in f_h is O(h^k) uniformly at the fixed nodes, and multiplication by any other nonconstant coordinate adds at least one power of h. The divided difference of order l divides by h^l, with fixed node-dependent coefficients. Thus only the pure normal-coordinate feature retains that top parameter.

For fixed t, the n-minor divided by the product of the two Vandermondes tends to F(theta_R,theta_C;t). This follows from the feature expansion after both Newton transforms; terms of total feature degree >k vanish in the entrywise limit, since their summed tail is O(h^(2k+2)) at all nodes before transforms and the largest row/column scaling is h^(-2k). The finitely many retained terms converge by the preceding calculation. This also applies coefficientwise at any fixed t-degree, since the feature expansion for a coefficient is finite. In particular the coefficient of t^m_n in the normalized determinant converges to the strictly positive weight-m_n central bilinear coefficient from Section 3, uniformly over the finite tuple pairs and lambda in [0,1]. Every power below m_n vanishes *exactly*, by Cauchy-Binet and the feature-count lower bound even for evaluation matrices (no coalescence needed). Hence for small fixed rational h all n-minors have strictly positive first coefficient, uniformly along the parameter segment. At lambda=1, the first-n/last-n cross minor has negative determinant at t0 for sufficiently small h. At lambda=0 the single graph is the fixed f_mu, and the central n-jet is a positive Gram with positive first and last coefficients; compactification gives strict TP_n at every power on a sufficiently small interval.

All n+1 principal full determinants are strict for every t>0 by the Gram argument. Thus the symmetric matrix is fully TP for sufficiently small positive powers, has every positive power TP_(n-1), and at lambda=1 has an intermediate negative n-minor. Eventual full TP also holds uniformly: strict positivity of adjacent log differences makes the identity permutation the unique maximizer of the exponent sum of every ordered square minor, by swapping inversions, with a uniform positive gap over the compact parameter interval and finitely many minors. All lower determinants therefore eventually positive, even without the continuous jet argument. A rational base exponent in a good region gives a TP matrix with rational rank-two PSD log. This proves assertion 2 and controls full small-power TP in the minimal possible symmetric dimension for a nonprincipal obstruction of order n.

## 6. Tangencies and threshold consequences

In either compact family, the small-power leading terms and eventual positivity are uniform in the parameter. For the rectangle this follows from uniform endpoint jet positivity; for the symmetric case it follows from the finite-minor coefficients and uniform Monge gap. The set of parameters with strict TP at every positive power is open relative to the parameter interval: only a compact middle exponent interval requires a finite-minor continuity check. It includes the starting parameter and excludes the ending negative witness. At the endpoint of the component containing the start, every power is TN by continuity and at least one top-order determinant vanishes at a positive exponent. There are finitely many such zeros: each relevant determinant is a nonzero exponential polynomial, has no zeros near 0 or infinity, and is analytic. Let r be the largest zero. All-power TN boundary matrices are limits of ETP matrices in the same class, so the positive threshold r has maximal downward discontinuity. Scaling the log by r/T gives threshold T, with base matrix strict TP iff r/T is not one of its finitely many zeros. This yields every T in (0,1), and all but finitely many T>1, as stated. No TP base has threshold 1. An ETP base gives threshold 0. The family has not been proved to have a unique positive tangency at arbitrary n; the remaining exceptional ratios are explicitly left open.

## 7. Exact diagnostics and explicit symmetric dimension-six example

[Central feature checker](../sims/rank_two_allrank_agent24.py) computes A,N,C by exact rational polynomial determinants, checks the two leading-weight identities, verifies the baseline minimal coefficient and constructs rational mu,nu,t0 with all asserted central signs. PASS n=5,...,13 at author runtime. These are diagnostics, not the proof of all orders.

For n=5 the checker finds mu=2/45, nu=-32, t0=1. Set h=1/10^6, nodes i h/5 for i=0,...,5. The symmetric 6-by-6 logarithm is
```
L_ij=s_i s_j + f(s_i) f(s_j),
f(s)=s^2/2+s^3/6+(962/15)s^4 - (1442/(45h))s^5.
```
[Symmetric witness checker](../sims/rank_two_symmetric_witness_agent24.py) verifies uniform strict TP of every mixed jet through order four on [0,h]^2 by exact polynomial coefficient enclosure. Specifically, after compactifying by t^m_r for t<=1 and t^D_r for t>=1, the sum of absolute nonconstant spatial coefficients is less than the smaller positive endpoint coefficient; the constant spatial coefficients are nonnegative. Relative error bounds printed for orders 2,3,4 are <1.01e-12, <2.01e-6 and <.001268 respectively. All 36 order-five evaluation-minor leading coefficients are exactly positive using the minimal feature sets. The first-five/last-five determinant at t=1 is strictly negative by rational Taylor truncation of each exponential entry, exact determinant, and a rigorous Leibniz remainder bound; approximate value -5.047059529576e-132, only for readability. All principal determinants are SPD, proving the claimed full small-power TP and the intermediate obstruction in symmetric dimension six. The sample logarithm itself need not be TP at exponent one; select a sufficiently small positive rational base exponent or an eventually good one.

## Scope / priority

The source motivating the threshold programme is Fallat–Manjegani–Saeidi Dahaki, arXiv:2610.38757 (28 Oct 2026, [abstract](https://arxiv.org/abs/2610.38757)), which gives a recursive symmetric ETP test and order-five intermediate-power obstruction. The rank-two all-order construction here uses polynomial feature determinants and changing a single highest graph coefficient; it is not the ordinary rank-two Hankel power counterexample of Fallat–Johnson–Sokal (2017). A bounded external search on 5 Dec for rank-two logarithmic Hadamard power intermediate failures returned the motivating paper and standard TP preservers; it did not identify this restricted all-order and minimal symmetric-size statement. Full external priority is not certified, and independent nonauthor review of the constructive proof remains required. These are author-level companion results; no original verified problem-count increment.
