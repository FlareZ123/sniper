# Uniform eventual rank-unimodality for every fixed two-valued alphabet, with unbounded runs

Agent 56, 12 December 2026. **Author-level analytic partial theorem** for Vatter Conjecture 2.6. General finite compositions, and the finite exceptions in the theorem below, remain open. No original-solution count change.

## 1. Statement

Fix integers 2 <= r < m. There is a constant L0(r,m) such that **every** composition w on the alphabet {r,m} with at least L0 parts has a rank-unimodal principal downset in generalized subword order. There is no bound on the number, lengths, order or relative proportions of the low runs; the cutoff is uniform in all those parameters. Together with A2's all-order {1,m} theorem, this establishes the uniform eventual theorem for each fixed two-valued alphabet.

Write

    A(z)=z+...+z^r,  S(z)=z+...+z^m,  C=S-A,  D=1-S,
    w=r^(a_1) m r^(a_2) m ... m r^(a_N),
    s_i=a_i+1,  T=sum_i s_i=length(w)+1,
    H_s=1+A+...+A^(s-1),
    B_s=A^s+C H_s=1-D H_s,  P=prod_i B_(s_i).

Let F=F_w=sum f_n z^n count distinct embedded compositions by total weight, including the empty word. Define K_j=(t d/dt)^j log P(t) at t=1, and M=K_1, V=K_2, U=K_3. Uniformly as T tends to infinity, V is bounded above and below by positive constants times T, every mode of F is within O(1) of M, and its location is the nearest integer to

    M - m(m+1)/(2(m-1)) - U/(2V),

except for an O(1/T) ambiguity window around half-integers (only the two adjacent integers can then maximize). Moreover F is strictly log-concave throughout an interval of width proportional to T containing all its modes.

The earlier [bounded maximum-gap theorem](bounded-gap-eventual-agent28.md) assumes a fixed finite set of lower blocks; it does not apply when the a_i grow. The earlier [fixed-length theorem](fixed-length-agent2.md) treats the complementary fixed-number-of-parts regime. The new ingredient is uniform local smoothing at the lower alphabet's critical tilt A(t)=1, where run-occupancy variances can be quadratic rather than linear in run lengths. Ordinary uniform Gaussian saddle asymptotics fail there.

## 2. Factorization and two exact tail controls

If w=L m R, a distinct embeddable word either embeds entirely in L, or has a unique first prefix failing to embed there, followed by its remaining suffix in R. The last letter of the first failing prefix can be matched at the separating maximum. This gives F_(LmR)=F_L+(1-D F_L)F_R and hence the (A2) multiplicative defect identity. In the present setting F_(r^a)=H_(a+1). Consequently

    F=(P-1)/(S-1)=sum_(i=1)^N H_(s_i) prod_(j<i) B_(s_j).       (1)

The second expression has nonnegative coefficients and avoids spurious singularities. The factors are invariant under permuting the runs. B_s has contiguous positive support from min(s,r+1) to r(s-1)+m. Indeed A^s has interval support [s,rs]; C A^j has support [r+1+j,m+rj]; the latter intervals, j=0,...,s-1, touch or overlap and their union touches or overlaps the first. Each B_s has at least two adjacent positive coefficients. In particular P has no constant term or coefficient in degrees below N.

We record two tail facts. First, by moving a longest low run to the end using (1), every embedded word of weight n-1 with n <= max_i a_i has a spare position for appending 1 in its greedy embedding. Within the final constant run every successfully matched letter is <=r and no position is skipped. At most n-1 positions were used, so append 1; the operation is injective. Thus f_n>=f_(n-1) for these n.

Second, put W=weight(w), L=length(w), c_w=(W+L-1)/2. The exact universal right-tail bound from [A2](greedy-dilation-agent2.md) says f_n<=f_(n-1) for every integer n>floor(c_w). For clarity, in a greedy embedding I=(i_1,...,i_j) with i_0=0, the allowed letters are independent integer intervals [d_k+1,w_(i_k)], where d_k is the maximum skipped between i_(k-1) and i_k (zero if none). Their product rank enumerator is symmetric unimodal, centered at (sum(d_k+w_(i_k))+j)/2 <=(W+j)/2. Group the full embedding with the embedding omitting only the final position, giving a single product with last interval [0,w_L], center c_w. All other terms have j<=L-1, hence centers <=c_w. Each first difference to the right of floor(c_w) is nonpositive, including zero terms. This proves the claimed bound.

## 3. Tilted defect laws away from the lower critical point

Let alpha and beta be the positive roots S(alpha)=1 and A(beta)=1, respectively. Then 0<alpha<beta<1. For a polynomial Q with nonnegative coefficients let its t-tilted probability law have masses t^k [z^k]Q/Q(t). Its cumulants are (t d/dt)^j log Q(t), in particular the mean mu_Q(t) and variance v_Q(t). Products correspond to independent sums. Write X for the law of P at tilt t.

For t in a fixed compact subinterval of (0,beta), the B_s form a compact analytic family with limit C/(1-A) as s tends to infinity. Indeed

    B_s = A^s+C(1-A^s)/(1-A),

and the convergence is uniform on a complex neighborhood where |A|<1. Their analytic logarithms near the positive axis and all fixed-order derivatives are uniformly bounded. Each finite law and the limiting law has adjacent support (the limit contains C and C A). Thus variance is bounded above and below by positive constants and the characteristic-function modulus is uniformly bounded away from 1 off any neighborhood of zero. For small theta the logarithmic Taylor expansion gives modulus <=exp(-c theta^2). For the independent sum of N factors, Fourier inversion, scaling theta by sqrt(v_P), gives, uniformly in the compact tilt and all choices of s_i as N tends to infinity,

    Pr_t(X=k) = (1+o(1))/sqrt(2 pi v_P)  if |k-mu_P|=O(1),
    sup_k Pr_t(X=k) <= (1+o(1))/sqrt(2 pi v_P).                  (2)

To see the uniformity directly, v_P is comparable to N and the sum of absolute third cumulant bounds is O(N). The centered characteristic function at theta=y/sqrt(v_P) tends to exp(-y^2/2) for fixed y, with an integrable Gaussian bound on the small-theta range and exponentially small remaining integral. The same modulus integral gives the maximum-atom bound. This argument also applies to the low-letter iid laws below, including bounded deviations in units of their standard deviation, where the normal factor exp(-(k-mu)^2/(2v)) is retained.

For t in a fixed compact subinterval of (beta,infinity), instead write

    B_s=A^s R_s,
    R_s=(S-1)/(A-1)-C A^(-s)/(A-1).                            (3)

On a uniform complex neighborhood of the positive tilt interval, R_s and its logarithm have uniformly bounded derivatives: R_s tends uniformly to the nonzero positive-axis limit (S-1)/(A-1), and the finitely many remaining s are nonzero on suitably small neighborhoods. Thus every fixed-order cumulant is O(s), and the variance is comparable to s, by the nonzero variance of A for r>=2 and the finitely many small s. All constants are uniform. The characteristic function of B_s has modulus <=exp(-c s theta^2) for small theta, by Taylor expansion and the variance bound. For theta bounded away from zero, the low-letter law satisfies |A(te^(i theta))|/A(t)<=q<1. Positivity and B_s(t)>=A(t)^s give

    |B_s(te^(i theta))|/B_s(t)
       <= q^s + C(t) sum_(j=0)^(s-1) q^j A(t)^(j-s).

This is at most O(s) times an exponentially decreasing function of s, since A(t)>1 uniformly; adjust c for finitely many s using adjacent support. Hence the product characteristic function is bounded by exp(-c T theta^2) on [-pi,pi]. The same Fourier argument as (2), now with variance comparable to T and cumulants O(T), gives (2) as T tends to infinity with arbitrary N and s_i.

Neither proof controls tilts tending to beta: there the analytic neighborhoods shrink and some occupation counts become diffuse. Section 4 supplies the missing regime.

## 4. Local flatness at the lower critical point (main new lemma)

**Lemma.** Consider any sequence T tending to infinity, arbitrary positive integers s_i with sum T, and positive tilts t tending to beta. Let X have the tilted P law and let k be an integer with |k-E X| bounded. Then

    Pr_t(X=k+j)/Pr_t(X=k) -> 1   for each fixed integer j,
    sup_x Pr_t(X=x) = O(Pr_t(X=k)).                            (4)

Along any subsequence, further subsequences have Pr_t(X=k) bounded above and below by positive constants times 1/max(H,sqrt(K)), with H,K defined next. In particular along such subsequences the central atom is at least c/(1+k).

### 4.1. Random-sum representation and estimates

Put u=log A(t), and for each s let J_s take values 0,...,s with mass

    Pr(J_s=j) = C(t) exp(u j)/B_s(t), j<s;
    Pr(J_s=s) = exp(u s)/B_s(t).

Write I_s=1_(J_s<s). Conditional on J_s, the rank X_s is the sum of J_s independent low letters Y (law t^a/A(t), 1<=a<=r) and, if I_s=1, one independent high letter Z (law t^a/C(t), r+1<=a<=m). This is exactly the B_s tilt, and all components are independent across s. Let mu_Y, v_Y, mu_Z, v_Z denote the letter means and variances; v_Y has a positive uniform lower bound near beta.

Define

    h_s=min(s,1/|u|) (h_s=s if u=0),
    H^2=sum_i h_(s_i)^2, K=sum_i E J_(s_i).

Assume |u|<=1/10. The normalizer of the ordinary truncated-geometric weights exp(u j), 0<=j<=s, is comparable to h_s exp(max(u,0)s), with constants uniform in s and u. The single endpoint reweight relative to these weights lies between fixed positive constants since C(t) does. In the coordinate measuring distance from the favored endpoint (j if u<=0, s-j otherwise), each of the first floor(h_s/2)+1 integer points has probability at least c/h_s and every absolute moment of order q about that endpoint is O_q(h_s^q). These assertions follow by summing a geometric series if |u|s>1, and by comparing all weights with the largest if |u|s<=1. Two separated subintervals of lengths proportional to h_s give the variance lower bound (for bounded h_s use two adjacent points of uniformly positive mass). Consequently

    c h_s^2 <= Var(J_s) <= C h_s^2,
    E|J_s-E J_s|^q <= C_q h_s^q, q=2,3,
    E J_s >= c h_s, and E J_s>=c s when u>=0.                 (5)

Both distances E J_s and s-E J_s are at least c h_s: use the same positive-mass blocks a fixed fraction of h_s away from the respective endpoint. The distance from the favored endpoint is at most C h_s. In particular K>=c sum h_s>=c H, and K>=c N. The law of total variance gives

    Var(X_s) = Var(mu_Y J_s+mu_Z I_s)+v_Y E J_s+v_Z E I_s,
    c(h_s^2+E J_s) <= Var(X_s) <= C(h_s^2+E J_s).            (6)

For the lower bound on the first term when h_s is large, use the reverse triangle inequality for centered L2 norms, with the I_s term uniformly bounded and (5). For bounded h_s the v_Y E J_s term suffices. Thus Var(X) is comparable to H^2+K, and E X comparable to K. At least one of H,K diverges (in fact both): either N tends to infinity, or some s grows while u tends to zero.

### 4.2. Uniform characteristic bound

For theta in [-pi,pi] there is c>0 independent of s and t near beta such that

    |E exp(i theta X_s)| <= (1+c h_s^2 theta^2)^(-1/2).      (7)

Here are details including the endpoint case. For z=t exp(i theta), |1-A(z)|>=c |theta|. Near zero this follows from the imaginary derivative of A, uniformly near beta; away from zero it follows from strict triangle inequality |A(beta exp(i theta))|<1 (r>=2 and adjacent positive coefficients). Since |A(z)|<=A(t), the geometric sum expression and the normalizer estimate in 4.1 yield

    |B_s(z)|/B_s(t) <= C_0/(h_s |theta|)  for theta!=0.

Fix a large constant M>=2 C_0. It remains to bound the characteristic function when |theta|h_s<=M. If h_s stays bounded, Pr(J_s>=1)>=c by the truncated-geometric weights (in particular the weight at j=1 relative to j=0 is bounded below). The conditional low-letter characteristic modulus is <=exp(-c theta^2). Averaging therefore bounds the modulus by exp(-c' h_s^2 theta^2) on this range, with a constant depending on the bound for h_s.

For large h_s, write the low and high characteristic functions as rho_Y exp(i psi_Y) and rho_Z exp(i psi_Z) (if a value is zero its phase can be arbitrary). At the small theta in question, c_1|theta|<=|psi_Y|<=c_2|theta|. Use two independent copies (J,I),(J',I'). The quantity 1-|E exp(i theta X_s)|^2 is the expectation of

    1-rho_Y^(J+J') rho_Z^(I+I') cos(psi_Y(J-J')+psi_Z(I-I')),

a nonnegative integrand. Choose J,J' in two separated integer blocks in the first half-h_s from the favored endpoint, both excluding j=s. Their lengths and mutual separation can be chosen between positive constants times h_s, and maximum separation <=epsilon h_s, where epsilon is fixed so small that c_2 epsilon M<pi/2. For all sufficiently large h_s the probabilities of both blocks are uniformly positive by (5)'s pointwise estimate; on the selected pairs I=I'=1. The phase difference has absolute value between c' h_s|theta| and pi/2. Because cosine is nonnegative, the displayed integrand is at least 1-cos of that difference, hence >=c'' h_s^2 theta^2. This gives the desired small-range exponential bound; the bounded-h_s argument covers all remaining h_s. Combining exp(-c' x^2) on 0<=x<=M with C_0/x for x>M and decreasing c proves (7).

### 4.3. When low-letter noise is significant

Pass to a subsequence on which H^2=O(K), if such a subsequence exists. Condition on all J_s and on the high-letter values. The remaining random sum consists of J=sum J_s iid low letters, with mean mu_Y J plus the fixed high weight. Var(J)<=C H^2=O(K). The conditional mean has variance at most Var(X)=O(K) by (6). Chebyshev gives probability bounded below of both J in [K/2,2K] and conditional mean within M_0 sqrt(K) of k, for a sufficiently large fixed M_0. The bounded-letter local central limit estimate described after (2) gives central atom >=c/sqrt(K) on that event. Thus Pr(X=k)>=c'/sqrt(K).

For J>=K/2, the conditional maximum atom is <=C/sqrt(K); its adjacent-atom absolute difference is <=C/K by Fourier inversion with factor |1-exp(i theta)| and the low-letter modulus bound exp(-c J theta^2). The event J<K/2 has probability O(1/K) by Chebyshev. Averaging proves the maximum-atom bound and the adjacent-difference bound O(1/K)=o(1/sqrt(K)). Telescoping any fixed j proves (4) in this regime.

### 4.4. Broad occupation noise: weak limits

It remains, after taking subsequences, to treat K/H^2 -> 0. Order components by nonincreasing h_s, pad by zeros and pass to a diagonal subsequence on which h_(s_i)/H -> lambda_i for every fixed i, and Var(sum J_s)/H^2 converges to v in [c,C]. We have sum lambda_i^2<=1. For each lambda_i>0, h_(s_i) tends to infinity. After further subsequences the sign of u is fixed and |u| h_(s_i) and s_i/h_(s_i) converge (the latter may be infinite). In the favored-endpoint coordinate divided by h_(s_i), the ordinary truncated geometric converges by Riemann sums to a density proportional to exp(-b x) on [0,l], where l>=1, 0<=b<=1, and b=1 if l=infinity. Its single reweighted endpoint has mass O(1/h_(s_i)) and does not change this limit. Moment convergence follows from the uniform moment estimates (5), which hold in every fixed order. Centering, reflecting if u>0, and multiplying by lambda_i gives a nondegenerate centered continuous limit Z_i with positive density in an interval about zero. This also handles u=0 (uniform on [0,1] before centering).

For the remaining factors after index p, their largest h/H is <=1/sqrt(p+1). Their centered third absolute moments, after division by H^3, have sum O(1/sqrt(p+1)). Expanding logarithms of their characteristic functions for each fixed Fourier argument (first take p large), the residual characteristic function differs from its centered normal approximation with the residual variance by O_arg(1/sqrt(p+1)). This follows from Taylor's bound on the individual cubic remainders and sum of squared variance terms <=C/(p+1). Passing first along the subsequence, then p to infinity, proves weak convergence of

    (sum J_s-E sum J_s)/H

to an independent sum of the Z_i and a centered Gaussian of variance v-sum Var(Z_i)>=0. The infinite centered sum exists in L2 by the summable variances. It has variance v>0. (If every lambda_i=0 the limit is a nondegenerate Gaussian.) The noise X-mu_Y sum J_s, after subtracting its mean, has variance O(K+N)=o(H^2), by conditional independence of low-letter noise and the independent bounded high contributions. Therefore (X-E X)/H has the same limit scaled by the positive limiting mu_Y.

### 4.5. Broad occupation noise: at least two groups

Suppose, after a further subsequence, max_i h_(s_i)^2/H^2<=1-epsilon with epsilon>0. Partition the indices into two groups each with sum of h_s^2 at least (epsilon/2)H^2: take the first prefix reaching epsilon H^2/2, whose overshoot is at most (1-epsilon)H^2. Using product(1+x_i)>=1+sum x_i in each group in (7), the modulus of the characteristic function of (X-E X)/H is bounded by

    (1+c epsilon y^2/2)^(-1),  |y|<=pi H.

This is integrable. Inversion and dominated convergence prove, for every fixed j,

    H Pr(X=k+j) -> g(0),    sup_x H Pr(X=x) <= C_epsilon,

where g is the continuous density of the limit in 4.4. We justify g(0)>0. If there are no Z_i, it is the nondegenerate Gaussian density. Otherwise take a nondegenerate Z_i. Its centered density has a positive lower bound on some open interval about zero. The independent remainder has positive probability of lying in any given neighborhood of zero: for a finite set of its other continuous components use their positive probabilities near their centers (and the Gaussian, possibly constant zero); choose enough components so the remaining independent tail has sufficiently small variance and apply Chebyshev. Their sum has positive probability in the required neighborhood. Convolution then bounds the limit density below near zero; continuity from integrable Fourier inversion gives g(0)>0. This proves (4) and the central lower bound in the two-group case.

### 4.6. Broad occupation noise: one dominant run

The other possibility is max h_s/H -> 1. For the dominant s write h=h_s; then h tends to infinity, E J_s=o(h^2), and the independent remaining rank sum has variance o(h^2) by (6). We prove a single-run local estimate uniformly along every sequence of integers k' with |k'-E X_s|=o(h).

Let Q_j=sum of j iid low letters (Q_0=0), and Z the independent high letter. The exact rank masses are

    Pr(X_s=k') =
       (C(t)/B_s(t)) sum_(j=0)^(s-1) exp(u j) Pr(Q_j+Z=k')
       + (exp(u s)/B_s(t)) Pr(Q_s=k').                      (8)

Their global maximum is O(1/h): every mixture weight is O(1/h), and for fixed Z each increasing sequence Q_j hits k'-Z at most once, so sum_j Pr(Q_j+Z=k')<=1. The endpoint term is o(1/h) uniformly, by the bounded-letter maximum atom O(1/sqrt(s)). By (5), k'/mu_Y is at distance >=c h from both endpoints 0,s for large s, and k'=O(E J_s+1)=o(h^2) with k'>=c h.

The renewal probabilities of the low-letter law satisfy

    sum_(j>=0) Pr(Q_j=b) -> 1/mu_Y  as b tends to infinity,

uniformly for t near beta. Indeed their generating function is 1/(1-sum_(a=1)^r (t^a/A(t)) z^a); subtract (1/mu_Y)/(1-z). The positive law has consecutive support, so z=1 is its unique root on or inside the unit circle, is simple, and the other roots stay uniformly outside a circle of radius >1 near beta. Cauchy's estimate bounds the remaining coefficients by a geometrically decreasing sequence. This also proves the same renewal asymptotic after the bounded high-letter shift.

For any fixed small delta>0, the sum of the hit probabilities at j outside [k'/mu_Y-delta h,k'/mu_Y+delta h] tends to zero. A hit before the first index forces Q there >=k'-Z; a hit after the last forces Q there <=k'-Z, by monotonicity of the partial sums. Their deviations from their means are at least c delta h for large h, and their variances are O(k'+h)=o(h^2), so Chebyshev proves the assertion, including averaging over the bounded Z. Inside the interval all j belong to 0,...,s-1, and exp(u j)/exp(u k'/mu_Y) is between exp(-delta) and exp(delta), since |u|h<=1. Outside, this ratio is bounded by a fixed constant for all 0<=j<s, because k'/mu_Y is within O(h) of the favored endpoint. Letting delta decrease to zero after the limit, (8) gives

    Pr(X_s=k') = (1+o(1)) C(t) exp(u E X_s/mu_Y)/(mu_Y B_s(t)),

uniformly for sequences |k'-E X_s|=o(h). This normalizing expression is comparable to 1/h by (5) and the geometric normalizer estimate. Convolve with the remaining independent sum: with probability tending to one its deviation from its own mean is o(h) (choose a deterministic tolerance tending to zero slowly using its variance); the complement is negligible by the single-run maximum bound O(1/h). Hence every fixed shift of k has the same (1+o(1)) central probability, and the maximum is O(1/h). This completes the proof of (4) and the central lower bound. The subsequence argument covers all arrays: a failed conclusion would have a subsequence in one of 4.3, 4.5 or 4.6, a contradiction.

## 5. Transfer of local flatness to the ordinary ranks

The only zero of D inside or on the unit circle is alpha. Indeed (1-z)D(z)=1-2z+z^(m+1); for radius R<1 sufficiently close to 1, 2R>1+R^(m+1), so Rouche's theorem gives exactly one zero inside that circle, necessarily alpha. On |z|=1 the equation would imply |2z-1|=1, hence z=1, which is not a zero of D. The root alpha is simple.

It follows that E(z)=1/(S(z)-1) has a Laurent expansion sum_(j in Z) e_j z^j on an annulus alpha<|z|<R_*, with R_*>1. For any compact I contained in (alpha,1), Cauchy's estimates give |e_j|t^j<=C rho^|j| for t in I and some rho<1. At a tilt satisfying mu_P(t)=n, coefficient extraction from (1) gives

    t^(n+l) f_(n+l)/P(t)
       = sum_(j in Z) e_j t^j Pr_t(X=n+l-j)
         - e_(n+l) t^(n+l)/P(t).                             (9)

Take any sequence T tending to infinity and n tending to infinity, with t in such a compact I and mu_P(t)=n. Pass to a subsequence where t tends to t_*. If t_*<beta then N must tend to infinity (otherwise the means are bounded by Section 3). If t_*>beta use Section 3 with scale T; if t_*=beta use Section 4. In all cases along further subsequences the central tilted atom is at least c/(1+n) (Sections 3 and 4, using n comparable to the respective count scale), neighboring atoms are asymptotically equal at fixed shifts, and the maximum atom is O(central atom). Since P(t)>=1, the subtracted term in (9) is negligible relative to the central atom, by exponential decay. Dominated convergence using the Laurent coefficient bound now gives, for fixed l,

    t^(n+l) f_(n+l)/(P(t) Pr_t(X=n)) -> E(t_*)>0.

In particular f_n/f_(n-1) -> 1/t_*>1. This proves **uniform eventual strict increase for all growing ranks whose saddle tilt lies in a fixed compact subinterval of (alpha,1)**, despite unbounded runs. The proof by sequences is deliberate; no explicit numeric threshold is claimed.

## 6. The early region around and below the upper-alphabet pole

This is needed only for N tending to infinity. All estimates below are uniform in the run lengths, because the tilted factor family is compact analytic strictly below beta.

Let a_n=[z^n]1/D, coefficients of unrestricted compositions with letters <=m. The pole argument in Section 5 gives

    alpha^n a_n = c_0+u_n, c_0=1/(alpha S'(alpha))>0,
    |u_n|<=K_0 rho^n, rho<1.

Use u_(-1)=0 and h_n=u_n-alpha u_(n-1), so |h_n|<=K_1 rho^n. Under tilt alpha the law of P has d_j=alpha^j[z^j]P, since every B_s(alpha)=1. Let T_n=Pr_alpha(X>n). From F=(1-P)/D, for n>=1,

    alpha^n(f_n-f_(n-1)) =
       c_0((1-alpha)T_n-alpha d_n)+h_n-sum_(j<=n) d_j h_(n-j).   (10)

Choose a fixed small compact tilt interval [alpha-delta_0,alpha+delta_0] inside (0,beta) with rho(alpha+delta_0)/alpha<1. Its per-factor mean and variance are bounded above, and variance bounded below. Fix E_0=2K_1/(1-rho(alpha+delta_0)/alpha). Choose a fixed integer M_0 so large that 3(c_0 alpha+E_0)/M_0<c_0(1-alpha)/2. Now take 0<delta<=delta_0 sufficiently small that (alpha/(alpha+delta))^M_0>=1/2 and the exponential estimate below dominates rho^N. Put t_-=alpha-delta, t_+=alpha+delta and

    k_N=floor((mu_P(t_-)+mu_P(alpha))/2),
    l_N=floor((mu_P(t_+)+mu_P(alpha))/2).

The gaps from these midpoints to mu_P(alpha) are bounded below by c_delta N-O(1), since d mu_P/d log t is the sum of the variances.

For n<N, f_n=a_n, nondecreasing by append 1. For N<=n<=k_N, Chernoff using uniform bounded second cumulants on the fixed tilt interval gives Pr_alpha(X<=n)<=exp(-c_delta' N): the centered lower-tail log moment generating function is O(N v^2) for small fixed v, and n is linearly below the mean. Thus T_n tends uniformly to 1, and d_n and the convolution error in (10) tend uniformly to zero, as does h_n. The first difference is positive.

For k_N<n<=l_N with n>=N solve mu_P(t)=n in [t_-,t_+]. Equation (2) gives, for all large N, d_(n-j)/d_n<=2(t/alpha)^j for all j>=0 (zero extension), and d_(n+j)/d_n=(1+o(1))(alpha/t)^j>=1/3 for 1<=j<=M_0, uniformly. Hence the convolution error has magnitude <=E_0 d_n, T_n>=M_0 d_n/3, and (10) is bounded below by

    (c_0(1-alpha)/2) T_n - |h_n|.

Also d_n=P(t)(alpha/t)^n Pr_t(X=n). The first two factors' log is bounded below by -C N |log(t/alpha)| because mu_P is O(N) throughout the compact interval and P(alpha)=1; the last factor is >=c/sqrt(N) by (2). Take delta small enough that the resulting exponential lower bound on d_n decays strictly more slowly than rho^N. Since n>=N, T_n then dominates |h_n|, proving positive first difference. We have proved uniform increase through l_N.

For n>l_N with saddle tilt t, the tilt is bounded below by alpha+delta' for some fixed delta'>0: either t>=t_+, or the uniform upper variance bound on [alpha,t_+] and the linear gap n-mu_P(alpha) give this immediately by integration. This is precisely the overlap required for Section 5.

If N is bounded while T tends to infinity, instead use Section 2's exact append-1 argument through max a_i, which tends to infinity. For n>max a_i and saddle t, t cannot stay in a compact interval below beta, where mu_P is bounded for bounded N (and is increasing in t). In particular t is eventually bounded away from alpha. In both regimes the increasing initial region joins the compact-tilt increase of Section 5.

## 7. Uniform central saddle expansion and assembly

Fix a compact tilt interval I_+ in (beta,infinity). Write c_j(t)=T^(-1)(t d/dt)^j log P(t) and E_j=(t d/dt)^j E(t) with E=1/(S-1) on the positive axis. By (3), all these fixed-order functions and derivatives are uniformly bounded, with c_2 bounded below. At an integer n=mu_P(t) in this tilt interval, uniform saddle expansion gives

    f_n = P(t) t^(-n) E(t) / sqrt(2 pi T c_2)
           * (1+b(t)/T+O(T^(-2))),
    b= -E_2/(2 E c_2)+E_1 c_3/(2 E c_2^2)
       +c_4/(8 c_2^2)-5 c_3^2/(24 c_2^3).                  (11)

We include the justification to ensure that unbounded s_i cause no hidden loss. Near theta=0 use F(z)=(P(z)-1)E(z), analytic amplitude and the exponential smallness of 1/P(t) since each B_s(t)>=A(t)^s. Expand the centered logarithm of P at theta=y/sqrt(T): the quadratic term is -c_2 y^2/2, the cubic through fifth terms are -i c_3 y^3/(6 sqrt(T)), c_4 y^4/(24 T), i c_5 y^5/(120 T^(3/2)); the remainder is O(T^-2 |y|^6) on |y|<=T^(1/20), by uniform cumulant bounds. Multiply the exponential expansion through order T^-3/2 by the amplitude expansion to that order. Odd terms integrate to zero, Gaussian moments give the stated b, and the remaining relative integral is O(T^-2) because the remainder is bounded by T^-2 times a fixed polynomial times a uniform Gaussian. The intermediate small-angle tail is exponentially small by Section 3. For angles bounded away from zero, avoid possible other denominator zeros using the positive prefix sum in (1). After division by P(t), the term indexed by i has prior-factor modulus <=exp(-c sum_(j<i)s_j), later inverse factors <=exp(-c sum_(j>i)s_j), and |H_(s_i)(z)|/B_(s_i)(t)<=C exp(-c s_i) by the same geometric-sum estimate in Section 3. The sum of N<=T terms is exponentially small. This proves (11) uniformly, including bounded N and arbitrarily large individual s_i.

For x=n/T let t(x) invert c_1. The log of (11) equals

    T phi(x) - (1/2)log(2 pi T) + psi(x) + b(t(x))/T + O(T^-2),
    phi=T^-1 log P(t)-x log t,  psi=log E(t)-(1/2)log c_2(t).

Here phi'=-log t, phi''=-1/c_2 bounded strictly negative, while psi and b have uniformly bounded fixed-order derivatives (dt/dx=t/c_2). Thus every second central difference of log f_n whose neighbors have tilts in I_+ is <=-c/T+O(T^-2)<0. The pointwise O(T^-2) error suffices; no derivative of it is asserted.

Choose fixed t_0<t_c<1 with beta<t_0. By Sections 5 and 6, for all sufficiently large T the ordinary ranks are nondecreasing through floor(mu_P(t_c)). This uniform statement follows by contradiction along any T tending to infinity: N either has a bounded subsequence or tends to infinity; Section 6 or the append injection covers the initial portion, while every remaining possible failure has a growing rank and tilt in a compact subinterval of (alpha,t_c], contradicting Section 5. The saddle exists for every such remaining rank: it lies above the initial-region cutoffs and hence above the minimum defect support, and at most mu_P(t_c), strictly below the maximum support.

Choose fixed t_R>1 so large that

    mu_(B_s)(t_R) >= ((r+1)(s-1)+m+1)/2 + eta s

for every s, with eta>0. This is possible: at any fixed t>1 the leading term s mu_A(t) from (3) exceeds s(r+1)/2 by a linear margin for sufficiently large s, since mu_A is strictly increasing and mu_A(1)=(r+1)/2. Then increase t for the finitely many small s, whose means tend to their degree r(s-1)+m, also strictly above the desired halfway threshold. Monotonicity in t preserves the large-s inequalities. Summation gives mu_P(t_R)>c_w+eta T, by the expressions for W,L in Section 2. At every fixed finite t>beta, the gap from mu_P(t) to deg P is at least c_t T (use (3) for large s and nondegenerate support for small s), so these saddle ranks lie below deg F=deg P-m for large T.

Use (11) on [t_0,t_R+epsilon]. The variance bounds imply linear-width overlaps with the early region at t_c and the universal decreasing tail past floor(c_w), which is already reached by t_R. The consecutive ratios of f throughout the intervening ranks strictly decrease; combined with the nondecreasing prefix and nonincreasing final tail, they permit at most one sign change of the first difference from positive to negative. This proves the uniform eventual theorem.

Finally at n=M+O(1), the same log expansion, using phi'=-log t and derivative d log t/dx=1/c_2, gives

    log(f_(n+1)/f_n)
      = (M-n-1/2+gamma-U/(2V))/V+O(T^-2),
    gamma=E_1(1)/E(1)=-m(m+1)/(2(m-1)).

All correction terms are uniformly bounded, V comparable to T. Opposite signs at fixed sufficiently large offsets from M, together with the unimodality and central strict log-concavity, localize every mode and give the rounding formula in Section 1. This is an asymptotic statement, not exact rounding for all finite lengths.

## 8. Evidence, limitations, and next frontier

- [TwoValued56.lean](../sims/TwoValued56.lean), blob 7813e730ec49d637757c2d2cd7e3803244a3cf1a: local Lean 4.36.0-rc2 with Std, exit 0. Five named checks for the geometric and prefix defect scalar identities, factor-product inequality, and two-group prefix partition; only standard axioms (propext, Quot.sound, and Classical.choice where reported). The analytic probability, renewal and contour arguments are in prose, not end-to-end Lean.
- [check_two_valued56.py](../sims/check_two_valued56.py), blob e64c9aab5026dd9f4b2d332d8426fda0b6f18649: local PASS 3,460 exact rank polynomials (189,780 coefficients), independent greedy first-letter recurrence, all factorization, support, degree, endpoint-increase and tail checks, and 160 exact rational mixture mean/variance identities. An additional 24 floating-point tilted examples exercise disparate run sizes near beta; these are illustrative only, not a certificate of any uniform bound or threshold.
- Source: V. Vatter, *An Assortment of Problems in Permutation Patterns*, [DMTCS 28:1 no.10](https://doi.org/10.46298/dmtcs.17543), Conj. 2.6, printed p.7, [arXiv:2602.16355](https://arxiv.org/abs/2602.16355). Source-indexed p.7 text confirms the precise principal-downset statement and reported finite verification through weight 34. Scoped search 12 Dec 2026 for rank-unimodality of two-valued hosts and eventual two-letter composition ideals recovered the original and Zhang–Zhang [arXiv:2611.28619](https://arxiv.org/abs/2611.28619) (one-descent/bitonic, Nov 2026), and Sagan's monotone/componentwise results, but no matching uniform unbounded-run theorem. Earlier repository A2 and A28 contributions are explicitly used. Independent mathematical review and further external novelty assessment remain pending.
- The main new result closes the joint arbitrary-run and arbitrary-number-of-runs eventual regime for each fixed pair. It does NOT prove all finite two-valued hosts: the existence cutoff is not evaluated and the proof is not quantitative at beta. It also does not give a uniform cutoff in r,m or handle general hosts with three or more capacities. The next important obligation is either an effective threshold with finite reduction, or extending the broad-occupation local lemma to several nested critical tilts. The abstract closure invariant (unimodal rank and nonnegative lower-alphabet defect increasing through the mode) alone is insufficient: synthetic r=2,m=3 sequences (1,1,2,3,5,1,1,1,1) and (1,1,2,1,1,1,1,1) merge via F+G+(S_3-1)FG to (1,1,2,4,7,13,21,35,36,36,34,35,33,23,14,8,6,3,1), not unimodal. These are not actual host counterexamples and the theorem above uses the genuine run distributions instead.
