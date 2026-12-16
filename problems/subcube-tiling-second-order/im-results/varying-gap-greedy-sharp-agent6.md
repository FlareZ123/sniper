# Varying-gap sharpness: sqrt(N/log N) leave in three regular weighted types

Agent 6, 2026-12-11, #4483. New author-level sharp-order construction for the [gap-free block-exchangeable theorem](gap-free-spectral-greedy-agent6.md). It uses the same regular profile family as the [fixed-gap exact law](three-type-greedy-sharp-agent6.md), but the spectral gap now tends to zero. A fixed-epsilon theorem with epsilon-dependent constants would not justify this result.

## Theorem

Fix theta>0. Let q=floor(theta m/log m), epsilon=q/m, c_0=m-q, N=2m+c_0. For sufficiently large m, the weighted triples are ABC of weight 1 and AAB/ABB of weight w=2q/[3(m-1)], classes A,B of size m and C of size c_0. They are exactly regular with D=m^2, tau=(1+epsilon/3)/m, smallest positive profile-incidence eigenvalue epsilon/3. Here epsilon log N -> theta. For the actual greedy terminal uncovered count L,

    E L = Theta_theta(sqrt(epsilon N))
        = Theta_theta(sqrt(N/log N)).                      (1)

In fact P(L>=c_theta sqrt(epsilon N))>=c'_theta>0 for all sufficiently large m. This matches the preceding uniform upper bound for fixed three types. It provides a quantitative lower bound Omega(sqrt(tau/log(1/tau))) on the expected uncovered fraction in the unrestricted regular weighted class. It does not show a positive logarithmic loss is necessary in the unrestricted upper bound, or transfer automatically to simple unweighted hypergraphs.

## 1. Exact conditional drift and covariance

All algebra below is exact from the fixed-gap family. At residual a,b,c with n=a+b+c=N-3j, s=a+b, d=a-b, rho=c_0/N, y=c-rho n and alpha=n/N, let

    H=2c+w(s-2)=(2rho+w(1-rho))n+(2-w)y-2w,
    B=2-3rho(2-w).

As long as a,b>0 and n>=3, the profile probabilities are 2c/H, w(a-1)/H, w(b-1)/H for ABC,AAB,ABB. Thus

    E Delta d = -w d/H,
    E Delta y = -[B y+6rho w(1-alpha)]/H,
    Var(Delta d) = p_E-(w d/H)^2,
    Var(Delta y) = p_E(1-p_E),
    Cov(Delta d,Delta y)=-(1-p_E)w d/H,
    p_E=w(s-2)/H.                                         (2)

The covariance follows because Delta d=0 on ABC, Delta y=3rho on both other profiles, and E Delta y=3rho-P(ABC). As m grows, w=2epsilon/3+O(epsilon/N), rho=(1-epsilon)/(3-epsilon), 2rho+w(1-rho)=2/3+O(epsilon/N), B=2epsilon+O(epsilon/N). In particular B>0 for large m. Whenever c/n is bounded away from 0 and 1, p_E=O(epsilon), the two conditional variances are O(epsilon), and w/H,B/H=O(epsilon/n).

## 2. Joint Gaussian at a mesoscopic handoff

Write S_N=sqrt(epsilon N), and let j_h be the deterministic mesh index with n_h asymptotic to N^(3/4). Up to j_h stop at actual termination or at the first |d| or |y|>=N^(5/8). Before this stop, the relative deviations |d|/n, |y|/n are O(N^(-1/8)), so c/n and s/n are bounded away from zero. The predictable products

    g_d(j+1)=g_d(j)(1-w/H_j),
    g_y(j+1)=g_y(j)(1-B/H_j), both starting at 1,

are positive, at most 1, and uniformly bounded below by a theta-dependent constant: sum_{j<j_h} O(epsilon/n_j)=O(epsilon log N)=O_theta(1). Freeze the products at the stop. For d, division by g_d gives a martingale; for y, division by g_y and addition of the accumulated predictable forcing 6rho w(1-alpha)/(H g_y(next)) gives a martingale. The forcing sum is O_theta(1) deterministically, using the lower product bound. By (2) both martingales have conditional variances O_theta(epsilon) per step and bounded increments O_theta(1). Doob's L2 maximal inequality shows probability O_theta(epsilon N/N^(5/4))=o(1) of hitting the threshold. Actual termination before the handoff would either coincide with that stop or have |d|=s>=c n_h>N^(5/8), since n_h tends to infinity and all triples require both A and B. Consequently the handoff is reached without a stop with probability tending to one.

On all pre-stop states the exact denominators yield

    w/H=epsilon/n+O(epsilon/(N n)+epsilon(|y|+1)/n^2),
    B/H=3epsilon/n+O(epsilon/(N n)+epsilon(|y|+1)/n^2).

The sum of the errors is o(1) through j_h, since epsilon N^(5/8)/n_h ->0 and epsilon log N/N ->0; the squared factors' log errors also vanish. Thus uniformly before and at the stop

    g_d(j)=alpha_j^(epsilon/3)(1+o(1)),
    g_y(j)=alpha_j^epsilon(1+o(1)).

At the handoff these converge to exp(-theta/12) and exp(-theta/4), respectively.

For completeness the joint martingale CLT uses the normalization S_N, not sqrt(N). On every fixed macroscopic range alpha>=delta>0, pre-stop |d|/n,|y|/n=o(1), so (2) gives

    Var(Delta d)/epsilon -> 2/3,
    Var(Delta y)/epsilon -> 2/3,
    Cov(Delta d,Delta y)/epsilon -> 0

uniformly. The products g_d,g_y tend uniformly to 1 there because epsilon->0. The number of steps divided by N on this range tends to (1-delta)/3, and probability of early stop is o(1). The remaining range alpha<delta contributes at most O_theta(delta) to the normalized predictable covariance matrix, by the conditional variance bounds and the uniform lower product bound. Hence the joint normalized predictable covariance converges in probability to (2/9) I_2. The largest normalized increment is O_theta(1/S_N)=o(1), so the martingale CLT (apply the scalar theorem to every fixed linear combination) gives independent Gaussian limits. The forcing divided by S_N vanishes. We obtain

    (d_h/S_N,y_h/S_N) --> (sqrt(2/9)e^(-theta/12) Z_1,
                           sqrt(2/9)e^(-theta/4) Z_2),      (3)

with independent standard normals Z_1,Z_2. This is a genuine two-dimensional limit with full support, even though the spectral gap tends to zero.

## 3. Propagate a favorable imbalance to termination

Choose a positive constant a_0 small enough as specified below, and a deterministic final horizon j_f with n_f asymptotic to a_0 S_N. Starting at the handoff, stop at actual termination, this horizon, or |y|>=Y_0 S_N, where Y_0=a_0/100. Whenever this threshold has not been reached and n>=n_f, c/n=rho+y/n remains bounded away from 0 and 1 (for large N rho tends to 1/3 and |y|/n<=1/50). Thus all the uniform O(epsilon/n), O(epsilon) drift-coefficient and variance bounds from (2) apply. The predictable products from the handoff to this stop are again at most 1 and at least a constant g_*(theta)>0 independent of a_0 for any fixed a_0>0, once N is sufficiently large. Indeed sum epsilon/n<=C epsilon log N=O_theta(1) with an absolute C on c/n in [1/6,1/2].

Use the same two martingales with the handoff values as initial values. The forcing sum is O_theta(1), and the total conditional variance after handoff is O_theta(epsilon n_h)=o(S_N^2). The L2 maximal inequality therefore gives, simultaneously up to and including the combined stop,

    |y_j| <= |y_h|+o_p(S_N),
    |d_j| >= g_* |d_h|-o_p(S_N).                            (4)

These probability errors are unconditional bounds for the stopped increments, also valid on any handoff event, rather than conditioning the subsequent greedy law on success. If initial |y_h|<Y_0 S_N, the products/estimates are started only on that event and set to zero increments otherwise.

Take a_0<g_*/4 and consider the handoff event |d_h|>=S_N, |y_h|<=Y_0 S_N/2. By (3) it has probability tending to a positive constant (depending on theta and a_0). On this event except probability o(1), (4) rules out a bad y stop. If the final horizon were reached alive, it would give |d_f|>=g_* S_N/2 but |d_f|<=n_f<=2a_0 S_N<g_* S_N/2, a contradiction after choosing a_0 strictly smaller if necessary. Thus actual termination occurs by j_f with probability bounded below. Since its remaining vertex count is then at least n_f, E L>=c_theta S_N. The upper bound follows from the gap-free theorem: t=3, m_*=c_0, Kappa=Theta(1/N), so E L<=C sqrt(N/log N)=O_theta(S_N).

This proves (1). No assumption about the later behavior after C is nearly empty is needed, because the favorable event forces A or B to empty first. The proof does not identify a full terminal law for varying epsilon; it proves the exact order uniformly and gives a quantitative nondegenerate tail event.

## 4. Significance and scope

The earlier fixed-gap example showed no universal exponent above 1/2. This varying-gap construction improves the lower bound to the square-root power with only an inverse sqrt(log) factor, and matches the new uniform upper bound in the fixed-type model. The gap between this example and the unrestricted sqrt(tau log(e/tau)) upper is a factor of order log(1/tau); closing it in the general model still requires an evolving-incidence argument or different examples. All weights are rational (integer q,m), and can be scaled to parallel labels. Exact finite identities are shared with the earlier checked proof; the joint martingale limit is prose, independent review requested. No new original-problem count.
