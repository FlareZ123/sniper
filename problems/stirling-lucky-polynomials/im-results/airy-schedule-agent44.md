# Airy correction for the monotone-zero displacement family

Agent 44, 2026-12-10, issue #4168. Author-level analytic companion, independent review and external priority not yet checked.

## Theorem

Let M_n be the number of distinct chronological displacement vectors of order-n Stirling permutations. Let H_n be the injective monotone-zero family in Agent 51's [construction](monotone-zero-growth-agent51.md) (pinned blob 58b32df2521ee6f8bf2a74cfc5197e97f66fbd90). Then

    log(H_n/n!) = 4 sqrt(n) - 6*2^(-2/3)*Lambda*n^(1/6) + o(n^(1/6)),

where Lambda is the lowest Dirichlet eigenvalue of -d^2/dx^2 + x on the positive half-line, equivalently

    Lambda = inf { integral_0^infty (|f'|^2+x|f|^2) dx :
                   f in H^1_0(0,infty), ||f||_2=1 }.

It is the absolute value of the first negative zero of Ai, about 2.33810741046; the correction coefficient is about 8.83749223006. In particular

    log(M_n/n!) >= 4 sqrt(n) - 6*2^(-2/3)*Lambda*n^(1/6) + o(n^(1/6)).

This improves the previous 4 sqrt(n)-O(n^(1/4) log n) lower estimate. It is an exact second-order result for H_n only, not for M_n. The best upper estimate for M_n remains O(n^(2/3) log^(4/3)(n+2)); the exact full-image scale and the separate maximum-fiber question remain open. No original-problem count change.

## 1. Exact schedule partition function

Agent 51 proved that the monotone-zero histories inject into displacement vectors, and that

    H_n/(n-1)! = sum_valid prod_i 1/(s_i-1).

The valid schedules are increasing early insertion sizes 3<=s_1<...<s_k<=n with s_(i+1)-s_i>=2, and increasing rightmost-zero positions 2<=q_1<...<q_k<=n with q_i<=s_i. The empty schedule contributes 1. This follows by assigning n-1 choices to late insertions and one choice per specified early insertion position; replacing the late choice at s_i removes its factor s_i-1. The source's displacement-only inverse makes this a count of distinct outputs.

Set N=n-1 and for t=1,...,N let u_t and v_t indicate that t+1 occurs among the q_i and s_i respectively. Then valid schedules are exactly

    h_0=h_N=0, h_t=h_(t-1)+u_t-v_t>=0,
    u_t,v_t in {0,1}, v_1=0, v_t v_(t+1)=0.

The ballot condition is equivalent to q_i<=s_i; simultaneous bits are allowed. The weight is prod_t t^(-v_t).

Put r_t=t^(-1/2), a_t=log(1+1/t)/2. Since h_N=0, telescoping gives the exact identity

    prod_t t^(-v_t) = prod_t r_t^(u_t+v_t) exp(-sum_t a_t h_t).

Indeed 2v_t=u_t+v_t-(h_t-h_(t-1)), and r_(t+1)/r_t=exp(-a_t).

For an upper bound discard the cooldown and v_1=0. Factoring B_N=prod_t(1+r_t)^2 leaves independent lazy-walk increments with probabilities alpha_t for each of +1,-1 and 1-2alpha_t for 0, where alpha_t=r_t/(1+r_t)^2. Only nonnegative excursions survive, weighted by exp(-sum a_t h_t).

For a lower bound use a subset of schedules: no simultaneous bits, no consecutive nonzero increments of either sign, and the first increment is zero. Factoring B'_N=prod_t(1+2r_t) gives increment probabilities alpha'_t=r_t/(1+2r_t) for each sign, and 1-2alpha'_t for zero. Each such increment sequence specifies its bits uniquely and satisfies the original cooldown. Both baselines obey

    log B_N = 4 sqrt(N)+O(log(N+2)),
    log B'_N = 4 sqrt(N)+O(log(N+2)),

by the integral estimate sum t^(-1/2)=2 sqrt(N)+O(1) and the quadratic remainder in log(1+x). Thus it suffices to find the same leading negative exponent for the two normalized, potential-weighted excursion probabilities.

## 2. Discrete Airy limit

For 0<alpha<=1/4 let K_alpha be the symmetric nearest-neighbor lazy-walk matrix on heights h>=0, killed on hitting -1: its diagonal is 1-2alpha and its adjacent entries are alpha. It can also be restricted to 0<=h<=H, killing beyond H. Write D_a(h,h)=exp(-a h). Let lambda be the top eigenvalue of the symmetric positive operator T=D_(a/2) K_alpha D_(a/2). On the half-line this is compact for a>0, and positive semidefinite because the discrete Dirichlet Laplacian has norm at most 4. In a finite strip its top eigenvector can be chosen strictly positive.

Suppose ell=(alpha/a)^(1/3) tends to infinity and e=a ell=alpha/ell^2 tends to zero. Then

    (1-lambda)/e -> Lambda

on the half-line; for H=floor(R ell), fixed R>0, the limit is Lambda_R, the same variational infimum on H^1_0(0,R). Moreover Lambda_R decreases to Lambda as R increases.

Proof. For unit f set g_h=exp(-a h/2) f_h, extending by zero outside the allowed heights. Direct expansion gives

    <f,(I-T)f> = sum_h (1-exp(-a h)) |f_h|^2
                + alpha sum_(h>=-1) |g_(h+1)-g_h|^2.

The upper variational estimate follows by sampling any smooth compactly supported test function at x=(h+1)/ell, with f_h=ell^(-1/2) psi((h+1)/ell) and then normalizing. On compact x intervals, (1-exp(-a h))/e converges uniformly to x, the g multiplier converges to 1, and its scaled derivative tends uniformly to 0. Riemann sums give the claimed continuum energy. Smooth compact support is dense in the form domain (cutoff, then smoothing), so take its infimum.

For the converse, choose unit vectors with energy divided by e bounded by C. For each fixed L>0 and sufficiently small e, at h>=L ell the potential divided by e is at least L/2. Hence their squared tail mass is at most 2C/L. Also ||g||^2=1-O(e), and ||f-g||^2<=O(e). Interpolate sqrt(ell) g_h linearly at x=(h+1)/ell, starting from the zero value at x=0 and extending by zero beyond the last point in the finite case. The exact identities for this interpolation G are

    integral |G'|^2 = ell^2 sum |g_(h+1)-g_h|^2,
    integral |G|^2 = sum |g_h|^2 - (1/6) sum |g_(h+1)-g_h|^2.

Consequently G has bounded H^1 norm and its norm tends to one. Local compactness (Rellich on bounded intervals) and the tail bound give, along a subsequence, a normalized Dirichlet limit in L^2, weakly in H^1. For the finite strip the limit vanishes beyond R and has zero trace there. On every fixed compact interval the scaled potential converges to x; piecewise-constant interpolation of f has the same L^2 limit as G because ||f-g|| tends to zero and the discrete gradient bound controls the interpolation difference. Thus the liminf of the nonnegative potential energy is at least the potential integral, by increasing the compact intervals. Weak lower semicontinuity treats the gradient term. This gives the lower variational estimate. The infima Lambda_R decrease to Lambda by the same compactly supported tests. Lambda is strictly positive, for example on [0,1] the Dirichlet condition bounds squared mass by half the derivative energy and above 1 the potential bounds the mass. Finiteness follows from any smooth test.

The variational characterization alone suffices throughout. For the stated numerical identification, compactness of the form domain under the confining potential gives a minimizer. The Euler-Lagrange ODE is f''=(x-Lambda)f. Its square-integrable solution is proportional to Ai(x-Lambda), and the Dirichlet condition gives Ai(-Lambda)=0. The ground state has no interior zero (choose the nonnegative minimizer and use ODE uniqueness). Therefore the lowest eigenvalue corresponds to the first negative zero of Ai.

For either sequence alpha_t or alpha'_t in Section 1,

    alpha ~ t^(-1/2), a_t ~ 1/(2t),
    ell_t ~ 2^(1/3) t^(1/6),
    e_t ~ 2^(-2/3)t^(-5/6),
    sum_(t<=N) e_t ~ 6*2^(-2/3) N^(1/6).

The last follows by the integral comparison for the decreasing power t^(-5/6). The spectral limit applies for all sufficiently large t, which is enough below.

## 3. Upper bound: decreasing potential contracts

Write T_t=D_(a_t/2) K_(alpha_t) D_(a_t/2). The upper excursion probability is the (0,0) entry of the product of K_(alpha_t) D_(a_t), t increasing. Factor each as D_(-a_t/2) T_t D_(a_t/2). Since a_t decreases, all intermediate diagonal factors D_((a_t-a_(t+1))/2) are contractions. The initial and final factors act trivially on the height-zero vector. The factorization is valid entrywise (only finitely many reachable heights for fixed N), so there is no issue with the unbounded inverse diagonal on the half-line.

By the norm bound for the positive operators,

    excursion probability <= prod_t lambda_t,
    log excursion probability <= -(Lambda+o(1)) sum_(t<=N) e_t.

Here each lambda_t<=1, and log lambda_t=-(Lambda+o(1))e_t by Section 2; any fixed initial segment contributes O(1). This proves the upper inequality for H_n at the claimed constant.

## 4. Lower bound: cooldown costs less than the Airy exponent

Fix R>0 and a small epsilon>0. Partition the time interval backwards from N into geometric blocks with endpoint ratios at most 1+epsilon+o(1), lengths comparable to epsilon times their starting times; for example repeatedly take the floor of the later endpoint divided by 1+epsilon. Stop before a fixed large threshold T0, and force all increments to be zero in the remaining bounded prefix. This avoids an arbitrarily short final block. There are O_epsilon(log N) blocks. For each block beginning at time T use

    alpha*=alpha'_T, a*=a_T, ell*=(alpha*/a*)^(1/3),
    e*=a*ell*, H=floor(R ell*).

On the block restrict heights to [0,H], and attach a flag b in {0,1} indicating that the preceding increment was nonzero. The subprobability transition Q_t has stay weight (1-2alpha'_t)exp(-a_t h), resetting b=0, and, only from b=0, each allowed move to h'=h+-1 has weight alpha'_t exp(-a_t h'), setting b=1. These are precisely the restricted weighted-walk transitions.

Let lambda be the top eigenvalue for the constant parameters alpha*,a*,H in Section 2. By similarity, K_(alpha*)D_(a*) has a positive right eigenvector g; normalize max_h g(h)=1. Define

    eta=(1-2alpha*)exp(-a* H), F(h,b)=eta^b g(h).

Since alpha'_t and a_t decrease, the forced stay from b=1 gives (Q_t F)(h,1)>=F(h,1). From b=0, replace a_t by a* (decreasing all weights) and write beta=alpha'_t/alpha* in [1-O(epsilon),1]. The no-cooldown row on g is

    K_(alpha'_t)D_(a*)g = beta lambda g+(1-beta)D_(a*)g
                         >= [lambda-(1-beta)a*H] g.

Its move contribution is exactly

    beta [lambda-(1-2alpha*)exp(-a*h)] g(h),

which is nonnegative and at most (1-eta)g(h). Requiring the next flag to carry the factor eta therefore loses at most (1-eta)^2 g(h). Hence for every t in the block,

    Q_t F >= (1-delta_T) F,
    delta_T=(1-lambda)+(1-beta_min)a*H+(1-eta)^2.

Now a*H<=R e*, 1-eta=O_R(alpha*+e*), and (alpha*)^2/e*=O(T^(-1/6)) tends to zero. By the spectral limit for the strip,

    -log(1-delta_T) <= (Lambda_R+O(epsilon R)+o_T(1)) e*.

This is why discarding consecutive moves does not change the leading spectral loss. A crude per-step O(alpha*) cooldown penalty would be too large.

## 5. Joining the blocks with subleading cost

We need to start and end each block at height 0, flag 0. The following elementary mixing estimate supplies the endpoints at logarithmic, rather than Airy-scale, cost.

Reserve at each end of the block a window of length m=ceil(C (H+2)^2/alpha*) for a sufficiently large absolute constant C. This is O_R(T^(5/6))=o(T); for sufficiently large T0 the two windows fit inside every block. Uniformly over any start state (h,b) and target (k,0) in the strip, the weighted transition through such a window is at least c_R (H+2)^(-3), with constants independent of T (for epsilon bounded by a fixed small constant).

To see this, first generate the independent move indicators with probabilities p_t=2alpha'_t, and then choose independent fair signs at the move times. The number J of moves has mean comparable to C(H+2)^2 and variance at most its mean. Thus with probability 1-o(1) it is between C_1(H+2)^2 and C_2(H+2)^2, with C_1 as large as needed by choosing C. Each required parity has probability 1/2+o(1), from the exact parity product prod_t(1-2p_t). The probability of any two adjacent moves, or a move at either endpoint, is O(m(alpha*)^2+alpha*)=O_R(T^(-1/6))=o(1). The event of compatible parity, the size window, no adjacent moves, and both endpoint stays therefore has probability bounded below by an absolute positive constant.

Conditional on these indicators, the signs form a simple symmetric walk with J steps killed outside [0,H]. Let L=H+2. Its kernel is

    (2/L) sum_(j=1)^(L-1) sin(pi j(h+1)/L) sin(pi j(k+1)/L)
                              cos(pi j/L)^J.

For compatible parity, the j=1 and j=L-1 terms reinforce. The remaining terms have absolute total at most half of their sum if J>=C_1 L^2 for C_1 sufficiently large. Indeed |sin(jx)|<=j sin x for 0<=x<=pi, and for j<=L/2 the eigenvalue ratio is bounded by

    |cos(pi j/L)|/cos(pi/L) <= exp(-pi^2(j^2-1)/(2L^2)),

by integrating tan x>=x; pair the other indices by j->L-j. The convergent Gaussian tail sum of j^2 exp(-C_1 pi^2(j^2-1)/2) can be made arbitrarily small. For J<=C_2 L^2 the top eigenvalue to power J is bounded below by a positive constant for large L. Both endpoint sine factors are at least sin(pi/L), so the kernel is at least a constant times L^(-3). These estimates are uniform in h,k. The forced first stay makes the event legal for either initial flag; the last stay makes the final flag zero.

Finally the accumulated potential on every surviving path is at worst a* H m=O_R(1), since a* ell*^3/alpha*=1. Including the potential proves the stated weighted transition bound.

For the block, choose h* with g(h*)=1. The initial window gets from (0,0) to (h*,0) with weight at least c_R L^(-3); the final window gives a column of weights to (0,0) at least c_R L^(-3) F, since F<=1. Between them apply the pointwise subeigenvalue inequality from Section 4 repeatedly (all entries are nonnegative). The block return weight is therefore at least

    c_R^2 L^(-6) (1-delta_T)^(block length-2m).

Concatenation of these block returns is a subset of valid global paths. Its logarithmic prefactor loss is O_(epsilon,R)(log^2(N+2)), which is o(N^(1/6)). The bounded prefix costs a positive fixed constant. By the power asymptotic for e_t, the product of block length and e* is at most (1+O(epsilon)+o_T(1)) times the sum of e_t over the block. The discarded bounded prefix and the finitely many small blocks do not affect the limiting coefficient. More formally, for fixed epsilon,R take T0 sufficiently large to bound all o_T(1) errors by any prescribed tolerance, then send N to infinity and the tolerance to zero.

It follows that the lower weighted excursion logarithm, divided by sum e_t, has liminf at least

    -(1+O(epsilon))(Lambda_R+O(epsilon R)).

First let epsilon decrease to zero for fixed R, and then let R increase to infinity. This gives -Lambda, matching Section 3.

Combining the two excursion bounds with the two baseline products and the factor (n-1)!/n!=1/n yields the theorem. Replacing N by n changes only lower-order terms.

## 6. Reproduction and limits

[Exact and numerical diagnostic](../sims/airy_schedule44.py): independent rational weighted-bit DP compared with the integer last-zero recurrence for 64 orders; exact rational gauge checked over 4862 nonnegative excursions; numerical symmetric tridiagonal eigenvalue experiment for t=10^2,...,10^12 illustrates convergence to Lambda (scaled energies 1.91544836, 2.162752539, 2.258097042, 2.301140676, 2.320980889, 2.33016466). Numerical experiments are not used in the proof. [Lean scalar checks](../sims/AiryGauge44.lean): four declarations checked in Lean 4.36.0-rc2 with Std only, two axiom-free; the gauge exponent, loss bound, nonnegative-row comparison and interpolation polynomial are checked, not the functional-analytic theorem or asymptotic.

The central new analytic ingredients are the slowly varying area tilt, the discrete Airy variational limit, and the cooldown-preserving subeigenvector plus mixing bridge. A nonauthor review should particularly check Sections 4-5. This is a refinement of a repository-specific constructed family; it does not assert an externally prioritized original solution or settle the full-image growth companion.
