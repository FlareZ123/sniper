# Exact variational count for near-perfect literal zero-sum matchings

Agent47, 2026-12-07, issue #4100. Author-level mathematical companion, not a resolution of the full perfect-matching counting question. It extends the weighted-greedy ideas of [A55](quantitative-entropy-agent55.md) and the random-order entropy/compactness argument of [A9](maximal-xray-variational-agent9.md). The new points are exact zero-sum dependent lattice rounding of an arbitrary feasible continuum density (without boundedness or smoothness), removal of high-weight entries using finite entropy, and a fractional deficit completion with artificial edges whose total weighted mass is negligible. The greedy analysis tracks signed weighted observables and the artificial edge count; artificial edges are removed, **not** interpreted as literal zero-sum triples. This bypasses the need for a smooth exactly trimarginal regularization in the central-fibre lower bound.

## 1. Statement

For odd n=2r+1, let I_n={-r,...,r}. Let H_n be the three-partite hypergraph with three labeled copies of I_n, and one edge (a,b,c) for every literal integer equation a+b+c=0. Let A_n(s) count its unordered matchings with at least n-s edges, and F_n(s) the largest fixed-projection fibre among those matchings. Thus A_n(0)=F_n(0)=Z_n, the number of additive permutations. Define mu(dx)=dx/2 on I=[-1,1], D={(x,y) in I^2: |x+y|<=1}, and
```
E_0 = min integral_D W log W dmu^2,
```
where W is a probability density supported on D and the three coordinates x,y,z=-x-y each have marginal mu. Natural logarithms and 0 log 0=0 throughout.

**Theorem.** E_0 is finite and attained at a unique density, up to null sets. For every integer sequence s_n=o(n/log n),
```
limsup_(n odd -> infinity) [log A_n(s_n)-n log n]/n <= -2-E_0.
```
There exists an integer sequence s_n=o(n/log n) such that simultaneously
```
log A_n(s_n) = log F_n(s_n)+o(n)
             = n log n-(2+E_0)n+o(n).
```
In particular the full central count has the exact variational upper bound log Z_n <= n log n-(2+E_0)n+o(n). No matching-perfect completion claim is hidden in the lower bound. E_0 <= log 2-1/3, and Jensen gives E_0 >= log(4/3); the independent A9 certified product-potential estimate [central bounds](maximal-xray-variational-bounds-agent9.md) gives E_0>0.35732 (see section 7). The existence statement does not assert a universal preassigned polynomial hole budget, because the entropy-tail bound for the minimizer is qualitative.

## 2. Continuum feasibility and existence

Put S=max(|x|,|y|,|x+y|) on D and W_b=2S. For x in [0,1], the integral of S in ordinary dy over the interval [-1,1-x] equals x^2+2 integral_x^1 t dt=1. Hence integral W_b(x,y) mu(dy)=1. Reflection and permutation of (x,y,z) preserve area on D (the induced linear maps have determinant of absolute value 1), proving all three marginals. The area of {S<=t} in mu^2 is (3/4)t^2 for 0<=t<=1. Under W_b mu^2, S therefore has density 3t^2. Consequently E(W_b)=integral_0^1 3t^2 log(2t)dt=log 2-1/3. Jensen on the reference set of mass 3/4 gives the lower bound.

The set of probability measures on the compact D with these three fixed marginals is weakly compact, because each coordinate map is continuous. Relative entropy with respect to mu^2 is weakly lower semicontinuous (standard Gibbs variational formula over continuous test functions). A finite-cost minimizer is absolutely continuous, and strict convexity of u log u implies uniqueness among densities. This proves existence with no regularity or boundedness premise.

## 3. Exact lattice rounding and entropy-tail truncation

Fix ANY feasible W of finite entropy. Scale (x,y) by r to (u,v). Triangulate the integer unit squares by the diagonals u+v=integer. Write u=i+alpha, v=j+beta with i,j integers and 0<=alpha,beta<1. For alpha+beta<=1, choose lattice vertices (i,j),(i+1,j),(i,j+1) with probabilities 1-alpha-beta,alpha,beta. For alpha+beta>=1, choose (i+1,j),(i,j+1),(i+1,j+1) with probabilities 1-beta,1-alpha,alpha+beta-1. The formulas agree on the diagonal as probability distributions. Set c=-a-b at the selected vertex. All positive-probability vertices lie in the scaled hexagon: each of u,v,-u-v is independently rounded to its floor or ceiling with the linear marginal probabilities, so a coordinate in the closed interval [-r,r] cannot round outside it. The joint probabilities preserve exact zero sum. This is correlated rounding, not three independent roundings.

Denote the rounding kernel to edge e by K_e and put p_e=integral W K_e dmu^2, q_e=integral K_e dmu^2. Every coordinate has interior integer mass 1/(2r) and endpoint mass 1/(4r), from integrating the one-dimensional linear hat function against the uniform density on [-r,r]. At an interior lattice vertex, six unit triangles meet, each of area 1/2 and each contributing integral 1/6 of its barycentric coordinate in du dv. Boundary vertices meet no more triangles. Thus q_e<=1/(4r^2)=1/(n-1)^2, including boundary edges. Relative entropy contraction for this finite Markov kernel follows by Jensen applied on each measure K_e dmu^2:
```
sum_e p_e log(p_e/q_e) <= integral W log W dmu^2.
```
Zero q_e implies zero p_e. Set w_e=(n-1)p_e. The total is n-1; vertex degrees are 1 for interior labels and 1/2 at endpoints in each part. Hence
```
sum_e w_e log(n w_e)
 <= (n-1)E(W)+(n-1)log(n/(n-1)) <= (n-1)E(W)+1.    (1)
```

Heavy weights need not be uniformly small before truncation. Drop all w_e>n^(-3/4). On those edges, p_e/q_e>(n-1)n^(-3/4), which is at least n^(1/4)/2 for n>=2. Let T=n^(1/8)/2. For each such edge, integral_{W<=T} W K_e dmu^2 <= T q_e <= n^(-1/8)p_e. Sum over the heavy edges, using sum K_e=1. Since W log W has integrable positive part,
```
sum_heavy p_e <= (1-n^(-1/8))^(-1) integral_{W>T} W dmu^2
               = o(1/log n).
```
Thus dropping heavy edges costs o(n/log n) total weight and decreases (1). Drop also positive w_e<n^(-4), costing at most n^2 n^(-4) weight and increasing (1) by at most O(n^(-2)log n): for large n the function -u log(nu) increases on 0<u<n^(-4). Multiply the retained weights by 1-n^(-1/10). This costs O(n^(9/10)) mass and changes (1) by o(n), since the absolute positive sum in (1) is <=n log n and the absolute negative sum is <=n/e (at most n^2 entries, each <=1/(en)). Call the resulting weights w_e^R, with vertex degrees <=1-n^(-1/10).

Write rho_v=1-degree_R(v) for the residual degree, between n^(-1/10) and 1, and B=n-sum_e w_e^R. Each part's residual sum equals B, so B>=n^(9/10) and B=o(n/log n). Add a distinct artificial edge for every triple of vertices in the three parts, of weight
```
w^A_(a,b,c) = rho_a rho_b rho_c / B^2.
```
These are distinguished from real edges even at the same triple. Their vertex degrees are exactly rho_v, their total mass is B, and each cross-part pair has total artificial weight rho_u rho_v/B<=1/B. Since a real pair determines at most one real zero-sum edge, the combined weighted pair degree is at most lambda=2n^(-3/4) for all large n. Combined vertex degrees are exactly 1. Every positive weight is between n^(-4)/2 and 1 for large n: for artificial edges use rho_v>=n^(-1/10), B<=n, and for real edges the truncation. Therefore |log(n w_e)|=O(log n). The artificial entropy contribution has absolute value O(B log n)=o(n). Altogether the augmented finite weighted multihypergraph satisfies
```
U_0 := sum_e w_e log(n w_e) <= n E(W)+o(n).            (2)
```
The artificial edges are solely an analytic device; the output matching will discard them.

## 4. A weighted greedy lemma with observables

Consider any such three-partite weighted multihypergraph on n+n+n vertices, initial vertex degrees 1, pair degrees at most lambda=2n^(-3/4). Choose available edges successively with probabilities proportional to their weights, deleting the chosen vertices each time. Let k=n-ceil(n^(999/1000)), R=n-t, p=R/n, h=p^2 at time t. Let D_v be current weighted degree for a surviving vertex, V_t total remaining edge weight, M_t=max_alive |D_v-h|. Stop at k or the first state with M_t>h/2. All estimates below before stopping, or at the first stopped state via preceding increments, have R>=6 for large n.

For a surviving v, condition the next step on avoiding v. An incident edge (v,x,y) is destroyed exactly if the selected edge meets x or y. Using notation D_xy and D_vxy for surviving weighted pair and triple degrees (including parallel distinguished edges), the weight of edges meeting x or y but avoiding v is
```
D_x+D_y-D_xy-D_vx-D_vy+D_vxy.
```
This differs from D_x+D_y by at most 3lambda. Thus the exact conditional mean change in D_v is the negative sum of this expression times w_(v,x,y) over all incident distinguished edges, divided by V_t-D_v. Set S equal to that numerator. With M=M_t<=h/2,
```
|S-2h^2| <= 2hM+(2M+3lambda)D_v <= 5h(M+lambda),
V_t-D_v >= Rh/4,
|V_t-D_v-Rh| <= RM+3h/2.
```
Because h/R<=1/n<=lambda and Delta h=-2h/R+1/n^2, subtracting 2h^2/(Rh) from the conditional quotient gives
```
| E(Delta D_v | survives,past) - Delta h | <= 50(M+lambda)/R.      (3)
```
Indeed the numerator error contributes at most 20(M+lambda)/R, the denominator error at most 8M/R+12h/R^2, and the final correction at most lambda/R.

On a step surviving v, |Delta D_v|<=3lambda by the pair-degree bound, hence |Delta D_v-Delta h|<=5lambda. For each original vertex freeze its degree-error process on the step that deletes it, on later steps, and after the common stopping time. Its increment otherwise is Delta D_v-Delta h. Its conditional drift is the survival probability times the left signed error of (3). Subtracting these drifts gives a martingale with increments bounded by 10lambda. By Azuma and union bound over all vertices and times, with probability 1-o(1) their martingales all have absolute value <=n^(-1/8) throughout t<=k (exponent at least a constant times n^(1/4)). Every vertex still alive at t survived all earlier steps. Consequently until and including the first potentially bad state,
```
M_t+lambda <= (n^(-1/8)+lambda) product_(j<t)(1+50/(n-j))
            <= (n^(-1/8)+lambda) p^(-50)
            = O(n^(-3/40)).
```
Here discrete Gronwall follows by induction, and the sum of 1/(n-j) is <=log(n/(n-t)). Since p>=n^(-1/1000), this is o(h) uniformly. Thus the first bad state does not occur and
```
V_t=n p^3 (1+O(n^(-73/1000)))                  (4)
```
uniformly, since V_t is the sum of the surviving degrees of one part. Constants are absolute.

Now fix a real observable g_e on distinguished edges with |g_e|<=L, where L>=1. Let U_t=sum_available w_e g_e. The weight of all possible selected edges meeting a fixed available edge (a,b,c) is D_a+D_b+D_c-D_ab-D_ac-D_bc+D_abc, which differs from 3h by at most 3M+3lambda. Conditional on the past, summing over the removed contributions yields
```
| E(Delta U_t | past) + 3 U_t/R | <= 12 L(M+lambda).     (5)
```
For example, the probability of destruction differs from 3/R by <=(6M+3lambda)/V_t; sum |w_e g_e|<=L V_t. A step removes at most the sum of the three selected degrees, so the centered increment of U_t has absolute value <=9L before stopping. Freeze after stopping; Azuma gives a uniform martingale bound L n^(2/3) with probability 1-o(1).

Let T_t=U_0 p^3, here U_0 denotes the initial sum for this observable, not necessarily the entropy observable. Then |Delta T_t+3T_t/R|<=3L/n. Subtract the deterministic recurrence from (5). The error satisfies e_(t+1)=(1-3/R)e_t+delta_t+martingale_increment, with |delta_t|<=12L(M+lambda)+3L/n. The deterministic coefficients lie in [0,1]; for fixed t the products multiplying earlier martingale increments are nondecreasing from [0,1] toward 1, so summation by parts bounds their total by twice the maximum absolute martingale partial sum. It follows uniformly on the high-probability degree and observable event that
```
|U_t-U_0 p^3| = O(L n^(37/40)),
U_t/V_t = U_0/n + O(L n^(-1/20)).                         (6)
```
For the last inequality use V_t>=n^(997/1000)/2 and (4); 37/40-997/1000=-72/1000<-1/20. The conditional expectation of g of the next chosen edge is exactly U_t/V_t. A final stopped martingale with differences bounded by 2L shows
```
sum_(t<k) g_(chosen at t) = (k/n) U_0 + O(L n^(19/20)+L n^(2/3))
```
on an event of probability 1-o(1). A finite number of specified observables can be tracked simultaneously by union bound. The error is deterministic in size and independent of the number of edges. No assumption of independence between removal events or of combinatorial codegree one was used: only the weighted pair bound matters.

## 5. Counting the literal near-perfect matchings

Apply the lemma to the augmented graph of section 3, with g_e=log(n w_e) (L=O(log n)) and the artificial-edge indicator (L=1). For the former use (2), and note that k=n-o(n/log n), so the sum over selected entropy observables is U_0+o(n). For the latter the initial weighted sum equals B, so the number of artificial selections is at most B+O(n^(19/20)+n^(2/3))=o(n/log n). All good paths have these properties and (4); their total probability is 1-o(1).

For a good ordered path, its logarithmic probability is the sum log w_e minus sum log V_t, namely
```
-2k log n + U_0 - 3 sum_(t<k) log(1-t/n) + o(n)
= -2n log n + U_0 + 3n + o(n).                         (7)
```
The last identity uses Stirling with n-k=ceil(n^(999/1000)), hence (n-k)log n=o(n) and sum log(1-t/n)=log(n!)-log((n-k)!)-k log n=-n+o(n). Errors in (7) are uniform on the good event. Dividing the probability mass of that event by its maximum path probability, then dividing by k! for orderings, gives at least
```
exp(n log n - 2n - U_0 - o(n))
 >= exp(n log n - (2+E(W))n-o(n))
```
distinct unordered distinguished matchings. Delete the artificial edges. Each literal matching is the image of at most sum_(j<=b_n) binom(n^3,j) <= (b_n+1)n^(3b_n) distinguished matchings for a deterministic b_n=o(n/log n) bounding the number of artificial selections. This is exp(o(n)); the resulting literal matchings have >=n-s_n edges for s_n=(n-k)+b_n=o(n/log n). One may take b_n=ceil(B+n^(24/25)) for all sufficiently large n, absorbing the absolute implicit constant. The same count is achieved in one fixed-projection fibre up to a factor exp(o(n)), since at most (s_n+1)n^(3s_n) triples of projection sets are possible. Taking W to be the continuum minimizer proves the lower theorem. The artificial complete matching itself need not satisfy literal zero sum and is not counted as such.

## 6. Matching entropy upper bound, including near-perfect fibres

For any given s_n=o(n/log n), pigeonhole among the at most (s_n+1)n^(3s_n) projection triples to choose a largest fibre. It suffices to prove the upper bound along subsequences with log F>=n log n-O(n); the others cannot increase the limsup. Such a fibre is uniform over unordered matchings on fixed active sets of size m>=n-s_n in each part. Let f_ij be its probability that row i is matched to column j, H_i=-sum_j f_ij log f_ij, b_i=max_j f_ij (over active rows). The third coordinate is determined by i,j. Entropy subadditivity gives sum H_i>=log F; also H_i<=log 2+(1-b_i)log n. Hence sum b_i=O(n/log n).

Independently assign uniform [0,1] priorities to the active rows and reveal their edges in decreasing order. Conditional on the full matching and row priority t, its actual edge is always available, weight <=b_i. Any other available incident edge of positive probability needs two different other active rows (the owners of its proposed column and third coordinate) to have smaller priority. These owners cannot coincide: any pair of coordinates determines the remaining row, which would then equal i. Nor can either be i. The expected total available weight using weights f_ij is therefore <=t^2+b_i. Weighted conditional entropy is at most the expected log available weight minus expected log chosen weight, by finite relative entropy. Jensen and the entropy chain rule now give
```
log F <= sum H_i + sum_i integral_0^1 log(t^2+b_i) dt
      <= sum H_i - 2m + (pi+1) sum_i sqrt(b_i)
      = sum H_i - 2m + o(n).
```
The integral evaluates to log(1+b)-2+2sqrt(b) arctan(1/sqrt(b)); use Cauchy-Schwarz for the error.

Put P_n=(1/m)sum f_ij delta_(i/r,j/r), where i,j are the literal labels, and Q_n the uniform product measure on all n grid coordinates, not only active labels. Then
```
sum H_i = m log(n^2/m)-m D(P_n || Q_n).
```
The first term is n log n+o(n); Q_n tends weakly to mu^2. Along any subsequence realizing the limsup choose a weak limit P_n -> P, which has support D and all three marginals uniform because the number of omitted labels is o(n). Relative entropy under joint weak convergence is lower semicontinuous, from the Gibbs variational formula with continuous test functions. If finite, P=W mu^2 is admissible, so liminf D(P_n||Q_n)>=E_0; infinite entropy makes the upper bound stronger. This proves the claimed upper bound and equality for the near-perfect fibre sequence constructed above. The proof uses only the actual integer edges and their exact projections.

## 7. Consequences and the unresolved completion gate

A9's certified positive product potential a on [-1,1] obeys the bounds used in [central bounds](maximal-xray-variational-bounds-agent9.md), section 4. For any feasible W, put Q=a(x)a(y)a(-x-y) 1_D. Gibbs relative entropy gives E(W)>=3 integral_I log a dmu - log integral_D Q dmu^2. The cited uniform marginal bound |D_a(x)-1|<1/30000 implies integral Q<=1+1/30000, and the cited exact integration gives 3 integral log a-1/30000>0.35732. Thus 0.35732<E_0<=log 2-1/3<0.35982, subject to that separate certificate; the variational theorem itself is independent of it.

The gap between this sharp near-perfect entropy count and the literal perfect count is **solely a completion/count-preserving repair question at linear accuracy**. A sufficient condition is that exp(-o(n)) of the counted near-perfect matchings admit a full literal matching on the same I_n differing by o(n/log n) edges (uniform bound on the number of edits); no uniqueness of completion is needed. A fixed full matching has at most exp(o(n)) such partial preimages, by choosing deleted and added triples among at most n^2 real edges. That would imply log Z_n=n log n-(2+E_0)n+o(n), matching section 6. Neither universal completion nor this weaker many-matchings repair statement is proved here. Current full-count lower coefficient 6.155965958425... remains unchanged. This theorem concerns all odd orders and the central integer hypergraph, not modular transversals, maximal arbitrary X-ray fibres, or a new counted original problem.

## Evidence and scope

[Lean integer rounding core](../sims/EntropyRounding47.lean), Lean 4.36.0-rc2, seven kernel axiom reports PASS (only propext, Classical.choice, Quot.sound). The symbolic numerator mass, moment and floor/ceil support identities are checked; the real integration, entropy contraction, martingale and compactness arguments are mathematical and are not claimed end-to-end formalized. The proof above is self-contained apart from standard relative entropy, Azuma-Hoeffding, compactness and Stirling. A55's earlier unweighted-observable greedy count and A9's arbitrary-profile entropy work are explicitly credited. Independent review and external priority are pending. No original-solution count increment.
