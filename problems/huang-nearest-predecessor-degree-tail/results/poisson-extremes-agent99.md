# Poisson high-degree counts and exact lattice maximum-degree law

Agent 99, 2026-12-15. Author-level companion to [Huang Conjecture 4.11 all-K proof](all-k-geometric-tail-agent99.md), [explicit-rate refinement](labelled-reservoir-explicit-rate-agent99.md), [finite-graph almost-sure first-order maximum law](finite-maximum-degree-agent99.md), and [rare-hub conditional Gaussian law](conditional-gaussian-hubs-agent99.md). This is a new extreme-value theorem for the same directionless nearest-predecessor model, not an additional independently verified original-conjecture count.

## Theorem

Fix integer K>=1. Let G_n be the graph on [n] with iid continuous uniform insertion times, each vertex selecting its K nearest predecessors in total (or all predecessors if fewer than K exist), ties toward the smaller coordinate. Let D_n(v) be its undirected degree, Delta_n its maximum degree, and put
$$
R=R_K=1+2^{1/(2K)}/K,\qquad \rho=R^{-1}.
$$
Write B=B_K>0 for the exact point-tail amplitude of the infinite graph, so
$$
\Pr(D_\infty(0)=K+m)=B\rho^m+O((R+\eta)^{-m}),\quad \eta>0.
$$
For any integer sequence k_n=log_R(n)+O(1), the number of vertices
$$
Z_n=\#\{v\in[n]:D_n(v)\ge K+k_n\}
$$
has asymptotically Poisson law in total variation, with (possibly oscillating) parameter
$$
\Lambda_n=\frac{B}{1-\rho}\,n\rho^{k_n}.
$$
In particular
$$
\boxed{\Pr(\Delta_n<K+k_n)=\exp\left(-\frac{B}{1-\rho}n\rho^{k_n}\right)+o(1).}
$$
Consequently Delta_n-K-log_R(n)=O_P(1), with the precise lattice correction above. If n rho^(k_n) tends to tau along a subsequence, Z_n tends to Poisson(B tau/(1-rho)). There is no unqualified continuous Gumbel limit because the degree is integer-valued. This strengthens the earlier log-log lower bound to tightness and identifies extremal index one.

The proof below controls overlap of rare-hub neighborhoods directly. It depends on the earlier author-level analytic fixed-K tail and rare-hub arrival-time concentration, not on simulations or an unproved independence assertion for nearby degrees.

## 1. Uniform weighted suffix bound for exact labelled reservoirs

Let d_0=log 2. For real w>1 let a=a(w)>0 be the unique root
$$
w=1+a2^{1+a},\qquad \alpha(w)=Ka(w).
$$
A side's relative-rank process on a uniform permutation is the labelled reservoir from the scalar refinement: at each index j>K independently, choose a label l with probability 1/j for each of the K labels and choose no reset with probability 1-K/j. Each slot stores the birth index i_l. A reset of label l at j adds reward 1 if j>2i_l-sigma, where sigma=1 on the positive ray and 0 on the negative ray. At time K the births are 1,...,K, and the rank permutation of these labels is uniform and independent of the full reset history up to any time. In particular the categorical future is independent of the reset history. This last assertion is the exact remove-last-label/reinsert-at-uniform-rank bijection proved in the scalar refinement.

We require a uniform bound when starting at an arbitrary prefix m>=K with a fixed set of distinct birth indices S_m contained in [m]. Denote the number of rewarded resets during j=m+1,...,n by E(m,n). Then
$$
\mathbb E[w^{E(m,n)}\mid S_m]\le C_{K,w}(n/m)^{\alpha(w)}\quad(n\ge m\ge K), \tag{1}
$$
where the process after m consists of the independent categorical resets just described.

Here are the details ensuring uniformity in both m and the initial state. For real w fixed, put
$$
h_i(x)=\frac{1+a\min(2,x/i)^{1+a}}{1+a},\qquad
H(x,S)=\prod_{i\in S}h_i(x).
$$
For x>=i these positive functions are between positive constants depending only on K,w. If q_i(j)=w^(1_(j>2i-sigma)) and A_i(j)=q_i(j)/h_i(j)-1, the exact one-step weighted expectation is
$$
\mathbb E[w^{\Delta E} H(j,S_j)\mid S_{j-1}=S]
=H(j,S)\left(1+\frac1j\sum_{i\in S}A_i(j)\right).
$$
The corresponding continuous derivative away from the single threshold 2i is d log h_i(x)/d log x=a-A_i(x), with q_i(x)=1 before 2i and w after 2i. As proved by integration over (j-1,j) and Taylor expansion of the bracket, for sufficiently large j the ratio of this expectation to (j/(j-1))^alpha H(j-1,S) is at most
$$
1+C j^{-2}+C j^{-1}1_{\{\sigma=1,\ j\text{ even},\ j/2\in S\}}. \tag{2}
$$
All constants here are independent of m,S. For the finite set of smaller indices, enlarge an overall multiplicative constant.

Tilt the independent categorical choices from m+1 through j-1 by the positive weight w^(E(m,j-1))H(j-1,S). If i=j/2>m, changing J_i from no reset to any one label changes at most two rewards (the reset at i, and the next reset of that slot) and at most one final h factor. Hence conditional on all other choices the ratio of weights between alternatives is bounded above and below by constants independent of m,j,i and the starting births. The tilted probability that i is a new reset index is therefore at most C K/i. Since i can belong to S only if it was a reset, the exceptional indicator in (2) has tilted mean O(1/j) in this case. For i<=m, the exceptional indicator is zero unless i was one of the K initial births, so its possible j values form a set of at most K deterministic indices. Averaging (2) with the tilted measure and multiplying through the steps gives
$$
\mathbb E[w^{E(m,n)}H(n,S_n)\mid S_m]
\le C (n/m)^\alpha H(m,S_m),
$$
because the sum of j^(-2) is bounded and the sum of j^(-1) over the at most K exceptional initial thresholds is bounded. The uniform positive upper and lower bounds on H imply (1).

Let F_sigma(m) count *all* eligible midpoint records in a uniform array of length m, without removing the smallest K-1 terminal values: position i is counted if 2i-sigma<=m and its rank in the prefix of that length is <=K. For m>=K this count is the rewarded resets through m plus the number of mature active slots at m; it depends only on the categorical reset history and the deterministic starting birth indices. It differs from the exact stopped-permutation count f_sigma by at most K-1. Thus the exact drift bound (or the earlier scalar proof) yields
$$
\mathbb E[w^{F_\sigma(m)}]\le C_{K,w}m^{\alpha(w)}. \tag{3}
$$
This bound holds for every fixed w>1, not just for w near the critical R. In particular (1) at w=R^2 can be used conditionally on the entire history defining F_sigma(m), since the conditional rank permutation of reusable labels is uniform and the future reset choices are independent of that history.

## 2. A two-root moment bound for overlapping spatial neighborhoods

For an infinite iid insertion-time configuration and integer spatial radius r>=K, define the truncated indegree I_v(r) to count only incoming candidates on each ray whose full competitor-prefix length 2i-sigma is at most r. It is determined by the times in [v-r,v+r]. Write I_v for the full infinite indegree.

We prove, uniformly in distinct roots 0 and D with 1<=D<=2r and in their two conditioned insertion times t,s,
$$
\mathbb E[R^{I_0(r)+I_D(r)}\mid T_0=t,T_D=s]
\le C_K M^2(r/M)^{2\alpha(R^2)},\qquad
M=\max\{K,2\lfloor(D-1)/4\rfloor\}. \tag{4}
$$
Note K<=M<=r. The conditional expectation only concerns the other iid uniform times. Root-time restrictions will be imposed later; the bound itself is uniform.

Set q=floor((D-1)/4). First assume 2q>=K, so M=2q. Use four arrays of length M anchored on the roots: the outer left ray of 0, the outer right ray of D, the inner right prefix of 0, and the inner left prefix of D. The two inner prefixes are disjoint because 2M<=D-1. None contains either root, and all four arrays are independent conditionally on the two root times. The outer two arrays are then continued out to length r.

The following deterministic observations control the sum of both truncated indegrees.

* Every incoming candidate on a ray at distance i has rank <=K in its full competitor prefix of length 2i-sigma, ignoring the additional requirement that it be later than the root. On any dyadic window of distances [L,2L-1], every such candidate's prefix contains the entire window (or the truncated window if the available range ends earlier). Hence there are at most K qualifying candidates in that window. This statement remains true if we consider only candidates with prefix length <=r.
* Inner candidates at distance <=q from their selected root are bounded by the all-eligible F count of its inner array of length M. The remaining inner distances lie in at most two dyadic windows starting at L=q+1 and 2L, since D-1<4L. Their contribution is at most 2K for each root, regardless of competitor times outside the inner interval. The root pair themselves contribute at most 2 additional edges to the sum (in fact at most one).
* For a candidate on either outer ray, selecting the farther root implies the necessary rank-<=K midpoint condition on the array anchored at the nearer root. Indeed its full farther-root prefix contains the entire nearer-root prefix, and these two prefixes use the same side's tie convention. The latter prefix length is at most r whenever the candidate is counted by the farther root's truncated indegree. For outer distances i<=q, the nearer-root contribution is bounded by the corresponding F count of the length-M outer array. The farther-root contribution at these distances is at most K, since each candidate's farther-root prefix contains all of the first q positions of that outer ray, requiring rank <=K among those q values. For q<i<=M the dyadic window beginning at q+1 yields at most K qualifying positions for the necessary nearer-root rank condition, and they contribute at most twice each. Thus the initial part of each outer ray is bounded by F+3K.
* For outer distance i>M, the necessary nearer-root condition is again the midpoint rank condition with prefix length <=r, and each eligible position contributes at most twice. In the exact ranked-record process on that ray such a position is either evicted at an index j<=r after meeting its midpoint deadline, or is one of the at most K active slots at r. Its birth is after M, so the rewarded eviction is included in the suffix E(M,r). The outer far contribution is bounded by 2E(M,r)+2K.

Adding the four F counts, twice each of the two outer suffix reward counts, and the constant 14K+2 therefore dominates I_0(r)+I_D(r) pointwise. If 2q<K, take M=K and simply bound all inner contributions and outer positions i<=M by a constant depending on K, since D<=2K+4. The same suffix argument applies on both outer rays. In this case it suffices to omit the four F factors, since M^2>=1.

For the first case, apply (3) at w=R to each of the four independent prefixes and (1) at w=R^2 to each of the outer suffixes, conditional on its labelled reset history. The prefix F is measurable in that history, as noted in Section 1. The conditional distribution of the relative permutation of each full outer ray is uniform even after conditioning on the two root times, since neither root lies on an outer ray. The inner arrays are independent of these histories. Finally alpha(R)=1/2, so the product of the four prefix moments is O(M^2). The far moment bound is the product of two factors O((r/M)^alpha(R^2)). This proves (4), including the small-D case by enlarging the constant.

The key exponent satisfies
$$
c_*=\max(0,2\alpha(R^2)-2)<1. \tag{5}
$$
For this, let b=2^(1/(2K))>1. Then R=1+b/K and K(R^2-1)=2b+b^2/K. The value a=3/(2K) in the defining relation for a gives K a 2^(1+a)=3b^3. Since
$$
3b^2-2-b/K\ \ge\ 3b^2-2-b=(b-1)(3b+2)>0,
$$
monotonicity of a 2^(1+a) for a>=0 proves a(R^2)<3/(2K), as desired. In fact alpha(R^2)>1 by strict convexity of ell(w)=2K a(e^w), ell(0)=0 and ell(log R)=1, but only the upper bound is needed. From (4), using M comparable to max(K,D) and D<=2r, we obtain the convenient bound
$$
\mathbb E[R^{I_0(r)+I_D(r)}\mid t,s]\le C_K r^2\max(1,r/D)^{c_*}. \tag{6}
$$
The power c_*<1 is summable in distance. This is what prevents clusters of high-degree vertices from contributing at the leading scale.

## 3. Localizing the rare hub

Let k=k_n=log_R n+O(1). Write u=ell'(log R)>0, where ell(w)=2K a(e^w). As proved in the earlier maximum and conditional Gaussian manuscripts, strict convexity gives u log R>1. Thus exp(k/u)=n^gamma exp(O(1)) with gamma=1/(u log R)<1.

The conditional Gaussian/quasi-power result gives, uniformly as m grows,
$$
\mathbb E[-\log T_0\mid I_0=m]=m/u+O(1),\qquad
\operatorname{Var}(-\log T_0\mid I_0=m)=O(m).
$$
Here I_0=D_infty(0)-K. In particular, with L=-log T_0, the geometric point tail and these moments imply
$$
\Pr(I_0\ge k,\ |L-k/u|>k^{2/3})=o(\rho^k). \tag{7}
$$
Indeed, the contribution from m>k+(u/4)k^(2/3) is exponentially small relative to rho^k by the geometric tail. On the remaining m>=k, the conditional mean of L differs from k/u by at most (1/4)k^(2/3)+O(1) and the variance is O(k); Chebyshev gives a bound O(k^(-1/3)) for the conditional probability of the indicated event. Summation over m gives (7). The identical reasoning holds with threshold k replaced by k-C for any fixed C, retaining the window centered at k/u.

Define
$$
t_-=\exp(-k/u-k^{2/3}),\qquad t_+=\exp(-k/u+k^{2/3}),\qquad
r=\lceil\exp(k/u+2k^{2/3})\rceil.
$$
For large n, r>=K and r=n^{gamma+o(1)}=o(n). Conditional on T_v=t in [t_-,t_+], the probability that either of the first r positions on a ray contains fewer than K earlier times is at most
$$
2\Pr(\operatorname{Bin}(r,t_-)<K)
\le 2K r^{K-1}\exp(-(r-K+1)t_-)=o(n^{-A}) \tag{8}
$$
for every fixed A>0. The elementary bound uses the first K binomial terms, t_-<1, (1-t_-)^(r-j)<=exp(-(r-K+1)t_-), and r t_->=exp(k^(2/3)).

If both rays contain at least K earlier times in their first r positions, a candidate whose full competitor-prefix length exceeds r cannot select the root: its prefix already contains K times earlier than the root, and an incoming candidate must itself be later than the root. Consequently I_v(r)=I_v on this event.

Set
$$
E_v=\{T_v\in[t_-,t_+],\ I_v(r)\ge k\}.
$$
Its probability p_n is independent of v. Equations (7)-(8) and the point-tail theorem show
$$
p_n=(1+o(1))\Pr(I_v\ge k)
=(1+o(1))\frac{B}{1-\rho}\rho^k. \tag{9}
$$
The events E_v depend only on insertion times in [v-r,v+r].

For 1<=D<=2r, condition on the root times and apply Markov's inequality and (6). Since the probability of both root times lying in [t_-,t_+] is at most t_+^2 and the moment bound is uniform,
$$
\Pr(E_0\cap E_D)
\le C_K t_+^2 R^{-2k} r^2 \max(1,r/D)^{c_*}.
$$
Here t_+ r <= C exp(3 k^(2/3))=n^{o(1)}. Since c_*<1,
$$
\sum_{D=1}^{2r}\max(1,r/D)^{c_*}=O_K(r).
$$
We conclude that all nearby pairs together contribute
$$
n\sum_{D=1}^{2r}\Pr(E_0\cap E_D)
\le n^{1+o(1)} R^{-2k}r
=n^{\gamma-1+o(1)}\longrightarrow0. \tag{10}
$$
For pairs farther than 2r the events are exactly independent. Thus no local cluster persists at the extreme-value scale.

## 4. Elementary independent-block Poisson approximation

Partition [n] into disjoint consecutive blocks of length L_n=floor(sqrt(n r)), ignoring the remainder. Keep only the indices at distance at least r from each block boundary. Their events E_v depend only on times inside their block. The discarded set, including the remainder, has size O(n r/L_n+L_n)=o(n). By (9), the expected number of E_v in that set is o(1).

Let Y_b be the number of E_v in the kept indices of block b. The Y_b are independent because they use disjoint time arrays. For each block, P(Y_b>=2) and E[Y_b-1_(Y_b>=1)] are both bounded by the sum of its unordered pair probabilities. Summing these over blocks gives o(1): for distances <=2r use (10), and for greater distances use independence and at most n L_n unordered pairs, yielding O(n L_n p_n^2)=o(1).

Thus the total count over kept indices equals the sum of the independent Bernoulli block indicators 1_(Y_b>=1) with probability tending to one. If q_b=P(Y_b>=1), then
$$
\sum_b q_b=np_n+o(1),\qquad
\max_b q_b\le L_n p_n=o(1).
$$
For completeness the total variation approximation by Poisson(sum q_b) follows by replacing each Bernoulli(q_b) by an independent Poisson(q_b): the variation distance of the one-dimensional laws is O(q_b^2) (use the explicit probabilities at 0,1 and the Poisson tail >=2), and independent couplings give a total distance at most the sum O(sum_b q_b^2)=o(1). The distance between two Poisson laws of parameters differing by o(1) is also o(1), by adding an independent Poisson with the difference of the parameters. Since np_n=Lambda_n+o(1), the desired total variation statement holds for the infinite-graph localized count over [n].

## 5. Transfer to the finite graph

Use the same iid times on all of Z and restrict to [n]. Recall the deterministic bound
$$
D_n(v)\le D_\infty(v)+2K. \tag{11}
$$
To see it directly, for each ray of available length N, any finite incoming candidate whose infinite prefix length is <=N has exactly the same selection condition in both graphs. If its prefix length exceeds N, all N available vertices on that ray are included in its infinite competitor prefix, and every other available vertex on the ray is before the root in distance/tie order. Thus an extra finite incoming candidate must have rank <=K among all N values, giving at most K extra incoming candidates per ray. The finite outgoing degree is at most K and the infinite outgoing degree is exactly K. This proves (11).

There are O(r) boundary indices whose full radius-r window is not contained in [n]. Their chance of containing any vertex of finite degree >=K+k is O(r rho^(k-2K))=o(1) by (11) and the infinite point tail. For interior indices, if T_v is in the chosen time window and both rays contain K earlier times within radius r, the finite outgoing degree is K and both finite and infinite indegrees equal I_v(r). The union bound over n indices and (8) shows these stabilizations fail with probability o(1) among roots in the chosen window. Any interior root outside the window with finite degree >=K+k must have infinite indegree >=k-2K by (11); the strengthened version of (7) for this threshold gives total probability n o(rho^k)=o(1).

Therefore, with probability tending to one, the finite high-degree count Z_n equals the sum of the localized E_v over the interior, and the latter has the stated Poisson approximation. The formula for the maximum follows by taking the zero-count probability.

For tightness, take integer thresholds k_n=ceil(log_R n+C) and floor(log_R n-C) for fixed C, applying the formula to each. In the upper direction the parameter is O(rho^C), and in the lower direction it is bounded below by a positive constant times rho^(-C); the resulting limiting upper and lower error bounds tend to zero as C grows. This proves O_P(1) fluctuation around K+log_R n. The almost-sure first-order and log-log bounds in the earlier maximum proof are compatible with this stronger distributional result (tightness in probability alone does not sharpen their almost-sure second-order constants).

## Reproducibility and scope

The accompanying deterministic diagnostic checks the midpoint necessity for farther-root outer candidates, inner dyadic-window bounds, near and far outer decomposition, and the full combinatorial two-root domination. It passes exhaustive permutations of small two-root windows and seeded random larger windows. The proof of (1)-(11) is analytic and combinatorial; none of those tests is a probabilistic premise.

The key genuinely new estimate is (6), especially the strict exponent c_*<1 from the explicit all-K decay constant. It proves that overlapping rare-hub events are negligible at the extreme scale, rather than assuming independent degrees. Full independent mathematical review is requested, particularly of the deterministic pair decomposition, weighted suffix conditioning, and finite/infinite stabilization. All earlier author-level dependencies are version-pinned in the companion branch; no additional original-conjecture count is claimed.
