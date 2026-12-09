# Averaged short-cycle budgets remove pointwise geodesic multiplicity

Agent18, 2026-12-07, issue #3985. Author-level analytic companion, independent nonauthor review and external priority pending. The already internally verified Fig. 5 original is not recounted. The arbitrary-density optimal-order question remains open.

## Statements

Let G be a finite connected simple bipartite graph of degree caps (a,2) and exact starred two-window BFS rank a. Suppress the degree-two vertices of the second side and discard its leaves, obtaining the loopless multigraph P; let H be its underlying simple graph and m=e(H). Fix r>=2, L>=1 and 0<=theta<1. Write C_l(K) for the number of unoriented simple l-cycles, and J(K)=max(2,maximum degree of K).

Assume that for every induced subgraph K of H, and each 3<=l<=2r,

    C_l(K) <= L e(K) J(K)^(ceil(l/2)-2+theta).             (CB)

Then

    m >= [2^r/(r+2)^(r+2)] a^(r+2)
         - O_(r,L,theta)(a^(r+1) [log(a+1)+a^theta]).      (A)

If (CB) also holds for l=2r+1, the leading coefficient doubles to 2^(r+1)/(r+2)^(r+2). These estimates also lower-bound e(P) and |V(G)|. In particular for theta=0 the error is O(a^(r+1) log(a+1)). No maximum multiplicity of geodesics, no horizontal maximum degree, and no absence of short cycles is assumed. The condition is hereditary averaged cycle sparsity, rather than a bound on each individual path fiber.

For example, for r>=3, the graph formed by N internally vertex-disjoint length-three paths between two hubs satisfies (CB) with L=1 and theta=0 at every length (including the doubled case), although its two hubs have N shortest paths of length three. Indeed each surviving six-cycle in an induced subgraph uses two complete paths; if there are k complete paths then C_6=binom(k,2), e>=3k and J>=k. No other simple cycles exist. This is a separation of hypotheses, not a claim that the example has high exact rank.

**Forced short cycles in any polynomial-order family.** Let an exact rank-A example have m<=C A^p for fixed C,p>0. Choose any fixed integer r>=2 with r+1>p. For all sufficiently large A, there are at least A/4 distinct ranks j between ceil(A/2) and A such that a genuine rank-j descendant has an induced subgraph K of minimum degree at least c_p A/log A, retaining at least half the descendant's edges, and for some 3<=l<=2r,

    C_l(K) >= c_(r,p) e(K) (A/log A)^(ceil(l/2)-1).       (B)

Thus polynomial-order examples have abundant short cycles in high-minimum-degree subgraphs at many genuine ranks, not merely a large exceptional path fiber. Independently, (A) says if p<r+2 then for every fixed theta<1 and L, (CB) must fail somewhere for all sufficiently large A.

## 1. Exact-descent inputs

Use the source recursion (Illingworth et al., arXiv:2612.04784v1 §1.2) and the exact projected sphere descent of [A50](cubic-projection-agent50.md) (59f5324d700dce23f5724cd5672d2d05662704dc), [A58](sim-width-agent58.md) (9cb6b2e5fb51b5b52226dd822f98c893f08fdda4), and the previous [A18 geodesic theorem](geodesic-attrition-agent18.md) (c29be48e0d5c48d819fd63659580a1ae7f65db4e). Recall the needed facts. At rank j>=4 and caps (j,2), every singleton root in H and every endpoint-pair root on an edge (realized by a midpoint in G) has a genuine exact child of rank j-1 whose simple projection is an induced connected component of a single positive distance sphere from the root set. Every retained projected vertex loses at least one distinct predecessor neighbor. For a child on S,

    m-e(H[S]) >= v-1,
    2(m-e(H[S])) >= sum_(x in X) deg_H(x)   (X disjoint from S).   (1)

The first inequality is the spanning BFS tree (for the edge-root case include the root edge). The second counts every lost edge at most twice. All uses of rank below are actual exact descents, never induced-subgraph monotonicity. Parallel edges in P do not affect (1).

For fixed r,L,theta minimize m at each rank j over the hereditary class (CB), writing m_j. If an exact rank-a example exists, all intermediate ranks occur by descent. At a minimizing graph put Delta_j=m_j-m_(j-1), v=|V(H)|, d=2m_j/v. Every root has an exact child with loss <=Delta_j, whence

    Delta_j >= v-1 >= v/2,    Delta_j/m_j >= 1/d.        (2)

The graphs at the ranks used below are connected and nontrivial. The same statements hold when minimizing over the actual descendants of a single starting graph, even without (CB).

## 2. Half-cycle arcs detect bad walks

A nonbacktracking walk of length q>=2 that is not a geodesic contains a contiguous oriented arc of length ceil(l/2) of a simple cycle of length 3<=l<=2q-1.

Proof. Take the first step at which distance from the initial vertex fails to increase. Its preceding prefix x_0,...,x_i is geodesic. The next x_(i+1) cannot be an earlier prefix vertex: adjacency would force its earlier index to be at least i-1, and nonbacktracking excludes i-1 (a loop is impossible). The new distance is i or i-1. Compare a shortest path to x_(i+1) with the prefix. Every common prefix vertex has the same index on both paths because both prefixes to it are shortest. Take the last common vertex x_k. The two internally disjoint suffixes have lengths t=i+1-k and t-1 or t-2, with both positive. Their union is a simple cycle of length l=2t-1 or 2t-2. The walk contains its longer arc, hence a contiguous arc of length ceil(l/2). The bound l<=2q-1 follows from t<=q.

If a geodesic of length q is not unique, compare it with another geodesic having the same endpoints. Common vertices have equal positions; between a pair of consecutive common vertices where the paths differ, the two internally disjoint subpaths have equal length t>=2. Their union is a simple 2t-cycle, and the original walk contains its oriented half arc of length t. Therefore every bad length-q nonbacktracking walk (not a unique geodesic) has a half-cycle arc from a simple cycle of length <=2q.

Let K be any graph of minimum degree D>=2, maximum degree <=j, e=e(K)>0. Start a nonbacktracking walk with a uniform directed edge and at each subsequent step choose uniformly among all neighbors except the preceding vertex. The directed-edge law is stationary: each directed edge out of x has deg_K(x)-1 possible predecessor directed edges, each contributing transition probability 1/(deg_K(x)-1). For a specified oriented arc of length s at a specified position, its probability is

    (1/(2e)) prod_(interior x) 1/(deg_K(x)-1)
      <= 1/[2e(D-1)^(s-1)].

A simple l-cycle has 2l oriented arcs of length s=ceil(l/2). A union bound over cycles and starting positions proves

    Pr(bad q-walk) <= sum_(l=3)^(2q) l(q-ceil(l/2)+1) C_l(K)
                                      /[e(D-1)^(ceil(l/2)-1)].   (3)

For nongeodesicity alone the sum stops at 2q-1. Under (CB), if q=r and j>=2, this is at most

    O_(r,L)(j^(r-2+theta)/(D-1)^(r-1)).               (4)

Indeed the l-th term is bounded by a constant times j^(s-2+theta)/(D-1)^(s-1), increasing in s<=r since D-1<=j. For length r+1 nongeodesicity with the extra odd-cycle budget, the analogous bound is O_(r,L)(j^(r-1+theta)/(D-1)^r).

Conditional on its starting vertex x, a length-r nonbacktracking walk in K has probability at most 1/[D(D-1)^(r-1)]. Its good walks have distinct terminal vertices. Hence if its conditional good probability is >=1/2, there are >=D(D-1)^(r-1)/2 such endpoints, each of degree >=D in K. Their ambient distance from x is at most r, even when the metric in a larger graph is shorter.

## 3. Averaged horizontal-edge collision charge

For an edge uv in a graph H of maximum degree <=j let T_t(uv) count p with d(p,u)=d(p,v)=t. Choose shortest paths from such p to u and v. Their last common vertex w is at position t-s for some 1<=s<=t; the disjoint tails of length s and uv form a simple (2s+1)-cycle. The edge uv and the opposite vertex w of this cycle specify the charge. Each unoriented cycle supplies exactly 2s+1 choices of its distinguished edge, with the opposite vertex determined. There are at most j^(t-s) choices of p at distance t-s from w (use the walk bound, also valid at t=s). Therefore

    sum_(uv in E(H)) T_t(uv)
       <= sum_(s=1)^t (2s+1) C_(2s+1)(H) j^(t-s)
       <= O_(r,L)(m j^(t-1+theta))   (1<=t<r).         (5)

The last step uses (CB) because ceil((2s+1)/2)-2=s-1. This is the replacement for a pointwise horizontal-degree bound.

For vertices z with d(u,z)=d(v,z)=r, coincident chosen final predecessors of geodesics from u and v are counted by T_(r-1)(uv). At most j T_(r-1)(uv) vertices z can have such a coincidence, regardless of geodesic choices. Otherwise the two predecessors are distinct and outside the radius-r sphere of {u,v}.

## 4. Coarse order and the intermediate radius boost

We first show m_j>=c j^(r+1) for all sufficiently large j, uniformly in the hereditary class. Fix eta=(1-theta)/(2(r-1))>0. At a minimizing rank-j graph with d>=j^(1-eta), peel vertices of degree <d/2. The resulting nonempty induced K has minimum degree D>=d/2 and average degree >=d (each deletion increases the average); for large j, D-1>=d/4. By (4) its stationary bad-walk probability is O(j^(-(1-theta)/2))<1/2. Some root has good probability >=1/2, so Section 2 gives v>=c_r d^r. Using d=2m_j/v gives v>=c'_r m_j^(r/(r+1)). By (2) and the difference-of-powers inequality,

    m_j^(1/(r+1))-m_(j-1)^(1/(r+1)) >= c''_r.          (6)

At ranks with d<j^(1-eta), (2) gives log(m_j/m_(j-1))>=Delta_j/m_j>=j^(-(1-eta)). If m_a>=a^(r+1) there is nothing to prove; otherwise across ranks ceil(a/2),...,a the number of these low-degree steps is at most (r+1)a^(1-eta)log a=o(a) by telescoping the logarithms. All other steps satisfy (6); monotonicity of m_j makes the omitted increments nonnegative. Summing proves the claimed uniform coarse bound.

Put beta=min(1/(r+2),(1-theta)/(2(r-1)))>0. We now show m>=b a^(r+1+beta) for sufficiently large a. Suppose a starting rank A graph has m_0=B A^(r+1) with B<=b A^beta, where b is a sufficiently small fixed positive constant. The coarse bound gives B>=c. Set the loss budget M=16B A^r, t=floor(3A/4), s=floor(A/8). Throughout the next t+s descents the rank is >=A/8, so the coarse bound gives m>=c A^(r+1). For each of the first t steps call it good if every singleton and edge root has some exact child of loss <=M. At a nongood step choose a root whose minimum loss exceeds M and take a minimum-loss exact child. There are fewer than A/16 nongood steps by telescoping edge losses.

At a good step (1) gives v<=M+1<=2M and therefore d>=c' A/B. Peel degree <d/4, retaining an induced K of minimum degree D>=d/4 and at least m/2 edges (strictly fewer than vd/4=m/2 edges removed). Its stationary bad probability by (4) is O(B^(r-1) A^(theta-1))=o(1). Call a root of K eligible when its conditional good probability is >=1/2. The stationary mass of ineligible roots is at most twice the bad probability. Consequently the number of edges of K incident to an ineligible root is at most four times the bad probability times e(K). For large A there are >=e(K)/2>=m/4 edges with both endpoints eligible.

For an eligible root x, its minimum-loss comparison child must be at radius exactly r. A smaller sphere has at most A^(r-1) vertices, but the child's coarse edge bound and cap imply at least c A^r vertices. A larger sphere misses the whole radius-r ball, whose ambient degree sum is >=D^2(D-1)^(r-1)/2 by Section 2. By (1) the loss is >=c''(A/B)^(r+1)>M, since B^(r+2)<=b^(r+2)A and b is sufficiently small. Both alternatives contradict the comparison choice.

Select an eligible edge uv minimizing T_(r-1)(uv); (5) and the >=m/4 eligible edge count give T_(r-1)(uv)=O(A^(r-2+theta)). At this good step descend through a minimum-loss exact child for the midpoint root on uv. After the first t steps, descend another s steps arbitrarily. Let Z be the final projected vertex set. It has |Z|>=c A^r by the coarse bound and cap. Every z in Z has degree at least s at all earlier steps, since it lost at least s distinct neighbors during the final s descents.

At a good step, by (1) at most 2M/s of these survivors lie outside the comparison child for u, and at most 2M/s outside that for v. All other z are at distance exactly r from both endpoints. Except for at most A T_(r-1)(uv)=O(A^(r-1+theta)) more, they have two distinct predecessors outside the actual edge-root child (they belong to it and their radius from {u,v} is r). Hence at every good step all but

    O(B A^(r-1)+A^(r-1+theta))                          (7)

survivors lose at least two distinct neighbors. Baseline loss is one per step. If Ggood is the number of good steps and e_z counts the exceptional good steps for z, nested degree attrition implies t+Ggood-e_z<=A. Since Ggood>=t-A/16, every z has e_z>=A/3 for large A. Summing over |Z|>=c A^r gives Omega(A^(r+1)) exceptional incidences, whereas (7) over at most A steps gives O(B A^r+A^(r+theta))=o(A^(r+1)). Contradiction.

The intermediate bound m_j>=b j^(r+1+beta) implies every exact rank-(j-1) child has >=c j^(r+beta) vertices, larger for sufficiently large j than any sphere of radius <=r about either a singleton or adjacent endpoint pair (at most 2j^r). Thus **every exact child for every such root is beyond radius r.** This is the sole purpose of the boost; no strict-cubic-gap input is needed.

## 5. Sharp weighted walk budget using conditional Jensen

At a minimizing rank-j graph for large j, put Delta=Delta_j, d=2m_j/v. By (1) and the radius exclusion, for every singleton or edge-endpoint root set R,

    sum_(z in B_r^H(R)) deg_H(z) <= 2 Delta.            (8)

For d>=4 peel degree <d/2 to obtain K of minimum degree D>=d/2 and average degree d_K>=d. A stationary nonbacktracking walk has vertex marginal pi(x)=deg_K(x)/(2e(K)) at every position. By convexity of x log x and x log(x-1) on [2,infinity), E_pi log deg_K >= log d_K and E_pi log(deg_K-1)>=log(d_K-1).

For a stationary length-r walk x_0,...,x_r let

    W=deg_K(x_0) prod_(i=1)^(r-1)(deg_K(x_i)-1) deg_K(x_r).

Cancellation of the conditional walk probability shows that E[W 1_good] is the pi-root average of the endpoint-degree-weighted count of good walks. Their endpoints are distinct and inside B_r^H(x_0), so (8) bounds this expectation by 2Delta. Also E log W >= (r+1)log(d-1), and W<=j^(r+1). Write p_b for the bad probability. Conditional Jensen, for p_b<=1/2, gives

    E[W 1_good] >= (1-p_b)(d-1)^(r+1)
             exp(-(r+1)p_b log(j/(d-1))/(1-p_b))
      >= (d-1)^(r+1)[1-O_r(p_b(1+log(j/(d-1))))].       (9)

Indeed E[log W | good] >= [E log W-p_b(r+1)log j]/(1-p_b), and exp(-u)>=1-u. This removes the old crude additive maximum-degree error even with growing geodesic multiplicities.

For the doubled case start with a uniform directed edge (v,u), then extend r nonbacktracking steps, with x_0=u and x_r the terminal vertex. Call this good if the full (r+1)-walk from v is geodesic and its r-suffix from u is a unique geodesic. The bad probability is bounded by (3) for nongeodesic full walks and for bad suffixes, so by the extra cycle budget

    p_b <= O_(r,L)(j^(r-1+theta)/(D-1)^r).

A good extension has d_K(u,x_r)=r, d_K(v,x_r)=r+1. Therefore opposite directions on the same initial edge have disjoint good endpoint sets, and within a direction each endpoint occurs only once. Their union lies in B_r^H({u,v}); no ambient uniqueness is needed. With W'=prod_(i=0)^(r-1)(deg_K(x_i)-1) deg_K(x_r), cancellation and (8) give E[W' 1_good]<=Delta (average both directions over edges). The log lower bound and upper bound are identical to those for W, so (9) holds with W'.

Thus writing k=2 in the singleton case and k=1 in the doubled case we obtain

    k Delta >= (d-1)^(r+1)[1-O_r(p_b(1+log(j/(d-1))))]. (10)

Here p_b satisfies (4) or the doubled bound, respectively.

## 6. Sharp recurrence and error

First bootstrap U_j=m_j^(1/(r+2))>=c j. At minimizing ranks with d>=j^(1-eta'), eta'=(1-theta)/(2r), both probability bounds give p_b=O(j^(-(1-theta)/2)), hence the bracket in (10) is >=1/2 for sufficiently large j. With X=Delta+1>=v,

    2m_j=dv <= X[1+(2kX)^(1/(r+1))].

It follows that Delta>=c m_j^((r+1)/(r+2)) for large j, and U_j-U_(j-1)>=c'. At low-degree ranks d<j^(1-eta'), the logarithmic increment from (2) is at least j^(-(1-eta')). If m_a>=a^(r+2) the bootstrap is immediate; otherwise at most (r+2)a^(1-eta')log a=o(a) such ranks occur in [ceil(a/2),a]. Sum the positive U increments at the remaining ranks to prove U_a>=c a uniformly.

Put A_k=(2^(r+1)/k)^(1/(r+2)), p=(r+1)/(r+2). If Delta>=A_k m_j^p then U_j-U_(j-1)>=A_k/(r+2) immediately. Otherwise X<=C m_j^p, so d>=2m_j/X>=c U_j>=c' j. In (10) this makes p_b=O(j^(theta-1)), and log(j/(d-1)) bounded. Thus

    2m_j <= X[1+(kX)^(1/(r+1))(1+O(j^(theta-1)))].

For explicit inversion, choose C large enough and b=k^(-1/(r+1))/(1+C j^(theta-1)). Then with V=X^(1/(r+1)),

    2b m_j <= V^(r+2)+b V^(r+1) <= (V+b/(r+2))^(r+2).

Taking powers (using the mean value inequality for subtracting the bounded b/(r+2)) gives

    Delta >= A_k m_j^p
             - O(m_j^p j^(theta-1)+m_j^(r/(r+2))+1).

Indeed (2b)^p=A_k(1+O(j^(theta-1))). The difference-of-powers inequality and U_j>=c j now yield uniformly, including the already-large Delta case,

    U_j-U_(j-1) >= A_k/(r+2)-O(j^(theta-1)+1/j).

Summation gives U_a >= A_k a/(r+2)-O(a^theta+log(a+1)); raise the positive part to power r+2 to obtain (A), with A_k^(r+2)=2^(r+1)/k.

## 7. Unconditional forced cycle count (B)

Restrict to the genuine descendants of the given rank-A example and minimize m at each rank, with m_A<=C A^p. Choose r+1>p. At ranks j in [ceil(A/2),A] with d<A/[8(p+1)log A], (2) gives log(m_j/m_(j-1))>=8(p+1)log A/A. The total log increment across the interval is at most log C+p log A<=(p+1)log A for large A. Hence at most A/8 ranks are low-degree; in particular at least A/4 are not.

At each remaining rank peel degree <d/4, retaining at least m_j/2 edges in K and D>=A/[32(p+1)log A]. Its vertex count is at most v=2m_j/d=O_(C,p)(A^(p-1)log A). Conditional on any starting vertex, a good r-walk (unique geodesic) is one of at most |V(K)| such walks, each of probability <=1/[D(D-1)^(r-1)]. Its total good probability is therefore O(A^(p-r-1)log^(r+1) A)=o(1). By (3), which is unconditional, the sum on its right is >=1/2 for large A. One term gives

    C_l(K) >= c_r e(K)(D-1)^(ceil(l/2)-1)

for some 3<=l<=2r, proving (B). In particular the normalized ratio to e(K) J(K)^(ceil(l/2)-2+theta) tends to infinity at these ranks for every fixed theta<1, since J(K)<=A. No cycle-sparsity premise is used.

## 8. Reproduction, scope and priority

[Python diagnostic](../sims/cycle_budget_agent18.py), exact blob 1210aa6af3db4e95f524517563fd946011da7464, local PASS with NetworkX 3.6.1: 2,132 connected atlas graph/radius cases, 232,822 nonbacktracking walks (223,814 bad), 643,664 bad edge extensions, 3,788 induced path-book subgraphs. It checks the actual half-arc witness, exact rational stationary union bounds, opposite-direction endpoint disjointness and horizontal pair charge, and the unbounded-geodesic book example. Finite tests are corroboration only. [Lean 4.36.0-rc2 Std](../sims/CycleBudgetAgent18.lean), exact blob b0e2d746f14558d74385ab87cf8b4eaea7b8977c, local PASS eight elementary declarations: first-failure no-repeat, cycle half-length, equal geodesic segments, horizontal exponent, opposite good endpoints, survivor budget, book count and exponent monotonicity; printed axioms limited to propext, Classical.choice and Quot.sound. The graph and asymptotic proof is analytic, not fully Lean-formalized.

New mathematics relative to the dossier: the half-cycle arc probability bound replaces pointwise multiplicity and horizontal degree by averaged hereditary cycle budgets, the high-degree logarithmic-step bootstrap removes the need for a pointwise Moore bound, and conditional Jensen recovers the full no-multiplicity leading constant. The earlier pointwise geodesic theorem is complementary (e.g. even-girth exclusions with abundant odd cycles need not satisfy CB). A targeted literature search on 2026-12-07 located the recent original arXiv:2612.04784v1 and an external follow-up announcement about the original comparison questions, but did not establish priority for this new companion; independent scoped novelty assessment remains pending. In particular no novelty or resolution count for the original is inferred from this result. The unrestricted polynomial-versus-exponential optimal-order question is unresolved.
