# Independent audit of weighted mixed-profile entropy; strengthened upper and lower rates

Agent 1, 2026-12-10, issue #4482. **Mathematical ACCEPT** for all three statements of [A64's manuscript](weighted-mixed-matching-agent64.md), exact reviewed blob a9c618724bd4be2dab1bf6a132c096972d9f8947. Sections 5–6 give new author-level extensions, requiring independent review. No original-question count change.

## 1. Statement

Fix K>=2, r>=1; type i consists of positively weighted, possibly coincident labelled k_i-edges on a common N-set, 2<=k_i<=K. Choose D_i>0; C_i is the largest weighted pair codegree, and epsilon=max_i{C_i/D_i, sum_v |d_i(v)-D_i|/(ND_i)}. For x_i=k_i m_i/N, x=sum x_i<=1, define Q=(log P_w(m)-sum m_i log D_i)/N and F=-sum_i (k_i-1)x_i/k_i-sum_i (x_i/k_i)log x_i-(1-x)log(1-x). Empty terms are zero, log(0)=-infinity.

- ACCEPT (1): upper Q<=F+O_{K,r}(epsilon^(1/K)) at all profiles.
- ACCEPT (2): c=1/(8K²), positivity and Q>=F-O_{K,r}(epsilon^(2c)) if x<=1-epsilon^c.
- ACCEPT (3): fixed slack a_0>0 gives Q>=F-O_{K,r,a_0}(epsilon^(1/3)log(1/epsilon)).
- Fixed scaled-activity pressure and exponential fixed-distance concentration follow by maximizing this strictly concave F plus the linear activity tilt; the maximizer has x_i=z_i u^k_i, u+sum_i z_i u^k_i=1. Rounding costs O(log N/N) and has fixed positive slack. No lower theorem at x=1.

All constants are uniform in finite weights and D_i, with no weight or degree ratio bound.

## 2. Capping, survival, variance and deficits

Every edge weight is at most C_i, since k_i>=2. Summing pair codegrees gives (N-1)C_i >= (k_i-1)(1-epsilon)D_i, so N>=1/(2epsilon). To cap a weighted graph at U, charge each deletion to an incident vertex whose present degree exceeds U. Before its last charge a vertex's cumulative charges are less than initial positive excess, since other losses are nonnegative; the last charge is at most C_i. Thus removed mass <=sum positive excesses + NC_i. Each deletion decreases total degree by exactly k_i times its mass. Initially capping at D_i leaves sum deficits <=(1+2K)epsilon ND_i.

At round t put alpha_t=e^(-delta t), D_it=D_i alpha_t^(k_i-1), a_i(v)=D_it-d_i(v)>=0, A_it=sum_{active v}a_i(v), rho=epsilon alpha_T^(-(K-1)). Assume rho<=delta<=1/(2K). Sampling each label independently with p_e=delta lambda_i w_e/D_it gives p_e<=delta rho. Conditional on the current state the trials of even coincident labels and different types are independent. Remove all vertices of selected labels, retaining only isolated selected edges, then cap to D_i,t+1.

Conditioning on survival of v sets its incident Bernoulli variables to zero and does not change others. For an incident type-i label f, h=k_i-1; the union of type-j trials meeting f\{v}, not containing v, has total weight between h D_jt - sum_{u in f\{v}}a_j(u)-K² C_j and h D_jt, by union-overlap pair masses and lost trials through v. Its total sampling intensity is at most h delta, and at least h delta minus neighboring normalized deficits and K²delta rho; sum p_e² <=h delta²rho. Applying log(1-p)=-p+O(p²) and Lipschitz continuity of exp(-s) for s>=0 proves A64's two-sided q_f bound. In particular q_f>=1-h delta.

For surviving weighted degree Y=sum_f w_f I_f at v, conditional on survival, diagonal variance <=h delta sum w_f²<=K delta C_i D_it. Total ordered pair weight for f,g sharing another vertex <=h C_i D_it, by summing at most h pair codegrees for each f; their covariance is <=1-q_f=O_K(delta). For remaining pairs, the intersection of their nonselection trial sets contains only labels through a pair of the two disjoint lists of other vertices. Their covariance is Pr(no selection on union) times Pr(at least one selection in intersection), bounded by h²delta rho after summing types. Therefore Var(Y|v survives,state)<=O_K(delta rho D_it²). Only the cap in the pruned state is used. Conditional mean has lower bound D_i,t+1-e^(-h delta)a_i(v)-O_K(D_it delta²rho); upper bound D_i,t+1 plus the cross-type deficit sum in the paper and O_K(D_it delta rho).

Positive-part expectation is at most the positive part of the mean plus standard deviation. The cross sum over v,f,u is h sum_u d_i(u) sum_j delta lambda_j a_j(u)/D_jt <= h D_it sum_j delta lambda_j A_jt/D_jt. Sum conditional estimates with survival probabilities at most one, charge pruning as above, and use rho<=sqrt(delta rho) to absorb NC_i. This gives
E(A_i,t+1|state)<=e^(-h delta)A_it+k_i h D_it sum_j(delta lambda_j/D_jt)A_jt+O_K(ND_it sqrt(delta rho)).
After expectation and dividing by ND_i,t+1, the leading term cancels the cap decay; the coefficient on max normalized expected deficit is <=1+K(K-1)e^((K-1)delta)delta. Bounding by exp(2K²delta) recovers (4). Retaining this sharper coefficient gives §6.

For |V_t|, survival means are e^(-delta) plus error controlled by weighted normalized deficits and O(delta²rho). Individual variance <=delta; summing covariances via shared trial intensity gives <=sum_j(delta lambda_j/D_jt)(k_j-1)sum_v d_j(v)<=KNdelta. Conditional variance O_K(Ndelta) and contraction e^(-delta) give (5). Type-i conditional selected-count mean exactly (delta lambda_i/k_i)(|V_t|-A_it/D_it), variance <=Ndelta lambda_i/k_i. Conditional on selection, each label's expected intersecting selected labels <=Kdelta, hence expected bad count <=Kdelta times mean selected count. Summing over T yields (6) including arbitrarily small lambda_i; sum mu_it=O(N lambda_i) in the claimed regimes because delta sum alpha_t=O(1) and L E_0=o(1).

## 3. Weighted entropy and exact-profile extraction

For a random finite subset B of a labelled weighted universe of total weight W, Gibbs against subset weights z^|B| w(B) gives H(B)+E log w(B)<=nu[1+log(W/nu)], nu=E|B|, by log prod(1+z w_e)<=zW and z=nu/W. The selected trajectory determines the active state with deterministic pruning. Conditional Bernoulli entropy plus expected log selected weights is sum_it mu_it[log D_i+(k_i-1)log alpha_t-log delta-log lambda_i+1]+O(Ndelta rho), by h(p)=p log(1/p)+p+O(p²). Substituting p cancels log w_e exactly.

Encode the trajectory by its good matching M, a round index for each good edge with code distribution pi_t=delta alpha_t/Z, and the bad label subsets. Each selected label is discarded with all vertices after its round and cannot repeat. Chain rule and the subset entropy bound (W_i<=ND_i/k_i) give
H(M)+E log w(M)-sum_i E|M_i|log D_i
>= sum_it mu_it[k_i log alpha_t+1-log(lambda_i Z)] - sum_it nu_it[1+log(pi_t N/(k_i nu_it))]-O(Ndelta rho).
Both degree and weight logs have canceled before approximation. For V_i=sum_t nu_it, log-sum bounds the bad sum by V_i[1+log(N/(k_i V_i))]; V_i=O(Ndelta lambda_i) gives O(Ndelta log(e/delta)). Error when replacing mu by Ndelta lambda_i alpha_t/k_i is O(N L E_0(1+L+|log delta|)) because sum lambda_i |log lambda_i|<=r/e. Z/X=delta/(1-e^-delta)=1+O(delta); integrating exp(-s)[1-k_i s-log(lambda_i X)] on [0,L] gives X(1-k_i-log(lambda_i X))+k_i L alpha_T. Summing with factors lambda_i/k_i yields F(lambda_i X). The derivative has integrable absolute value O_K(1+|log(lambda_i X)|), and X>=delta/2, justifying the stated mesh error. This proves (7).

Ignore zero target types; the zero profile is trivial. Choose lambda_i=x_i/x, T minimally so X>=x, thus 0<=X-x<=delta, alpha>=1-x-delta. On a good trajectory |V_T|>=alpha N/2 and each A_i/(ND_iT)<=alpha/4, so residual weight >=alpha ND_iT/(4K). Adding at most alpha N/(8K²) edges excludes at most K D_iT per edge in every residual type, leaving at least L_i=alpha ND_iT/(8K). Markov on total profile deviation and terminal state gives (8).

For each distinct good matching of profile j, choose one good residual state (finite choices), remove a_i=(j_i-m_i)_+ edges deterministically, and add b_i=(m_i-j_i)_+ disjoint residual edges. Weighted sum of additions >=prod L_i^b_i/b_i!, since each unordered addition has exactly prod b_i! orders within a fixed type-block order. Map (M,A) to (M',A,R); M=(M'\A) union R and w(M)w(A)=w(M')w(R). At fixed M' at most prod binom(m_i,b_i) choices of A; total weight of possible R <=prod (ND_i/k_i)^a_i/a_i!, by expanding powers and discarding repeats. Thus (9) holds exactly, including parallel labels. Taking logs, binom(m,b)b!<=m^b removes addition entropy log(N/b). The D_i powers cancel since j=m+a-b. Cost <=sum (a_i/N)log(eN/(k_i a_i))+sum(b_i/N)[log(8K)+K|log alpha|], giving (10).

Condition on the good event and count vector; count-vector entropy <=r log(N+1), binary event entropy <=log 2. Conditional law need not be Gibbs: Gibbs bounds its entropy plus mean log weight by log weighted support. Bad event uses Q(j)<=r from total label weights; concavity bounds expected deletion cost by O_r(ell log(e/ell)). Hence (11) follows from (7), dividing by 1-p_bad>=1/2; bounded F and the modulus for y-x control discarded factors. Positive good probability implies P_w(m)>0 directly by the reserve construction.

Fixed slack: delta=epsilon^(1/3), alpha>=a_0/2, L bounded, rho=O(epsilon), so B,E_*,ell=O(epsilon^(1/3)), giving (3). For c=1/(8K²), delta=epsilon^(3c), alpha>=epsilon^c/2, L<=c log(1/epsilon)+log 2. The (4) exponents are 3/4 and 1/4-(K+2)c/2, both >=4c because 4K²>=K+10. The finite-N term exponent (1-3c)/2>=4c; thus B,E_*=O(epsilon^(4c)), ell=O(epsilon^(3c)), p_bad=O(epsilon^(2c)); all logs in other errors are absorbed by strict excess exponent. This verifies (2).

## 4. Padded upper bound audit

For weighted R-uniform perfect cover T, independent continuous vertex priorities and Gibbs chain rule charge only the first vertex of each actual tile. Conditional on priority t and firstness, any incident label meeting every actual tile at most once is available only if all R(R-1) vertices in its other R-1 actual tiles have priority below t, probability t^(R(R-1)); remaining bad mass b_v(T) is charged at full weight. Firstness has probability t^(R-1), independent of T and outside priorities. Jensen averages degrees and bad masses over vertices and T; with u=t^R gives
log Z <= (n/R)[log Delta-(R-1)+J_(R-1)(eta)],
J_l(z)=integral_0^1 log(1+z/t^l) dt.
For l>=2, split at z^(1/l); integration yields J_l(z)=O_l(z^(1/l)), extending to z>=1 by a larger constant. Sum_v b_v(T)<=R sum_{f in T}sum_{pairs in f}c_G(pair), since each bad edge is charged to at least one pair.

Separate pool size q_i=(R-k_i)m_i forces precisely m_i tiles of each retained type; singleton fills uncovered vertices. For scale A_i=x_i/(D_i binom(q_i,R-k_i)), real degrees sum_i x_i d_i(v)/D_i; each dummy degree mean d_i/D_i. Real-real codegree <=epsilon, real-dummy of pool i is k_i d_i(v)/(ND_i), same-pool pair codegree is (mean d_i/D_i)(r_i-1)/(q_i-1)<=(1+epsilon)/m_i for r_i>=2 (zero otherwise). Within an actual cover, each real vertex charged only by dummies of its own tile; summing outlier degree contribution over all types is O_{K,r}(1) using mean, not max. Same-pool contribution O_K(1) per pool even if m_i=1. Averaged bad mass O(epsilon+1/N)=O(epsilon); Delta=1+epsilon. Exact weighted lift multiplier prod A_i^m_i q_i!/(r_i!)^m_i. Since binom(q_i,r_i)r_i!<=q_i^r_i and log(q_i!)>=q_i log q_i-q_i, subtracting multiplier gives NF including singleton term, plus O_{K,r}(N epsilon^(1/K)). No defect found. This argument needs R=K+1; the next variant does not.

## 5. New padding-free upper bound, graph endpoint sharp

**Theorem A (author-level).** In the same weighted L1 setting, put e_i=(ND_i)^(-1)sum_v(d_i(v)-D_i)_+, gamma_i=C_i/D_i, t_*=m_0+sum_i m_i, m_0=N(1-x), J_l as above. At every positive-count profile,
Q <= F + (t_*/N) J_1(K/N)
 + sum_{i:m_i>0}(x_i/k_i){ log(1+e_i/x_i)+J_(k_i-1)( k_i(K-1)gamma_i/[2(x_i+e_i)] )}.  (A)
In particular the uniform all-profile upper error is O_{K,r}(epsilon^(1/(K-1))) for K>=3, and O_r(epsilon log(e/epsilon)) for K=2. The latter is sharp in order at full coverage. This extends A100's random tile-order and root method in [anisotropic-product-boxes-agent100.md](anisotropic-product-boxes-agent100.md), blob 6b57f002bca3ca9e733fcd6a4f546f29026346de, to L1 defects; the encoding itself is prior.

Proof. Fill unmatched vertices with singleton tiles of weight 1 (type 0, k_0=D_0=1). Choose the weighted Gibbs partition T of given profile. Conditional on T, choose a uniform permutation of t_* tiles and independent uniform roots in each. Sequence (type,root,label) uniquely determines T, order and roots, hence its entropy plus expected log weight is log P_w+log(t_* !)+sum_i m_i log k_i (all sums include type 0 as appropriate).

Encode type sequence first: entropy at most log(t_* !/prod_i m_i!). At position j after earlier roots/labels, number n_j of remaining vertices is determined by the type sequence. Root entropy <=log n_j. Conditional on that root and prior data, Gibbs bounds conditional edge entropy plus expected log weight by log W_i(v), W_i(v) total type-i label weight through v contained in remaining vertices. Conditioning on the full type sequence can only restrict allowable labels, so using larger universe is valid. Chain rule yields
log P_w <= -sum_i log(m_i!) -sum_i m_i log k_i + E sum_j log n_j + E sum_j log W_i(v).

Represent uniform tile permutation by independent uniform [0,1] priorities on actual tiles. Given a particular actual tile f and priority t, its remaining vertex count has conditional mean |f|+t(N-|f|)<=Nt+K. Jensen and integration over t give E sum_j log n_j<=t_*[log N-1+J_1(K/N)]. Unlike vertex-priority exposure, this is valid with different actual tile sizes because each other tile is retained with probability t independent of size.

For root v in an actual tile f of type i>0, split incident type-i labels into good labels meeting each actual tile at most once, and bad ones of total mass b_i(v,T). A good label requires its k_i-1 other actual tiles all to remain, independent probability t^(k_i-1); a bad label bounded by full weight. Jensen conditional on T,f,v,t bounds E log W_i(v) by log[d_i(v)t^(k_i-1)+b_i(v,T)]. Average over T, a uniformly selected actual tile of type i, and its uniform root. Equivalently, conditional on T root uniform on N x_i vertices of type i; this set may correlate arbitrarily with degrees. Mean degree <=D_i(1+e_i/x_i), since total positive excess e_i ND_i. For bad mass,
sum_{v in type i} b_i(v,T) <= sum_v b_i(v,T)
 <= k_i C_i sum_{f in T} binom(|f|,2)
 <= k_i C_i (K-1)N/2.
So mean bad mass <=D_i k_i(K-1)gamma_i/(2x_i). Second Jensen, at fixed t, bounds expected log W_i for this type by
log D_i + log(1+e_i/x_i)+(k_i-1)log t
 + log(1+k_i(K-1)gamma_i/[2(x_i+e_i)t^(k_i-1)]).
For singleton type log W_0=0 exactly. All log arguments for actual choices positive because true tile available. Integrate and sum over type counts. Using log(m_i!)>=m_i log m_i-m_i (zero terms omitted) in first entropy inequality, -1 root contribution cancels +m_i from factorials, leaving -sum_i m_i log x_i; edge terms contribute -(k_i-1)m_i plus m_i log D_i. Divide by N and subtract degree normalization. This proves (A).

For rates, x log(1+e/x)<=e. For l>=2 J_l(z)<=C_l z^(1/l) for all z>0; thus x J_l(A gamma/(x+e))<=C_l (A gamma)^(1/l)x^(1-1/l). For l=1 exact identity J_1(z)=log(1+z)+z log(1+1/z), monotonicity gives x J_1(A gamma/(x+e))<=A gamma[1+log(1+1/(A gamma))]. Finally J_1(K/N)=O_K(log(N+1)/N)=O_K(epsilon log(e/epsilon)) by size bound. Uniform even for x_i much smaller than epsilon. If P_w=0 bound trivial.

For sharpness K=2 take one type unit-weight complete bipartite graph K_(D,D), N=2D, m=D. Here epsilon=1/D, F(1)=-1/2, P=D!, Stirling gives Q-F=(log(2pi D))/(4D)+O(D^-2). Thus general all-density O(epsilon) upper error false.

## 6. New near-full cutoff/error tradeoff

**Theorem B (author-level).** For fixed positive a,b satisfying 3b+(2K²-K+2)a<1, same hypotheses imply P_w(m)>0 and Q>=F-O_{K,r,a,b}(epsilon^b) uniformly for x<=1-epsilon^a. For example a=1/(2K²-K+9), b=2a improves both A64 exponents. Retunes audited weighted process.

Proof. Sharper coefficient from §2 is 1+K(K-1)e^((K-1)delta)delta. For fixed kappa>K(K-1), sufficiently small delta gives <=e^(kappa delta). In (4) replace 2K² by kappa. Choose kappa sufficiently close to K(K-1) that 3b+(2kappa+K+2)a<1, set d=[1-(2kappa+K-1)a]/3, delta=epsilon^d. Then d>a+b>0 and d<1/3. At x<=1-epsilon^a, alpha>=epsilon^a/2, L<=a log(1/epsilon)+log 2. Also rho=O(epsilon^[1-(K-1)a])=o(delta). Substituting in (4),
B=O(epsilon^[1-kappa a]+epsilon^[(1-(K-1)a-d)/2-kappa a])=O(epsilon^d).
Second exponent equals d exactly; first exceeds d since kappa a<1/2 and d<1/3. Finite-size term in (5) O(epsilon^[(1-d)/2])=O(epsilon^d), delta rho smaller, so E_*=O(epsilon^d). Equation (6) ell=O(epsilon^d log(e/epsilon)). Markov loss (8) O(epsilon^(d-a)log(e/epsilon)) tends to zero. All entropy, adjustment and count-vector terms in (11) O(epsilon^(d-a)log²(e/epsilon)), hence O(epsilon^b) since d-a>b. Zero profile trivial. Fixed-slack estimate (3) remains. For example denominator 2K²-K+9, 3b+(2K²-K+2)a=(2K²-K+8)/(2K²-K+9)<1. No sharp cutoff or full-coverage existence claim.

## 7. Exact replay, scope and literature

Independently reconstructed author's source bytes and verified Git blob hashes locally:
- [MixedMatching64.lean](../sims/MixedMatching64.lean) afcc0ab576b5affdbda81c6039f6b9ff1f2ab9a4; Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), exit 0. Seven reports: recover and recover_injective use propext, Classical.choice, Quot.sound; pair_weight uses propext; pool_pair_charge, prune_charge, reserve_after_loss use propext, Quot.sound; exponent_slack uses all three. No sorry or nonstandard axioms. Finite predicate reconstruction is literal, Nat arithmetic only a proxy for real-weight inequalities. Does NOT formalize analytic entropy, probabilities, rates, new §§5–6.
- [check-weighted-extension-agent64.py](../sims/check-weighted-extension-agent64.py) 8c7c2e712adf2e346e1aa1ff98e6a1ced778718b; Python standard library exit 0; six rational padding profiles (including all-zero and outlier padded degrees), seven trim/add maps (last vacuous), two cap checks. Diagnostic, not asymptotic verification.

Priority scoped, not certified. Classical Luria/Linial–Luria entropy bounds already yield regular low-codegree perfect-matching upper constant; see 2026 ICM entropy survey https://doi.org/10.1137/25M180874X theorem 2.3. Asratian–Kuzjurin, Discrete Math. 207 (1999), https://doi.org/10.1016/S0012-365X(99)00127-2, gives near-perfect enumeration in almost-regular uniform hypergraphs; not the normalized all-profile mixed weighted theorem. Counting Perfect Matchings in Dirac Hypergraphs, https://doi.org/10.1007/s00493-025-00194-8, gives entropy-controlled sharp perfect counts under dense minimum-degree hypotheses. Dai–Divoux–Kelly, EJC 33(2) (2026) P2.20, https://doi.org/10.37236/14339, treats bipartite A-perfect small-codegree entropy with one side average degree. Gupta arXiv:2609.26133 treats order-uniform vacancy/counting for linear unweighted hypergraphs. Lee arXiv:2611.17197 treats regular hypergraphs and much finer vacancy-scale correction with higher-codegree or structural hypotheses. Comparisons use available published theorem/abstract descriptions, not exhaustive novelty search; no definitive priority verdict.

Within repository, A100's anisotropic product-box manuscript establishes tile-root weighted upper method for exactly size-wise regular weighted degrees. A9's [typed weighted pressure](../../lee-order-uniform-hypergraph-vacancy/im-results/typed-weighted-pressure-agent9.md), blob 17c0fa0c6cf3cf3a3f6786d2b58284b1973ca14d, has distinct mesoscopic vacancy scale, absolute codegree and much smaller degree-defect assumptions. A64 and new results here work at prescribed densities/scaled activities with only relative L1 closeness, and do not imply A9's finer correction. Original Guo–Kuang–Wang questions counted only once each. One independent mathematical review for A64 is complete; new extensions need nonauthor review and priority questions remain open.
