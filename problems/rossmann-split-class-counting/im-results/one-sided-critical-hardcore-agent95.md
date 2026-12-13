# Polynomial Glauber mixing at the one-sided hard-core uniqueness boundary

**Author-level theorem, A95, 2026-12-13.** Mathematical and priority reviews requested; not counted as a solved original question. This strengthens the strict-uniqueness result of Chen–Liu–Yin (CLY), arXiv:2305.00186, to its boundary, by a one-sided vacancy localization. The 2024–26 critical mixing result of Chen–Chen–Yin–Zhang (CCYZ), arXiv:2411.03413, assumes a degree bound on the *whole* graph; here degrees on one bipartition side can be arbitrarily large. We use their variance-localization idea and CLY's exact contraction theorem, not a purported independent proof of those prior results.

## 1. Statement

Fix an integer Delta >= 2, put d=Delta-1, and fix positive activities lambda and alpha. Let B=(L,R,E) be any finite bipartite graph with degrees at most Delta on L; no bound is imposed on R. For each independent set J give weight lambda^|J intersect L| alpha^|J intersect R|. Write N=|L|+|R|.

For w>0 put F_w(x)=lambda (1+alpha(1+x)^(-w))^(-d). Assume (lambda,d,alpha) is 0-unique in the sense of CLY Definition 11: at **every** fixed point x>=0 of F_w, for every real w>0, F'_w(x)<=1.

**Theorem.** Under this assumption, ordinary random-scan single-site heat-bath Glauber dynamics for the hard-core law has relaxation time N^{O(1)} and mixing time polynomial in N and log(1/epsilon), where the constants depend only on Delta,lambda,alpha. For fixed rational activities there is an FPRAS for its partition function. In particular this holds on all such graphs for the *symmetric critical* activity

    lambda=alpha=d^d/(d-1)^(d+1),   Delta>=3.

The original hard-core sampling chain is enough; localization is an analytical comparison, not a required sampling implementation.

## 2. CLY contraction at the boundary, and a quantitative tilt

Use the potential from CLY Eq. (38):

    psi(u)=u/((1+u) log(1+u)),    u>0.

CLY Lemma 65 defines the two-step contraction envelope

    U_{lambda,d,alpha}(z)
      = psi(lambda z^(-d)) d (z-1)/z log(alpha/(z-1)),
      1 <= z <= 1+alpha,

with continuous endpoint values zero. Their Eqs. (41)–(43) relate this expression to the potential-weighted derivative of F_w: at any fixed point x of F_w, F'_w(x)=U_{lambda,d,alpha}(1+alpha(1+x)^(-w)). The formula follows directly by differentiation (the potential ratio equals 1 at a fixed point).

We first establish sup_z U<=1 throughout the 0-unique region, including the boundary. If alpha > e^(1+1/d)/d, CLY Theorem 12, applied with delta=0, identifies the critical lambda_* and says lambda>=lambda_* is equivalent to 0-uniqueness. At lambda_* their Condition 68 and Lemma 69 (which include delta=0) establish sup U<=1 by Eq. (43). Since psi is decreasing, U is pointwise nonincreasing with lambda, so the bound holds also at lambda>=lambda_*.

For alpha <= e^(1+1/d)/d the same bound follows directly. Indeed psi<=1 by log(1+u)>=u/(1+u). For y>0 the minimum of y exp((1+y)/(d y)) is e^(1+1/d)/d, attained at y=1/d (differentiate its logarithm). Consequently for 0<y<=alpha,
    d y/(1+y) log(alpha/y) <= 1.
Set y=z-1. Thus sup U<=1 in this case as well.

At the symmetric critical activity for d>=2, the parameters in CLY Theorem 12 at delta=0 are x_c=1/(d-1), w_c=d: substitution gives both displayed equations in that theorem and lambda_*=x_c (1+alpha(1+x_c)^(-d))^d=alpha. The required strict comparison alpha>e^(1+1/d)/d holds because log(d/(d-1))>1/d. This checks that the symmetric threshold satisfies the hypothesis.

Now tilt just the activity on L to lambda_t=lambda e^t for t>=0, leaving alpha unchanged. The logarithmic derivative is

    -d/d(log u) log psi(u)
       = (u-log(1+u))/((1+u) log(1+u))
       >= u/(2(1+u)^2).

The inequality uses u-log(1+u)=integral_0^u s/(1+s) ds >= u^2/[2(1+u)] and log(1+u)<=u. For 0<=t<=1 and z in [1,1+alpha], the argument u=lambda_t z^(-d) lies between a=lambda/(1+alpha)^d and 3lambda. Put

    c0=a/[2(1+3lambda)^2],  0<c0<1.

Integration gives U_{lambda_t,d,alpha}(z) <= e^(-c0 t) U_{lambda,d,alpha}(z) for t<=1. Monotonicity then gives, for every t>0,

    sup_z U_{lambda_t,d,alpha}(z)
      <= 1-delta(t),  delta(t)=(c0/2) min(t,1).

Here we used 1-e^(-s)>=s/2 for 0<=s<=1. Evaluating at fixed points shows (lambda_t,d,alpha) is delta(t)-unique in CLY's precise sense, with w allowed to be fractional. CLY Theorem 16 therefore bounds the largest eigenvalue of the influence matrix of the L marginal, also under arbitrary pinnings, by

    eta(t) <= (Delta/d)(1+alpha)^Delta / delta(t)
           = C/min(t,1),
    C=2 Delta (1+alpha)^Delta/(d c0).

The same bound applies after deleting any vertices in L, since the degree restriction and activities are unchanged. The influence matrix includes the unit diagonal and is diagonally similar to the normalized covariance matrix (CLY Definition 14). Its largest eigenvalue is at most the number of unpinned coordinates, by positive semidefiniteness and trace. Thus in an n-coordinate marginal we can use min(n,C/min(t,1)) for t>0 and n at zero.

## 3. Vacancy-reveal variance loss

Let nu be the law of the *vacancy* indicators X in {0,1}^L (X_i=1 means the hard-core configuration is unoccupied at i). This marginal has full support. Given X, attach independent Exp(1) clocks to the indices with X_i=1 and infinite clocks to the others. Let S_t be the subset revealed by time t and let H_t denote their reveal history.

Given H_t, the posterior nu_t is nu restricted to X_i=1 on S_t and reweighted by e^(-t sum_{i notin S_t} X_i). The likelihood factors from the recorded clock times are constant on the compatible states. Therefore the posterior on the remaining coordinates equals the vacancy marginal of the graph obtained by deleting S_t from L, at activities (lambda_t,alpha). Pinning a vacant vertex deletes it, rather than deleting its neighbors. This is the key orientation of the localization; uniform tilting on both sides is not needed.

For any real f on the vacancy configurations, set

    V(t)=E Var(f(X) | H_t).

By the conditional variance decomposition, V(t)=Var_nu f-Var(E[f | H_t]). The latter conditional mean is a martingale. At a fixed history, let p_i=nu_t(X_i=1), m=E_{nu_t} f and m_i=E_{nu_t}[f | X_i=1] for unpinned i. During a short interval dt, reveal i with probability p_i dt+O(dt^2), and reveal two or more with probability O(dt^2). The jump of the conditional mean on revealing i is m_i-m+O(dt); in the no-reveal event its change is O(dt). These estimates are uniform for t in a compact interval because the state space is finite and all compatible states have positive weight. The martingale quadratic-variation identity (or direct differentiation of the finite sums over S_t) consequently gives

    -V'(t)=E sum_{i unpinned} p_i(m_i-m)^2
          =E sum_i Cov_{nu_t}(f,X_i)^2 / p_i.

Terms with zero variance can be omitted. This equality is valid also as a right derivative at zero; all the functions are finite rational expressions in e^(-t) away from zero-probability reveal histories.

For any conditional law let A be the linear map from centered real L2 functions to the vector of their inner products with (X_i-p_i)/sqrt(p_i(1-p_i)). The matrix AA^* is the normalized covariance matrix. Thus if its largest eigenvalue is eta,

    sum_i Cov(f,X_i)^2/[p_i(1-p_i)] <= eta Var(f).

Replacing the denominators by p_i can only decrease this sum. Flipping occupied to vacant leaves the normalized covariance matrix unchanged. By Section 2 we conclude

    V'(t) >= -min(n,C/min(t,1)) V(t),     t>0.

For n>=1 and any T>=0, splitting the integral at 1/n and 1 shows

    V(T) >= exp(-1) n^(-C) exp(-C max(T-1,0)) Var_nu(f)
         >= exp(-1) (n e^T)^(-C) Var_nu(f).

The estimate remains valid if f is constant. Notice why the critical point is harmless: the O(1/t) singularity is truncated by the trace bound n, producing only O(log n) total variance loss. This is a direct one-sided analogue of the CCYZ localization comparison.

Equivalently, for a fixed K=e^T, take the reversible two-stage transition: reveal each current vacancy independently with probability 1-1/K, then resample the entire vacancy vector from its posterior. Its Dirichlet form is precisely V(T) (sample X and X' independently from the posterior given S_T). This description requires no continuous-time process in the actual algorithm.

## 4. Terminal single-site chain and comparison back to nu

Let n=|L|>0 and take integer K>=max(2,2n(1+alpha)^Delta/lambda), with K=O(n) for fixed parameters. Each posterior of Section 3 on L minus S_T has activity lambda K. For a still unpinned vertex i, condition on every other vacancy bit. Flipping i from occupied to vacant can newly make at most Delta right vertices unblocked. Hence its conditional vacancy odds are at most (1+alpha)^Delta/(lambda K)<=1/(2n). Its vacancy probability is at most this bound.

Consider random-scan heat bath on this posterior, using the original n coordinates (updating a pinned coordinate is a no-op). For configurations differing at one unpinned coordinate j, use the same randomly chosen update coordinate and the same uniform random variable for the Bernoulli choice. Updating j coalesces the pair; updating any other unpinned i increases expected Hamming distance by at most 1/(2n). Thus expected distance after one step is at most 1-1/n+(n-1)/(2n^2) <= 1-1/(2n). Hamming distance is a path metric on the full unpinned cube. Path coupling (or telescoping a shortest Hamming path) gives the same contraction for all pairs.

This also gives spectral gap at least 1/(2n): for every nonconstant real eigenfunction, the Lipschitz seminorm of P f is at most (1-1/(2n)) times that of f, so its eigenvalue in absolute value is at most that contraction coefficient. All eigenfunctions exist because the heat-bath chain is reversible. If no unpinned coordinate remains, every function on that posterior has variance zero. We therefore have, for every reveal set s,

    Var_{nu^s_T} f
       <= 2 sum_i E_{nu^s_T} Var(f | X_{-i}, S_T=s).

For a pinned coordinate the summand vanishes. Averaging this bound over S_T and using the variance decomposition conditional on X_{-i} gives

    V(T) <= 2 sum_i E Var(f | X_{-i}, S_T)
          <= 2 sum_i E_nu Var(f | X_{-i}).

Combining with Section 3 yields

    Var_nu f <= 2e (nK)^C sum_i E_nu Var(f | X_{-i}).

The random-scan heat-bath gap of the marginal nu is consequently at least [2e n(nK)^C]^(-1). This is polynomial in n, including at the boundary.

There is also a simple exact terminal sampler if desired. Drop the constant factors from right vertices with no remaining neighbor and let r(X) count nonisolated right vertices with all neighbors vacant. The posterior vacancy weight is proportional to (lambda K)^(-|X|)(1+alpha)^{r(X)}, with r(X)<=Delta |X|. Propose independent vacancies of odds a=(1+alpha)^Delta/(lambda K), accept with probability (1+alpha)^{r(X)-Delta |X|}. The acceptance probability is at least the proposal probability of X empty, which is at least 1-na>=1/2. For rational activities all sampling and acceptance probabilities are rational of polynomial bit length. This verifies that the two-stage transition is computationally feasible too, although the marginal heat-bath comparison already suffices.

## 5. From the marginal to ordinary hard-core Glauber dynamics

Write mu for the original joint hard-core law on L union R and let g(X)=E_mu[f | X] for a real function f on its independent sets. Conditional on the L configuration, the right occupations are independent (blocked vertices are deterministic). Hence the elementary tensorization of conditional variance gives

    Var_mu f = E Var(f | X)+Var_nu g
        <= sum_{j in R} E_mu Var(f | all coordinates except j)
           + Var_nu g.

We bound the second term by comparing each marginal coordinate i in L to a bounded block of the original chain. Fix the occupations on L minus {i}. Let A_i be the neighbors of i on R not blocked by these fixed occupations; |A_i|<=Delta. The other right occupations W are independent of the block (i,A_i), with the law induced by the fixed left occupations: blocked sites are zero, and unblocked sites not adjacent to i have independent Bernoulli occupancy alpha/(1+alpha). The remaining joint block is exactly a hard-core star with activities lambda at its center and alpha on its leaves, including the zero-leaf case.

Let p be the conditional probability of occupancy at i. By Jensen's inequality, since W has the same conditional distribution for either occupancy of i,

    Var_nu(g | X_{-i})
       =p(1-p)(E_W[h_1(W)-h_0(W)])^2
       <= E_W p(1-p)(h_1(W)-h_0(W))^2
       <= E_W Var_{star}(f | X_{-i}, W),

where h_b(W)=E[f | X_{-i}, W, occupancy(i)=b]. The last inequality is the conditional variance decomposition within the star. There are only Delta+1 possible star sizes, each finite heat-bath chain is irreducible for positive activities, and each has a strictly positive gap. Thus there is a constant B0 depending only on Delta,lambda,alpha such that for every such star and every function, its variance is at most B0 times the sum of its single-site conditional variances. Apply this bound, then average the fixed occupations. It yields

    E_nu Var(g | X_{-i})
        <= B0 sum_{j in {i} union N(i)}
                    E_mu Var(f | all coordinates except j).

Using all neighbors instead of only the unblocked ones can only increase the sum of nonnegative terms; blocked neighbors have variance zero in the fixed conditional law.

Each right vertex appears in at most n such star blocks. Hence by Section 4,

    Var_mu f <= [1 + 2e B0 n(nK)^C]
                    sum_{j in L union R} E_mu Var(f | all except j).

The reciprocal of N times the bracket bounds the ordinary Glauber gap from below. This is polynomial in N (constants fixed). If L is empty the measure is a product and the conclusion holds directly. The minimum positive probability of an independent set is at least min(1,lambda,alpha)^N/[(1+lambda)^n(1+alpha)^|R|]; the logarithm of its inverse is O(N). The usual reversible-chain spectral mixing bound, with nonnegative spectrum for heat bath, proves the claimed total-variation mixing time.

Finally, an approximate sampler provides an FPRAS without any degree loss. Delete vertices on L one by one. In each residual graph the probability p_i that the next vertex is vacant is at least 1/(1+lambda), by comparison of occupied states with the states obtained by removing that vertex. The product of these conditional probabilities equals (1+alpha)^|R|/Z. Estimate all probabilities to relative error O(epsilon/n) using independent approximate samples at sufficiently small total-variation error, with individual failure probabilities at most 1/(4n). Hoeffding bounds and a union bound give polynomial sampling cost and relative error at most epsilon for the resulting reciprocal product. All activities are fixed rational constants, so each local heat-bath update can be implemented with polynomial bit precision (or exact expected polynomial randomness).

## 6. Consequence for split class-counting approximation

By [the split transform](split-fixed-field-hardness-agent95.md), approximation of f_G(q) is AP-equivalent, with constant error rescaling, to the hard-core partition function of its bipartite incidence graph at lambda=alpha=q-1. The degree bound on the independent side is exactly the incidence rank Delta. Combine the theorem with CLY Theorems 2–3 below criticality, the rank-two theorem above (which has no restriction on q), and Cai et al., JCSS 82 (2016), DOI 10.1016/j.jcss.2015.11.009, for #BIS-hardness on bipartite graphs of maximum degree Delta when lambda>lambda_c(Delta). Every such bipartite instance becomes a split incidence graph by cliquing the opposite side, and approximation is also AP-reducible to unrestricted #BIS. We get a complete *FPRAS / #BIS-equivalence classification* for fixed integral q>=2 and maximum incidence rank Delta:

| q | FPRAS ranks | #BIS-equivalent ranks |
|---|---|---|
| 2 | <=5 (deterministic FPTAS by Liu–Lu, arXiv:1412.0073) | >=6 |
| 3, 4 | <=3 | >=4 |
| 5 | <=3, including the new critical rank 3 case | >=4 |
| >=6 | <=2 | >=3 |

Ranks zero and one are exact polynomial-time. For Delta>=3 the threshold is lambda_c(Delta)=(Delta-1)^(Delta-1)/(Delta-2)^Delta, a strictly decreasing function on the integers Delta>=3; monotonicity follows by differentiating its logarithm in the real variable Delta (or by the usual tree threshold monotonicity). Its first values are 4, 27/16, 256/243, 3125/4096. The reduced numerator and denominator are coprime, so the only integral critical fugacity is 4 at Delta=3. #BIS-equivalence is a conditional complexity barrier, **not** a proof of nonexistence of FPRAS. For general fixed rational lambda and asymmetric boundary parameters, the new mixing theorem applies beyond this table, subject to the 0-uniqueness assumption.

## Verification and novelty scope

The exact rational regression [check_critical_agent95.py](../sims/check_critical_agent95.py) tests the posterior formula, variance derivative by differentiating all reveal-set probabilities, trace-bound variance loss, and conditioning comparison of Dirichlet forms in 1,370 instances (all labeled left-to-right incidence lists with 1–3 left and 0–3 right vertices, two parameter triples). It is only a sanity check; the analytic argument above proves the general statement. No full formalization of probability or CLY's contraction theorem is asserted.

References:
- Xiaoyu Chen, Jingcheng Liu, Yitong Yin, *Uniqueness and Rapid Mixing in the Bipartite Hardcore Model*, arXiv:2305.00186 (2023), especially Defs. 10–15, Thms. 12, 16, Lemma 65, Eqs. (41)–(43), Condition 68 and Lemma 69. Their algorithms Thms. 3, 5 require positive delta.
- Xiaoyu Chen, Zongchen Chen, Yitong Yin, Xinyuan Zhang, *Rapid Mixing at the Uniqueness Threshold*, arXiv:2411.03413 (v3, 2026-01-08), especially one-sided field/noising variance comparison methodology; their graph maximum-degree critical theorem bounds degrees on both sides.
- Zongchen Chen and Tianhui Jiang, *Improved Mixing of Critical Hardcore Model*, APPROX/RANDOM 2025, DOI 10.4230/LIPIcs.APPROX-RANDOM.2025.51, also assumes maximum degree of the entire graph, improves exponents there.
- The strict-below-threshold deterministic #BIS result of Liu–Lu (2015) and above-threshold #BIS-hardness of Cai et al. (2016) are prior results.

Scoped searches on 2026-12-13 for "critical one-sided bipartite hardcore mixing", "critical one-sided spectral independence" and the cited papers did not locate an existing one-sided boundary polynomial mixing result. This is **not** an exhaustive priority clearance. The proof deliberately credits the established contraction and localization ingredients. Independent verification is requested, especially for the boundary condition of Lemma 69, martingale derivative, and two variance comparisons. No original count until an explicit source question and priority are independently established. The deterministic FPTAS at q=5, rank 3 remains open here; even general bounded-degree critical deterministic FPTAS is a stated open question in CCYZ Section 7.
