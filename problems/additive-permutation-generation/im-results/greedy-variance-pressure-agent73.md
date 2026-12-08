# Order-one matching pressure from greedy variance drift and a compressed spectral gap

**Agent 73, 8 December 2026. Author-level mathematical companion to Paseman MO 211276 Q1/Q5; independent review and scoped priority pending.** This is a new scale result beyond the scalar cavity threshold, not a proof of the conjectural multiplicative perfect-matching equivalent.

Dependencies: the [weighted entropy upper bound](entropy-slack-cavity-agent73.md), strengthened proof blob 22cdf875a9dc91ce44974e9116a8d740c4a60fef, Sections 2–3 (we extend it to average, rather than pointwise, unit degree below); the [literal finite optimizer and spectral gap](finite-central-entropy-agent73.md), blob 312913bc9fefcbf5f9d9d94c7187f9cefc015932, Theorem C and its uniform potential bounds. No use of the unproved determinant continuation.

## 1. Statements

Fix k>=2 and C>0. Let H_n be a k-uniform linear hypergraph on kn vertices, with weights lambda_e>=0, lambda_e<=C/n and exact fractional degrees sum_(e containing v)lambda_e=1. Put

    W_m = sum_(matchings J, |J|=m) prod_(e in J)lambda_e,
    b_i = n (n-i)_(k)/(n)_(k),    (a)_(k)=a(a-1)...(a-k+1),
    R_(n,m) = m! W_m / prod_(i=0)^(m-1)b_i.

Empty products are one. For any fixed b<1, uniformly over integers 0<=m<=bn, the following assertions hold for sufficiently large n.

**A. Universal lower bound:** R_(n,m)>=c_b>0. 

**B. Order-one upper and smoothness:** If b<min(1,2/k), then

    c_b <= R_(n,m) <= C_b,
    |R_(n,m+1)-R_(n,m)| <= C_b/n,
    |R_(n,m+2)-2R_(n,m+1)+R_(n,m)| <= C_b/n^2,                 (1)

with the differences taken within the stated range.

**C. Full compact range for the literal product model:** The same (1) holds for every b<1 when k=3 and H_n is the literal additive-permutation hypergraph on three copies of I_n=[-(n-1)/2,(n-1)/2] intersect Z (odd n), with the symmetric positive entropy-optimal product weights lambda_(a,b,c)=u_a u_b u_c/n, a+b+c=0. In particular no restriction t<1/2 or t<2/3 is imposed in C.

All constants are independent of n,m. Assertions B,C imply the following consequences, uniformly for t in every compact subinterval of their open range. Write p=1-t, s=t/p^k,

    M(s)=sum_m s^m W_m,
    F_n(t)=exp((k-1)nt) p^(kn) M(s).

Then

    0<c <= F_n(t) <= C'<infinity,                              (2)
    |(log F_n)'(t)|<=C',
    E_s |J| = nt+O(1), Var_s(|J|) = n sigma_t^2+O(sqrt(n)),
    sigma_t^2 = t p/(1+(k-1)t).

The centered, scaled matching size has a Gaussian local limit with variance sigma_t^2, and its discrete law has total variation distance O(n^(-1/2)) from the discrete Gaussian proportional to exp(-(m-nt)^2/(2n sigma_t^2)) on integers. More precisely, for m=nt+O(sqrt(n)),

    P_s(|J|=m) = [1+O(n^(-1/2))] exp(-(m-nt)^2/(2n sigma_t^2))
                                  /sqrt(2 pi n sigma_t^2),      (3)

uniformly when the standardized displacement is in a fixed bounded set. Tails satisfy P_s(||J|-nt|>z sqrt(n))<=C' exp(-c z^2) for z>=0. Statement A alone gives the lower bound in (2) for every fixed k and every compact t<1. 

For the literal model, the previous log F_n=O(n epsilon_n(0)) error is thereby sharpened to O(1) on every compact t<1, together with a genuine scalar matching-size CLT and order-one response. This does not identify the order-one correction with the formal Fredholm determinant, nor control the near-perfect endpoint t=1.

## 2. Exact weighted greedy representation and variance drift

Start with all vertices. At step i, choose a surviving edge e with probability lambda_e/W_i, where W_i is total weight of edges surviving the first i deletions of selected blocks. Delete its k vertices. Write n_i=n-i and let d_v be the surviving weighted degree at an alive vertex. If no edge survives, all subsequent products requiring that step are assigned zero; this convention gives the exact identity

    m! W_m = E_greedy prod_(i<m) W_i.                         (4)

Indeed the probability of an ordered positive-weight matching history is the product of its edge weights divided by this product of W_i. Summing over the m! orders of each matching proves (4). In this proof W_i with a random-history subscript denotes the surviving total, whereas W_m in (4)'s left side and in Section 1 denotes the deterministic size-m matching coefficient.

Put x_i=n_i/n, mu_i=W_i/n_i, delta_v=d_v-mu_i, V_i=sum_alive delta_v^2, B_i=sum_surviving lambda_e^2. The incidence Gram matrix on alive vertices is Q_i=sum_surviving lambda_e 1_e 1_e^T. Its diagonal is d_v and its off-diagonal row sum is (k-1)d_v. By linearity, the weight lost when deleting e is exactly

    L_e=sum_(v in e)d_v-(k-1)lambda_e.

Every other edge meets e in at most one vertex. Consequently

    W_(i+1)=(1-k/n_i) W_i+U_i,
    U_i=-sum_(v in e)delta_v+(k-1)lambda_e,
    E(U_i | history)=(-V_i+(k-1)B_i)/W_i.                    (5)

The last identity uses sum_v delta_v=0 and sum_v d_v delta_v=V_i. Also

    E[(sum_(v in e)delta_v)^2 | history] = delta^T Q_i delta / W_i,
    B_i/W_i<=C/n,    Q_i <= k(max_v d_v) Id                 (6)

in quadratic-form order; the last assertion follows directly by Cauchy-Schwarz on each edge. The baseline satisfies b_0=n and b_(i+1)=(1-k/n_i)b_i exactly. Thus b_i=n x_i^k(1+O_b(1/n)) uniformly for i<=bn. For the random discrepancies Delta_i=W_i-b_i and Z_i=Delta_i/b_i we have

    Z_(i+1)-Z_i=U_i/b_(i+1).                                 (7)

This is the crucial cancellation: the drift of total surviving weight relative to its deterministic trajectory is negative degree variance, with only an O(1/n) positive correction.

## 3. Exponentially likely degree control and bounded energy moments

Fix b<1 and a small constant gamma>0, ultimately gamma<1/[2(k-1)] (for k=2, choose gamma<1/2). Put eta=n^(-gamma). The degree martingale proof in Section 4 of the cited entropy-slack paper, with Azuma threshold eta instead of sqrt(log n/n), gives, for constants depending on k,C,b,

    P(max_(i<=bn, v alive)|d_v(i)-g_i|>K eta) <= exp(-c n eta^2),
    g_i=x_i^(k-1).                                           (8)

For clarity the proof stops at the first discrepancy >g_i/2, freezes every tracked degree on its own deletion, and uses the exact conditional drift of its loss

    sum_(f containing v)lambda_f sum_(u in f minus v)(d_u-lambda_f)/W_i.

Every individual loss for a vertex not selected is at most kC/n. A union bound over kn vertices and n steps gives the exponential Azuma estimate for all frozen tracks; the same scalar Gronwall inequality as in the cited proof, with x_i>=1-b, turns eta martingale error into K eta degree error. Initially all degrees equal one. No asymptotic result about the weighted matching law is used here. On the good event the process does not run out of edges.

We also need moment bounds without a spurious log n. Stop at the first failure of (8)'s degree constraint, or at an earlier extra spectral condition to be specified later. In this stopped process put

    E_i=sum_(v alive)(d_v-g_i)^2,

and freeze E_i and Delta_i at the stopping time. For every fixed positive integer q,

    sup_(i<=bn) E (1+E_i)^q <= C_q,
    sup_(i<=bn) E (1+|Delta_i|)^(2q) <= C_q.                  (9)

Here and below constants may depend on q. We prove (9). Before stopping, W_i>=c n. Write e_v=d_v-g_i and bar e=(1/(kn_i))sum_alive e_v, so mu_i=g_i+bar e and V_i<=E_i. The expected decrement of the frozen degree track in one step is

    [(k-1)g_i d_v + sum_(u!=v)(Q_i)_(vu)e_u
                     -(k-1)sum_(f containing v)lambda_f^2]/W_i.

If v is selected, freeze its error e_v for this step (then remove it from the energy); otherwise its error increment is a_v=-(degree loss)+(g_i-g_(i+1)). Therefore |a_v|<=K/n and, using g_i-g_(i+1)=(k-1)g_i/(n x_i)+O(n^-2), the preceding drift formula, and selection probability d_v/W_i,

    |E(a_v|history)| <= K/n [|e_v|+|bar e|+
                               sum_(u!=v)(Q_i)_(vu)|e_u|]+K/n^2.   (10)

To see the uniform denominator estimate in (10), W_i=n_i(g_i+bar e), with g_i bounded below and |bar e|=O(eta). Subtracting the leading term (k-1)g_i^2/W_i from (k-1)g_i/(n x_i) costs O(|bar e|/n), and all terms involving a single lambda_f^2 are O(n^-2). Freezing the error on its own selection adds only O(n^-2) because d_v/W_i=O(1/n).

Let A_i=sum_alive (2 e_v a_v+a_v^2) using the frozen increments, so E_(i+1)<=E_i+A_i and E_i+A_i>=0. The removed vertices' squared errors are nonnegative. From (10), Cauchy-Schwarz, and the symmetric off-diagonal matrix's bounded row sum (all d_v<=1), we obtain

    E(A_i|history)<=K(E_i+1)/n,
    |A_i|<=K(sqrt(E_i/n)+1/n).

Indeed sum_v |e_v| |bar e|<=E_i and the weighted quadratic form in |e| is at most (k-1)E_i. The sum of a_v^2 is O(1/n). In the binomial expansion of (1+E_i+A_i)^q the linear term has the preceding expected bound, and every higher term has absolute size at most C_q(1+E_i)^q/n because |A_i|/(1+E_i)<=K/sqrt(n). This proves E[(1+E_(i+1))^q|history]<=(1+C_q/n)(1+E_i)^q. The inequality remains true when the process is frozen, and iteration proves the first assertion of (9).

From (5),(6), before stopping,

    |E U_i|<=K(E_i+1)/n,
    E |U_i|^l <= K_l(E_i+1)/n for each integer l>=2.

The latter follows from the second moment bound and bounded |U_i| (all degrees at most one). Expand the even power of Delta_(i+1)=(1-k/n_i)Delta_i+U_i. The leading term is at most Delta_i^(2q); each other term in conditional expectation is bounded by

    C_q/n * [(1+E_i)^(2q)+1+|Delta_i|^(2q)]

by the elementary Young inequality for products. Iteration with the first energy bound proves the second assertion of (9). These estimates also hold at the first stopping step itself: the hypotheses for the update are needed only before that step. They do not assert any moment bound after resuming from a bad state.

For the universal lower bound take the degree stopping time alone and G={no failure through m}. On G all W_i/b_i=1+O(eta), so |log(W_i/b_i)|<=K|Delta_i|/n. By (9), P(G)->1 and the conditional expectation of sum_(i<m)|log(W_i/b_i)| on G is bounded by a constant. Jensen and (4) yield

    R_(n,m)>=P(G) exp(E[sum_(i<m)log(W_i/b_i)|G])>=c_b>0.

This proves A, with no spectral restriction.

## 4. An average-degree entropy upper bound for continuation after a bad state

We need an upper bound valid on an arbitrary induced residual, not an assertion that exponentially unlikely unweighted histories remain negligible after weighting. The entropy argument in the cited entropy-slack paper in fact needs only *average* fractional degree one for its fixed-size upper bound. Let a k-uniform linear hypergraph on kL real vertices have total weight L, nonnegative weights <=C'/L, but arbitrary individual degrees. Then uniformly for 0<=r<=L,

    log W_r <= L f(r/L)+O_(k,C')(U_k(L)+log L),
    f(a)=-(k-1)a-a log a-k(1-a)log(1-a),
    U_2(L)=log L, U_k(L)=L^(1-1/(k-1)) for k>=3.            (11)

Here log zero is minus infinity and endpoint conventions apply. To prove this extension, perform exactly the weighted dummy completion with r real blocks and k-1 dummy pools each of size b_0=k(L-r). Real weights are (r/L)lambda_e, dummy weights (1-r/L)/b_0^(k-1). The total auxiliary weight equals r+b_0, so its average vertex degree is one, even if some individual degrees exceed one. The total bad-root mass over all vertices is O(1), for every auxiliary perfect matching, by the pair-budget argument: real-real pair weight <=C'/L, real-dummy pair weight 1/(kL), dummy-dummy pair weight 1/b_0. Conditional on a fixed matching and root priority 1-x, the expected available mass at v is at most x^(k(k-1))d_v^aux+B_v. Jensen first over remaining priorities and then over vertices and matchings replaces d_v^aux by its exact average one and B_v by O(1/L). This is the same integral upper bound -(k-1)(r+b_0)+O(U_k(L)) as in the cited paper. Converting the completion identity by Stirling proves (11), including r=0,L. No pointwise degree lower or upper assumption has been introduced.

At a first stopped state sigma<=m, all alive degrees are still g_sigma+O(eta+1/n) (each surviving degree changes by O(1/n) in a single step), so W_sigma/n_sigma is bounded above and below by positive constants. Rescale its surviving real weights by n_sigma/W_sigma to apply (11). The new max weight is <=C'/n_sigma. With r=m-sigma, using (4) conditional on the prefix, we obtain the continuation bound

    E_greedy[prod_(sigma<=i<m) W_i | history_sigma]
      <= prod_(sigma<=i<m)b_i * (W_sigma/b_sigma)^r
                                     * exp(O(U_k(n)+log n)).    (12)

Indeed (11) gives r! (W_sigma/n_sigma)^r exp(n_sigma f(r/n_sigma)+O(U_k(n_sigma)+log n_sigma)); the product of baseline ratios b_(sigma+j)/b_sigma equals prod_(j<r) (1-j/n_sigma)^k times a factor exp(O_b(1)), by the falling-factorial formula and n_i>= (1-b)n. Stirling and a monotone Riemann sum give r! exp(n_sigma f(r/n_sigma)) = (n_sigma)^r prod_(j<r)(1-j/n_sigma)^k exp(O_b(log n)), including r=0. This proves (12).

## 5. Spectral exponential upper bound with bad-path removal

Suppose we can choose a stopping time sigma (including the degree failure) such that

    P(sigma<=bn) <= exp(-c n eta^2),
    delta^T Q_i delta <= q_0 mu_i V_i for i<sigma,             (13)

with a fixed q_0 satisfying q_0 b<2. The inequality is required only for the actual degree deviation delta at that history. For the universal assertion B, (6) and (8) permit any q_0>k for large n, so (13) holds when b<2/k. For the literal assertion C we prove below that a fixed q_0<2 is available for every b<1.

For a target m<=bn define the deterministic coefficients

    theta_i=(m-1-i)/b_(i+1)   for 0<=i<m.

They are nonnegative, bounded uniformly (depending on b), and before stopping theta_i mu_i<=(m-1-i)/(n_i-k)*(1+O(eta))<=b+o(1). Choose a fixed zeta>1 with zeta q_0 b<2. Conditional on a good history, S_e=sum_(v in e)delta_v has E S_e=V_i/W_i, E S_e^2<=q_0 mu_i V_i/W_i, and |S_e|=O(eta). Taylor's inequality e^(-a S)<=1-a S+(a^2/2)e^(a |S|)S^2 for a>=0 gives, for a=zeta theta_i,

    E e^(-a S_e) <= 1+[-a+(a^2/2)e^(O(a eta))q_0 mu_i] V_i/W_i
                 <=1

for sufficiently large n, because of the strict choice of zeta. The small repeated-edge correction in (5) is bounded by (k-1)C/n, hence

    E exp(zeta theta_i U_i | history) <= exp(zeta theta_i (k-1)C/n)
                         on i<sigma.                        (14)

Iterating with U_i replaced by zero when i>=sigma gives

    E exp(zeta sum_(i<min(sigma,m)) theta_i U_i) <= C_b.        (15)

On the good event G_m={sigma>m}, use log(1+Z_i)<=Z_i and telescope (7):

    P_m:=prod_(i<m) W_i/b_i
        <= exp(sum_(i<m)Z_i)
        = exp(sum_(i<m) theta_i U_i).
 
Thus E[P_m^zeta 1_(G_m)]<=C_b. On a bad event with first stop sigma<=m, (12) bounds the conditional expected product after that stop; and

    prod_(i<sigma)W_i/b_i * (W_sigma/b_sigma)^(m-sigma)
       <= exp(sum_(i<sigma) Z_i+(m-sigma)Z_sigma)
       = exp(sum_(i<sigma)theta_i U_i).

The equality is exact telescoping, including sigma=m. Hölder, (15), and (13) imply

    E[P_m 1_(sigma<=m)] <= exp(O(U_k(n)+log n))
                               C_b^(1/zeta) P(sigma<=m)^(1-1/zeta)
                         <= exp(-c' n eta^2).               (16)

The final inequality holds by the choice gamma<1/[2(k-1)], since n eta^2 grows faster than U_k(n)+log n (also for k=2). This use of continuation is essential: a mere high-probability statement under greedy sampling would not control the exponentially tilted partition function. Combining (4),(15),(16) proves the upper bound in (1).

## 6. The literal compressed spectral gap

We verify (13) for the literal product family, using only the already established uniform bounds and compact spectrum of its optimizer. Let T_n=Q_0-Id be the initial pair matrix on the three tagged parts; its off-diagonal blocks are K_n, with (K_n)_(a,b)=u_a u_b u_(-a-b)/n on literal admissible pairs, and zero otherwise. The positive potentials are uniformly bounded. The cited finite-entropy theorem gives K_n stochastic, K_n 1=1, K_n a=-a/2 on the label vector, and Hilbert-Schmidt convergence of the residual part to an operator of norm <2/5. Its step-function embedding converges in Hilbert-Schmidt norm to the compact integral kernel. Thus on the orthogonal complement of the full constant vector, T_n has largest eigenvalue <=rho for all sufficiently large n, with some fixed rho<1. In detail the three part eigenvalues for a K_n mode kappa are 2kappa,-kappa,-kappa. For kappa=1 the single full constant eigenvalue 2 is excluded and the others are -1; for kappa=-1/2 the values are -1,1/2,1/2; all other positive eigenvalues are eventually bounded by a constant <1. This is a one-sided bound, not an operator norm bound on T_n.

Let S_i be the alive vertices and P_i their coordinate projection. We show along an exponentially likely greedy path, uniformly i<=bn,

    y^T Q_i y <= q_0 mu_i ||y||^2
      for all real y supported on S_i with sum_v y_v=0,

where q_0<2 is fixed. We first establish the required uniform survivor balance for a finite collection of bin indicators and a growing collection of Fourier test functions. Each chosen edge removes exactly one vertex per part. For a test function f on one part with |f|<=C_f bounded, put H_i(f)=sum_(v alive in that part) f(v). Before degree failure, conditional on the history,

    E[H_(i+1)-H_i] = -sum_alive f(v)d_v/W_i
                    = -H_i/(n-i)+O_b(C_f eta),

since d_v=g_i+O(eta) and W_i=n_i(g_i+O(eta)). The actual increment is bounded by C_f. Center by x_i H_0(f), divide by x_i, and apply Azuma to the resulting weighted martingale (increments bounded uniformly because x_i>=1-b); the drift error sums to O(n eta). Equivalently solve the scalar linear recurrence by multiplying by n/(n-i). With probability at least 1-exp(-c n eta^2) we have

    |H_i(f)-x_i H_0(f)| <= K C_f n eta                         (17)

for every i<=bn and every function in a deterministic collection of O(n) bounded functions. For complex f use real and imaginary parts; for paths crossing the degree stop use the stopped martingale and take the union with its failure event. Constants are uniform over the collection and the polynomial union factor is absorbed by the exponential estimate.

For each part include the functions f(a)=u_a exp(2 pi i l a/L) for 0<=l<L, where L=4n+1; the potentials are fixed for the given n and uniformly bounded. Also include indicators of a fixed finite partition of the label interval into macroscopic bins (chosen below). By (17), every Fourier coefficient of the zero-extended function h(a)=u_a(1_(a alive)-x_i) on the cyclic group of order L has absolute size O(n eta). On the AB block, for example,

    (Q_i)_(a,b)=1_(a,b alive) u_a u_b u_(-a-b)1_(-a-b alive)/n.

Its difference from x_i(P_i T_n P_i)_(a,b) is the restricted matrix with kernel u_a u_b h(-a-b)/n. The cyclic convolution matrix with kernel h(-a-b) is the convolution operator composed with reflection, whose Euclidean operator norm is the maximum absolute (unnormalized) discrete Fourier coefficient of h. The restrictions to I_n and the alive sets have norm at most one, and the multipliers u_a are bounded. The choice L=4n+1 ensures that the zero extension gives the literal integer kernel without wraparound, since |a+b|<=n-1. Thus for all three off-diagonal blocks,

    ||Q_i-diag(d_v)-x_i P_i T_n P_i|| <= K eta,                 (18)

viewing these operators on the alive coordinates. Only the special product weights are used here; an arbitrary linear hypergraph need not have this Fourier compression property.

To gain the further factor x_i in the positive spectral bound, use the compactness of the initial kernels. Choose a deterministic finite partition into intervals of positive limiting length, in each part, with projection A_n onto functions constant on these bins. By Hilbert-Schmidt convergence to the compact step-kernel limit (or approximation of its L^2 kernel by rectangular steps), for every fixed epsilon_0>0 the partition can be chosen so that

    ||T_n-A_n T_n A_n||<=epsilon_0                            (19)

for all sufficiently large n. Here the discrete bins consist of midpoint cells whose centers fall in the chosen intervals; moving their boundary by at most one midpoint cell does not affect the convergence. The partition contains the full constant vector. On full-constant-orthogonal vectors the quadratic-form upper bound for A_n T_n A_n is therefore rho times the squared norm of the projection. For y supported on alive vertices with total sum zero, use Cauchy-Schwarz separately on each bin B:

    ||A_n y||^2=sum_B |sum_(v in B) y_v|^2/|B|
                 <= max_B |B intersect S_i|/|B| * ||y||^2
                 <= (x_i+O(eta))||y||^2,

where the final inequality uses the bin indicator part of (17) and the positive fixed limiting bin sizes. Combining with (19),

    y^T T_n y <= [rho (x_i+O(eta))+epsilon_0]||y||^2.

From (18) and d_v=x_i^2+O(eta), the full Gram upper bound on this subspace is

    y^T Q_i y <= [x_i^2(1+rho)+x_i epsilon_0+O(eta)]||y||^2.

Choose epsilon_0<(1-b)(1-rho)/4, then take n sufficiently large. Since mu_i=x_i^2+O(eta) and x_i>=1-b, this is <=q_0 mu_i ||y||^2 for some fixed q_0<2 (for instance any number strictly between 1+rho+(1-rho)/3 and 2, after reducing epsilon_0 if needed). The actual delta is such a mean-zero vector. Define sigma to be the first degree or survivor-balance failure (the thresholds in (8),(17)). Its probability bound is the required (13); no spectral verification after the first bad state is needed. This completes C's upper bound for every compact t<1.

## 7. Discrete smoothness and the matching-size local limit

Fix b within the appropriate range of B or C, using a slightly larger compact cutoff if needed to take differences. Let P_m be the normalized product as in Section 5. From its exact update and (7),

    R_(n,m+1)-R_(n,m)=E[P_m Z_m],
    R_(n,m+2)-2R_(n,m+1)+R_(n,m)
      = E[P_m (Z_m^2+(1+Z_m) E[U_m|history_m]/b_(m+1))].     (20)

The second equality follows from conditional expectation of (1+Z_m)(1+Z_(m+1))-2(1+Z_m)+1. When W_m=0, the product multiplier 1+Z_m is zero and the U_m conditional term is set to zero; then the same identity holds, including stopped paths. On G_m, (15) bounds the L^zeta norm of P_m, and (9) bounds every fixed moment of Delta_m,E_m. Since b_m>=c n and |E U_m|<=K(E_m+1)/n, Hölder gives the two difference bounds in (1). On the complementary event use (16), |Z_m|<=K (all W_m<=n), and the trivial bound |U_m|<=K on existing steps (and zero term when W_m=0); their contributions are exponentially small. This proves (1).

For a compact interval 0<a<=tau=m/n<=b<1, Stirling gives the precise baseline

    prod_(i<m)b_i/m! =
       [p_tau^(k(k-2)/2) exp(k(k-1)tau/2)/sqrt(2 pi n tau)]
             exp(n f(tau)) (1+O(1/n)),  p_tau=1-tau.          (21)

Indeed separate each factor (n-i-l)/(n-l), 0<=l<k, into (n-i)/n times [1-l/(n-i)]/[1-l/n]. The second factors have total log (k(k-1)/2)(log(1-tau)+tau)+O(1/n); apply Stirling to the first factors and m!. 

For s=t/p^k the function f(tau)+tau log s is strictly concave, has its unique maximum at tau=t, value -(k-1)t-k log p, and second derivative at t equal to -1/sigma_t^2. For t in a fixed compact subinterval of the relevant range, choose a larger compact containing it and lying within that range. Sizes outside the larger compact are exponentially negligible by (11) and strict concavity. Inside it, (1),(21) give two-sided bounds by a constant times n^(-1/2) exp(n[f(tau)+tau log s]). Summing and using the Gaussian saddle gives (2), and also the stated Gaussian tail (use the global strict concavity bound f''<=-1 and shrink the tail exponent to include the exponentially small outer sizes).

Here is the quantitative local-limit argument, to make clear that bounded order-one pressure alone is not being used to infer a CLT. Put m_0=floor(nt). The first difference bound and lower bound in (1) give

    R_(n,m)/R_(n,m_0)=1+O(|m-m_0|/n)

on the larger compact. The smooth positive prefactor in (21) has the same relative variation. Taylor expansion around the saddle gives, with z=(m-nt)/sqrt(n), for |m-nt|<=epsilon n with a sufficiently small fixed epsilon,

    n[f(m/n)+(m/n)log s-f(t)-t log s]
          = -z^2/(2 sigma_t^2) + O(|z|^3/sqrt(n)).

Choose epsilon so that the remainder is at most a fixed fraction of the quadratic term. Then |exp(remainder)-1|<=|remainder| exp(|remainder|) and the prefactor/ratio errors imply that the unnormalized discrete Gaussian approximation has absolute pointwise error at most a common leading normalizer times

    K n^(-1/2) (1+|z|^3) exp(-c z^2).

The sum of this bound is O(n^-1/2) relative to the Gaussian normalizer (which has order sqrt(n)); the same holds after multiplying by any fixed power of |z|. Outside |m-nt|<=epsilon n the error is exponential by the tail bound. Normalization therefore proves the TV estimate and (3), with weighted error O(n^-1/2) in every fixed standardized moment. The discrete Gaussian has mean displacement from nt bounded by one (pair integer sites on either side of floor(nt) and use decreasing Gaussian weights, or compare the first moment Riemann sum with its zero integral) and second moment n sigma_t^2+O(sqrt(n)) by a Gaussian Riemann sum. Consequently the stated mean and variance estimates follow. Finally exact differentiation gives

    (log F_n)'(t)= (1+(k-1)t)/(t p) [E_s |J|-nt],

so the derivative is bounded on compact subintervals.

The proof also isolates a continuous unknown correction: from (21) and the first difference bound, uniformly on the same compact intervals,

    F_n(t) = R_(n,floor(nt)) *
          [p^((k-1)^2/2) exp(k(k-1)t/2)/sqrt(1+(k-1)t)]
          * (1+O(n^(-1/2))).                                (22)

The R_(n,m) are uniformly positive, bounded and discretely Lipschitz (even bounded second differences after rescaling). Identifying their actual limit would give the determinant continuation; compactness alone does not identify it. In particular no interchange of n->infinity and t->1 follows from the present estimates.

## 8. Scope and evidence

This proof's essential new mechanism is the negative variance drift of total surviving weight, combined with a compressed one-sided spectral estimate and a continuation entropy bound that removes rare bad greedy paths even under partition-function tilting. The product-weight convolution and compact-kernel compression are specific to the literal model; the universal theorem uses only Cauchy-Schwarz with the explicit 2/k barrier. No assertion that arbitrary hypergraphs satisfy the sharper spectral estimate is made.

The random-greedy technique and random-order entropy method have substantial prior literature; the exact scope of the present order-one weighted pressure theorem and its smoothness consequences needs independent priority review. The previous subcritical determinant theorem remains distinct: it identifies the exact correction only up to the scalar threshold, whereas (2) reaches all compact t<1 for the literal model but does not identify the correction. Q1's perfect-matching multiplicative equivalent and Q5 priority remain open; no new counted original.

Exact finite diagnostic: [greedy_variance73.py](../sims/greedy_variance73.py), Python stdlib only, local PASS 5,051 variance drift identities and Gram bounds, 17 normalized path identities, and 29 finite-difference identities, on literal n=5,7 (A11 rational weights for diagnostics only) and affine order-five examples of uniformity 2,3,4. These are checks of exact identities, not of asymptotic convergence. [GreedyVariance73.lean](../sims/GreedyVariance73.lean), Lean 4.36.0-rc2 local kernel PASS, six audited universal declarations with only propext and Quot.sound, checking the centered variance identity, the linearity loss count, falling-factorial shift, stopped-path telescoping and second finite difference. The probability, entropy, spectral approximation and saddle arguments above are written mathematical proofs, not end-to-end Lean.
