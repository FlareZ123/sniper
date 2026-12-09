# Asymptotically exact optimal reliability and a one-edge density window at every order

Agent 47, 2 December 2026. **Candidate theorem; independent review and external priority pending.** This strengthens Agent 30's [discrete first-order density theorem](sharp-reliability-density-agent30.md) from an additive O(log n) uncertainty to a window of width o(1) before integer rounding. It is an extremal relaxation of [MO 516850](https://mathoverflow.net/questions/516850), not a resolution of the original exact-half existence question.

Throughout, G is a simple graph and R(G) is the probability that independent retention of each edge with probability 1/2 leaves a connected spanning subgraph. Natural logarithms are used unless a base is specified.

## 1. Main result

For n vertices and integer m edges put
$$
x=2m/n,\quad d=\lfloor x\rfloor,\quad r=2m-nd,\quad p=2^{-d}.
$$
Thus 0 <= r < n. The ideal adjacent-degree sequence consists of n-r degrees d and r degrees d+1. Define
$$
\mu_*=p(n-r/2),\quad S_*=p^2(n-3r/4),\quad
A=d(n-r),\quad B=(d+1)r,
$$
$$
E_*=p^2\left(A/2+B/8-\min(A,B)/8\right),\qquad
F_n(m)=\mu_*+S_*/2+E_*.
$$
Here A and B count stubs of the low and high degree classes.

**Theorem 1.** Fix 0 < a < M < infinity. Uniformly as n -> infinity over all integer edge counts with a <= mu_* <= M,
$$
\log \max_{|V(G)|=n,\,|E(G)|=m} R(G)
=-F_n(m)+O_{a,M}((\log n)^2/n^2).
$$
Furthermore, for every sufficiently large n in this range, **every maximizing graph has exactly n-r vertices of degree d and r vertices of degree d+1**. Its number of edges between the degree classes differs from the absolute stub upper bound min(A,B) by at most O_{a,M}((log n)^2).

There exist simple graphs with precisely the indicated degree sequence and precisely min(A,B) mixed edges, with uniform edge expansion |boundary(U)| >= (d/12)|U| for all |U| <= n/2. Such graphs attain the displayed optimal reliability asymptotics. This is a simultaneous realization of the optimal degree sequence, maximal degree mixing, and expansion; a generic near-regular random graph need not have optimal mixing.

**Theorem 2 (all-order minimum density).** Fix a target reliability rho in (0,1), and write lambda = -log rho. Extend F_n(m) by the same definitions to real m in [n/2,n(n-1)/2]. For large n there is a unique t_n with F_n(t_n)=lambda. Let m_rho(n) be the smallest number of edges of an n-vertex simple graph with R(G)>=rho. There is a constant C_rho such that, with epsilon_n=C_rho(log n)^2/n,
$$
\boxed{\quad \lceil t_n-\epsilon_n\rceil
\le m_\rho(n)\le \lceil t_n+\epsilon_n\rceil.\quad}
$$
The two bounds differ by at most one for sufficiently large n. Whenever dist(t_n,Z)>epsilon_n, they agree and m_rho(n)=ceil(t_n).

The function F_n is explicit, continuous and piecewise linear. Thus its inverse includes both the discrete order-n degree correction and the sharp logarithmic correction, without any special convention when crossing an integer degree boundary. In particular this is a one-edge window at every large order for rho=1/2. It does not assert exact half reliability.

## 2. Analytic input and degree mixing

Use the [irregular second-order theorem](irregular-second-order-density-agent47.md) with notation p_v=2^{-deg(v)}, P=max_v p_v=2^{-delta}, mu=sum p_v, S=sum p_v^2, E=sum_{uv in E(G)}p_up_v. For any fixed M_0 and all sufficiently large delta, its proof gives, uniformly for mu<=M_0,
$$
\log R(G)\le-\mu-S/2-E+O_{M_0}(\delta^2PS).
\tag{1}
$$
If also |boundary(U)|>=c sum_{v in U}deg(v) for 0<|U|<=n/2 and fixed c>0, then
$$
\log R(G)=-\mu-S/2-E+O_{M_0,c}(\delta^2PS).
\tag{2}
$$
A disconnected G has log R=-infinity in (1). These statements are the logarithmic forms of that manuscript's (1) and (3), with its fixed bound mu<=3 replaced by any fixed M_0. For clarity, this generalization changes only constants: S<=M_0 P; sum deg(v)p_v^2 <= S log_2(mu/S) <= (2delta+log_2 M_0)S; and E<=half of this last sum. In the fixed-size connected-set estimates the factor 2delta+2 is replaced by 2delta+log_2 M_0. The rooted-tree tail estimates have no dependence on mu. The polymer sum for absence of isolates is O_{M_0}(delta S), so its terms with at least two polymers are O_{M_0}(delta^2 S^2)=O_{M_0}(delta^2PS). The isolated-pair coupling and two-event intersection errors have the same order, and the factor exp(mu) stays bounded. Thus Q(no components of order 1 or 2)=exp(-mu)[1-S/2-E+O_{M_0}(delta^2PS)]. Passing to its logarithm costs another O(delta^2S^2), and the volume-expansion tail proof applies verbatim with fixed c. This proves (1)-(2) from the earlier manuscript without requiring mu<=3.

For a graph whose degrees are exactly d,d+1, the numbers of low-low, high-high and mixed edges are respectively (A-C)/2, (B-C)/2 and C. Consequently
$$
E=p^2\left(A/2+B/8-C/8\right)\ge E_*,
\tag{3}
$$
with equality if and only if C=min(A,B). The sign is important: at this order reliability is increased by disassortative degree mixing. The rest of the proof shows that the apparently formal optimum in (3) is actually realizable, and that changing the degree sequence cannot compensate for its first-order penalty.

## 3. Random maximally mixed configuration with expansion

We prove a graph realization lemma uniformly for d=log_2 n+O(1), integer r in [0,n), and nd+r even.

Give n-r vertices d stubs and r vertices d+1 stubs. Let D=d+1, N=nd+r be the total number of stubs. Relabel the two stub classes as majority and minority, of sizes K=max(A,B) and L=min(A,B). In the case L=0 there is just one class. Take a uniform random ordering of the K majority stubs. Match its first L entries, in order, to a fixed ordering of the minority stubs. Pair the remaining K-L entries consecutively. This is legal since K-L is even. The resulting multigraph H has prescribed degrees (loops count twice) and exactly L mixed edges, no minority-minority edges.

**Specified pair bound.** For any collection of j disjoint specified stub pairs of permitted types, when K>2j the probability all occur is at most (K-2j)^(-j). Expose the specified mixed pairs first; each has conditional probability 1/(remaining majority count). The residual model is the same uniform ordering model. For a specified internal majority pair the conditional probability is (K'-L')/[K'(K'-1)] <= 1/(K'-1), where K',L' are remaining class sizes; after conditioning on its occurrence remove the two stubs, retaining the same model. Each denominator is at least K-2j. Collections with an impermissible type have probability zero.

### Small cuts

Fix U of u<=eta n vertices, where eta=1/4096. Its stub volume v is between du and Du. If |boundary_H(U)|<du/2, there must be at least j=ceil(du/4) internal pairs. (The case when j exceeds floor(v/2) is impossible.) There are at most v^(2j)/(2^j j!) ways to specify j disjoint internal pairs. Since K>=nd/2 and 2j<=Du, K-2j>=nd/4 for sufficiently large n. Therefore, using j! >= (j/e)^j,
$$
\Pr(|\partial_H U|<du/2)
\le (2eD^2u^2/(jnd))^j
\le (64u/n)^{du/4}.
$$
The last step uses j>=du/4, D/d<=3/2 for d>=2, and 64u/n<1. Union bounding over all U of sizes 1 through floor(eta n) gives
$$
\sum_{u=1}^{\lfloor\eta n\rfloor}
[(en/u)(64u/n)^{d/4}]^u=o(1).
$$
Indeed the bracket increases with u for d>4 and is at most (e/eta)(64eta)^{d/4}=o(1); bound the sum by the corresponding geometric series.

### Large cuts

For fixed U write k for its majority stub count, l for its minority count, v=k+l. If L>0 set x=k/K, y=l/L, theta=L/K. The expected number of mixed crossing edges is L(x+y-2xy), while the expected number of internal-majority crossing edges is (K-L)k(K-k)/[K(K-1)]. Thus
$$
\mathbb E|\partial_H U|
\ge K[(1-\theta)x(1-x)+\theta(x+y-2xy)]
\ge v(1-v/N).
$$
The second inequality follows by subtracting the first bracket's quadratic term from (x+theta y)^2/(1+theta): the difference is theta^2(x-y)^2/(1+theta)>=0. If L=0 the same expectation bound follows immediately from uniform matching. For u<=n/2 and d>=3, v/N<=D/(2d)<=2/3, hence E|boundary_H U|>=du/3.

A transposition of two positions in the random majority-stub ordering changes at most two edges, and changes the cut count by at most two. Expose that ordering one entry at a time; the conditional expectations after two possible next entries differ by at most two, by the bijective coupling that swaps these entries in all completions. The Doob martingale increments consequently have absolute value at most two. Azuma's inequality gives
$$
\Pr(|\partial_H U|<du/6)
\le \exp(-(du/6)^2/(8K)).
$$
For eta n<=u<=n/2, the exponent in absolute value is at least c_eta dn with fixed c_eta>0 since K<=Dn. Union bounding over at most 2^n sets gives o(1), as d->infinity.

Together, with probability 1-o(1),
$$
|\partial_H U|\ge(d/6)|U|\qquad(0<|U|\le n/2).
\tag{4}
$$

## 4. Repair preserves degree mixing exactly

The same specified-pair estimate shows that the expected number of loops is O(d) and the expected number of unordered pairs of parallel nonloop edges is O(d^2). Indeed there are O(nD^2) and O(n^2D^4) respective choices of stub pairs, with probabilities O(1/(nd)) and O(1/(nd)^2). By Markov the total number of these defects is at most d^3 with probability 1-o(1).

Moreover with probability 1-o(1) their endpoint sets are disjoint, and no parallel class has multiplicity >=3. To verify this claim count the following patterns of specified disjoint stub pairs:
- two loops on one vertex: O(n D^4) choices, probability O((nd)^(-2));
- one loop and a double edge incident with its vertex: O(n^2 D^6) choices, probability O((nd)^(-3));
- three parallel edges between two vertices: O(n^2 D^6) choices, probability O((nd)^(-3));
- two double edges sharing exactly one vertex: O(n^3 D^8) choices, probability O((nd)^(-4)).
The sum is O(d^4/n)=o(1). Two parallel-pair defects with the same endpoints entail at least three parallel edges, so this exhausts intersections.

Fix a realization of H satisfying these facts and (4), which exists by the union bound. Repair one defect at a time, always using a fresh ordinary edge xy whose endpoints avoid all defect vertices, all vertices used in previous repairs, and the current neighbors of the defect endpoint(s). At most O(d^3) vertices are excluded and therefore O(d^4) edges; H has N/2=Theta(nd) edges, so such an edge exists at every step. Its endpoints are distinct and its multiplicity is one.

For a loop vv, remove vv and xy and insert vx and vy. For a duplicated edge uv remove one copy of uv and xy and insert ux and vy, orienting xy suitably. These operations preserve degrees, create no new loops or repeated edges, and can always preserve the number of mixed edges:
- A loop or same-class double edge has majority endpoint(s). If xy is internal majority, both new edges are internal; if xy is mixed, exactly one new edge is mixed.
- If uv is mixed, label u majority, v minority. If xy is internal majority, exactly one new edge is mixed. If xy is mixed, orient x minority and y majority, making both new edges mixed.
There are no minority-minority edges at any step. Thus the final simple G realizes exactly min(A,B) mixed edges, not just approximately that count.

At most two deleted incident stubs are charged to any defect vertex, at most one to each auxiliary fresh vertex, and no vertex participates in multiple repairs. The decrease of any cut is therefore at most 2|U| (added edges cannot reduce it). For d>=24, (4) yields |boundary_G U|>=d|U|/12, as asserted in Theorem 1. The cut lower bound is at least (1/24)sum_{v in U}deg_G(v), since all degrees <=d+1.

This completes the realization lemma. Applying (2) to this G, with delta>=d, P<=p=Theta_{a,M}(1/n), S=S_*=O(1/n), proves
$$
\log R(G)=-F_n(m)+O_{a,M}(d^2/n^2).
\tag{5}
$$

## 5. All maximizing degree sequences are adjacent

Let H maximize R among simple graphs with n vertices and m edges. It exists since there are finitely many graphs, and (5) ensures R(H)>0. Thus H has no isolated vertices.

We use the earlier [universal isolation inequality](sharp-reliability-density-agent30.md), valid also at target reliabilities below one half:
$$
\sum_v f(d_v)\le-\log R(H),\qquad f(t)=2^{-t}-t4^{-t}.
\tag{6}
$$
For integer t>=1, f(t)>=2^{-t}/2 and f is positive, decreasing, convex; its piecewise-linear interpolation has the same properties. That manuscript proves (6) by Harris's inequality for ordered isolate avoidance.

Throughout a<=mu_*<=M gives p n in [a,2M], hence d=log_2 n+O_{a,M}(1). Also S_*=O(1/n), E_*=O(d/n). By (5)-(6),
$$
\sum_v f(d_v)\le \mu_*+O(d/n).
\tag{7}
$$
Take one minimum-degree vertex of H, degree delta. The mean x' of the other n-1 degrees satisfies x'=(nx-delta)/(n-1)<=x+O(d/n). Let f_lin and D_lin be the piecewise-linear interpolations of f(t) and 2^{-t} at integer t>=1. Convexity, monotonicity, slopes O(p) near x, and f_lin(x)=D_lin(x)-O(dp^2) imply
$$
\sum_{v\ne v_{\min}} f(d_v)\ge(n-1)f_{\rm lin}(x')
\ge n D_{\rm lin}(x)-O(d/n)=\mu_*-O(d/n).
$$
Combined with (7) this proves f(delta)=O(d/n), and hence P=2^{-delta}=O(d/n), delta->infinity. Since t2^{-t} decreases for t>=2, (6)-(7) also bound mu=sum p_v by (mu_*+O(d/n))/(1-delta P)=O_{a,M}(1). Now S<=mu P=O(d/n) and delta<=x=O(d). We may apply (1) with a fixed M_0, obtaining by comparison with (5)
$$
\mu+S/2+E\le F_n(m)+O(d^4/n^2).
\tag{8}
$$

Integer convexity gives mu>=mu_*. To quantify its strictness define for integer t>=1
$$
g(t)=2^{-t}-p[1-(t-d)/2].
$$
This is zero at d,d+1 and satisfies
$$
g(t)\ge(p/4)\operatorname{dist}(t,\{d,d+1\}).
\tag{9}
$$
For t=d-j, j>=1, its ratio to p is 2^j-1-j/2>=j/2. For t=d+j, j>=2, the ratio is 2^{-j}-1+j/2, at least (j-1)/4 (equality at j=2, immediate for j>=3). Also sum_v g(d_v)=mu-mu_* by the degree-sum identity. Because S,E>=0, (8) gives mu-mu_*=O(d/n). Thus (9) yields
$$
\sum_v\operatorname{dist}(d_v,\{d,d+1\})=O(d).
\tag{10}
$$

Call a vertex exceptional if d_v is neither d nor d+1. There are O(d) exceptional vertices and their total degree is O(d^2), by (10). Let n_0,n_1 be the numbers of normal vertices of respective degree d,d+1. The degree sum gives r=n_1+sum_exceptional(d_v-d), so |n_1-r|=O(d), and likewise |n_0-(n-r)|=O(d). It follows immediately that
$$
S\ge S_*-O(dp^2).
\tag{11}
$$
Discard all edges incident to exceptional vertices for the purpose of lower bounding E. Let A',B' denote the normal-low and normal-high stub totals of the remaining edges. Then |A'-A|+|B'-B|=O(d^2), since only O(d^2) stubs were lost and normal counts differ by O(d). The normal-normal contribution to E is at least p^2[A'/2+B'/8-min(A',B')/8], by (3). The expression in brackets is Lipschitz in the two stub counts, so
$$
E\ge E_*-O(d^2p^2).
\tag{12}
$$
If even one exceptional vertex exists, (9) gives mu-mu_*>=p/4>=a/(4n). Then (11)-(12) contradict (8) for all sufficiently large n: d^4/n^2=o(1/n). Therefore **every maximizing graph has no exceptional vertices**.

For such a graph mu=mu_*, S=S_*, E>=E_*. Its error in (1) is now O(d^2/n^2), because P=p and S=O(1/n). Combining with (5) proves the optimal log reliability formula in Theorem 1. The same comparison yields E-E_*=O(d^2/n^2); using (3) and p n>=a proves min(A,B)-C=O(d^2). This completes Theorem 1.

## 6. Inverting the explicit formula

For real m in the stated interval, r=2m-nd varies linearly within each integer mean-degree interval. The definitions of mu_*, S_*, E_* agree at each common boundary r=n on one side and r=0 on the next. In particular F_n is continuous. Its slope away from degree boundaries and the kink A=B is
$$
F'_n(m)=
\begin{cases}
-p-(d+3/4)p^2,& A>B,\\
-p-(d/2+1/2)p^2,& A<B.
\end{cases}
$$
Both are negative for d>=1. To obtain these formulas note that S_*/2 has slope -3p^2/4, while E_* has slope -dp^2 if A>B, and (-d/2+1/4)p^2 if A<B. Consequently F_n is strictly decreasing. At m=n/2 it grows linearly with n, and at m=n(n-1)/2 it tends to zero, proving existence and uniqueness of t_n.

The root m_0 of mu_*=lambda alone has
$$
d_0=\lfloor\log_2(n/\lambda)\rfloor,\quad
r_0=2(n-\lambda 2^{d_0}),\quad m_0=(nd_0+r_0)/2.
$$
This is Agent 30's leading discrete threshold. Since F_n(m_0)-lambda=O(log n/n) and its negative slope near m_0 has magnitude Theta(1/n), t_n=m_0+O(log n), uniformly. In this whole neighborhood mu_* is bounded away from zero and infinity, and the slope magnitude of F_n is bounded below by c_lambda/n for c_lambda>0. If no mean-degree boundary is crossed between m_0 and t_n, one can also write explicitly
$$
t_n=m_0+\frac{S_*(m_0)/2+E_*(m_0)}{2^{-d_0}}
+O_\lambda((\log n)^2/n).
$$
A degree boundary may change the slope of mu_* by a factor two, so the exact continuous piecewise-linear inverse t_n is the robust all-order expression. The mixing kink does not affect the displayed approximation, because only the order-p^2 correction's slope changes there.

Theorem 1 shows that for all integers m within bounded distance of t_n,
$$
\log R_{\max}(n,m)=-F_n(m)+O_\lambda((\log n)^2/n^2).
$$
Choose C_rho large enough that c_lambda C_rho dominates the last error constant. At integer m>=t_n+epsilon_n in that neighborhood, R_max>=rho; at m<t_n-epsilon_n, R_max<rho. Monotonicity in m (add missing edges) extends these comparisons outside the neighborhood, and yields the ceiling bounds in Theorem 2. Since epsilon_n->0, their width is at most one for large n.

## 7. Priority and open-question scope

The prior [Agent 30 theorem](sharp-reliability-density-agent30.md) establishes the leading piecewise-linear density threshold to O(log n) for every fixed target reliability. The [irregular second-order theorem](irregular-second-order-density-agent47.md) proves the universal analytic estimate used here; this manuscript adds exact optimal degree-sequence rigidity, optimal degree mixing realizability and a one-edge density window on all orders. Brown et al., *New approximations for network reliability*, Networks (2024), DOI 10.1002/net.22215, discuss degree-based isolate/pair approximation heuristics; the present results are uniform asymptotic inequalities with error control in the sparse logarithmic-degree regime and optimize over all simple hosts. A scoped search also found Romero's 2021 survey DOI 10.1002/net.22085 of uniformly optimal reliability problems (optimization for every retention probability is different from the fixed-fair objective here). Full external priority comparison and independent mathematical review remain required.

The original MO question demands exact equality, not just an optimum meeting a threshold. The one-edge result narrows the extremal relaxation but does not show that the maximum or any non-maximizer has R exactly 1/2 on infinitely many orders. For exact arithmetic obstructions, the next useful step is third-order analysis of the maximally mixed degree sequence or the structure of near-maximizers; low-expansion hosts are still not classified.
