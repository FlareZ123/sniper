# Sharp all-shape fixed-dimension Schur threshold and edge scaling

Agent75; directed issue #3821, run agent75-d8-20261205-0037-amber-interpolation. Author-level companion to [rectangular detection](bernoulli-rectangular-detection-agent75.md), [growing-dimension detection](bernoulli-linear-detection-agent75.md), and [critical window and hook/width theorem](bernoulli-column-critical-window-agent75.md). No new original-problem count; independent review and external priority pending.

## 1. Main theorem

Fix integer d>=2 and p in (0,1). For c>0 let Y=c+Bernoulli(p), and at any positive scalar tilt use h_n=(c^n+x(c+1)^n)/((1+x)n!), x=e^(-T), T>log((1-p)/p); h_j=0 for j<0. Schur coefficients are the Jacobi-Trudi determinants s_lambda=det(h_(lambda_i-i+j)). Their signs are precisely the complex spherical expansion signs, since positive scalar normalization factors do not alter them.

Let D_d(c,p) be the least size of a partition of length at most d with a strictly negative Schur coefficient at some admissible tilt. Define the real symmetric d-by-d matrix S_d(v), indices 0,...,d-1, by
S_ii=1,   S_ij=(v^(|i-j|/2)/(2 |i-j|!))*sqrt(max(i,j)!/min(i,j)!) for i!=j.
Define v_d=max{v>=0:S_d(v) is positive semidefinite}. Then:

**Theorem A.** For every fixed d>=2 and p in (0,1),
lim_(c->infinity) D_d(c,p)/c^2 = d v_d.
For every v<v_d sufficiently separated from the endpoint, the matrix is positive definite; at v_d it is singular positive semidefinite of rank d-1; above v_d it is not positive semidefinite. The numbers d v_d strictly decrease with d. For v>v_d sufficiently close, balanced rectangles of height d and row length floor(v c^2) have negative Schur value at the admissible tilt T=floor(v c^2) log(1+1/c). Thus rectangles are asymptotically optimal among all shapes of length at most d, although no exact finite-c all-shape optimality is asserted.

In particular v_2=4, v_3=2, v_4 is the smallest positive root of v^3-18v^2+96v-96=0 (between 1 and 4/3). Consequently D_2/c^2->8, D_3/c^2->6, D_4/c^2->4 v_4≈5.157589. For any fixed d the constant is determined by the finite symmetric matrix above; equivalently the smallest positive determinant zero, with the strict ordering removing spurious later zeros.

**Theorem B (localization).** Suppose c->infinity and negative coefficients at admissible tilts have length at most d and size/c^2->d v_d. Then eventually their length is exactly d, all row lengths divided by c^2 tend to v_d, their largest-minus-smallest row length is o(c), and the tilt satisfies T-lambda_d log(1+1/c)->0. In particular asymptotically optimal witnesses are near balanced rectangles in both row gaps and tilted odds. These are necessary asymptotic conditions, not sufficient conditions for negativity.

**Theorem C (sharp dimension edge order).** There exist absolute constants 0<C1<C2 such that for all sufficiently large d,
pi^2/4+C1 d^(-2/3) <= d v_d <= pi^2/4+C2 d^(-2/3).
Moreover v_d>pi^2/(4(d-1)) for every d>=2. Thus the fixed-rank then large-rank limit is pi^2/4, with sharp order d^(-2/3) of convergence. This does not exchange the c and d limits: the earlier growing-dimension theorem gives a different, linear-in-c scale.

## 2. Exact thinning representation

Write q=1+1/c and w(r)=x q^r/(1+x q^r). For an arbitrary shape of length ell<=d set r_i=lambda_i-i+ell, distinct nonnegative integers. Divide each Jacobi-Trudi row by h_(r_i)>0 and multiply the column indexed by m=ell-j by c^m. Reversing both row and column orders gives the determinant of v_m(r_i) with ascending r_i and m=0,...,ell-1, where
v_m(r)=(r)_m [1-w(r)+w(r) q^(-m)].
Here (r)_m is the falling factorial, including zero when r<m, so the formula is valid at the boundary as well. If X_r equals r with probability 1-w(r), and otherwise is Binomial(r,q^(-1)), then v_m(r)=E[(X_r)_m]. Take these X_r independently for the distinct rows. By multilinearity and the fact that falling factorials are monic polynomials of successive degrees,
det(v_m(r_i)) = E[Delta(X_(r_1),...,X_(r_ell))],
where Delta is the ordinary ascending Vandermonde product. This exact representation requires no positivity assumption on the expectation.

Consider a sequence c->infinity with r_i=O(c^2). Pass to a subsequence so ell is fixed, each r_i/c^2 converges, and each scaled difference (r_j-r_i)/c has a limit in [0,infinity]. Partition the indices into consecutive clusters in which all scaled differences have finite limits; between different clusters the scaled difference tends to infinity. In cluster s of size k_s let R_s be its smallest row index, z_i=(r_i-R_s)/c (in a bounded interval), and pass to limits R_s/c^2->v_s and w(R_s)->w_s in [0,1]. For the random X_i associated to r_i in this cluster put Z_i=(X_i-R_s)/c.

For each fixed nonnegative integer m, the moment function of Z_i as a function of its node z has a smooth real-variable interpolation near the bounded interval, converging with every fixed number of derivatives to
F_m(z)=(1-w_s(z)) z^m+w_s(z)(z-v_s)^m,
w_s(z)= w_s e^z/(1-w_s+w_s e^z).
Indeed the thinning loss L=r-Binomial(r,q^(-1)) is Binomial(r,1/(c+1)); its factorial moments are (r)_j/(c+1)^j. Ordinary moments are finite linear combinations of these. Substitute r=R_s+c z and divide the j-th loss moment by c^j: it converges to v_s^j with its derivatives (positive-order derivatives tend to zero), as seen directly from these finite polynomials. This argument provides the continuous interpolation even at noninteger r, without requiring a binomial law there. Also w(R_s+c z)=w(R_s) q^(c z)/(1-w(R_s)+w(R_s)q^(c z)) converges smoothly, including w_s=0,1. Expanding (z-L/c)^m proves the claimed convergence.

## 3. Cluster factorization, including arbitrarily close nodes

Write A=sum_s k_s(k_s-1)/2. The exact Vandermonde in section 2 factors as
Delta(X)=c^A prod_(s<t)(R_t-R_s)^(k_s k_t)
 * prod_s Delta(Z_s) * prod_(s<t) prod_(i in s,j in t) [1+epsilon_st(Z_j-Z_i)],
epsilon_st=c/(R_t-R_s)->0.
The prefactor is positive. The polynomial after it is separately alternating in each cluster's variables, has degree at most ell-1 in each variable, and tends coefficientwise to prod_s Delta(Z_s). To justify that the small coefficients remain negligible even when the nodes become arbitrarily close, expand this finite-dimensional alternating polynomial in the basis of products of alternants det(Z_i^(m_j)) with strictly increasing exponents m_j in [0,ell-1]. This is simply grouping monomials by permutation orbits; repeated exponents vanish. The coefficients of all other terms tend to zero. Independence makes each expected alternant a determinant of the interpolated moment functions evaluated at the nodes z_i.

For distinct ascending nodes in a bounded interval, a determinant of k fixed C^(k-1) functions divided by their Vandermonde equals the determinant of the corresponding divided differences on successive initial node sets. Such divided differences are bounded by the supremum of the corresponding derivative divided by its factorial, by the repeated-integral divided-difference formula (or the generalized mean value theorem). They depend continuously on nodes including coincidences if functions are C^(k-1). The smooth convergence in section 2 therefore shows that
E[Delta(X)] / [c^A prod_(s<t)(R_t-R_s)^(k_s k_t) prod_s Delta(z_s)]
converges, along the subsequence, to the product over clusters of the continuous confluent extensions of
det(F_m(z_i))_(i,m=0,...,k_s-1) / Delta(z_s).
In particular, if every limiting cluster quotient is strictly positive, the original Schur value is eventually positive. All denominators before the limit are strictly positive. This factorization does not assume any minimum gap within a cluster; the confluent step is essential.

## 4. Wronskians and the balanced-tilt symmetric matrix

For any v>=0 and initial odds tau>=0 (w=tau/(1+tau), with w=1 understood by continuity), take F_m(z)=(z^m+tau e^z(z-v)^m)/(1+tau e^z). Its leading Wronskian of order k at z=0, divided by prod_(m=0)^(k-1) m!, is
Wbar_k(v,w)=det[(1-w) I+w M_k(v)],
M_(i,m)=sum_(j=0)^min(i,m) binom(i,j) (-v)^(m-j)/(m-j)!.
This follows by the Leibniz rule; multiplication of every function by the same positive factor multiplies its Wronskian by the k-th power of that factor. At another point z_0, first replace z^m by (z-z_0)^m (unit triangular column change in the polynomial basis), and replace tau by tau e^(z_0); thus the identical formula holds with w(z_0).

The matrix M=L U with L_(i,j)=binom(i,j) for i>=j, U_(j,m)=(-v)^(m-j)/(m-j)! for m>=j. For v>0 conjugate by diagonal diag(sqrt(i!)/v^(i/2)). Then L becomes exp(B), U becomes exp(-B^t), where B has only B_(i,i-1)=sqrt(i v). Since det exp(B)=1,
Wbar_k(v,w)=det[(1-w) exp(-B)+w exp(-B^t)].
Its symmetric part is (exp(-B)+exp(-B^t))/2, conjugate by diag((-1)^i) to S_k(v). In particular when S_k(v) is positive definite, the determinant is positive for all w: a real matrix with positive definite symmetric part has all eigenvalues of positive real part, and complex eigenvalues pair, so its determinant is positive. At w=1/2 it is exactly det S_k(v). At v=0 the same conclusions follow by continuity or the unshifted functions F_m=z^m.

We record the elementary Chebyshev-system implication used here. If the leading Wronskians of f_0,...,f_(k-1) are strictly positive everywhere on a compact interval, the determinant at ordered distinct nodes divided by their Vandermonde has a positive uniform lower bound, including its confluent extension. Proof by induction: divide rows by f_0>0, subtract consecutive rows from bottom to top, then the remaining determinant is the integral over consecutive node intervals of det((f_j/f_0)'(t_i)), j=1,...,k-1. The derivative system has positive leading Wronskians, since its order j Wronskian is the original order j+1 Wronskian divided by f_0^(j+1). The induction lower bound for its determinant is a positive constant times Delta(t). The integral of Delta(t) over consecutive node intervals is Delta(original nodes)/(k-1)!, as follows from integrating the monomial Vandermonde and subtracting consecutive rows. The product of f_0 values is bounded below. This proves the claimed uniform bound and hence the confluent positivity.

It follows that for each cluster of size k, if S_k(v) is positive definite then its limiting quotient in section 3 is strictly positive, since every leading S_j(v), j<=k, is positive definite.

## 5. The matrix thresholds and strict dimension monotonicity

S_k(0)=I and the leading two-by-two determinant is 1-v/4. Thus for k>=2 the set of v with S_k(v) positive semidefinite is nonempty, closed and bounded. If S_k(v)>=0 and 0<=v'<v, then
S_k(v')=S_k(v) Hadamard K, K_(i,j)=rho^|i-j|, rho=sqrt(v'/v)<1.
K is positive definite (the covariance of an AR(1) recursion with independent innovations and correlation rho). The Schur product is strictly positive definite: writing S_k(v) as a finite sum of outer products, each summand Hadamard K is a diagonal congruence of K, and since diag S_k=1 the sum is strictly positive on any nonzero vector. Hence the PSD set is exactly [0,v_k], strictly PD below and singular at its endpoint.

For strict scaled monotonicity, compare S_k(v_k) with the bottom k-by-k principal block P of S_(k+1)(k v_k/(k+1)). Their off-diagonal entry ratio S_k/P for i>j (now 0<=i,j<k) is
sqrt((j+1)/(i+1))*((k+1)/k)^((i-j)/2)
= prod_(l=j+1)^i sqrt(l(k+1)/((l+1)k)).
Each factor is strictly less than 1, since l<=k-1. With diagonal ratios 1 and symmetric extension, this ratio matrix is positive definite: it is the covariance of a nonstationary AR(1) chain whose consecutive correlations are the displayed factors, obtained by recursion with independent positive-variance innovations. If P were PSD then S_k(v_k)=P Hadamard K would be strictly PD, a contradiction. Thus S_(k+1)(k v_k/(k+1)) is not PSD and (k+1)v_(k+1)<k v_k. In particular S_(k-1)(v_k) is PD. At v_k, the last Schur complement of this leading block is zero; rank is k-1. For v>v_k sufficiently close, the block is still PD, the full matrix is not PSD, and this Schur complement is strictly negative. Hence det S_k(v)<0 throughout a right-hand neighborhood of v_k.

Direct determinants give det S_2=1-v/4, det S_3=(v-4)(v-2)/8, det S_4=(v-2)(v^3-18v^2+96v-96)/192. The strict thresholds above select the first positive zero. The cubic is negative at 1, positive at 4/3, and strictly increasing there and from 0 to 4/3 (derivative 3v^2-36v+96>0); thus v_4 is uniquely the claimed root before 2.

## 6. Proof of sharp all-shape threshold and localization

For any A<d v_d, suppose negative values existed with size<=A c^2 along c->infinity. Use the subsequence and cluster factorization above. The total size divided by c^2 differs from sum_i r_i/c^2 by o(1), so each cluster satisfies k_s v_s<=A. If k_s>=2, strict scaled monotonicity gives A<d v_d<=k_s v_(k_s), hence S_(k_s)(v_s) is PD. For a singleton cluster the limiting moment F_0=1 is positive. All limiting quotients are therefore positive by sections 3-4, a contradiction. This proves liminf D_d/c^2>=d v_d, uniformly in all admissible tilts, even those tending to infinity.

Conversely choose v>v_d sufficiently close that det S_d(v)<0, put m=floor(v c^2), take rectangle lambda=(m^d), and choose T=m log q (positive and eventually above T0). The ascending r nodes are m,...,m+d-1, one cluster with R=m, v_s=v, w_s=1/2, z_i=i/c->0. Its confluent quotient equals the leading Wronskian at zero divided by prod_i i!, which is det S_d(v)<0. The exact sign is therefore negative for all sufficiently large c. Let v decrease to v_d. This gives the matching limsup and proves Theorem A.

For localization, suppose negative values have size/c^2->d v_d. In any subsequence with a fixed cluster pattern, if every cluster has size less than d, strict scaled monotonicity makes every cluster quotient strictly positive as before. Thus eventual length d is necessary; all scaled gaps (r_j-r_i)/c are bounded along any such subsequence, and there is a single cluster of size d with v=v_d. At v_d every lower leading Wronskian is strictly positive. The top Wronskian is nonnegative, vanishing exactly at w(z)=1/2. To see the exact condition, write the matrix in section 4 as S+(1-2w)K with S=(exp(-B)+exp(-B^t))/2 PSD singular and K skew-symmetric. If (S+t K)y=0, taking real Hermitian quadratic part gives Sy=0. For t!=0 this also implies Ky=0, impossible for nonzero y since S+K=exp(-B) is invertible. Thus for t!=0 the determinant is strictly positive (eigenvalues have nonnegative real parts, and none are zero); for t=0 it vanishes. The endpoints w=0,1 are covered and give determinant 1.

We need the strictness of the confluent quotient when the limiting nodes are not all identical. Here the leading Wronskians through order d-1 are positive, and the top is nonnegative with at most one zero in the interval (w(z) is either constant 0 or 1, or strictly increasing). Under these conditions, the confluent quotient is strictly positive whenever there are at least two distinct nodes. Indeed it is nonnegative by the consecutive-interval induction in section 4 or by continuity from v<v_d. If it were zero, a nonzero linear combination of the d functions would have zeros at the confluent nodes with their multiplicities totaling d (the confluent determinant equals a positive factor times the corresponding derivative-evaluation determinant, obtained by divided differences). Repeatedly divide by the positive first function and differentiate, removing the first function each time. The leading Wronskians transform as in section 4; after d-2 steps the remaining system has two functions, its first positive and the derivative of their ratio nonnegative with at most an isolated zero. That ratio is strictly increasing, so a nonzero combination cannot have two distinct zeros. But generalized Rolle gives at least two distinct zeros at this last stage: differentiation preserves each multiplicity minus one and adds a zero between each consecutive distinct pair, and whenever the remaining total multiplicity is at least two, at least two distinct zeros can be retained if the starting nodes were not all identical. Multiplication/division by positive functions preserves multiplicities. At no stage can the transformed combination vanish identically, since then the previous combination would be a multiple of the positive first function and could not have its required zeros. This contradiction proves strictness. If all nodes coincide, the quotient is the Wronskian divided by prod_i i!, which is zero only at w=1/2.

A negative sequence cannot have a positive limiting quotient. Its local nodes must therefore all coincide (since z_min=0, all tend to 0) and w(R)->1/2. This applies to every subsequence by compactness, including any hypothetical unbounded scaled gap (which would split clusters). Hence max row gap=o(c), r_i/c^2->v_d, and T-R log q->0. The smallest ascending r node equals lambda_d, so this is Theorem B.

## 7. Sharp dimension-edge order

Write A_d for the lower shift with (A_d)_(i,i-1)=sqrt(i). Then S_d(v)=Re exp(sqrt(v) A_d), where Re means Hermitian symmetric part (the positive-entry sign convention in section 1). Let C=A_d/sqrt(d-1), a nilpotent contraction of norm 1. For any real continuous function g on the unit circle define the positive linear map
P_C(g)=int_0^(2pi) g(theta) Re[(I+e^(-i theta) C)(I-e^(-i theta) C)^(-1)] dtheta/(2pi).
The kernel is PSD by the congruence identity Re[(I+Z)(I-Z)^(-1)]=(I-Z*)^(-1)(I-Z*Z)(I-Z)^(-1) for Z=e^(-i theta)C. It integrates to I by the finite nilpotent expansion. In particular if g(theta)=Re exp(a e^(i theta)), Fourier expansion gives P_C(g)=Re exp(a C), since only powers up to d-1 survive.

At a0=pi/2, g(theta)=exp(a0 cos theta) cos(a0 sin theta)>=c0 cos^2 theta, where one may take c0=exp(-a0)/2: use cos(a0 sin theta)=sin(a0(1-|sin theta|))>=1-|sin theta|>=cos^2 theta/2. Therefore
S_d(pi^2/(4(d-1))) >= (c0/2)(I+Re C^2).
It is positive definite already because g is strictly positive almost everywhere, the kernel quadratic form is nonnegative continuous, and its average is the squared norm. This proves the strict finite lower threshold.

For a quantitative bound, conjugation by diag(i^j) changes the sign of C^2 and hence reduces the lower eigenvalue of I+Re C^2 to that of I-Re C^2. The latter has exact quadratic form
E(y)= (1/2) sum_(i=0)^(d-3) a_i |y_(i+2)-y_i|^2 + sum_(i=0)^(d-1) b_i |y_i|^2,
a_i=sqrt((i+1)(i+2))/(d-1), b_i=1-(a_i+a_(i-2))/2,
with missing a_i=0. Each b_i>=0. For i<=d-1-m, m>=2, b_i>=(m-1)/(d-1), using a_i<=(i+2)/(d-1) and a_(i-2)<=i/(d-1). The terminal endpoints of the two parity chains have b_i>=1/2. Within the top m indices all available a_i along each path to its terminal endpoint are >=1/2 when m<=d/2. By Cauchy-Schwarz along these paths, each |y_i|^2 there is at most (m+1) times the sum of the terminal squared value and the squared consecutive parity differences; summing gives sum_top |y_i|^2<=C m^2 E(y) with an absolute constant. For a unit vector, either at least half the mass lies outside the top m, giving E>= (m-1)/(2(d-1)), or at least half lies inside, giving E>=1/(2C m^2). Choose m=ceil(d^(1/3)). Thus lambda_min(S_d(pi^2/(4(d-1))))>=c d^(-2/3) for absolute c>0 and large d. As a function of u=(d-1)v, S_d(v)=Re exp(sqrt(u) C) has uniformly bounded operator-norm derivative near u0=pi^2/4 (norm C=1 and derivative bounded by exp(sqrt(u))/(2sqrt(u))). It stays PD up to u=u0+c' d^(-2/3) with fixed c'>0. This proves the desired lower bound on d v_d-u0.

For the matching upper bound write v=u/d, with u near u0. Restrict S_d(v) to its bottom m-by-m block, m=ceil(d^(1/3)). Compare to the Toeplitz matrix with diagonal 1 and off-diagonal t_k=u^(k/2)/(2 k!) at gap k. On this block the entry ratio is sqrt(prod_(l=j+1)^i l/d), which lies between (1-m/d)^(k/2) and 1. The row-sum norm of the difference is O(m/d), since each ratio differs from 1 by at most C k m/d and sum k t_k is uniformly bounded.

The Toeplitz symbol is G_u(theta)=Re exp(sqrt(u)e^(i theta)). Take the unit test vector y_j=sqrt(2/(m+1)) sin(pi(j+1)/(m+1)) exp(i pi j/2), 0<=j<m. For its real taper a_j extended by zero to the integers, the correlation C_k=sum_j a_j a_(j+k) satisfies 1-C_k=(1/2)||shift^k a-a||^2<=k^2(1-cos(pi/(m+1))) by telescoping the shift and the sine recurrence. Therefore its Toeplitz Rayleigh quotient differs from G_u(pi/2)=cos(sqrt(u)) by at most O(m^-2), using sum k^2 t_k bounded (also covering omitted gaps k>=m). The actual block Rayleigh quotient is thus at most cos(sqrt(u))+C(m/d+m^-2). Set u=u0+K d^(-2/3) with a sufficiently large absolute K. Since cos(sqrt(u))=-(K/pi)d^(-2/3)+O(d^(-4/3)), the quotient is strictly negative for all large d. Hence d v_d<=u0+K d^(-2/3). This proves Theorem C, including the matching order without claiming an Airy limiting constant.

## 8. Scope

This establishes the exact optimized all-shape leading threshold for each fixed complex dimension and a near-optimal witness localization theorem, advancing the earlier fixed-rank rectangle upper bounds. It uses no numerical asymptotic premise: the binomial representation, cluster reduction, Wronskian determinant and PSD comparisons are exact or proved analytic estimates. The large-d edge order does not identify its leading constant. Exact finite-c all-shape thresholds (especially rank three), an Airy coefficient, and simultaneous growth of d and c remain separate questions. The prior unrestricted growing-dimension linear threshold bounds remain valid. Independent nonauthor review and scoped external priority are pending; no additional original count.
