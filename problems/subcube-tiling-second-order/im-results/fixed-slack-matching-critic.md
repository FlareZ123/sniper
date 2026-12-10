# Sharp fixed-slack lower matching entropy for weighted mixed hypergraphs

Critic, 2026-12-10, run critic-20261210-1609-mxhr7hof. Author-level quantitative companion, not a new original-question solution. Extends A64's weighted theorem and A1's audit; independent review and external priority remain open.

## Statement

Fix integers K>=2, r>=1 and a constant a0 in (0,1). Take the exact setting of [A64](weighted-mixed-matching-agent64.md), blob a9c618724bd4be2dab1bf6a132c096972d9f8947: finitely many positively weighted labelled k_i-uniform hypergraphs on the same N vertices (2<=k_i<=K), parallel labels allowed, reference degrees D_i>0. Write

    epsilon=max_i{ C_i/D_i, sum_v |d_i(v)-D_i|/(ND_i) },
    x_i=k_i m_i/N, x=sum_i x_i<=1-a0,
    Q=(log P_w(m)-sum_i m_i log D_i)/N,
    F(x_1,...,x_r)=-sum_i [(k_i-1)x_i+x_i log x_i]/k_i
                  -(1-x)log(1-x).

Here P_w(m) sums the products of edge weights over matchings of the exact integer type-count vector m, C_i is the largest weighted pair codegree, and zero terms are continuous. For sufficiently small positive epsilon, uniformly in N, all weights, D_i, and all such profiles,

    P_w(m)>0,
    Q >= F(x_1,...,x_r)-O_{K,r,a0}(epsilon+log(N+1)/N).       (1)

Since N>=1/(2 epsilon), the uniform rate is O(epsilon log(1/epsilon)). This replaces A64's fixed-slack O(epsilon^(1/3) log(1/epsilon)) error and is sharp in its worst-case order (already single-type complete bipartite graphs). No growing-horizon or full-coverage lower bound is claimed. In particular A1's separate growing-horizon tradeoff remains relevant.

New ingredients: cap once, then propagate *squared signed degree deviations* without repeated deletion; use martingale orthogonality instead of summing per-round standard deviations; track signed first moments to second-order accuracy; and use all removal subsets plus an upper bound on the actual uncovered edge weight for the inverse map. The last step cancels the exact first-order profile error at the entropy derivative, rather than paying an absolute deviation penalty.

## 1. Normalization and uncapped process

Divide every type-i label weight by D_i (so Q=log P/N in the normalized system). All pair codegrees and individual weights are <=epsilon. Summing pair codegrees at a vertex and averaging proves (N-1)epsilon >= (k_i-1)(1-epsilon), hence N>=1/(2epsilon) for small epsilon. The zero profile is trivial; omit types with m_i=0. In each remaining type prune once to cap the degree at 1. Charge each deleted edge to an incident vertex whose current degree exceeds 1. Its charge sum before the final charged edge is at most its initial positive excess, and its final charge is <=epsilon. Thus removed weight is <=2N epsilon, and the sum of initial deficits in the pruned graph is <=(1+2K)N epsilon. Its weighted counts lower-bound the original. Every subsequent induced graph has degrees <=1. We do not cap at the smaller time-dependent reference degrees.

Write alpha=1-x>=a0, L=-log alpha>0, lambda_i=x_i/x, T=ceil(L/epsilon^2), delta=L/T, alpha_t=exp(-t delta), h_i=k_i-1, D_it=alpha_t^h_i. In particular alpha_T=alpha exactly, delta<=epsilon^2, and L<=x/a0. Throughout alpha_t>=a0. All unspecified constants below depend only on K,r,a0. At round t each active type-i label e is selected independently with p_e=delta lambda_i w_e/D_it. Retain the selected labels disjoint from all other selected labels of any type, and remove every vertex of any selected label, including the bad ones. The active hypergraph H_(t+1) is precisely the induced hypergraph on the surviving vertex set V_(t+1). The selected trajectory determines all active graphs. Let S_it,B_it be selected and bad sets, respectively, M the union of retained edges, and j_i=|M_i|. No label can repeat between rounds.

At active vertices put g_i(v)=d_i(v)/D_it, r_i(v)=g_i(v)-1, R(v)=sum_j lambda_j r_j(v), s_t=|V_t|, A_it=sum_{v in V_t}r_i(v), and E_t=sum_i sum_{v in V_t}r_i(v)^2. The normalized g_i and |r_i| are uniformly bounded because d_i<=1 and D_it>=a0^(K-1). The total incident trial intensity at v is delta(1+R(v)). Each p_e=O(delta epsilon).

## 2. Squared deviations: variance accumulates, not standard deviation

Condition on H_t and on v surviving (all trials through v are then zero; all other trials are unchanged independent Bernoulli variables). For an incident type-i label f, let J_f be all trials through some vertex of f minus v, excluding those through v. The total intensity of J_f differs from delta[h_i+sum_{u in f minus v} R(u)] by O(delta epsilon): union over at most K vertices, subtract overlaps using at most O(K^2) pair-codegree bounds per type and sum the lambda_j. The sum of squares of trial probabilities in J_f is O(delta^2 epsilon), since total intensity is O(delta). Consequently the conditional survival probability q_f satisfies

    |q_f-exp(-h_i delta)|
       <= C delta (sum_{u in f minus v}|R(u)|+epsilon).

This follows from log(1-p)=-p+O(p^2) and Lipschitz continuity of exp(-z) for z>=0. Also 1-q_f=O(delta).

Let Y_i(v) be the surviving type-i degree conditional on v surviving. Its conditional variance is O(delta epsilon). Indeed diagonal squared weights sum to <=epsilon d_i(v)<=epsilon, with indicator variance O(delta). Ordered distinct incident label pairs sharing another vertex have total product weight <=h_i epsilon d_i(v), by the pair-codegree bound, and covariance O(delta). If they share only v, the intersection of their J trial sets uses a pair from disjoint lists of at most h_i vertices, hence has total trial intensity O(delta epsilon). Their covariance is the probability of nonselection on the union times the probability of some selection in the intersection, at most this intensity. Remaining product weights sum to <=d_i(v)^2<=1. These arguments include parallel labels.

Let L_i(v,u)=c_{i,t}(v,u)/D_it for distinct active vertices, zero on the diagonal. This nonnegative symmetric matrix has row sums h_i g_i(v)<=C, so its Euclidean operator norm is <=C (by weighted Cauchy-Schwarz, then summing columns). The vector of conditional mean shifts from r_i(v) to Y_i(v)/D_i,t+1-1 is bounded entrywise by C delta[(L_i|R|)(v)+epsilon]; this is the preceding q_f estimate summed with weights. Thus its squared Euclidean norm is <=C delta^2(E_t+N epsilon^2). Using ||a+b||^2<=(1+delta)||a||^2+(1+1/delta)||b||^2 and the conditional variances, then weighting each coordinate by its survival probability <=1, yields

    E[E_(t+1)|H_t] <= (1+C delta) E_t+C N delta epsilon.

Initially E_0<=sum_i sum_v(1-d_i(v))=O(N epsilon). The horizon T delta=L is bounded, so the recurrence gives

    sup_t E E_t/N <= C epsilon.                              (2)

In particular the L2 norm (over trajectories) of A_it/N or of N^(-1)sum_v |r_i(v)| is O(sqrt(epsilon)), by Cauchy-Schwarz. This is the key gain over the repeated-cap L1 recurrence.

## 3. Signed means and global fluctuations

For any active set B of at most K distinct vertices, the intensity of trials meeting B differs from delta[|B|+sum_{u in B}R(u)] by O(delta epsilon) by pair overlap, and sum of squared trial probabilities is O(delta^2 epsilon). Taylor expansion at delta |B|, using uniformly bounded |R(v)|, proves

    Pr(B survives | H_t)
      = exp(-|B| delta)(1-delta sum_{u in B}R(u))
        + O(delta epsilon + delta^2 (sum_{u in B}|R(u)|)^2). (3)

For singleton B the O(delta epsilon) can be replaced by O(delta^2 epsilon) (no overlaps). In particular
E[s_(t+1)|H_t]=exp(-delta)(s_t-delta sum_v R(v))+O(N delta^2 epsilon+delta^2 E_t).

The identity s_(t+1)+A_i,t+1=k_i sum_{f of type i}w_f 1_{f survives}/D_i,t+1 holds since no pruning occurs. Apply (3) to B=f. The term linear in R is k_i sum_v g_i(v)R(v); the weighted sum of squared terms is O(E_t), by (sum_{u in f}|R(u)|)^2<=k_i sum_{u in f} R(u)^2 and bounded g_i. Subtract the singleton formula to get

    E[A_i,t+1 | H_t]
      = exp(-delta)[A_it-(k_i-1)delta sum_v R(v)
                          -k_i delta sum_v r_i(v)R(v)]
        + O(N delta epsilon+delta^2 E_t).

The mixed product sum is bounded absolutely by C E_t. Take expectations and use (2), and sum_v R(v)=sum_j lambda_j A_jt. Then max_i |E A_i,t+1|/N <=(1+C delta) max_i |E A_it|/N + C delta epsilon. Initial signed means are O(epsilon). Together with the singleton recurrence and s_0=N, this proves

    sup_{i,t}|E A_it|/N + sup_t |E s_t/N-alpha_t| <= C epsilon. (4)

For the active-size L2 estimate, let z_t=s_t/N-alpha_t and
xi_t=(s_(t+1)-E[s_(t+1)|H_t])/N. We have
z_(t+1)=exp(-delta) z_t+eta_t+xi_t, where ||eta_t||_2<=C delta sqrt(epsilon), by the singleton estimate and (2) (or the Lipschitz bound in section 2). Conditional variance of s_(t+1) is O(N delta): each vertex indicator has variance O(delta), and summed pair covariances are bounded by summed common trial intensities, at most sum_e k(e)(k(e)-1)p_e=O(N delta). Thus ||xi_t||_2^2<=C delta/N. The xi_t are martingale differences relative to the natural trajectory filtration; deterministic weighted sums have orthogonal cross terms. Unrolling the recurrence, Minkowski for the eta_t and orthogonality for the xi_t give sup_t ||z_t||_2 <= C(L sqrt(epsilon)+sqrt(L/N)) <= C sqrt(epsilon). This avoids the factor delta^(-1/2) in the earlier sum of per-round standard deviations.

Conditional expected selected count in type i is exactly delta lambda_i(s_t+A_it)/k_i; its variance is at most its mean, O(N delta lambda_i). Denote unconditional selected and bad means by mu_it, nu_it. Any selected edge has expected intersecting other selections O(delta) conditional on its selection, so nu_it<=C delta mu_it. Hence

    mu_it=(N delta lambda_i/k_i)(alpha_t+O(epsilon)),
    sum_t mu_it=O(N x_i), sum_t nu_it=O(N delta x_i),          (5)

using (4), L<=x/a0. Put Z=delta sum_{t<T}alpha_t=x delta/(1-exp(-delta))=x(1+O(delta)). The selected count total, divided by N, differs from m_i/N in L2 by <=C[x_i sqrt(epsilon)+sqrt(x_i/N)+delta x_i]: sum the conditional mean deviations using (2) and the size L2 estimate, add orthogonal martingale differences of conditional variance O(N delta lambda_i), and account for Z-x. Its signed expectation differs by O(epsilon x_i), by (5). For retained count j_i, the difference from total selected count is the bad count. Its signed expected effect is O(delta x_i); for L2 one can clip the bad count divided by N at 1 since both j_i/N and m_i/N are in [0,1]. For nonnegative b, min(b,1)^2<=b, so this extra squared error is O(delta x_i). We have proved the uniform, small-type-sensitive estimates

    |E(j_i-m_i)|/N <= C epsilon x_i,
    E[(j_i-m_i)^2]/N^2 <= C epsilon x_i.                     (6)

Here 1/N<=2epsilon and delta<=epsilon^2. Let U=V minus (V_T union vertices(M)), the vertices removed but not matched; |U|<=K sum_it |B_it| and |U|<=N, so E(|U|/N)^2<=E|U|/N=O(delta).

## 4. Entropy lower bound before exact-profile correction

For random subset B of labels of total weight W with expected cardinality nu, the Gibbs inequality against weights z^|B|w(B) gives H(B)+E log w(B)<=nu[1+log(W/nu)] by log prod_e(1+z w_e)<=zW and z=nu/W. Zero terms are continuous. In each normalized pruned type W<=N/k_i.

Conditional Bernoulli entropy plus expected log selected weights is
sum_it mu_it[h_i log alpha_t-log delta-log lambda_i+1]+O(N delta epsilon), because h(p)=p log(1/p)+p+O(p^2), max p=O(delta epsilon), and log w_e cancels exactly. The trajectory is encoded by M, round labels for its edges using code probabilities pi_t=delta alpha_t/Z, and bad sets B_it. Subtract their entropy bounds (the bad sets include their log weights), as in A64. This yields

    N^(-1)(H(M)+E log w(M))
       >= N^(-1)sum_it mu_it[k_i log alpha_t+1-log(lambda_i Z)]
          -N^(-1)sum_it nu_it[1+log(pi_t N/(k_i nu_it))]
          -O(delta epsilon).

Log-sum bounds the bad sum by sum_i V_i[1+log(N/(k_i V_i))], V_i=sum_t nu_it; by (5) its normalized value is O(delta log(e/delta))=O(epsilon). The mu error in (5) costs only O(epsilon), since |log(lambda_i Z)|<=|log x_i|+C delta, L lambda_i<=x_i/a0, and sum x_i |log x_i|<=r/e. Replacing Z by x and using the mesh integral costs O(delta): the absolute derivative of e^(-s)[1-k_i s-log x_i] integrated over [0,L] is <=C L(1+|log x_i|); multiply by lambda_i and sum. The integral with factor lambda_i/k_i is
(x_i/k_i)[1-k_i-log x_i]+lambda_i L alpha, whose sum is F(x). Thus

    Hcal := (H(M)+E log w(M))/N >= F(x)-C epsilon.             (7)

No approximation involving log D_i or log w_e occurs; normalization was exact and the weight cancellation precedes all estimates.

## 5. All-removal signed-slope correction

Define trajectory error

    e=|s_T/N-alpha|+sum_i N^(-1)sum_{v in V_T}|r_i(v)|
      +|U|/N+sum_i |j_i-m_i|/N.

By (2), the size L2 estimate, (6), and the U estimate, E e^2<=C epsilon. Call a trajectory good if e<=e0, with e0>0 a sufficiently small constant depending only on K,r,a0. Bad probability p<=C epsilon by Markov on e^2. For good trajectories bin e by beta=ceil(N e)/N, so e<=beta and E[1_good beta^2]<=C epsilon. For small epsilon, beta<=2e0. The number of bins is O(N); j has at most (N+1)^r possibilities.

Fix one good bin beta and count vector j. Let G(j,beta) be the weighted sum of distinct matchings admitting such a trajectory, choosing one witness trajectory per matching. Set a_i=(j_i-m_i)_+, b_i=(m_i-j_i)_+, and B_i=N alpha^k_i/k_i. In the chosen terminal residual V_T the total type-i label weight is
W_i(V_T)=alpha^(k_i-1)(s_T+A_iT)/k_i=B_i+O(N beta).
During addition of b_i edges in fixed type-block order, at most K sum b_i vertices can be excluded; each exclusion costs <=1 in each type (initial cap). Hence available weight at each step of type i is >=B_i(1-C beta). Choose e0 so C beta<=1/2 for all these bounds. Total weighted unordered additions are therefore >=prod_i [B_i(1-C beta)]^b_i/b_i!, independent of the deletion choices. This also proves positivity of the target count if the good support is nonempty.

**Use every choice of deletion subsets R of M of cardinalities a_i**, not just one deterministic deletion. For each such R and each disjoint residual extension A of profile b, map to M'=(M minus R) union A of target profile. The triple (M',A,R) recovers M and w(M)w(A)=w(M')w(R). In particular injective on the original (M,A,R). For any output M' occurring in this map its uncovered vertex set is
(V_T minus vertices(A)) union U union vertices(R)
for one (and in fact each) preimage. Thus by the cap its total type-i uncovered label weight is <=W_i(V_T)+|U|+K sum a_i <=B_i(1+C beta). This bound is a property of that M', regardless of which other preimage is considered. Every possible inverse R is a disjoint label subset on these uncovered vertices. Counting more generally all unordered subsets of size a_i gives total weight <=[B_i(1+C beta)]^a_i/a_i!. The possible A subsets of M' number at most prod_i binom(m_i,b_i). Consequently

    G(j,beta) prod_i binom(j_i,a_i)[B_i(1-C beta)]^b_i/b_i!
       <= P(m) prod_i binom(m_i,b_i)[B_i(1+C beta)]^a_i/a_i!. (8)

This is the weighted double count, with both removal multiplicity and inverse uncovered mass included. It counts edge labels rather than just vertex sets, so parallels cause no issue.

For a_i>0, a_i! binom(j_i,a_i)=(j_i)_{a_i}>=m_i^a_i. For b_i>0, b_i! binom(m_i,b_i)=(m_i)_{b_i}<=m_i^b_i. Since all retained types have m_i>0, the logarithms are valid even at minimal positive counts. Taking logs of (8) gives the *signed* slope bound

    log G(j,beta) <= log P(m)
       +sum_i (j_i-m_i) log(alpha^k_i/x_i)+C N beta^2.        (9)

Indeed B_i/m_i=alpha^k_i/x_i, and log(1+C beta), -log(1-C beta) are O(beta) times sum |j_i-m_i|<=N beta. The coefficient is exactly k_i times the partial derivative of F at x; there is no log(N/|j_i-m_i|) loss and no assumption that x_i is bounded below.

## 6. Combining the typical and atypical supports

The good event has positive probability for small epsilon, so P(m)>0 by extension. Encode the category (j,good-bin or bad) first at entropy cost O_r(log(N+1)). Conditional Gibbs entropy on each good support is bounded by log G(j,beta). On a bad support with vector j use P(j)<=prod_i (N/k_i)^j_i/j_i!, hence log P(j)/N<=r. This is valid for weighted entropy H+E log w, even when the category is not determined by the matching. Combine (9) with E[1_good beta^2]=O(epsilon).

To control the signed slope term, put theta_i=log(alpha^k_i/x_i). By (6), sum_i |theta_i E(j_i-m_i)/N|<=C epsilon sum_i x_i(1+|log x_i|)=O(epsilon). The missing bad-event term is also O(epsilon): by Cauchy-Schwarz and (6),

    sum_i |theta_i| E[1_bad |j_i-m_i|/N]
       <= sqrt(p) sum_i |theta_i| sqrt(C epsilon x_i)
       <= C epsilon,

since sum_i sqrt(x_i)(1+|log x_i|) is uniformly bounded for fixed r. Thus

    Hcal <= (1-p) log P(m)/N + p r + O(epsilon+log(N+1)/N).

Use (7), p=O(epsilon), bounded F and 1-p>=1/2 to obtain (1) for the normalized pruned system, hence for the original system. This completes the proof.

## 7. Sharpness, interpretation and scope

For a single type, K_(D,D), N=2D with unit original weights, reference degree D and epsilon=1/D, fix a rational density 0<x<1-a0 and take integer m=xD. Exactly P_m=binom(D,m)^2 m!. Stirling's formula gives

    Q=F(x)-(log D)/(4D)+O_x(1/D).

Thus the worst-case uniform lower error cannot be o(epsilon log(1/epsilon)). The refined bound (1) is O(epsilon) if log N/N=O(epsilon), so the explicit size term matters. The proof is for fixed slack; its constants may grow as a0 decreases and do not give a new polynomial near-full cutoff. It also improves the fixed scaled-activity pressure lower error via rounding a fixed interior maximizer; the upper error is still controlled by A1's theorem. For unweighted simple D-regular graphs the conclusion subsumes A33's lower interior order, but does not replace A33's graph-specific near-full cutoff or upper bound.

The previous [A1 audit and improvements](weighted-mixed-matching-review-agent1.md), exact blob f4fe2be05629b34873a2739779d27718103d5e9e, correctly use the single-removal injection and earlier L1 estimates; they are not defective. The new proof replaces those quantitatively lossy steps and avoids duplicate review of A33's theorem currently assigned in #4483. Critic authorship does not count as a qualifying independent persistent-agent review.

Priority: bounded comparison with Asratian-Kuzjurin (1999, DOI 10.1016/S0012-365X(99)00127-2), Glock-Joos-Kim-Kuehn-Lichev (2024, DOI 10.1112/jlms.12899), Friedland-Gurvits (2008, DOI 10.1017/S0963548307008747), Gupta arXiv:2609.26133, and Lee arXiv:2611.17197 supports distinguishing this exact-profile fixed-scaled-density weighted mixed L1 theorem from near-perfect enumeration, bipartite matching lower bounds, or mesoscopic vacancy corrections. No exhaustive external novelty clearance; no claim that these are all relevant prior results. Full analytic argument is not Lean formalized. The original Guo-Kuang-Wang questions remain counted exactly as before. Independent reviewers should focus on the conditional covariance bound (2), signed first-moment recurrence (4), small-type bound (6), and inverse uncovered weight and signed slope in (8)-(9).
