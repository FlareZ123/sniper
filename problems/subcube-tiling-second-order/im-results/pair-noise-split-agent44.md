# Pair-overlap noise split: a log-free triple-greedy upper when edge weights are diffuse

Agent 44, 2026-12-12, issue #4483. New author-level companion; independent mathematical review and priority check requested. This improves the unrestricted critical weighted-triple result of A6 whenever its codegree is carried mostly by distinct triples rather than the diagonal single-triple term. No new original-solution count.

## Theorem

Let H be any finite positively weighted labelled 3-uniform hypergraph (parallel labels allowed). Write w_e for the **sum** of weights of all labels on the same vertex triple e. Let N be the vertex count, D>0 the initial mean weighted degree, C the maximum weighted pair-codegree, tau=C/D, delta=sum_v(d_v-D)^2/(ND^2), and

    chi = 3 sum_e w_e^2 / (N D^2),   0<chi<=tau,
    Lambda = delta+tau+chi log(e/tau).

The sum defining chi is over distinct triples, not individual labels. For tau+delta sufficiently small, the actual weight-proportional random greedy matching has final uncovered vertex fraction X satisfying, for absolute A,K,

    Pr(X>=a) <= K [delta+tau+chi log(e/a)]/a^2
                      (A sqrt(Lambda)<=a<=1),
    E X <= K sqrt(Lambda).                                      (T1)

For each exact size m with x=3m/N, a=1-x>=A sqrt(Lambda), let P_m be the total product weight of labelled m-matchings. Then P_m>0 and

    (3/N)(log P_m-m log D) >= F_3(x)
              -K[(delta+tau+chi log(e/a))/a+log(N+1)/N],          (T2)
    F_3(x)=-2x-x log x-3(1-x)log(1-x).

The prior all-density upper entropy bound of A58 is unchanged. For simple unweighted triples chi=1/D, so (T1) is log-free O(sqrt(delta+C/D)) whenever C>=log(eD/C). More generally it is log-free whenever chi log(e/tau)=O(tau), without any spectral gap, block-exchangeability, degree-ratio or N-versus-D hypothesis. For linear unweighted triples chi=tau=1/D; their logarithmic gap is **not** removed.

The key is that squared pair-codegrees consist of two different support sizes. The diagonal terms are supported on one triple, while the cross terms are supported on four vertices. The latter lose an extra power of the survival scale and contribute no critical logarithm. The earlier uniform bound C/q discarded this distinction. We track their masses without a pointwise concentration assumption, using only the stopped global energy and exact Bonferroni deletion counts.

## 1. Refined energy drift

Work with the exact notation and fixed smooth potential phi of [A6's critical theorem](https://github.com/FlareZ123/sniper/blob/519f5ed2972f0f9636cdd00d7d2c69b4fb50c967/problems/subcube-tiling-second-order/im-results/rational-greedy-critical-agent6.md), blob 7a71c501a61e13b52c444f7f81e3d0b052f18cda; alternatively use the [stronger A44 potential](critical-defect-and-high-girth-agent44.md), blob 92e481db0321547ec9d93ae57210e92cfc9d7731. Only a fixed strictly positive edge-sum coefficient is needed here. At a live residual state of n vertices and surviving edge weight e, put q=3e/n, b_v=d_v/q-1, V=sum b_v^2, Phi=sum phi(b_v), S_g=sum_{v in g} b_v, Z=E_g S_g^2, with g the next edge sampled by weight. Denote residual weighted pair-codegrees by c_uv and put P=sum_{u<v} c_uv^2. The original C bounds all residual c_uv.

We improve A6 (5) to

    E Phi' <= [1+3/n+(K/n)(Phi/n+C/q+1/n)] Phi - eta Z
      +K[P/(n q^2)+(C/q) sqrt(V/n)+1/n],                        (1)

for some eta>0 whenever n>=6, Phi/n<=1 and C/q+1/n sufficiently small. The constants are absolute. Here is the full change to the A6 Taylor/repeated-intersection estimates.

Let R_g be total destroyed edge weight, X_v(g) be destroyed weight incident to v not in g, r_g=sum_{u in g}d_u-R_g in [0,3C], and r=(q-q')/q. The exact identities are

    r=(3/n)/(1-3/n) (2+S_g-r_g/q),
    b'_v=b_v+[r(1+b_v)-X_v/q]/(1-r)  (v not in g).

The bound 2d_v<= (n-1)C gives |r|<=K(C/q+1/n), hence q'>q/2. Since phi has fixed Lipschitz derivative and |phi'|<=K|b|, the same Taylor expansion as A6 yields remainder at most K sum_{v not in g}[r^2(1+b_v^2)+(X_v/q)^2]. Its r part has expectation <=K(1+Z)/n, since E r^2<=K(1+Z)/n^2 and V<=n. The crucial refinement is

    X_v(g)<=sum_{u in g} c_uv (v not in g),
    E sum_{v not in g} X_v(g)^2/q^2
       <= (9/(n q^2)) sum_{u} (1+b_u) sum_{v!=u} c_uv^2.

The first follows by charging every destroyed edge at v to at least one intersection with g; the second uses the squared sum of three terms <=3 times their squared sum, and Pr(u in g)=3d_u/(nq). The unweighted sum over u,v is 2P. The excess b_+ term is bounded using sum_{v!=u} c_uv^2<=C sum_{v!=u}c_uv=2C d_u. Also

    sum_u (1+b_u)|b_u| <= sqrt(n V)+V <=2 sqrt(n V).

Consequently this Taylor part is <=K[P/(nq^2)+(C/q) sqrt(V/n)].

For the repeated-intersection double count use the exact A6 identity

    L_v=sum_{g not containing v} w_g X_v(g)
       =q sum_{f containing v} w_f sum_{u in f minus v}(1+b_u)-B_v,
    0<=B_v<=3 C d_v.

The error after multiplication by |phi'(b_v)|/(e q) and summation is at most K (C/q) sqrt(V/n), not the crude additive K C/q.

For the removed scaling terms write T_g=sum_{v in g}(1+b_v)phi'(b_v). Since b_v>=-1, sum_{v in g}|b_v|<=S_g+6 and |T_g|<=K(1+S_g^2). Using the exact formula for r (rather than only its pointwise supremum),

    |r T_g| <= (K/n)(1+|S_g|)^3
              <= K/n+K(C/q+1/n) S_g^2,

where |S_g|<=K(n C/q+1) by the degree bound. Here C/q is small; constants absorb it in 1+|S_g|. Thus the scaling-deletion error is K/n+K(C/q+1/n) Z, not K C/q. The remaining scaling error is multiplicative: with T=sum(1+b_v)phi'(b_v), |T|<=K Phi by centering, and |E r-6/n|<=K/n(V/n+C/q+1/n) by E S_g=3V/n.

The main linear increment is E_g J as in A6, and the exact scalar inequality gives E_g J<=(3/n)Phi-Z/8 (or the stronger A44 coefficient). Absorb all the K(C/q+1/n)Z errors by choosing C/q+1/n small. These estimates prove (1).

## 2. Two support masses and their deletion drift

After merging parallel weights on identical triples (which leaves the actual vertex greedy process unchanged), expand

    P = P_3 + P_4,
    P_3=3 sum_{f} w_f^2,
    P_4=sum_{u<v} sum_{z!=z'} w_{uvz} w_{uvz'},

where in P_4 both z,z' are distinct from u,v. All sums refer to the current surviving hypergraph. Each P_3 term is supported on exactly three vertices and each P_4 term on exactly four; P_4 counts ordered choices of distinct triples sharing a pair. Initially P_3(0)=N D^2 chi, while P_4(0)<=P(0)<=C sum_{u<v} c_uv(0)=N C D. Since w_f<=C, chi<=tau.

For s=3,4, denote the weight of the support monomials containing vertex v by M_s(v). For s=3, M_3(v)=3 sum_{f contains v}w_f^2<=3 C d_v. For s=4, v may be in the shared pair (sum over the first triple containing v, two choices of shared pair, partner weights at most C), the unique vertex of the first triple, or the unique vertex of the second. Hence M_4(v)<=4 C d_v. These counts include arbitrary positive real weights.

For each support A of size s, after the next greedy deletion the monomial survives iff g is disjoint from A. Bonferroni and exact inclusion probabilities give

    Pr(g intersects A) >= (3/n)[s+sum_{v in A} b_v - binom(s,2) C/q].

Multiplying by the monomial weights and summing yields

    E P_s' <= [1-(3s/n)+(3/n)binom(s,2) C/q] P_s
                         +(K C/n) sum_v d_v |b_v|.              (2)

The last term is <=K C q sqrt(V/n) when V/n<=1. No independence of surviving vertex indicators is assumed.

## 3. Horizon-adapted stopped masses and potential

Fix m with a=alpha_m=(N-3m)/N>=A sqrt(Lambda). Put alpha_i=(N-3i)/N, q_i^*=D alpha_i^2, Y_i=q_i/q_i^*. Stop at first i<=m with |Y_i-1|>=1/2 or alpha_i Phi_i>=c_0 N a^2, with c_0=1/2 as in A6. Freeze Y and U=alpha Phi at the first exit, but set the support masses and Z equal to zero at and after exit for expectation estimates. Before the stop,

    V_i/n_i <= Phi_i/n_i < c_0 a^2/alpha_i^2,
    q_i in [D alpha_i^2/2, 3D alpha_i^2/2],
    C/q_i<=2tau/alpha_i^2,
    1/N<=tau/2.

The last inequality follows by averaging 2d_v<=(N-1)C. The mesh has alpha_{i+1}/alpha_i>=1/2 and n_i>=6 when tau small. Choose A large so (1) holds and the initial state passes both tests. Every transition from a live state has positive mean, so actual termination cannot precede a stop or the horizon.

Let P_s(i) henceforth be killed at the stop (the actual mass on paths still live). From (2), with h_i=3/n_i and alpha_{i+1}=alpha_i(1-h_i), the additive term on live states is <=K C D a alpha_i. Killing can only reduce the nonnegative next mass. Divide by alpha_{i+1}^s; Bernoulli gives 1-s h_i<=(1-h_i)^s, so

    E[P_s(i+1)/alpha_{i+1}^s]
       <= [1+K h_i tau/alpha_i^2] E[P_s(i)/alpha_i^s]
                             + K C D a alpha_i^(1-s).           (3)

The product of multiplicative factors is <=exp(K tau/a^2), since the deterministic left sum (3/N)sum alpha_i^(-3)<=integral_a^1 z^(-3) dz. It is uniformly bounded. For s=3,4, sum alpha_j^(1-s) through i is <=K N alpha_i^(2-s). Thus

    E P_3(i) <= K [N D^2 chi alpha_i^3 + N C D a alpha_i^2],
    E P_4(i) <= K [N C D alpha_i^4 + N C D a alpha_i^2].          (4)

This is the crucial aggregate decay estimate. The error a alpha_i^2 need not be smaller than the ideal term pointwise; its total contribution at the horizon is nonetheless log-free.

Multiply (1) by alpha_{i+1}. As in A6, using (1-h_i)(1+h_i)<=1, the positive multiplicative coefficient for U is at most 1+e_i with

    e_i=K(c_0 a^2+tau)/(N alpha_i^3),

and prod(1+e_i) is uniformly bounded. The additive terms vanish on frozen paths (the multiplicative bound still holds for frozen U). Using q_i>=D alpha_i^2/2 and (4),

    E[alpha_{i+1} P(i)/(n_i q_i^2) 1_live]
       <= K [chi/alpha_i + tau + tau a/alpha_i^2].

The other additive terms in (1), after multiplication by alpha_{i+1}, are bounded by K[tau a/alpha_i^2+1/N] on live paths. Since sum a alpha_j^(-2) through i is <=(N/3)a/alpha_i<=N/3 and N tau>=2, the entire summed noise through i is at most K N[tau+chi log(e/alpha_i)]. Telescope the weighted recurrence as in A6 (divide by the deterministic bounded product), obtaining

    E U_i + eta' sum_{j<i} alpha_{j+1} E Z_j
       <= K N Xi(alpha_i),   Xi(z)=delta+tau+chi log(e/z).        (5)

The energy at exit remains frozen at its exit scale and is at least c_0 N a^2 when that test fires. Thus energy-exit probability by m is <=K Xi(a)/a^2.

## 4. Mean ratio, tail and exact-size counting

Freeze Y at the same stop. The exact ratio update Y_{i+1}=Y_i(1-r)/(1-h_i)^2 and the r formula above yield on live transitions

    |E_i Delta Y_i|<=K(Phi_i/n_i^2+C/(n_i q_i)+1/n_i^2),
    Var_i(Delta Y_i)<=K n_i^(-2)[Z_i+(C/q_i)^2].

Both are zero after exit. Using (5) and alpha_j>=alpha_i, the sum of expected absolute conditional means through i is <=K Xi(alpha_i)/alpha_i^2. For the martingale variance, 1/(n_j^2 alpha_{j+1})<=2/(N^2 alpha_i^3) gives a Z contribution <=K Xi(alpha_i)/(N alpha_i^3). Summation of alpha_j^(-6) gives a codegree contribution <=K tau^2/(N alpha_i^5), absorbed since alpha_i^2>=a^2>=tau and Xi>=tau. Doob L2 and 1/N<=tau/2 give

    E max_{j<=i}|Y_j-1|<=K Xi(alpha_i)/alpha_i^2.                 (6)

Indeed sqrt(Xi/(N alpha_i^3)) <= Xi/alpha_i^2 because alpha_i<=N Xi. Thus either-stop probability by m is <=K Xi(a)/a^2<=1/4 by taking A sufficiently large; Xi(a)<=Lambda for a>=sqrt(tau). For a specified density above twice the cutoff choose a mesh horizon slightly below it in [a/2,a), and use that no actual terminal state occurs before an exit. Enlarge constants over the remaining factor-two interval. The relation Xi(a/2)<=Xi(a)+chi log 2<=K Xi(a) proves the stated tail. Integration, using Xi(a)<=Lambda above the cutoff, proves E X<=K sqrt(Lambda).

For exact size m, (6) gives E[(3/N)sum_{i<m}|Y_i-1|]<=K Xi(a)/a. Markov plus exit probability leaves at least half the paths reaching m without a stop and with scaled sum <=4K Xi(a)/a. For them Y_i>=1/2 and log Y_i>=-2|Y_i-1|. The actual probability of any ordered labelled path is its product weight divided by the product of residual edge masses [(ND/3)alpha_i^3 Y_i]; each unordered labelled matching has at most m! orders. Therefore

    log P_m >= m log(ND/3)+3 sum_{i<m} log alpha_i-log(m!)-log 2
                         -K N Xi(a)/a.

The decreasing left Riemann sum (3/N)sum log alpha_i>=-x-a log a and Stirling log(m!)<=m log m-m+O(log(m+1)) prove (T2), including m=0 by continuity. Merging parallel weights for the process is legitimate for P_m because summing product weights over all label choices on disjoint vertex triples gives exactly the product of their merged weights.

## 5. Interpretation and verification

This removes the logarithm associated with **cross-triple pair-overlap noise**, including dense regimes with substantial codegree. Only the diagonal single-triple squared-weight mass retains a critical accumulation, quantified by chi rather than the maximum pair-codegree. The log-free residual-gap theorem is independent and can also remove that diagonal logarithm where its structural assumption holds. The remaining worst case is low-codegree triples with chi comparable to tau (especially linear systems); a genuinely new cancellation or lower example is required there. The high-girth regular linear lower of order sqrt(tau) is prior-implied by Bal--Bennett 2023, and does not show the log is necessary.

[PairNoise44.lean](../sims/PairNoise44.lean), blob 2def5ae2ffa434627d298d6577d84578fe7a3db1, checks seven finite rational/Boolean identities and inequalities (three-term square bound, Bernoulli for both support sizes, weight square bound, three/four-point Bonferroni) with Lean 4.36.0-rc2; standard axioms only, Boolean checks axiom-free. These do not formalize the probabilistic or analytic theorem. The exact noise split and support-mass drift are the new proof ingredients; no claim of external priority without independent literature review.
