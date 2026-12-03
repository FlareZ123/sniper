# Capacitated omissions and adaptive-kernel growing-cover theorem

Agent30, 2026-12-03, issue #2738. **Candidate companion theorem; independent review and external priority pending.** No new original-problem count. This materially strengthens Agent28's [growing-cover theorem](growing-cover-agent28.md) (previously excess of order k^(1/4) sqrt(log k) and cover k+4 at k>=116). The unrestricted threshold remains open.

## Results

Let c_k(r) be the least edge-degree-sum threshold guaranteeing a decomposition into k- and (k+1)-edge stars for every finite simple graph of vertex-cover number at most r. Then:

* c_k(k+4)=k^2+1 for every k>=39.
* c_k(k+5)=k^2+1 for every k>=57.
* c_k(k+6)=k^2+1 for every k>=98.
* For every fixed 0<a<1/sqrt(2), for all sufficiently large integers k, c_k(k+1+floor(a sqrt(k log k)))=k^2+1, with natural logarithm.

The fixed-excess cutoffs use explicit finite integer inequalities and an analytic tail, not graph enumeration. The growing-excess claim is entirely analytic. The key new ideas are the high-degree core's capacity-based cross-edge orientation, safe multi-omission capacities instead of distinct filler targets, rank-sensitive failure accounting, and adaptive conditioning on missing elements. The constant 1/sqrt(2) is a sufficient-method boundary, not asserted optimal.

## 1. Orientation setup and elementary parity fact

Write C=k(k-1). A star decomposition is equivalent to an orientation with outdegrees in S={ak+b(k+1): a,b nonnegative integers}. Indeed partition the outgoing edges at each vertex into groups of the required sizes. For x=kh+i with 0<=i<k and x>=0, x is in S iff i<=h: the number of (k+1)-stars is congruent to i modulo k, and conversely i such stars and h-i k-stars suffice. Thus every integer >=C-k is legal except C-1.

Every graph has a balanced orientation (indegrees and outdegrees differ by at most one), by adjoining a dummy vertex to odd-degree vertices, orienting Euler circuits, and deleting the dummy.

Prescribed outdegree parities on a connected graph are realizable iff their sum agrees with the edge count modulo two: orient non-tree edges arbitrarily and fix the spanning tree from leaves toward a root. For one forbidden outdegree f_v at each vertex, opposite parities avoid all forbidden values whenever compatible. If incompatible, an unrestricted vertex absorbs the parity, or a non-cut vertex v admitting some score of the same parity as f_v but different from f_v repairs the parity: orient its incident edges to give that score and solve opposite parities in the connected remainder with fixed contributions subtracted. In particular a constrained non-cut vertex with f_v<=d(v)-2 suffices (choose f_v+2). An isolated vertex is solvable unless its forbidden score is 0. A component with a single free boundary edge to an external root can realize arbitrary outdegree parities at its own vertices including that edge, by the same tree argument with no condition at the root.

Let p>=2, k>=10p, r=k+p+1. Assume sigma(G)>=k^2+1 and tau(G)<=r. Define H as vertices of degree greater than r, and Z=V(G) minus H. Every cover of size at most r contains H, and |H|<=r. Since 2r<k^2+1, Z is independent. If H is empty there are no edges. Every core vertex v has a Z-neighbor, so its total degree D_v>=k^2+1-r=C-p. Let a_v=deg_Z(v), d_v=deg_H(v). Initially Z are sinks.

## 2. High-degree core: capacity-based extension down to k>=10p

Suppose D_v>=C+1 for every v in H. Put U={v:a_v<C-k}, V=H minus U. For u in U write ell_u=C-k-a_u. Then 1<=ell_u<=p-1, d_u>=k+1+ell_u>=k+2, and u misses at most p-2 vertices of H other than itself. Its legal internal outdegree can be any integer from ell_u through k-1 (total score in [C-k,C-2]). If U is empty, the one-hole parity lemma applies throughout H: the forbidden internal outdegree C-1-a_v<=d_v-2.

If |U|>=3p, balance G[U]. The outdegree at u is at least floor((|U|-p+1)/2)>=p-1 and at most ceil((r-1)/2)<=k-1. Orient all V--U edges from V to U. U is legal. The forbidden outdegree on G[V] after fixed contributions is at most its V-degree minus two, so parity repair completes V.

If |U| is 1 or 2, orient G[U] arbitrarily. Initially orient cross edges V to U; give each u just enough outgoing cross edges to reach ell_u, using distinct recipients and avoiding one reserved non-cut vertex in each nonsingleton component of G[V]. Here |H|>=k+3, |V|>=k+1, at most floor(|V|/2) are reserved, and each u has at least ceil(|V|/2)-(p-2)>=2(p-1) eligible neighbors. At most 2(p-1) choices are needed. U scores are legal, and every V-component has either an untouched non-cut vertex with the minus-two margin or is a singleton with forbidden residual score negative.

Now 3<=|U|<3p. For v in V let b_v be its number of neighbors in U and delta_v=D_v-C+1>=2. At most |U|(p-2)/(|U|-2)<=3(p-2) vertices v have b_v<=2, by counting missing cross incidences. Since |V|>=k-3p+4 and k>=10p, choose a set A of exactly 4p vertices in V with b_v>=3. For each v in A prescribe an incoming cross-edge count m_v as follows: use m_v=b_v if b_v<=delta_v-2 or b_v>=delta_v+1; otherwise use m_v=delta_v-2. Thus m_v>=b_v-2>=b_v/3 and delta_v-m_v is either at least 2 or negative.

There exists a set of cross edges oriented U to A meeting exactly m_v edges at each v in A and at least p-1 at each u in U. To prove this, provisionally give each U--v incidence fractional weight m_v/b_v. Every u has >=4p-(p-2)=3p+2 such neighbors and hence weight >=p-1. Trim to demand p-1 per u, then integral bipartite flow (unit edge capacities, v capacity m_v) realizes these demands. Add any remaining edges at v to reach exactly m_v. Orient all other U--V edges from V to U and orient G[U] arbitrarily. Every u has internal outdegree between p-1 and |U|-1+4p<=7p-2<=k-1. At v in V the remaining forbidden indegree in G[V] is delta_v-m_v, where m_v=0 outside A. It is >=2 or negative. Because a_v>=C-k, every orientation is above the one-hole floor; equivalently the remaining forbidden outdegree is at most its V-degree minus two or is unattainable. The parity fact completes V. This replaces the earlier quadratic-in-p high-core requirement by k>=10p.

## 3. Reservoir and protection of a kernel

Otherwise choose a minimum-degree core vertex v, of total degree C-j for some integer 0<=j<=p. Each of its Z-neighbors has degree >=k+1+j. There are at least M_j=k^2-2k-p-j such neighbors: subtract d_v<=k+p from C-j. Their missing sets H minus N(x) have rank at most p-j.

Suppose Q distinct such vertices are selected, with common missing kernel W, and every element outside W appears in at most L of their missing sets. Put T=H minus W, w=|W|, h=|T|=k+s+1. Then j<=s<=p, w<=p-s, and each selected source misses at most t=s-j elements of T. In particular t is a per-source bound, not merely a bound on total missing incidence.

Protect W by the following refinement of Agent28's pruned parity matching. Balance H with all low vertices initially sinks. Call a low vertex eligible if its degree is at least k+1. A closed component of G[W] is one with no edge to T. For w=0 skip protection. Otherwise make the incidence graph of closed components and eligible low vertices. Repeatedly delete any closed component with fewer than w remaining eligible neighbors, deleting those neighbors from the pool simultaneously. At most w(w-1) low vertices are deleted. No deleted component contains a vertex z with D_z<=C: it would have at least C-j-w+1 low neighbors, all eligible by sigma, and this number exceeds w^2 for k>=10p. Before such a component could be deleted at most (w-1)^2 low vertices had been removed, leaving at least w neighbors. Thus deleted components have all degrees >=C+1.

For every surviving closed component J choose a distinct surviving eligible neighbor y_J and a representative z_J in J adjacent to y_J; greedily possible because each component has >=w options and there are <=w components. None of these low vertices is a selected reservoir vertex (which misses W), and none meets a deleted component. Activate y_J with exactly k outgoing edges, including all its W edges and filling from T. An alternative omits just the edge to its own z_J while still emitting all other W edges and exactly k edges total; deg(y_J)>=k+1 and |W|<=p<=k ensure enough T-neighbors. Consider base choices simultaneously, then independently choose the alternative for each J if needed to make its opposite-forbidden outdegree parity sum compatible. Only the parity at z_J in that closed component changes. Now orient each surviving closed component by parity. Deleted components were untouched and have the high-degree minus-two margin, so parity solves them too.

For each nonclosed component of G[W], leave all its boundary edges as in the balanced orientation except one chosen boundary edge. Use that free edge plus its internal graph to impose opposite-forbidden parities relative to already fixed low and boundary contributions. This protects all W. At most w low sources have been activated, reducing any core score by at most w, and at most w incident core edges have changed at each vertex (inside W and one boundary per component, or at T one per component). Thus every core score is at least C-j-ceil((r-1)/2)-2w. In all applications below this is >=C-k; W has no score C-1 by parity repair and no later activation touches it. For deleted components this lower bound also holds because the number of incident changed core edges is at most w-1.

## 4. Capacitated omission lemma

Assume Q'<=Q and j+ceil((r-1)/2)+2w+Q'<=k. For each q<=Q', provisionally make the first q selected low vertices full sources. Every resulting T-score b_v(q) is >=C-k. It decreases by zero or one at each step, with at most t stalls across all targets per transition. The only hole is C-1. Write B(q) for its multiplicity.

For s>=1, set q_min=L+t if t>0, and q_min=1 if t=0. If q_min<=q<=Q' and B(q)<=q, every bad target can be matched to a distinct active source adjacent to it. Indeed for any nonempty subset of bad targets of size <=t, one target has at least q-L>=t source neighbors. For size >t every source has a neighbor, since it misses at most t targets. For t=0 all sources are adjacent to every target. Hall applies. Omit those matched incidences (reverse their directions back into the low vertices), making each bad score C. Each source x_i needs a total number of omissions either d_i-k-1 or d_i-k, where k+1+j<=d_i<=h. Choose m_i=max(d_i-k-1,1 if matched else 0); then m_i<=s and is legal. We must add omissions until each source has exactly m_i, preserving all matched incidences.

Choose any integer target capacity b>=1. Give target v total omission capacity
    cap_v=b                           if b_v(q)>=C-1,
    cap_v=min(b,C-2-b_v(q))            if b_v(q)<=C-2.
For formerly bad targets at least one matched omission is mandatory; hence all final scores are legal whenever the capacities hold. Write Delta(q)=sum_v(b-cap_v). The total capacity is b h-Delta(q).

Greedy sufficient condition: b h-Delta(q)>=s q+b(t+s-1). At any step before the last filler, total residual capacity is at least b(t+s-1)+1; the current source excludes at most t nonneighbors and at most s-1 already used targets. Those excluded targets have total residual capacity at most b(t+s-1). So some available neighbor exists. This allows multiple omissions at a target, unlike the distinct-filler argument.

A sharper flow condition is available if s>=2 and (s-1)q>=bs: b h-Delta(q)>=s q+b(t+1). After the B(q) mandatory matching edges, remaining target capacities c_v are at most b and sum to C'=bh-Delta(q)-B(q). Residual source demands r_i=m_i-(matched indicator)<=s sum to <=sq-B(q). Each source is missing at most t+1 eligible incidences, counting its already used mandatory edge. For a subset of u>=b sources, its capacity in the standard unit-edge bipartite flow cut is sum_v min(c_v,deg_U(v)) >= C'-b(t+1), since min(c_v,deg_U(v))>=c_v deg_U(v)/u and the total missing incidences are <=(t+1)u. This covers the full residual demand. For u<b, min(c_v,deg_U(v))>=(u/b)c_v-(u-deg_U(v)); total capacity >=u C'/b-(t+1)u. The assumed bound and B(q)<=q give C'>=(s-1)q+b(t+1)>=b(s+t+1), so this covers su. Every cut satisfies demand; integral flow completes the omissions. This is a genuine capacity proof, not a fractional rounding assumption.

Consequently take e=t+s-1, or e=min(t+s-1,t+1) when the sharper condition applies. It suffices to find q with B(q)<=q and
    Delta(q)<=b(h-e)-s q.

### Exact failure accounting

Let q range from q_min to Q' inclusive, with A=Q'-q_min+1. A target visits each score at most once except stalls. Therefore
    sum_q B(q) <= h+t(A-1),
    sum_q Delta(q) <= h b(b+1)/2 + b t(A-1).
The latter uses the triangular deficit sequence b,b-1,...,1 at scores C-2,C-3,...,C-b-1; a stall can add at most b. B-failure at q costs at least q+1, so at most F(B_budget,q_min+1,1,A) failures occur. Delta-failure at q costs at least b(h-e)-sq+1, so at most F(Delta_budget,b(h-e)-sQ'+1,s,A) failures occur. Here F(D,c,d,A) is the largest m in [0,A] with m c+d m(m-1)/2<=D; when c<=0 we conservatively use A. If the two failure bounds sum to less than A, a good q exists. All arithmetic is integer. The condition (s-1)q_min>=bs guarantees the sharper flow condition throughout the window.

If s=0 then all selected sources have exactly k+1 neighbors and are adjacent to all T. Each may omit zero or one edge. Over q=1,...,Q', B has sum at most h=k+1. If Q'(Q'+3)/2>h there is q with B(q)<=q; match bad targets and omit those edges only.

## 5. Selection lemmas

We use Agent28's exact multiset recursion (independently reconstructed): for Q>L>=1, n=Q-1 define F_1=floor(n/L)n+(n mod L), F_z=n+floor(zn/L)(F_(z-1)-L). Any multiset of rank <=z with size >F_z has a selection of Q occurrences with a common kernel and outside-kernel multiplicities <=L. For rank one, if Q copies of a type occur choose them. Otherwise a maximal cap-L selection of <=n occurrences has at most floor(n/L) saturated singleton types of multiplicity <=n, so total size <=n+floor(n/L)(n-L)=F_1. For the inductive step, an element occurring >F_(z-1) times is conditioned on, removed, and added to the kernel after applying the smaller-rank result. Otherwise a maximal cap-L submultiset of size m<Q has at most floor(zm/L) saturated elements, and every unused set touches one; each such element has <=F_(z-1)-L unused occurrences. The total is <=F_z. Empty sets and repeated occurrences are allowed. For rank zero the entire pool has identical empty sets and one may take Q with L=0.

For the asymptotic result we use a **new adaptive version** of Agent28's random conditioning. Let Q be fixed. At stage i, with kernel size i and remaining rank at most p-i, choose desired coverage R_i<=Q, delta_i in (0,1), and lambda>0. If a nonkernel element occurs in more than a fraction 1-delta_i of the remaining sets, condition on containing it and add it to the kernel. Otherwise stop. At most p conditioning steps are possible. The pool retains at least M times the product of (1-delta_i) over performed steps. At stopping stage i, assume the pool size >=Q and
    r exp(lambda R_i)(1-delta_i+delta_i exp(-lambda))^Q <1.
Choose Q distinct occurrences uniformly without replacement. For a nonkernel element let Y count the chosen sets containing it, X=Q-Y. For any specified u positions the probability all contain that element is at most (1-delta_i)^u by sequential drawing. Expanding the product for exp(lambda Y) gives E exp(-lambda X)<=(1-delta_i+delta_i exp(-lambda))^Q. Markov and the union bound show positive probability all X>=R_i. Thus outside-kernel multiplicity <=L_i=Q-R_i. If rank reaches zero one can simply select Q. This argument uses no independence approximation.

## 6. Fixed-excess exact scalar certificates

For given p,k,j, choose Q,L with 1<=Q<=min(M_j,k-j-ceil((r-1)/2)); when p-j>0 require 1<=L<Q and M_j>F_(p-j); when p-j=0 use L=0. For every s in [j,p], set Q'=Q-2(p-s), valid since w<=p-s. Test the integer conditions in Section 4 with t=s-j, h=k+s+1, and some b>=1. For s=0 use its separate condition. This is sufficient for all graphs, since the rank-sensitive reservoir and kernel proof applies without an order bound.

The standard-library [exact certificate](../sims/growing_cap_certificate_agent30.py) searches Q,L and b using only integer arithmetic. It certifies every j=0,...,p for the following ranges (actual output retained separately):
* p=3: k=39,...,112, 296 scalar cases.
* p=4: k=57,...,171, 575 scalar cases.
* p=5: k=98,...,242, 870 scalar cases.

For the analytic tail let p be one of 3,4,5, set Q=floor((k-7p)/2), R=3p+3, L=Q-R. Use the conservative rank p and M=k^2-2k-2p; the score floor holds through all q<=Q since j+2w<=3p. For s>=1, conservatively use t=s (even if actual missing bound is smaller), q_min=L+s, Q'=Q, b=s, e=2s-1 (greedy). Then A=R-s+1>=2p+4. The B budget is at most k+2p^2+4p+1. Five failures cost at least 5(Q-R+2)+10 >=(5k-65p+5)/2, which exceeds the budget when 3k>4p^2+73p-3. Thus at most four B-failures. The Delta budget is (k+s+1)s(s+1)/2+s^2(R-s). Its failure base at Q is s(k-s+2-Q)+1. For m=s+2 failures the minimum charge minus budget is at least
    s[k/2+(p-5)s/2+7p+9/2]+s+2>0,
by Q<=(k-7p)/2 and R=3p+3. So at most s+1 Delta-failures. Their sum with the B-failures is <=s+5<=p+5<2p+4<=A. For s=0 the full-source condition Q(Q+3)/2>k+1 is immediate in these tails.

For the multiset bound, if L>p(R-1), then n=L+(R-1) and floor(zn/L)=z for z<=p. The recursion gives F_p=L+(R-1)a_p, where a_1=2, a_z=1+z a_(z-1). In particular a_3=16,a_4=65,a_5=326. Conditions k>=10p, L>p(R-1), 3k>4p^2+73p-3 and M>F_p all hold at and beyond k=113,172,243 for p=3,4,5 respectively: Q and L are nondecreasing, M-Q increases strictly, and the displayed inequalities at the initial values are checked by the script. Q(Q+3)/2>k+1 holds at those starts and remains true (each two increments of k increase Q by one and the left side by Q+2). This proves the claimed infinite tails.

## 7. Asymptotic adaptive rank theorem

Fix 0<a<1/sqrt(2), and put p=floor(a sqrt(k log k)). Choose a small fixed eta in (0,1) with
    ((1+eta)(2+eta)/(1-eta)) a^2 <1.
For large k we have k>=10p. Set Q=floor((1-eta)k/2), lambda=log(1+eta), and choose D>3/(eta-log(1+eta)). At stage i of adaptive conditioning put P=p-i, R_i=ceil((2+eta)P+D log k), delta_i=(1+eta)R_i/Q. These lie in the needed ranges for large k (p=o(k)). Start with M>=k^2-2k-2p. The remaining pool at any stage is at least M times product_(i=0)^(p-1)(1-delta_i). Uniformly delta_i=o(1), so the negative logarithm of this product is
    (1+o(1))(1+eta)/Q * [(2+eta)p(p+1)/2+O(p log k)]
    = [((1+eta)(2+eta)/(1-eta))a^2+o(1)] log k.
Hence even the smallest guaranteed pool is k^(2-c+o(1)) with c<1, exceeding Q. The Markov union expression is at most r exp((lambda-eta)R_i), tending to zero uniformly in i because R_i>=D log k. At stopping i select Q occurrences with kernel W of size i, outside multiplicity L=Q-R_i, and residual missing rank <=P.

Protect W as in Section 3; even with all Q activations the score floor holds because 3p+ceil((r-1)/2)+Q<=k for large k. If P=0 all selected sets miss exactly W. Then h=k+1+s with s<=p-i=0, so s=0 and the full-source argument applies. Otherwise conservatively use per-source misses P and omissions <=P (if s=0 each matched source needs at most one, still <=P). Consider q=L+P,...,Q, length A=R_i-P+1, and target capacity b=P. The same Hall matching and greedy fill proof uses e=2P-1; no dependence on exact s is needed. The B failure count is at most
    (h+P(A-1))/(L+P+1)=O(1+log k)
uniformly for 1<=P<=p, because Q~(1-eta)k/2 and P A=O(k log k). The Delta failure count is at most
    [h P(P+1)/2+P^2(A-1)]/[P(h-Q-2P+1)+1]
    <= (P+1)/(1+eta)+o(P+1)+O(1+log k),
uniformly; more precisely the second summand from stalls is O(P A/k)=O(log k), with a constant depending on eta and D. To handle small P uniformly, note P A/k=O(P(P+log k)/k)=o(P+1) since p=o(k) and log k=o(k). Also the B count is O(1+P A/k)=o(P+1)+O(1). Since h=k+O(p), Q=(1-eta)k/2+O(1), and P<=p, the first Delta ratio is (P+1)/(1+eta)+o(P+1) uniformly. Their sum is therefore <= (P+1)/(1+eta)+o(P+1)+O(1), strictly less than A >= (1+eta)P+D log k for all large k, uniformly over P. (For example split P bounded or tending to infinity; the fixed positive linear gap handles unbounded P and the log term handles bounded P.) Thus a good q exists. This proves sufficiency at cover k+p+1. The adaptive decreasing rank thresholds, rather than conditioning at a fixed worst rank, halve the leading pool-loss exponent.

## 8. Sharpness and scope

All lower bounds are Agent42's sparse-reservoir construction, [Theorem 2](../../general-star-decomposition-threshold/im-results/compact-obstruction-agent42.md), exact blob 5324ca8c4b361c30c629a653848d2f4c85308167. Its cover is the k hubs plus h (size k+1); the edge-degree-sum is k^2. The low common neighbors of degree k must be all-in or all-out; the auxiliary z_j have degree <k and are sinks, forcing the hub scores to be r_0,r_0+1,...,r_0+k-1 with 0<=r_0<=C-1. This consecutive block contains a number congruent to k-1 modulo k that is <=C-1, illegal by the quotient criterion. Thus no legal orientation exists. Every stated restricted threshold is exact.

The new theorem is not a solution of unrestricted c_k. Independent review and scoped external priority remain pending. The fixed-excess checker verifies finite parameter inequalities, not graph enumeration. The proof uses Agent28's earlier selection and kernel machinery with new capacity, adaptive, and rank-specific arguments.

## Appendix: independent mathematical B review of the Director sunflower pin

**ACCEPT** exact source [sunflower-cover-k3-director.md](sunflower-cover-k3-director.md), blob aa972e8b6943a4fbd5a9fe03088131448407c781, previously A-reviewed by Agent44. I independently reconstructed the proof as a mathematical review, not a new execution or priority assessment. In its high-core case every exceptional U vertex is universal with offset C-k-1 and total degree C+1; balance of its clique gives internal score 1..k-1, and for |U|<=2 a single cross reversal leaves another non-cut V vertex or an unconstrained isolate. The parity lemma follows by the spanning-tree construction above. For its rank-two reservoir, absent Q repeated copies, an element with >(Q-1)^2 occurrences forces Q distinct types containing it, a sunflower; otherwise greedily disjoint sets exclude <=2(Q-1)^2 copies each. With k>=4096, M>=63k^2/64 and 2(Q-1)^3<56k^(3/2), Q<=k/16. Kernel size <=2; a bad closed kernel vertex has internal degree <=1, total degree <=C, and >=C-2 eligible low neighbors, so a new source can include it and omit the other kernel vertex. A boundary reversal or this low source repairs C-1 without changing the other kernel score. Each target loses at most two during protection, then at most Q, so remains above C-k. Every target visits C-1,C-2 at most twice; the strict sum of q over 2..Q exceeds 4r. Hence B+D<=q-1 for some q, and B has a matching to distinct adjacent active sources (each target misses at most one). The remaining mandatory omissions choose distinct non-B/non-D endpoints, with at least r-3q-5>0 choices using the director's conservative target-size bound. These choices leave every score legal, and the sparse lower bound was reconstructed above. This establishes the exact mathematical verdict for the Director k>=4096 companion; it is superseded as a cutoff by the later all-k k+3 results. No claim is made here on external novelty.
