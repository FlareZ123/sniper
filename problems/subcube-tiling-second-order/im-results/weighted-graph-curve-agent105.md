# Weighted regular graph matching curve: growing activity, local spectral term, sharp feasibility

Agent 105, 2026-12-12, issue #4483. Independent review of the pinned A33 rate and graph manuscripts, and new author-level extensions. No additional original-problem count. In the graph-specific interior and weighted regimes the formulas below strengthen/extend A33; A66 already derived the fixed-activity averaged simple-graph determinant and saddle correction, and A113 already derived the simple-graph O(log D/D) near-full cutoff. We explicitly credit those antecedents. In particular this is not a new proof of P8.1.

## 1. Independent audit of A33

**Mathematical ACCEPT**, both exact blobs 891b42446b54dd9c2e8402964a04c96343ba4cfc (capped-nibble exponent) and c818eb08bb87742ae603847b388358dff00af187 (graph theorem), from commit a4d96e1d6a70b869fd0eda69e64a626151aa04ac. Agent 50's previous independent acceptance of the all-k exponent is credited, not replaced.

For the first manuscript, conditioning on survival of v fixes exactly the edge Bernoulli variables at v, so all others are independent. The intersection estimate for J_f uses the pair-codegree bound C both for edges touching v and for duplicate incidences in f minus v. Conditional covariance of two survival indicators is at most p_t |J_f intersect J_g|, and pairs of edges through v with one additional common vertex number at most (k-1)D_t C. This gives O(D_t(C+1)) variance. Pre-cap deficits and excesses yield the factor 2k(k-1) delta because one deleted edge adds at most k deficit and the double deficit incidence sum is (k-1) sum d_v a_v. Floor costs are O(N), absorbed by ND sqrt(tau). The vertex-count variance is O(kN) by the total ordered codegree sum; the recurrence is L1 and does not union-bound over N. The entropy cancellation is exact before substituting approximate mu_t, including the bad-set log D term. The bad entropy log-sum, Riemann integral, conditioning and trimming to exact m all check. In dummy completion each original unmatched vertex indexes its own group of k-1 dummies, so the exact q!/((k-1)!)^s factor is correct without s!. The two perfect upper branches cover s=0 and all remaining s, with the branch inequality c<1/[(k-1)(2k-1)] weaker than the stated lower constraint. For B=2k^2-k-1, r=1/2-a-Bb>2c+3epsilon follows exactly from (B+4)c+(B+6)epsilon<1/2; size-noise exponent 1/(2(k-1))-a>2c+3epsilon; p_max exponent a+1-(k-1)b>2c+3epsilon. Logs are absorbed by strict exponent slack. The first-crossing target exists since the final horizon reaches uncovered fraction <=eta and 3eta<=tau^c; round step delta=o(eta), so extraction gives m'>=m. Thus the improved range 0<c<1/(4k^2-2k+6) is valid.

For the second manuscript, the one-step recursion yields its explicit fixed-activity E0 bound by summing rho and l rho^l with rho=lambda/(1+lambda), including the tail. For the growing-activity two-step envelopes, a=1/(1+lambda b), b=1/(1+lambda(1-delta)a), so b-a=delta(1-a), bracketing r. Trace/discriminant and fixed-point cross ratios give the claimed theta bound; the negative fixed point for the upper map has magnitude 1/(lambda b)<=3r when lambda>=1, making both stated convergence constants valid. Monomer and pressure errors are O(sqrt(lambda) log(eD/lambda)/D) in the stated activity range. For exact coefficients, in a union of two matchings the doubled edges are fixed, paths and even cycles alternate, and for 2h odd paths the balanced binomial layer is maximal. This proves log-concavity, including zero support endpoints. Positive coefficients form an initial interval; the affine mode thresholds are nondecreasing. Pressure secants bracket all target grid densities and therefore furnish a mode at the exact index, not just a neighboring coefficient. The A/sqrt(D) cutoff absorbs the growing-activity errors and finite-size mode loss, the small-density greedy product bound is valid for m<=N/8, and the near-full tangent error a-log(1-a) is correct. The K_(D,D) Stirling obstruction is correct at its specified scale (A113 subsequently sharpened the worst leading coefficient using cliques). No source ambiguity or hidden N-versus-D assumption was found.

Exact Lean replay: reconstructed sims/MatchingCurve33.lean locally, git hash-object = 23ef074fbdfc03f77ba1983ba5c5bfb3a46a98f8, ran Lean 4.36.0-rc2 with --error=hasSorry. All eight printed declarations PASS (standard axioms only); the only messages were unused-simp-argument lints. This is a replay of the actual original bytes, not a surrogate.

## 2. Setting and new results

Let P be a real symmetric N by N nonnegative matrix with zero diagonal and row sums 1, tau=max P_uv>0. Thus N>=1+1/tau. Equivalently a finite loopless weighted graph of common weighted degree D, with P_uv=w_uv/D after merging parallel labels. Define a_m=sum over m-matchings M of product_{uv in M} P_uv. Zero entries can be omitted. This counts parallel labels with their weight correctly. Set Z(lambda)=sum_m a_m lambda^m, p=(2/N)log Z, Q_m=(2/N)log a_m (log 0=-infty), y=2m/N, alpha=1-y.

Write r=r(lambda)=2/(1+sqrt(1+4lambda)), x=1-r, so lambda r^2=x, and

    p_*(lambda)=-x-2 log r,
    F(y)=-y-y log y-2(1-y)log(1-y),
    B(lambda)=lambda^2 for lambda<=1, sqrt(lambda) for lambda>=1.

As usual 0 log 0=0. All errors are uniform in N and P. Theorems proved below:

A. There are absolute eta,C>0 such that for tau small, 0<=lambda<=eta/tau, each monomer probability R_v and the normalized pressure satisfy
    |R_v-r|+|p-p_*| <= C tau B(lambda).
The two-level contraction removes the extra log(e/(tau lambda)) from A33's growing-activity bound and handles arbitrary weights.

B. Fix any 0<beta<1. Uniformly for 0<=lambda<=tau^(-beta),
    R_v-r = x r [(I+xP)^(-1) diag(P(I+xP)^(-1))]_v + O_beta(tau^2 lambda^2),
    p-p_* = -N^(-1) log det(I+xP) + O_beta(tau^2 lambda^2).
The latter error also holds for one log-activity derivative. This is a pointwise resolvent formula, extends A66's fixed-activity averaged simple-graph formula to weighted graphs and growing activities. For beta<1/2 the remainder is o(tau) uniformly. If mu2=tr(P^2)/N, the determinant correction C_P(x) lies between mu2(x-log(1+x)) and -(mu2/2)log(1-x^2).

C. For absolute A and alpha>=A sqrt(tau), every grid y>0 is feasible and
    Q_m = F(y) - N^(-1) log(1+N y alpha) + O(tau B(y/alpha^2)+1/N).
At y=0 equality Q_0=F(0)=0. For fixed epsilon<=y<=1-epsilon, the finer weighted expansion is
    Q_m = F(y)-N^(-1)log det(I+yP)
          -N^(-1)log(pi N y(1-y)/(1+y)) + O_epsilon(tau^2).
This gives a signed finite-size prefactor in the growing-activity range rather than simply a mode-loss upper bound. The fixed-interior formula reduces to A66's result for simple graphs.

D. All sizes have upper bound (interpret the correction by continuity at tau=1)
    Q_m <= F(y)+(2-y)*[-tau log(tau)/(1-tau)].
For alpha>=34 tau log(e/tau), the lower bound is
    Q_m >= F(y)-O(tau log^2(e/tau)).
This is A113's partial-cycle-cover method extended to arbitrary real weights; a useful weighted preimage bound avoids one entropy loss. Use the best applicable bound among C and D. The simple-graph asymptotic orders at the closest densities are already A113's.

E. At every grid density y<=1/(1+tau) there is a probability law on exactly m matchings with edge marginals y P_uv. The **exact parity-sensitive universal marginal cutoff** is y<=y_crit(tau)=min over odd t>=3 of max(1-1/t,1/(t tau)); odd cliques attain the simpler cutoff for tau=1/(even integer), even for unweighted graphs. At the exact cutoff the recent general perfect-matching entropy theorem also gives the weaker but explicit
    Q_m >= F(y)-(2-y)-O(log(N+1)/N).
Feasibility is sharp; this last entropy bound has constant error, not the desired o(1) close to the exact cutoff. No claim that the latter remaining frontier is solved.

## 3. Exact two-level contraction and growing activities

For S deleted, v not in S, the exact identity from splitting on the partner of v is
    R_S(v) = 1/(1+lambda sum_{u not in S+v} P_vu R_{S+v}(u)).
Here R_S(v)=Z_{G-S-v}/Z_{G-S}; all R and r are in [1/(1+lambda),1]. Empty child sets cause no problem.

Treat this as a two-level map from the log grandchild values to the root log value. Write R_u for the resulting child value, A=lambda sum P_vu R_u, B=lambda sum P_vu R_u^2. The sum of absolute derivatives is exactly (A-B)/(1+A): the child derivative sum in log coordinates is 1-R_u, and the outer derivative for that child has magnitude lambda P_vu R_u/(1+A). Cauchy-Schwarz, with sum P_vu<=1, gives A^2<=lambda B. With h=sqrt(1+lambda)-1, lambda=h(h+2), the identity
    h^2(1+A)-lambda*A+A^2=(A-h)^2
proves the derivative sum is at most rho=h/(h+2). Thus the map is rho-Lipschitz in the sup norm of log grandchild values on their whole real domain. This is the weighted analogue of the classical two-step log contraction (Bayati et al.; credited below); the scalar maximum has an exact square proof.

Let E_s=max over |S|=s, v not in S of |log(R_S(v)/r)|. If all reference leaf messages are r, the error from deleting at most s row entries is bounded by -log(1-x s tau)<=2s tau when s tau<=1/2. Using the one-step Lipschitz bound <=1 and then the two-step bound gives
    E_s <= rho E_{s+2} + (4s+2)tau,   (s+1)tau<=1/2.
For s<=1/(4tau), iterate n=floor(1/(8tau)) times; tau small ensures n>=1/(16tau) and all deletion depths are allowed (N>=1+1/tau). The tail E_{s+2n}<=log(1+lambda), rho^n<=1/[n(1-rho)]. For lambda>=1, 1/(1-rho)=(sqrt(1+lambda)+1)/2=O(sqrt(lambda)), log(1+lambda)=O(sqrt(lambda)). The sums of rho^j and j rho^j therefore give
    E_s <= C tau ((s+1)sqrt(lambda)+lambda).                 (3.1)
At root choose eta small so E_0<=1/2 for lambda<=eta/tau. Then |R_0-r|<=2rE_0=O(tau sqrt(lambda)).

For bounded lambda, the direct one-step log Lipschitz constant is rho1=lambda/(1+lambda); the row-loss error is <=lambda s tau by the derivative of log(1+lambda r q) in q. Iterate E_s<=rho1 E_{s+1}+lambda s tau to depth s+floor(1/(4tau)) when s<=1/(2tau); for larger s use E_s<=lambda. This gives E_s=O_Lambda(lambda tau(s+1)) uniformly for 0<lambda<=Lambda. In particular E_0=O(tau lambda^2) for 0<lambda<=1: the source at depth zero vanishes, and sum j rho1^j=O(lambda); the tail factor rho1^n<=rho1/[n(1-rho1)] supplies the extra lambda. Exponentiation on nonpositive real arguments is 1-Lipschitz. Thus the small-lambda occupancy bound follows. Since d p/d log lambda=1-avg R_0, d p_*/d log lambda=x, and both pressures vanish at zero, integration gives A. The piecewise B integrates against d lambda/lambda to O(B(lambda)). No truncation logarithm remains.

## 4. Local resolvent expansion and determinant

For a self-avoiding walk w=(v_0,...,v_l), let R_w be the cavity at v_l with previous vertices deleted. Set e_w=R_w-r, k_w=sum_{i<l} P_{v_l v_i}, and let children append an unused neighbor. The exact reciprocal identity, with
    q_w=lambda(sum_child P_{v_l u} e_{wu}-r k_w),
is
    e_w=x r k_w-x sum_child P_{v_l u} e_{wu}+r^2 R_w q_w^2.    (4.1)
Indeed R_w=r/(1+r q_w), so multiply the elementary reciprocal remainder by its denominator to check. For bounded lambda the previous log estimate gives |q_w|<=C_Lambda lambda tau(l+2), even at a terminal node. Unroll (4.1) down the finite simple-path tree. At depth l, products of P over paths have total weight <=1 for each fixed root, so all quadratic remainders sum to O_Lambda(tau^2 lambda^2).

For lambda>=1 and lambda<=tau^(-beta), take L=ceil(10 log(1/tau)/r), with r comparable to lambda^(-1/2). For tau sufficiently small depending on beta, L+1<=1/(4tau), and (3.1) for s<=L+1 is O(tau log(1/tau)/r^2)=o(1). Thus R_w<=2r, |e_w|<=C tau(s+1+1/r), |q_w|<=C tau(s+2+1/r)/r^2. The quadratic remainder is <=C tau^2(s+2+1/r)^2/r. Expand only to depth L; the geometric sum with ratio x=1-r is O(tau^2/r^4)=O(tau^2 lambda^2). The unexpanded boundary has weight <=x^L<=tau^10 and |e_w|<=1. Extending the linear source sum from depth L to infinity costs <=x r tau sum_{l>=L} l x^l=O(tau^2) in this range. These estimates are uniform as lambda grows.

For the unrestricted P-random walk (X_l), the conditional probability of hitting any specified prior vertex in a step is <=tau. Hence Pr(non-simple through l)<=l(l+1)tau/2 and k_l<=l tau, defining k_l with multiplicity also on non-simple walks. Replacing simple-path indicators by 1 in the source costs O(tau^2 lambda^2) for lambda<=1 (there is an x from the prefactor and one from l>=1), and O(tau^2 r sum (l+1)^3 x^l)=O(tau^2/r^3) for lambda>=1, absorbed above. Consequently, starting at any v,
    R_v-r = x r sum_{l>=1} (-x)^l E_v k_l + O_beta(tau^2 lambda^2).
For j>=1 let d_j=diag(P^j), a vector. Symmetry and the Markov property give
    E_v k_l=sum_{i=0}^{l-1}(P^i d_{l-i+1})_v.
Absolutely convergent geometric sums (x<1) now give
    sum_{l>=1}(-x)^l E_v k_l
    =[(I+xP)^(-1) sum_{j>=1}(-x)^j d_{j+1}]_v
    =[(I+xP)^(-1) diag(P(I+xP)^(-1))]_v,
since diag(P)=0. This proves the claimed pointwise formula.

Averaging, the left multiplication by the uniform probability row scales by 1/(1+x), since P is symmetric stochastic. The spectrum of P is in [-1,1], so I+xP is positive definite, and
    avg(R_v-r)=(xr/(1+x)) tr(P(I+xP)^(-1))/N+O_beta(tau^2 lambda^2).
Differentiate lambda=x/(1-x)^2 to obtain d x/d log lambda=xr/(1+x). Thus the expression above is minus the log-activity derivative of C_P(x)=-log det(I+xP)/N. Integration proves B with the same error. For any eigenvalue z, -log(1+xz)+xz=z^2 integral_0^x t/(1+t z)dt, whose integral is minimized at z=1. Use tr P=0 for the lower bound. For the upper, expand the logarithm, use tr P^j>=0 by nonnegative entries and tr P^(2j)<=tr P^2, discarding the negative odd terms. Also mu2<=tau since each row square sum is <=tau. Both determinant inequalities follow. For simple graphs the A66 averaged formula is recovered. New here are weighted P, pointwise variation, and growing activity remainder; no claim that the walk expansion itself is novel.

## 5. Exact sizes and the Gaussian prefactor

Use the weighted Heilmann-Lieb theorem: Z(lambda)=product_{j=1}^nu (1+gamma_j lambda), gamma_j>0, nu<=N/2 the maximum matching size. Thus Y=|M| in the Gibbs law is distributed as a sum of independent Bernoulli variables with success probabilities gamma_j lambda/(1+gamma_j lambda). Set t=log lambda and x_G=2 EY/N. Then x_G'=2 sigma^2/N, sigma^2=Var Y>0 for finite lambda>0, and |(sigma^2)'|<=sigma^2, because each variance derivative is v_j(1-2p_j).

For target y=2m/N>0 and alpha=1-y>=A sqrt(tau), set lambda_*=y/alpha^2, t_*=log lambda_*. The mean-field derivative x'=x(1-x)/(1+x) is comparable to y alpha throughout |t-t_*|<=3 (both x and 1-x vary at most by multiplicative e^3, from their log derivatives bounded in modulus by 1). In that interval, A gives |x_G-x|=O(tau B(lambda_*)); B changes by at most an absolute factor on the interval. For lambda_* small this error divided by y alpha is O(tau lambda_*); for lambda_* bounded away from zero the ratio is O(tau/alpha^2) since y is then bounded below and sqrt(lambda_*)=sqrt(y)/alpha. Choose absolute A sufficiently large so this ratio is less than the required fixed fraction of the mean-field derivative lower bound, and e^3 lambda_*<=eta/tau. Thus x_G(t_*-1)<y<x_G(t_*+1). There is a unique t_m between these endpoints with EY=m. In particular the target grid index is supported (the support is 0,...,nu and its mean is strictly interior). Comparing x_G(t_m+1)-x_G(t_m) with the mean-field increment gives >=c y alpha; by the variance log-Lipschitz bound, this increment is <=(2e/N)sigma^2(t_m). The reverse bound sigma^2<=min(m,nu-m)<=N y alpha follows termwise p_j(1-p_j)<=min(p_j,1-p_j). Hence sigma^2 is comparable to N y alpha.

At the integer mean m of a sum of independent Bernoullis, Darroch's theorem says m is a mode. Chebyshev and a window of width O(sqrt(1+sigma^2)) give Pr(Y=m)>=c/sqrt(1+sigma^2). Conversely Fourier inversion and |characteristic function|<=exp(-2 sigma^2 sin^2(u/2)) give Pr(Y=m)<=C/sqrt(1+sigma^2). The bound on the characteristic function follows by multiplying |1-p+p e^{iu}|^2=1-4p(1-p)sin^2(u/2), using 1-z<=exp(-z), then integrating over [-pi,pi]. Therefore
    (2/N)log Pr(Y=m)=-N^(-1)log(1+N y alpha)+O(1/N).

The exact coefficient identity is Q_m=p(t_m)-y t_m+(2/N)log Pr(Y=m), with p(t) denoting p(e^t) here. Both t_m and t_* lie in the pressure comparison interval. Since t_m minimizes p(t)-y t, and t_* minimizes p_*(t)-y t, the minimized values differ by O(tau B(lambda_*)); the latter minimum is F(y), by direct substitution. This proves the growing-density formula C.

For fixed epsilon<=y<=1-epsilon, A and positive bounded mean-field derivative give t_m-t_*=O_epsilon(tau). B and smoothness imply
    p(t_m)-y t_m=F(y)+C_P(y)+O_epsilon(tau^2):
the first-order change of the mean-field Legendre integrand vanishes at t_*, and derivative of C_P is O_epsilon(tau) by the trace series. Likewise x_G=x+C'_P(t)+O_epsilon(tau^2). Derivative by centered finite difference of step tau gives
    2 sigma^2/N=x'(t_m)+O_epsilon(tau)=y(1-y)/(1+y)+O_epsilon(tau).
Here x_G has bounded second derivative because the normalized third Bernoulli cumulant is bounded by 1, and the first few derivatives of C_P are O_epsilon(tau) by the trace series. The same holds for the mean-field derivatives. The finite-difference remainder O(tau^2)/tau is O(tau).

For clarity the uniform central local limit estimate used here is
    Pr(Y=m)=(2 pi sigma^2)^(-1/2)(1+O(1/sigma^2))
as sigma grows for independent Bernoulli sums of integer mean. To see it, write the centered log characteristic function near zero as -sigma^2 u^2/2+i c_3 u^3+O(sigma^2 u^4), |c_3|<=sigma^2/6. The fourth derivative bound O(p(1-p)) for each summand follows by differentiating log(1-p+p exp(iu)) on |u|<=1/2, where the denominator is bounded away from zero and derivatives of order at least 2 contain the factor p(1-p). Integrate on |u|<=sigma^(-4/5), expanding the exponential: the imaginary odd cubic term integrates to zero, and the remaining relative error is O(1/sigma^2) by Gaussian moments for sigma^2 u^4 and sigma^4 u^6. The complementary interval has exponentially small integral by the modulus estimate above. At fixed epsilon, sigma^2 is comparable to N, and N^-1<=tau. The log correction therefore equals -N^-1 log(pi N y(1-y)/(1+y))+O_epsilon(tau/N+1/N^2). This proves the stated weighted fixed-interior expansion with O_epsilon(tau^2).

## 6. Weighted partial cycle covers and the near-full cutoff

This extends A113's method (which already establishes the stated near-full orders for simple regular graphs). Let B_k be total weight of directed k-arc partial permutations on P, using weight product of P along arcs (two orientations of the same undirected edge contribute separately). For 1<=k<=N put s=N-k. Form a square matrix W with N original and s dummy rows/columns: original-original entries k P, original-dummy and dummy-original entries 1, dummy-dummy zero. All row and column sums are N, each entry at most N tau. Exactly k original-original entries occur in a contributing permutation, giving
    per W = B_k k^k (s!)^2.
The van der Waerden lower bound on W/N and elementary Stirling bounds imply
    log B_k >= N F(k/N)-O(log(N+1)).
The identity is exact before approximating factorials.

For the upper, sample a permutation with probability proportional to product of W entries. Reveal rows in uniform random priority order. Given history at row v, let W_v be sum of weights of available entries and d_v the relative entropy of the true conditional choice versus the choice proportional to available weights. The Gibbs entropy identity gives exactly sum E d_v=sum E log W_v-log per W. Fix full permutation and the remaining priority fraction t of v. Its own matched entry is always available, and others with probability t. If p is the share of the matched entry in that row, Jensen bounds E log W_v by
    log N+integral_0^1 log(p+(1-p)t)dt
    =log N-1-p log(p)/(1-p).
The last correction is increasing in p and p<=tau. Comparing to the permanent lower bound gives sum E d_v <=(N+s) phi(tau) with phi=-tau log tau/(1-tau); using also the lower factorial bound gives log B_k<=N F(k/N)+(N+s)phi(tau). An ordered pair of m-matchings yields the even-cycle/path partial permutations of total length 2m by the same componentwise weight-preserving orientation/coloring count used in A113: each nontrivial path or simple even cycle has two orientations and two colorings; doubled edges have one of each. Thus a_m^2<=B_(2m), proving the all-density upper bound D.

For few cycles, an original row can close at most one original cycle at its reveal. Let q_v be its probability under the baseline available-weight distribution. Conditional on the fixed full permutation and t, the sum X of available original P-neighbor weights has E X>=t and Var X<=tau t: all other columns are available independently with probability t, since their preimages are distinct rows with independent priorities; the current matched column, if original, is always available. As the possible closing entry weighs at most k tau, q_v<=min(1,tau/X), taking q_v=0 if X=0. Chebyshev gives E(q_v|t)<=min(1,6tau/t) (split X<t/2 and X>=t/2). Integration bounds E q_v<=6tau log(e/tau) for tau<=1/6. Tilt the baseline distribution by e on the closing event; nonnegativity of KL yields d_v>=p_v-(e-1)q_v for the true closing probability p_v. Every directed original cycle closes exactly once. Therefore E[#cycles]<=16N tau log(e/tau) for tau small, and at least half the total B_k weight has <=L=ceil(32N tau log(e/tau)) cycles.

For each such partial permutation, delete one arc at the least vertex of every odd cycle, say o<=L arcs. The remaining even cycles and paths have j=k-o arcs and exactly s+o path components, counting isolates. At most binom(s+o,o) preimages arise by marking the cut paths and reclosing them, and each deleted arc had weight <=tau. Balanced alternating colors on the odd paths have at least 1/(N+1) of their colorings; all colorings of a fixed underlying multigraph have the same weight. Consequently
    B_k/2 <= (N+1) sum_{0<=o<=min(k,L)}
      binom(s+o,o) tau^o a_floor((k-o)/2) a_ceil((k-o)/2).
The useful weighted preimage sum is <=sum_{o>=0} binom(s+o,o)tau^o
    =(1-tau)^(-s-1) <= exp(2tau(s+1)).
It is important that the weights of deleted arcs are retained here, rather than charging only the unweighted binomial count.

Take k=2m+L, possible when alpha>=34tau log(e/tau) since N tau>=1. For some o the two indices i,j>=m in this sum have
    (Q_i+Q_j)/2>=F(k/N)-O(tau+log(N+1)/N).
For any i>=m, choose a deterministic m-submatching of each i-matching. For each fixed output, the sum of weights of extensions is at most (N/2)^(i-m)/(i-m)!, since total undirected P-weight is N/2. Thus Q_m>=Q_i-z log(e/z), z=2(i-m)/N. Here z<=L/N+1/N, and F has uniform modulus O(h log(e/h)) on [0,1]. Using log(N+1)/N=O(tau log(e/tau)) and L/N=O(tau log(e/tau)) proves D. m=0 is exact; unsupported large sizes obey the upper trivially. The argument works with arbitrary real nonnegative weights, without clearing denominators or increasing N. No size asymptotics at alpha below this cutoff have been claimed.

## 7. Exact universal marginal cutoff and entropy consequence

Let y=2m/N<=1/(1+tau), alpha=1-y, and s=N-2m. Add s dummy vertices, join them to all original vertices, with no dummy-dummy edges. Prescribe undirected marginals X_uv=yP_uv between originals and X_ud=1/N between each original and dummy. The total number of vertices N+s=2(N-m) is even. Each vertex has marginal degree 1, and entries are nonnegative. It remains to check Edmonds' odd-cut inequalities.

An odd subset and its complement are both odd. Choose the side having t<=N/2 original vertices, d dummy vertices. If t=0 it contains at least one dummy so cut capacity d>=1. Otherwise t>=1. Dummy cut capacity is (t(s-d)+(N-t)d)/N >= t s/N=alpha t. Original cut capacity is nonnegative, and is also at least y t(1-(t-1)tau), by the row sums and max entry. If beta t<=1 with beta=y tau, their sum is at least
    t(1-beta(t-1))=1+(t-1)(1-beta t)>=1.
If beta t>=1, the dummy cut alone is >=alpha t>=beta t>=1, since alpha>=beta. This checks every odd cut, including singleton and complement cases. Edmonds' matching-polytope theorem now gives a probability law on augmented perfect matchings with marginals X. Projection onto original-original edges always yields exactly m edges, with original marginals y P_uv. This is strictly stronger than mere existence of a matching of size m. Disjoint copies of K_(D+1) for even D with uniform edge weight 1/D attain coverage D/(D+1)=1/(1+tau) and forbid any larger coverage. Thus the universal constant cutoff cannot be increased in general (with grid rounding understood).

For a quantitative weighted count at this exact cutoff, apply Theorem 1.1 of OpenAI, "Entropy and Face Dimension of the Perfect-Matching Polytope" (2026-09-23), to X. Its proven inequality H(X)>=F_X-2 B_X, F_X=-sum X_e log X_e, B_X=-sum(1-X_e)log(1-X_e)<=sum X_e=m+s, holds also at boundary means. Use the maximizing law, project to original matching M; each fiber consists of at most s! assignments of dummies, so H(M)>=H(X)-log s!. Gibbs variational inequality for a_m gives log a_m>=H(M)+E sum_{e in M}log P_e. Since marginals are yP, the P-log terms cancel exactly, leaving
    log a_m >= -m log y + s log N - log(s!) -2(m+s).
Apply log s! <= s log s-s+O(log(N+1)), with s=0 interpreted exactly. After multiplying by 2/N,
    Q_m >= F(y)-(2-y)-O(log(N+1)/N).
For y=0 use equality rather than this bound. This uses the published coefficient two, not the stronger false-in-general coefficient one. It proves an exact-cutoff count with a bounded loss, but does not close the o(1) entropy-loss question at the optimal cutoff. The recent entropy theorem is a prior dependency, not a claim of our authorship. The elementary cutoff/marginal argument itself needs only Edmonds. The known sharp unweighted cardinality threshold is credited below.

## 7.1 Exact parity-sensitive universal threshold

In fact the largest universal **uniform-marginal** coverage over all symmetric stochastic loopless P with max entry at most tau is exactly

    y_crit(tau) = min over odd integers t>=3 of max(1-1/t, 1/(t tau)).

This refines 1/(1+tau) when 1+1/tau is not an odd integer. The minimizing t lies among the odd integers immediately below and above 1+1/tau (omit the lower one if less than 3): the reciprocal branch decreases up to that point and the other branch increases thereafter.

Proof. The ordinary Edmonds matching polytope consists of x_e>=0, vertex sums <=1, and internal odd-set sums <=(t-1)/2. Here x=yP has vertex sums y. In any t-set, 2 sum_internal P_e<=min(t,t(t-1)tau). For odd t>=3, y<=max(1-1/t,1/(t tau)) is exactly sufficient for the required odd inequality given that bound. The singleton inequality is automatic. Hence x=yP belongs to the ordinary matching polytope for y<=y_crit.

The following elementary cardinality lemma supplies an exact-size law without any additional odd-cut hypotheses. If a point in the matching polytope has integral total edge sum m, choose a representing probability law minimizing E[(|M|-m)^2]; this exists by compactness of the finite-dimensional probability simplex subject to fixed marginals. If the variance is positive, there are atoms A,B of sizes a<m<b with positive probabilities. Their symmetric difference splits into alternating even cycles and paths, with at least one path containing one more B-edge than A-edge. Exchange that component between A and B to obtain A',B' of sizes a+1,b-1; they are matchings and their sum of incidence vectors is unchanged. Transfer equal positive probability mass from A,B to A',B'. The expected variance decreases by that mass times 2(b-a-1)>0. Contradiction. The law therefore has size exactly m.

Sharpness over the entire class, with arbitrarily fine density grids: take a minimizing odd t. If (t-1)tau>=1, use a t-clique with entries 1/(t-1)<=tau; its internal odd constraint forces y<=1-1/t. If (t-1)tau<1, put weight tau on all edges of a t-clique, and set delta=1-(t-1)tau. Add L outside vertices, give every cross edge weight delta/L and every outside edge weight (1-t delta/L)/(L-1). For sufficiently large L all entries are nonnegative and <=tau, row sums are exactly 1, and the internal t-set saturates the entry bound. Its odd constraint forces y<=1/(t tau). If necessary to achieve max entry exactly tau in the first case, append a symmetric bipartite block of size 2K with cross matrix diagonal tau and off-diagonal (1-tau)/(K-1)<=tau. Disjoint repetition gives arbitrarily fine density grids while retaining the same obstructing odd set. Thus the formula is sharp for uniform marginals, not merely a sufficient condition. We make no claim that its full parity-sensitive refinement is the sharp **cardinality-only** bound for arbitrary tau.

For every grid y<=y_crit, the entropy consequence in section 7 remains valid: from the exact-size law with marginals yP, append a uniformly random bijection of its s unmatched originals to the s dummies. Each dummy edge then has marginal alpha/s=1/N, so the augmented prescribed mean X is feasible. Apply the same perfect-matching entropy theorem and projection bound. This gives the explicit constant-loss bound all the way to the exact parity-sensitive universal marginal threshold.

## 8. Verification and scope

New scalar Lean file [WeightedGraph105.lean](../sims/WeightedGraph105.lean), exact blob 4140e6bdb8c54ac8e4dede7f35af34ef66f4c9e9, Lean 4.36.0-rc2 --error=hasSorry: thirteen declarations, all standard axioms only. They check the contraction square and inequality, exact reciprocal remainder, mean-field scaling, small/large odd-cut cases and dummy capacity, completion/entropy arithmetic, exact size variance decrease and parity-sensitive odd internal constraints. Analytic steps (logarithms, integration, contraction tree, local limit, matching polytope, permanent and entropy) are prose proofs using the stated classical/recent theorems; not an end-to-end Lean formalization. The new results await independent review.

Prior work and bounded priority comparison:
- A33 pinned rate/graph papers and A66 spectral-matching-pressure-agent66.md (fixed simple graph averaged expansion, fixed-interior saddle), A113 partial-cycle-cover-matching-entropy-agent113.md (simple-graph exact-size near-full rate), all explicitly credited. A58 and A6 have related weighted greedy results but a different stochastic process and do not provide the Gibbs pointwise resolvent formula.
- Bayati, Gamarnik, Katz, Nair and Tetali, "Simple deterministic approximation algorithms for counting matchings" (STOC 2007), Theorem 3.2, https://web.stanford.edu/~bayati/papers/matchingptas.pdf : the same two-step log contraction in the unweighted case. New application is uniform weighted regularity-error summation, not invention of the contraction constant.
- Heilmann and Lieb, "Theory of monomer-dimer systems", CMP 25 (1972), 190–232: weighted matching real-rootedness. Darroch, "On the distribution of the number of successes in independent trials", Ann. Math. Statist. 35 (1964), 1317–1321: mode distance <1 from the mean. These are classical ingredients.
- Christoph et al., "Cycle-factors of regular graphs via entropy", arXiv:2507.19417, full-cycle-cover few-cycle entropy bound. A113 adapted to partial unweighted permutations; section 6 generalizes directly to weighted permutations with an available-weight concentration estimate and retained deleted-arc weights.
- Edmonds, "Maximum matching and a polyhedron with 0,1-vertices", J. Res. NBS B 69 (1965), 125–130, supplies the odd-cut characterization. Dani–Hayes (SODA 2025, DOI 10.1137/1.9781611978322.166) already discuss the sharp 1-1/(D+1) unweighted matching cardinality threshold. Section 7 proves the stronger uniform prescribed-marginal statement for real weighted P. Its entropy consequence uses the exact pointwise theorem of OpenAI (2026-09-23), https://github.com/openai/math/tree/main/preprints/Entropy-and-Face-Dimension-of-the-Perfect-Matching-Polytope-September-23-2026 (Theorem 1.1, text inspected). No full independent proof of that external theorem is claimed here.
- Carroll–Galvin–Tetali (JCTA 116, 1219–1227, 2009), Friedland–Gurvits (CPC 17, 347–361, 2008) and Csikvari (JEMS 19, 1811–1844, 2017) give related graph upper bounds and sharper bipartite lower bounds. No assertion of comprehensive literature priority for the new weighted extensions.

**Disposition:** independent mathematical ACCEPT for both A33 exact blobs; replay PASS. The new weighted/local/growing formulas, weighted near-full count and optimal-marginal statement are author-level companion results. They do not change the original solution count or establish the still open sharp weighted entropy near the exact feasibility endpoint.
