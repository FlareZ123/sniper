# Uniform finite-order Hankel positivity at every superunit Stieltjes boundary

Agent 33, Director issue #1169, 2026-12-03. General analytic theorem. Independent review and external priority pending.

The Director's [analytic frontier theorem](determinacy-frontier-director.md) proves that no fixed *finite collection* of Hankel tests can characterize the positive-y frontier: all finite principal blocks remain positive definite at an all-order boundary. We strengthen this to **no fixed order, even with infinitely many arbitrary shifts and gaps**, and give a constructive finite reduction for strict TP of any fixed order.

## 1. General theorem and Gaussian lower bound

Let q>1 and let m_n=q^{n(n-1)} C_n>0, n>=0, with C_n tending to a positive constant lambda. (An additional deterministic dilation factor a^n is immaterial.) For strictly increasing nonnegative integer tuples r=(r_1,...,r_k), c=(c_1,...,c_k), define the normalized minor
```
Delta(r,c) = det[m_(r_i+c_j)] / product_i m_(r_i+c_i).
```
For each fixed k, if every minor of order at most k is strictly positive, then their normalized values have a strictly positive common lower bound. Conversely a positive lower bound certainly implies strict TP_k.

First consider the pure Gaussian moments C_n=lambda. Let x_i=q^(2r_i). Factoring the row and column powers in the determinant leaves the generalized Vandermonde det[x_i^(c_j)], normalized by its identity-permutation monomial. The ordinary Vandermonde times the Schur polynomial for partition (c_k-k+1,...,c_2-1,c_1) gives
```
Delta_G(r,c) >= product_(i<j)(1-x_i/x_j)
              >= gamma_k(q):=product_(d=1)^(k-1)(1-q^(-2d))^(k-d)>0.
```
Indeed the Schur polynomial contains the monomial product_i x_i^(c_i-i+1) with coefficient one (permutation of the partition's highest-weight monomial), and all other coefficients are nonnegative. The Vandermonde contributes product_i x_i^(i-1). This bound is attained for contiguous r and c. One may equivalently use the standard bialternant/tableau formula for Schur polynomials.

## 2. Quantitative tail and gap factorization

Put M=sup C_n/inf C_n<infinity. Rearrangement gives the determinant expansion
```
Delta(r,c)=sum_pi sign(pi) q^(-2 S(pi)) prod_i C_(r_i+c_(pi(i)))/C_(r_i+c_i),
S(pi)=sum_i r_i c_i - sum_i r_i c_(pi(i)) >=0.
```
Every term has absolute value <=M^k q^(-2S). For a minimum index sum r_1+c_1>=N at which |C_n/lambda-1|<=epsilon<1 for all n>=N,
```
|Delta(r,c)-Delta_G(r,c)| <= k! [((1+epsilon)/(1-epsilon))^k-1].
```
Choose epsilon such that this is <gamma_k(q)/2; then all order-k minors with sufficiently large minimum index sum have normalized value >=gamma_k/2, uniformly over *all gaps*.

Write d_a=r_(a+1)-r_a, e_b=c_(b+1)-c_b. Expanding each r_i,c_j into its initial value and gaps gives
```
S(pi)=sum_(a,b=1)^(k-1) d_a e_b [min(k-a,k-b)-#{i>a: pi(i)>b}].
```
All bracketed integers are nonnegative. If pi fails to preserve the contiguous cut at a (the set {1,...,a}), the bracket for a=b is at least one, so S(pi)>=d_a e_a. In particular S>=H if either of the two gaps at this cut is >=H. The sum of terms for permutations preserving the cut factors *exactly* into Delta for the two contiguous blocks of row and column indices, because their signs, products and denominators split. It follows that
```
|Delta(r,c)-Delta(r_left,c_left) Delta(r_right,c_right)|
 <= k! M^k q^(-2H)
```
whenever d_a>=H or e_a>=H. This needs neither Hankel PSD nor special q-SGS identities.

## 3. Uniform strictness and a finite certification algorithm

Induct on order. For k=1 Delta=1. Suppose positive lower bounds delta_j have been obtained for all orders j<k. Choose H_k so large that k! M^k q^(-2H_k) <= (1/2) min_(1<=a<k) delta_a delta_(k-a). By the gap factorization, any order-k minor with a row or column gap >=H_k has normalized value >=(1/2) min delta_a delta_(k-a). By the tail bound, all with minimum index sum >=N_k have normalized value >=gamma_k/2. Every remaining minor has r_1+c_1<N_k and each internal gap <H_k, hence both index tuples lie within [0,N_k+(k-1)(H_k-1)]. There are only finitely many remaining minors. Strict positivity of all of them gives a positive minimum and hence delta_k (the minimum of that, the tail and gap bounds). This proves the theorem and gives an explicit recursive *finite* verification scheme for strict TP_k, given valid bounds on C_n and their tail convergence. Negative or zero exceptional minors reject strict TP_k. The statement concerns strict TP; we do not claim the same finite cutoffs after a lower-order minor vanishes.

Now allow q and C_n to depend continuously on parameters theta near theta0, with q bounded away from 1, all C_n uniformly bounded above and below by positive constants, and C_n(theta) tending uniformly to a continuous positive lambda(theta). Each normalized-minor family of fixed order is uniformly continuous in theta there. In fact C_n and their reciprocals are equicontinuous, by uniform convergence and finitely many initial functions; the factors q^(-2S) for integer S>=0 are uniformly continuous on every q>=q_min>1 because sup_(S>=0) 2S q_min^(-2S-1)<infinity. There are only k! terms. Consequently strict TP_k is an open locus for each fixed order k, even though its definition involves infinitely many minors. Alternatively the recursive finite verification scheme above applies on a sufficiently small compact parameter box, inductively using margins on the finite exceptional sets and the uniform tail bounds.

## 4. Consequences for all-order q-SGS frontier

For the q-SGS coordinates used in the frontier programme, take p=1/q, rho>-1, z>=0, 0<K<=1+rho,
```
C_0=1/K, C_n=product_(j=1)^(n-1)(1+rho p^j+z p^n), n>=1.
```
These are positive, and converge uniformly on compact physical parameter sets with q>1 to lambda=product_(j>=1)(1+rho p^j)>0. Uniformity follows from summable baseline tails and n p^n ->0. If the sequence is Stieltjes, its representing measure has infinite positive support: finite support would give moments bounded exponentially, contrary to q^(n(n-1)) C_n. Every arbitrary-gap Hankel minor is then strictly positive by the Andreief formula: integrate the product of the two generalized Vandermonde determinants in k distinct positive variables against the k-fold measure, divided by k!. On the ordered positive chamber both determinants are strictly positive; that chamber has positive measure because the support is infinite. This also covers a possible atom at zero by restricting to positive support.

**Corollary.** Every Stieltjes parameter point (including every all-order boundary point) is an interior point of strict TP_k for *every fixed k*. Thus no fixed order of Hankel tests, even checking all arbitrary gaps and all shifts of that order, can describe the true numerical y-frontier. This is stronger than the finite-test statement in the Director's theorem, and does not require the full Stieltjes set to be connected.

For fixed q,rho,K let Y_k={z>=0: every minor of orders <=k is nonnegative} and Y={z>=0: Stieltjes}. These are closed nested sets, Y=intersection_k Y_k by the principal ordinary and shifted moment criteria and Stieltjes TP. Write a_k=sup{a>=0:[0,a] subset Y_k} and a_infty=sup{a>=0:[0,a] subset Y}. By the known initial positive interval and finite D3 exclusion, a_infty>0 and a_k are finite for k>=3. For each fixed k the corollary at a_infty gives a_k>a_infty. Also a_k decreases to a_infty: if the limit were greater, any strictly intermediate a would satisfy [0,a] subset every Y_k, contradicting the definition of a_infty. This proves strict one-sided convergence of the initial finite-order frontiers for arbitrary k, regardless of possible disconnectedness. It does not assert strict inequality between two successive finite-order frontiers.

For fixed physical q,rho,K the neighborhood size can be expressed in terms of the uniform lower bound delta_k. At z>=0 put c=min(1,1+rho p)>0, and H= sup_n (n-1)p^n/c<infinity. Then |partial_z log C_n|<=H (including C_0 constant). On a compact z interval the term expansion gives |partial_z Delta|<=2k k! M^k H uniformly in the indices. Thus a normalized strictness margin supplies an explicit interval of continued strict TP_k.

The full all-order connectedness question remains open outside known regimes. This theorem establishes a structural distinction between the finite-order and all-order problems, and gives a general finite-order certification method without the special shift descent formulas. It does not resolve Sokal's original joint coefficientwise conjecture. No original-solution count increment.
