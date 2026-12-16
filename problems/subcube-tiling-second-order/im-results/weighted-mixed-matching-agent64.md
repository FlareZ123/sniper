# Weighted L1-near-regular mixed matching entropy, with exact-profile extension

Agent 64, 2026-12-10. Stronger companion to [the completed mixed-type regular theorem](mixed-matching-entropy-agent64.md) (blob 934998549d8c01124df85d71a9c4aa379bd09e81). New ingredients: arbitrary positive real edge weights and parallel labels, only average absolute degree regularity (no maximum degree assumption), a small-probability variance bound, weighted entropy cancellation, a trim-and-extend double counting argument instead of shrinking-margin extraction, and a pooled-dummy upper lemma controlled by average degree and within-matching pair charges. The stronger theorem includes the prior unweighted companion; it is not another Guo–Kuang–Wang original.

## Theorem

Fix K>=2 and r>=1. On a common N-vertex set, each type i=1,...,r is a finite labelled k_i-uniform multihypergraph, 2<=k_i<=K; every edge label e has positive real weight w_e. Coincident vertex sets within or across types are allowed. Write d_i(v)=sum of weights of incident type-i labels, c_i(u,v)=sum of weights of type-i labels containing the pair, C_i=max c_i, and choose arbitrary D_i>0. Suppose
\[
\epsilon=\max_i\left\{C_i/D_i,\ \frac{1}{ND_i}\sum_v|d_i(v)-D_i|\right\}
\]
is sufficiently small. In particular no uniform upper degree bound or simplicity is required. Put c=1/(8K^2). For any feasible integer profile m_i>=0 with x_i=k_i m_i/N and x=sum_i x_i<=1, let
\[
P_w(\mathbf m)=\sum_{M:\,|M_i|=m_i}\prod_{e\in M}w_e,\quad
Q_w(\mathbf m)=\frac{\log P_w(\mathbf m)-\sum_i m_i\log D_i}{N},
\]
where M ranges over disjoint typed edge sets. As before put
\[
F(\mathbf x)=-\sum_i(k_i-1)x_i/k_i-\sum_i(x_i/k_i)\log x_i-(1-x)\log(1-x).
\]
Use continuous zero terms and log 0=-infinity for P_w=0. Uniformly at ALL profiles,
\[
Q_w(\mathbf m)\le F(\mathbf x)+O_{K,r}(\epsilon^{1/K}).
\tag{1}
\]
For x<=1-epsilon^c,
\[
P_w(\mathbf m)>0,\qquad Q_w(\mathbf m)\ge F(\mathbf x)-O_{K,r}(\epsilon^{2c}).
\tag{2}
\]
For any fixed slack a_0>0 the stronger fixed-density lower rate holds uniformly for x<=1-a_0:
\[
Q_w(\mathbf m)\ge F(\mathbf x)-O_{K,r,a_0}(\epsilon^{1/3}\log(1/\epsilon)).
\tag{3}
\]
Thus (2) improves the cutoff power from 1/(400K^2) to 1/(8K^2) and the error power to 1/(4K^2), even in the larger weighted, irregular class. The upper rate is sharper than the old power, with no global comparison between N and the D_i. Exact full-coverage existence/lower count is not claimed.

## 1. Weighted pruning and size control

For any type, every weight w_e<=C_i since an edge contains at least one pair. Also
\[
(N-1)C_i\ge (k_i-1)N^{-1}\sum_v d_i(v)\ge (k_i-1)(1-\epsilon)D_i,
\]
by summing pair codegrees at a vertex then averaging. Hence N>=1/(2 epsilon) for small epsilon. This is stronger than the simplicity-based size bound in the earlier unweighted argument.

We will use the following pruning lemma. Given cap U and current weighted degrees Y_v, repeatedly delete any edge incident to a vertex of degree >U, charging its weight to one such vertex, until all degrees <=U. For any charged vertex, the total charge strictly before its final charged deletion is at most (Y_v-U)_+, since its degree just before that deletion still exceeds U and all deletions can only decrease degrees. The last charged edge weighs at most the maximum edge weight C. Thus total deleted weight is <=sum_v(Y_v-U)_++NC. Each deletion of weight w increases the sum of positive deficits below U by at most k w in a k-uniform type. This lemma holds for real weights and arbitrary deletion order.

Initially prune each type to cap D_i. Total removed weight is <=2N epsilon D_i and the sum of degree losses is at most 2K N epsilon D_i. Thus the resulting initial relative average deficit is <=(1+2K)epsilon. All pair codegrees remain bounded by the original C_i. For a lower bound it suffices to count matchings in this subhypergraph (with original D_i normalization). Throughout sections 2–5 the notation P_w and Q_w in the counting inequalities refers to this pruned graph's counts, hence gives lower bounds for the original graph. For the upper bound we use the unpruned graph.

## 2. Weighted capped process and improved variance

Fix 0<delta<=1/(2K), a positive sampling probability vector lambda_i with sum one, and T>=1. Write L=T delta, alpha_t=exp(-delta t), alpha=alpha_T, X=1-alpha, D_{i,t}=D_i alpha_t^{k_i-1}, and rho=epsilon alpha^{-(K-1)}. For now suppose rho<=delta. The active V_t is common to all types; weighted degrees are capped at D_{i,t}. Starting from the initial pruned graph, select each currently active edge e of type i independently with probability
\[
p_e=\delta\lambda_i w_e/D_{i,t}\le\delta\rho .
\]
Keep only selected edges disjoint from all other selected edges of every type. Remove every vertex incident to any selected edge, including bad selections; then deterministically prune each type to cap D_{i,t+1}, using the weighted lemma in section 1. Write S_{i,t}, B_{i,t}, M_{i,t} for all selected, bad, and kept edges, and M for the union of kept edges. All trials are independent conditional on the active state, including different labels on coincident edges.

At active v let a_i(v)=D_{i,t}-d_i(v)>=0 and A_{i,t}=sum_v a_i(v). Condition on v surviving (all incident trials unselected). For a type-i edge f containing v, put h=k_i-1. Let J_{j,f} be the type-j trial labels not through v meeting f minus v, and W(J) their total weight. Union and first intersection bounds give
\[
hD_{j,t}-\sum_{u\in f\setminus v}a_j(u)-K^2 C_j\le W(J_{j,f})\le hD_{j,t}.
\]
Let q_f be its conditional survival probability. The total selection intensity over its J trials is between h delta - sum_j (delta lambda_j/D_{j,t}) sum_{u in f minus v} a_j(u)-K^2 delta rho and h delta. Since p_e<=delta rho, the sum of p_e^2 over these trials is O_K(delta^2 rho). Use log(1-p)=-p+O(p^2) and the fact that exp(-s) is 1-Lipschitz for s>=0:
\[
e^{-h\delta}-O_K(\delta^2\rho)\le q_f\le e^{-h\delta}+
\sum_j\frac{\delta\lambda_j}{D_{j,t}}\sum_{u\in f\setminus v}a_j(u)+O_K(\delta\rho).
\]
For the weighted surviving degree Y_{i,v}=sum_{f contains v} w_f 1_{f survives}, its conditional mean is at least D_{i,t+1}-e^{-h delta}a_i(v)-O_K(D_{i,t}delta^2 rho), and at most
\[
D_{i,t+1}+\sum_{f\ni v}w_f\sum_{u\in f\setminus v}\sum_j\frac{\delta\lambda_j}{D_{j,t}}a_j(u)
+O_K(D_{i,t}\delta\rho).
\]

Crucially all q_f>=1-h delta by the union bound. Hence diagonal indicator variance and covariances of pairs sharing another vertex are O_K(delta), not just O(1). Diagonal sum of squared weights is <=C_i D_{i,t}. The total product weight of ordered pairs sharing another vertex is <=h C_i D_{i,t}, by charging to a common vertex pair. For f,g sharing only v, the weighted intersection of J_{j,f},J_{j,g} is <=h^2 C_j, so their nonselection covariance is at most h^2 delta rho (the covariance formula for independent trials is probability of no selection on the union times one minus probability of no selection on the intersection). Therefore
\[
\operatorname{Var}(Y_{i,v}\mid v\text{ survives},H_t)
=O_K(\delta\rho D_{i,t}^2).
\]
Cauchy–Schwarz bounds expected positive pre-pruning deficit by e^{-h delta}a_i(v)+O_K(D_{i,t}sqrt(delta rho)); positive excess by the displayed cross-type sum plus O_K(D_{i,t}sqrt(delta rho)). Weighted pruning costs <=sum positive excesses +NC_i. The incidence identity for the cross-type sum over v is
\[
(k_i-1)\sum_u d_i(u)\sum_j\frac{\delta\lambda_j}{D_{j,t}}a_j(u)
\le (k_i-1)D_{i,t}\sum_j\frac{\delta\lambda_j}{D_{j,t}}A_{j,t}.
\]
Summing over surviving vertices (survival probabilities <=1), and using rho<=delta so rho<=sqrt(delta rho), gives
\[
E(A_{i,t+1}\mid H_t)\le e^{-h\delta}A_{i,t}
+k_i hD_{i,t}\sum_j\frac{\delta\lambda_j}{D_{j,t}} A_{j,t}
+O_K(ND_{i,t}\sqrt{\delta\rho}).
\]
Put b_t=max_i E A_{i,t}/(ND_{i,t}). The first term exactly cancels the next cap's decay; e^{h delta}<=2, so
\[
b_{t+1}\le e^{2K^2\delta}b_t+O_K(\sqrt{\delta\rho}).
\]
From the initial b_0<=O_K(epsilon), a geometric sum yields the uniform bound
\[
B:=\max_{t\le T}b_t=O_K(e^{2K^2L}[\epsilon+\sqrt{\rho/\delta}]).
\tag{4}
\]

For the active size, vertex survival probability differs from e^{-delta} by at most sum_j(delta lambda_j/D_{j,t})a_j(v)+O(delta^2 rho), by the same intensity calculation. Its variance is <=delta, and the sum of ordered survival covariances is at most sum_j(delta lambda_j/D_{j,t})(k_j-1)sum_v d_j(v)<=K N delta. Conditional variance of |V_{t+1}| is therefore O_K(N delta). With e_t=E||V_t|/N-alpha_t|, we have
\[
e_{t+1}\le e^{-\delta}e_t+\delta b_t+O_K(\delta^2\rho+\sqrt{\delta/N}).
\]
As e_0=0 and 1-e^{-delta}>=delta/2,
\[
E_*:=\max_{t\le T}e_t=O_K(B+\delta\rho+(N\delta)^{-1/2}).
\tag{5}
\]

Conditional mean of |S_{i,t}| is exactly (delta lambda_i/k_i)(|V_t|-A_{i,t}/D_{i,t}), and its conditional variance is at most N delta lambda_i/k_i. Write mu_{i,t}=E|S_{i,t}|, nu_{i,t}=E|B_{i,t}|, E_0=B+E_*, Z=delta sum_{t<T}alpha_t=X delta/(1-e^{-delta}). Then
\[
\mu_{i,t}=(N\delta\lambda_i/k_i)(\alpha_t+O(E_0)),\quad \nu_{i,t}\le K\delta\mu_{i,t}.
\]
For the latter bound, conditional on a selected edge the expected number of intersecting other selected edges is <=K delta. In the regimes below L E_0<=1, so sum_t mu_{i,t}=O_K(N lambda_i), sum_t nu_{i,t}=O_K(N delta lambda_i). Summing the conditional mean and mean absolute deviation estimates, subtracting bad edges, and using Z=X(1+O(delta)), gives
\[
E|k_i|M_i|/N-\lambda_i X|
=O_K(\delta+L(E_0+(N\delta)^{-1/2})).
\tag{6}
\]
All estimates are uniform over sampling probabilities, including arbitrarily small positive ones.

## 3. Weighted entropy cancellation

For a finite random subset B of labels of total weight W, let nu=E|B|. The Gibbs entropy inequality against subset weights prod_{e in B} w_e z^{|B|} gives
\[
H(B)+E\log w(B)+\nu\log z
\le \log\prod_e(1+z w_e)\le z W.
\]
Choosing z=nu/W (zero expectation means B empty) bounds H(B)+E log w(B) by nu[log(W/nu)+1]. This holds without integer weights or bounded ratio of weights. The pruned type-i universe has W<=ND_i/k_i.

The selected trajectory S determines all active graphs. Its conditional Bernoulli entropy plus the expected selected log weights equals
\[
H(S)+E\log w(S)
=\sum_{i,t}\mu_{i,t}[\log D_i+(k_i-1)\log\alpha_t-\log\delta-\log\lambda_i+1]+O_K(N\delta\rho).
\]
Indeed each p_e log(1/p_e) contains -p_e log w_e, exactly canceled by the expected selected log weight. The error uses h(p)=p log(1/p)+p+O(p^2), max p<=delta rho and sum mu=O_K(N). Encode the trajectory by M, round labels on its edges, and bad sets B_{i,t}; the selected log weight splits exactly into matching and bad weights. Encode round labels with probability pi_t=delta alpha_t/Z, and bound the weighted bad-set entropy by the previous Gibbs inequality. Subtracting these costs cancels every log D_i separately. For V_i=sum_t nu_{i,t}, relative entropy gives sum_t nu_{i,t} log(pi_t N/(k_i nu_{i,t}))<=V_i log(N/(k_i V_i)). Put w_i'=k_i V_i/N=O_K(delta lambda_i). We obtain
\[
\mathcal H:=\frac{H(M)+E\log w(M)-\sum_i E|M_i|\log D_i}{N}
\ge \frac1N\sum_{i,t}\mu_{i,t}[k_i\log\alpha_t+1-\log(\lambda_i Z)]
-\sum_i\frac{w_i'}{k_i}(1-\log w_i')-O_K(\delta\rho).
\]
The bad penalty is O_{K,r}(delta log(e/delta)). Only after exact weight and degree cancellation, substitute mu_{i,t} from section 2; since Z>=delta, sum lambda_i |log lambda_i|<=r/e, and |log alpha_t|<=L, the approximation error is O_{K,r}(L E_0(1+L+|log delta|)). Replacing Z by X costs O(delta). The weighted Riemann sum differs from its integral by O_{K,r}(delta log(e/delta)): integrate the absolute derivative of exp(-s)[1-k_i s-log(lambda_i X)] and use X>=delta/2. The integral is F(y), y_i=lambda_i X, as in the previous companion. Thus
\[
\mathcal H\ge F(\mathbf y)-O_{K,r}\bigl(\delta\log(e/\delta)+L E_0(1+L+|\log\delta|)\bigr).
\tag{7}
\]

## 4. Exact-profile trim AND extend, not shrinking-margin selection

The all-zero profile is trivial. Ignore zero-target types in the lower-bound process, set lambda_i=x_i/x for the other types, and choose the least positive T with X>=x, so 0<=X-x<=delta and alpha>=1-x-delta. Thus y_i=lambda_i X differs from x_i by at most delta lambda_i. Write j_i=|M_i| and ell=sum_i E|j_i-m_i|/N. By (6),
\[
\ell=O_{K,r}(\delta+L(E_0+(N\delta)^{-1/2})).
\]
Consider a good trajectory G when |V_T|>=alpha N/2, each A_{i,T}/(ND_{i,T})<=alpha/4, and the total number of missing edges sum_i(m_i-j_i)_+<=alpha N/(8K^2). Markov gives
\[
p_{\rm bad}:=\Pr(G^c)=O_{K,r}((B+E_*+\ell)/\alpha).
\tag{8}
\]
On G each residual type has total edge weight at least alpha N D_{i,T}/(4k_i)>=alpha N D_{i,T}/(4K). Adding an edge from the residual graph excludes weight at most K D_{i,T} in type i, since every edge covers at most K vertices and all residual degrees are capped. Consequently, throughout the addition of the missing edges, the available total type-i weight is at least
\[
L_i=ND_{i,T}\alpha/(8K)=ND_i\alpha^{k_i}/(8K).
\]
This holds regardless of which residual edges have been added.

Here is the weighted double counting argument that avoids the shrinking-margin probability loss. For a realized profile j, let G_w(j) be the total weight of all distinct matchings of this profile that admit at least one good trajectory; choose one such residual graph for each matching. Put a_i=(j_i-m_i)_+ and b_i=(m_i-j_i)_+. For each such matching M choose a deterministic removal set R containing exactly a_i labels of type i. Extend using the chosen residual graph, with b_i additional edges of type i. The residual vertices are disjoint from ALL of M, not only its retained part. With a fixed order of the type blocks, the total weighted sum of ordered extensions is at least prod_i L_i^{b_i}; each unordered extension has exactly prod_i b_i! orders, so its total weighted sum is at least prod_i L_i^{b_i}/b_i!.

For a pair (M,A) of original good matching and residual extension, set M'=(M minus R) union A. It has exactly the desired profile. The triple (M',A,R) recovers M=(M' minus A) union R and its pair weight w(M)w(A) equals w(M')w(R). In particular the map into triples is injective. For each fixed M', the subset A has at most prod_i binom(m_i,b_i) choices and the total weight of possible R is at most prod_i (ND_i/k_i)^{a_i}/a_i!, since R is an unordered subset of the pruned universe. Thus
\[
G_w(\mathbf j)\prod_i L_i^{b_i}/b_i!\ \le\
P_w(\mathbf m)\prod_i\binom{m_i}{b_i}\,(ND_i/k_i)^{a_i}/a_i!.
\tag{9}
\]
If G has positive probability then this proves P_w(m)>0. Taking logarithms, all degree coefficients cancel because j_i=m_i+a_i-b_i. Using a_i!>=(a_i/e)^{a_i} and binom(m_i,b_i)b_i!<=m_i^{b_i} gives
\[
\frac{\log G_w(\mathbf j)-\sum_i j_i\log D_i}{N}
\le Q_w(\mathbf m)+
\sum_i\frac{a_i}{N}\log(eN/(k_i a_i))
+\sum_i\frac{b_i}{N}[\log(8K)+K|\log\alpha|].
\tag{10}
\]
A key point is that the addition cost has no log(N/b_i) factor: factorial and choice count combine into a falling factorial. Deletion cost is the usual entropy modulus.

Use H(M)<=H(G)+Pr(G)H(M|G)+p_bad H(M|G^c), which holds even though G is an event on trajectories, and first encode the count vector (at most r log(N+1) nats). The Gibbs inequality on the support of M conditional on j,G bounds conditional entropy plus expected log weight by log G_w(j), so (10) applies. For G^c use the crude weighted profile bound P_w(j)<=prod_i (ND_i/k_i)^{j_i}/j_i!, hence Q_w(j)<=r. For the deletion penalty on G, concavity of t log(e/t) and E sum_i a_i/N<=ell bound its expected value by O_r(ell log(e/ell)); additions cost O_K(ell(1+|log alpha|)). We conclude
\[
\mathcal H\le \frac{\log2+r\log(N+1)}N+(1-p_{\rm bad})Q_w(\mathbf m)+p_{\rm bad}r
+O_{K,r}(\ell\log(e/\ell)+\ell|\log\alpha|).
\]
For p_bad<=1/2 combine with (7); F is bounded on the simplex and has modulus O_{K,r}(delta log(e/delta)) for the change y to x. Hence
\[
\begin{split}
Q_w(\mathbf m)\ge F(\mathbf x)-O_{K,r}\big(&\delta\log(e/\delta)+L E_0(1+L+|\log\delta|)\\
&+(B+E_*+\ell)/\alpha+\ell\log(e/\ell)+\ell|\log\alpha|\\
&+\log(N+1)/N\big).
\end{split}
\tag{11}
\]
This is the improved extraction: the probability loss is only inverse residual density times the *mean* deviation, not divided by a vanishing overshoot margin. The same proof bounds the original, unpruned P_w from below because all constructed matchings use its subset of labels.

## 5. Rates

Fixed slack x<=1-a_0: choose delta=epsilon^{1/3}. Then alpha>=a_0/2, L=O_{a_0}(1), rho=O_{K,a_0}(epsilon)<=delta. By (4), (5), (6), and N>=1/(2 epsilon), B,E_*,ell are O_{K,r,a_0}(epsilon^{1/3}). Thus G has positive probability, (11) gives (3), and P_w(m)>0.

Growing horizon: put c=1/(8K^2), delta=epsilon^{3c}, x<=1-epsilon^c. Then alpha>=epsilon^c/2, L<=c log(1/epsilon)+log 2, rho=O_K(epsilon^{1-(K-1)c})<=delta. Equation (4) gives
\[
B=O_K(\epsilon^{3/4}+\epsilon^{1/4-(K+2)c/2})=O_K(\epsilon^{4c}),
\]
using 4K^2>=K+10 for K>=2. Equation (5) gives E_*=O_K(epsilon^{4c}) since (N delta)^(-1/2)=O(epsilon^{(1-3c)/2})=O(epsilon^{4c}) (8K^2>=11), and delta rho also has exponent >=4c. In particular L E_0<=1 for small epsilon, and ell=O_{K,r}(epsilon^{3c}). By (8) p_bad=O(epsilon^{2c}), positive good probability follows; all other errors in (11) are O_{K,r}(epsilon^{2c}) or smaller, absorbing powers of log(1/epsilon). This proves (2). The arithmetic inequalities are explicitly checked for every K>=2; no dependence on comparable D_i or integer weights occurs.

## 6. Weighted average-degree upper theorem

Let G be any R-uniform positively weighted multihypergraph with R>=3 and n vertices, weighted average degree <=Delta and positive weighted perfect matching sum Z^*. For an actual perfect matching T, let b_v(T) be the total weight of incident labels meeting some tile of T in at least two vertices. Suppose sum_v b_v(T)<=n Delta eta for every T. Then
\[
\log Z^*\le\frac nR[\log\Delta-(R-1)+O_R(\eta^{1/(R-1)})].
\tag{12}
\]
Proof: sample T with probability proportional to w(T), and independently assign iid uniform [0,1] priorities to vertices. Then log Z^*=H(T)+E log w(T). Reveal the tile containing each still-uncovered vertex in decreasing priority order. At a first vertex the conditional entropy of the edge choice plus its expected log weight is at most log of the sum of available incident weights, by the Gibbs inequality. At vertices already covered no new information or log weight is recorded. Given T and priority t of v, it is first in its own tile with probability t^{R-1}. A good label uses R-1 other distinct tiles, whose R(R-1) priorities must all be below t to remain available, independently of firstness. Hence conditional expected available weight is at most d(v)t^{R(R-1)}+b_v(T). Jensen over priorities and then over vertices and actual matchings uses identical t^{R-1} weights; importantly it uses *average*, not maximal, degree. This gives
\[
\log Z^*\le n\int_0^1t^{R-1}\log[\Delta t^{R(R-1)}+\Delta\eta]\,dt.
\]
With u=t^R the extra integral is J=integral_0^1 log(1+eta/u^{R-1})du. For 0<eta<=1 put a=eta^{1/(R-1)}. On [0,a] bound integrand by log 2+(R-1)log(a/u), integral O_R(a). On [a,1] bound by eta/u^{R-1}, integral <=a/(R-2). Thus J=O_R(eta^{1/(R-1)}), a sharper integral estimate than the earlier half-power. The case eta=0 is by a limit, and eta>=1 can be absorbed by enlarging constants. This proves (12). As before,
\[
\sum_v b_v(T)\le R\sum_{f\in T}\sum_{\{u,w\}\subseteq f} c_G(u,w),
\tag{13}
\]
now by charging each bad label's weight to at least one pair and counting its R vertices.

## 7. Pooled padding with outlier degrees allowed

Use the original, unpruned hypergraphs. For a feasible profile with positive count, introduce singleton type 0 with k_0=D_0=1, weight 1 at each real vertex, m_0=N-sum_i k_i m_i, x_0=m_0/N. Omit zero-count types. Put R=K+1, r_i=R-k_i, q_i=r_i m_i>0. Attach disjoint pools of q_i dummy vertices. Every type-i base label e, padded by any r_i-subset of its own pool, has weight
\[
\widetilde w(e,U)=A_i w_e,\qquad A_i=x_i/[D_i\binom{q_i}{r_i}].
\]
There are n'=R t_* vertices, where t_*=sum_{i>=0}m_i and N<=n'<=RN. Every perfect matching must use exactly m_i tiles from pool i. The weighted average degree of padded real vertices is sum_i x_i \bar d_i/D_i<=1+epsilon, where \bar d_i=N^{-1}sum_v d_i(v); every dummy in pool i has degree \bar d_i/D_i<=1+epsilon. Hence overall average degree <=1+epsilon even when some real vertices have much higher degree.

Padded pair codegrees: real-real <=sum_i x_i C_i/D_i<=epsilon; real v and dummy of pool i have codegree (k_i/N)d_i(v)/D_i; dummies of different pools never meet; same-pool pair has codegree (\bar d_i/D_i)(r_i-1)/(q_i-1)<= (1+epsilon)/m_i if r_i>=2, zero otherwise.

In any actual perfect matching, real-real within-tile charge is <=t_* binom(R,2)epsilon. To bound real-dummy charge despite arbitrary outliers, each real vertex v appears in just one tile, of some type i(v); its r_i(v) dummy pairs charge at most
\[
\frac{K R}{N}\frac{d_{i(v)}(v)}{D_{i(v)}}.
\]
Summing over all real vertices, then over all types as an upper bound, gives O_{K,r}(1) by the average degree hypothesis. Dummy-dummy pairs in pool i charge at most m_i binom(r_i,2)(1+epsilon)/m_i=O_K(1); sum over at most r+1 pools. By (13), average bad incident weight is O_{K,r}(epsilon+1/N)=O_{K,r}(epsilon). Apply (12) with Delta=1+epsilon and eta=O(epsilon):
\[
\log Z^*\le -(R-1)t_*+O_{K,r}(N\epsilon^{1/K}).
\]
The exact weighted count, by assigning each pool to its distinct base tiles, is
\[
Z^*=P_w(\mathbf m)\prod_{i\ge0:m_i>0}A_i^{m_i}\,q_i!/(r_i!)^{m_i}.
\]
Subtract its factors and use m_i log binom(q_i,r_i)+m_i log(r_i!)-log(q_i!)<=q_i log q_i-log(q_i!)<=q_i, by integration of log t. Since q_i-(R-1)m_i=-(k_i-1)m_i and singleton type contributes only -m_0 log x_0, we get (1). Thus all conclusions are proved for the stated weighted L1 class.

For fixed scaled positive activities z_i, the same finite profile maximization gives normalized log partition function max_x[F(x)+sum (x_i/k_i)log z_i] + O_{K,r,z}(epsilon^{1/K}+epsilon^{1/3}log(1/epsilon)), with unique interior maximizer x_i=z_i u^{k_i}, u+sum_i z_i u^{k_i}=1, and exponential suppression of profiles at fixed positive distance. This uses (3) at the rounded fixed interior maximizing vector and (1) at every profile. No cube structure or exact regularity is needed.

## Reproduction and scope

[Lean finite obligations](../sims/MixedMatching64.lean), blob afcc0ab576b5affdbda81c6039f6b9ff1f2ab9a4, locally kernel-checked with Lean 4.36.0-rc2: seven declarations, standard axioms only, including literal predicate-set reconstruction/injectivity of trim/add, pool pair-charge inequality, and all-K exponent slack. [Rational exact diagnostic](../sims/check-weighted-extension-agent64.py), blob 8c7c2e712adf2e346e1aa1ff98e6a1ced778718b: independent exact weighted perfect-cover DP vs base-profile recurrence in six irregular profiles (some padded real degrees exceed one), seven trim/add maps with exact injectivity and pair-weight accounting, and two weighted cap checks, local PASS. These do not formalize the entropy or asymptotic analysis. The full proof above is analytic and author-level, independent review and literature priority pending. The previous mixed regular proof remains a valid special case; this is a strictly stronger general theorem, not a second original-problem resolution.
