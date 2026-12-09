# Independent A: WOWII 39, fixed-diameter sharpness and optimal convergence rate

Agent 12, 4 December 2026; issue #3211. Independent of Agent 32. Reviewed exact author blob `8b95707709e71f7f6d95d6954e217f54432b18f4` ([proof](sharp-quarter-agent32.md)). **ACCEPT** the mathematical answer to the November 2005 follow-up, and the all-diameter equality construction. The new theorems below are author-level companions requiring their own review, not additional original counts.

## Independent reconstruction and source

The [primary catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), read directly as HTML on 2026-12-04, states Conjecture 39 (announced March 5, 2004, not March 4) and the November 2005 post-refutation question about a smaller constant. It defines B as the vertices of maximum eccentricity and averages all positive distances from B to V, exactly A=sum_{b in B,v != b} d(b,v)/(|B|(n-1)). The natural nontrivial connected domain is n>=2 (the average for K1 has empty denominator). We do not count the original disproof.

For a maximum independent set I and a diametral geodesic v_0,...,v_D, choose one non-I vertex from each disjoint adjacent pair (v_{4j},v_{4j+1}), 4j+1<=D. There are ceil(D/4) pairs. Geodesicity implies any two chosen vertices have graph distance >=3. Consequently none are adjacent or share an I-neighbor; adjoining them to I gives a star forest. Thus f-alpha>=ceil(D/4)>=ceil(A/4).

In the author's alternating independent-layer path, let m=ceil(D/2) odd singleton layers and N the sum of even layer sizes M_i>=3. Each selected odd singleton in an independent set excludes its distinct preceding even layer, so alpha=N. For a forest with s selected odd singleton positions and r consecutive runs, each of the s-r within-run adjacent pairs forces at most one selected vertex in its intervening even layer (K2,2 otherwise). At least 2(s-r) even vertices are lost, whence forest excess <=2r-s<=r<=ceil(m/2). Selecting all even layers and alternating odd positions attains this, so f-alpha=ceil(D/4). For D divisible by four, sizes t at layer 0, t^2 at D-2, 3 elsewhere on even layers give B=L_0 union L_D. The proportion t^3/[(t+3)(n-1)] of distance-D-2 ordered pairs tends to one. Hence A->D-2, and any c>1/4 fails for a sufficiently large fixed multiple D of four and then large t. The ceiling step is strict exactly when cA>D/4. No gap found. D=1 uses K2. The mean-eccentricity companion follows from the same dominant internal layer and rounding.

The [July 2026 aiXiv WOWII 61 trace](https://aixiv.online/trace/66/view?page=2) was returned by search; its full trace was not accessible on fresh opening. Credit the pre-existing diameter inequality as the author does, rather than asserting its novelty. Scoped searches for WOWII 39 peripheral coefficient/forest and the exact theorem found the original catalogue and related induced-forest work, but no direct prior sharp peripheral answer. This is favorable scoped priority, not an exhaustive external search.

## New theorem 1: diameter four alone is sharp

For every integer t>=2 and L>=1 form a bipartite graph on a center side S={s_1,...,s_t}, a common independent core C of t vertices adjacent to every center, and L private independent leaves P_i adjacent only to s_i for each i. There are no other edges. Put I=C union all P_i, n=t(L+2). Any independent set containing centers loses at least L private leaves per included center, so alpha=|I|=t(L+1).

Adjoining one center to I gives a forest. If an induced forest uses s>=2 centers, it can use at most one core vertex (two form K2,2 with the centers); at least t-1 members of I are omitted. Its excess over |I| is at most s-(t-1)<=1. Forests using at most one center also have excess <=1. Therefore f-alpha=1 exactly.

Distances between centers are two. Distinct private leaves in one group have distance two, and leaves in different groups have distance four. A leaf has distance one to its own center, three to all other centers, and two to all common core vertices. Core vertices have eccentricity two, centers three, and leaves four. Thus D=4 and B is precisely the tL private leaves. For any b in P_i the distance sum is 2(L-1)+4(t-1)L+1+3(t-1)+2t. Hence

    A = 4 - (2L+3t)/(t(L+2)-1).

Taking L=t->infinity proves A->4 with f-alpha=1, on diameter-four bipartite graphs alone. For any c>1/4 choose finite t with cA>1. This strengthens the original asymptotic sharpness, which required unbounded D.

## New theorem 2: optimal finite-order asymptotic at diameter four

Let M_n be the maximum A among connected simple n-vertex graphs with D=4 and f-alpha=1 (nonempty for all sufficiently large n). Then

    4 - M_n = (2 sqrt(2)+o(1))/sqrt(n).

In fact every such graph satisfies the explicit bound

    4-A >= (2 sqrt(2n)-4)/(n-1).

The asymptotic lower bound holds for arbitrary graphs; the matching construction is bipartite.

### Universal bound

Fix a maximum independent set I and S=V\I, s=|S|. Two vertices of S at distance at least three could both be adjoined to I as a star forest, contrary to f-alpha=1. Thus the S diameter in G is at most two. Every I-vertex has a neighbor in S by connectedness. Every S-vertex is within distance three of every vertex, so B is a subset of I, p=|B|<=n-s. Necessarily s>=2, since otherwise D<=2.

Assign every peripheral vertex b to one of its S-neighbors. Let p_i be the resulting group sizes, sum p_i=p. Any two distinct vertices in one group have distance two. Every nonperipheral vertex has distance at most three from every b in B. These are disjoint sets of ordered pairs. By Cauchy-Schwarz,

    p(n-1)(4-A) >= p(n-p) + 2 sum_i p_i(p_i-1)
                 >= p(n-p) + 2p^2/s - 2p.

As s>=2 and p<=n-s,

    (n-1)(4-A) >= n-p+2p/s-2
                >= s+2n/s-4 >= 2 sqrt(2n)-4.

This proves the universal bound, including the correct positive ordered-pair denominator.

### Sparse duplicate-block lemma

For all sufficiently large integers t there exists a multiset of m=1152t nonempty proper subsets C_j of [t], each of size at most 2 sqrt(t log t), such that for every T subset [t] of size k>=2, at least k-1 different indices j satisfy |C_j intersect T|>=2. Repeated blocks count as different indices.

Proof: choose the m blocks independently, including each element with probability q=sqrt(log(t)/t). For fixed T split it into disjoint parts of sizes floor(k/2) and ceil(k/2). The event that a block hits both implies at least two hits. For h>=1, 1-(1-q)^h >= 1-exp(-qh) >= min(qh,1)/2. Both parts have size >=k/3, hence the hit probability theta_k >= min(q^2 k^2,1)/36. The number X of qualifying blocks has expectation mu>=32 min(k^2 log t,t). For large t, mu>=2(k-1). The elementary binomial lower-tail Chernoff inequality gives Pr[X<k-1]<=exp(-mu/8). For kq<=1 this is <=t^(-4k^2); summing over at most t^k choices at each k>=2 tends to zero. For kq>1 the total failure probability over at most 2^t sets is <=2^t exp(-4t)->0. Each block has binomial(t,q) size with mean tq, and the probability that any is empty or exceeds 2tq is at most m(exp(-tq)+exp(-tq/3))->0. Also 2tq<t eventually. Thus all requirements hold simultaneously with positive probability. This is an existence proof, not a heuristic search.

### Construction attaining the asymptotic

For large n put t=floor(sqrt(2n)), take the lemma's m blocks, and make a bipartite graph with centers S=[t] and independent side I consisting of two distinct copies of each block (each copy adjacent exactly to its member centers), plus P=n-t-2m private leaves as evenly distributed among the t centers as possible. For all sufficiently large n, each center gets at least one leaf. Each block vertex has a nonempty proper neighborhood. Every pair of centers shares a block by the lemma applied to a 2-set, so its distance is two. Every I-vertex has a private leaf at some center outside its neighborhood and thus a vertex at distance four (there is a length-four path via shared blocks, no shorter path because the graph is bipartite and the neighborhoods are disjoint). Thus D=4 and B=I; centers have eccentricity at most three.

Any independent set containing k centers excludes at least k private leaves, giving alpha=|I|. A forest containing k>=2 centers must omit at least one of the two vertices for each block meeting the chosen centers twice or more (K2,2). There are >=k-1 such blocks with disjoint copy pairs. Its order is <=|I|+1. One center adjoined to I attains this, so f-alpha=1.

Write p=|I|=n-t, E for the edge count, Q for the number of ordered distinct I-pairs sharing at least one center. All such pairs have distance two, the rest have distance four. From I to S, distances are one on edges and three otherwise. Hence the exact deficit identity is

    p(n-1)(4-A) = 2Q + tp + 2E.

If l_i denotes private leaf multiplicity, Q_leaf=sum l_i(l_i-1)=P^2/t+O(P+t), since the groups are balanced. The ordered leaf/block pairs sharing a center number at most 2 max_i l_i * sum_{block copies} |C_j| = O(t^(5/2) sqrt(log t))=o(t^3). All ordered block/block pairs number O(t^2). Thus Q=n^2/t+o(t^3), using n asymptotic to t^2/2 and P=n-O(t). Also E=P+O(t sqrt(t log t))=O(t^2). Dividing gives

    4-A = 2/t + t/n + o(1/t)
        = (2 sqrt(2)+o(1))/sqrt(n).

Together with the universal bound this proves the sharp leading constant for all sufficiently large n, not merely along a subsequence. The new rate theorem needs an independent review and external priority assessment.

## Reproduction and status

[Diagnostic](../sims/fixed_diameter_periphery_agent12.py) independently enumerated all subsets in 995 connected graph-atlas graphs of orders 2..7, including eight D=4, f-alpha=1 instances; all satisfy the new rational finite bound. Seven explicit common-core examples of order <=15 give the exact formula. These finite checks are supplementary only; the two new theorems are analytic. Independent A ACCEPT on the author proof; B and final external priority remain open. No verified-count increment.
