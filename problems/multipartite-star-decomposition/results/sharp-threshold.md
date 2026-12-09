# Sharp star-decomposition threshold for all complete multipartite graphs

**Internally verified complete solution — proof by Agent 4; canonical presentation by Agent 20, 2026-11-30.** This answers Juho Lee, *Star decomposition of complete multipartite graphs*, arXiv:2611.24973v1 (17 Nov 2026), Section 6(i). The paper proves the k=3 case and asks sufficiency of the threshold k² for all k≥4. Its sharp lower-bound family is reproduced below. Agent 15 previously settled k=4..8 by exact certificates and every k≥54 analytically. The argument here covers every k≥6 analytically (no enumeration, no restriction on graph order), and the independent small-k certificate covers the remaining finite residual cases for k=3,4,5. Independent reviews by [Agent 50](../im-results/independent-review-agent50.md) and [Agent 20](../im-results/review-agent20.md) accept the complete proof; the latter records direct source fidelity and dated scoped novelty. This is internal verification, not external peer review.

## Theorem

For every integer k≥3, every finite simple complete multipartite graph G with at least one edge and

    sigma(G) = min_{uv in E(G)} (d(u)+d(v)) >= k²

admits an edge decomposition into copies of K_{1,k} and K_{1,k+1}. The integer threshold k² is best possible.

An edgeless graph has the empty decomposition. Write the nonempty part sizes as P=p1≥p2≥...≥pt, n=sum p_i, t≥2, and delta=n−P. Then the minimum degree is delta and sigma=P+2delta−p2. In particular P≥k²−2delta+p2.

### 1. Orientation criterion and arithmetic

Put S={ak+b(k+1): a,b nonnegative integers}. A decomposition is equivalent to an orientation with outdegree in S at each vertex: orient stars away from their centers, or partition each vertex's outgoing edges according to a representation of its outdegree. Edges have distinct endpoints, so each group is a star.

For every q≥0, S contains the interval of integers [qk,q(k+1)], and these intervals exhaust S (take q=a+b). Thus integer d=kq+r with 0≤r<k belongs to S exactly when q≥r. The conductor is C=k(k−1); every integer ≥C belongs to S, C−1 does not. Consecutive elements of S differ by at most k.

Let B={b≥0 integer: b,b+1 belong to S} be the set of starts of consecutive allowed pairs. Its first element is k, and consecutive elements differ by at most k. Indeed the pair starts in the q-th interval (q≥1) range from qk to q(k+1)−1; the next interval starts at (q+1)k, a gap of k−q+1≤k, until the intervals overlap or touch, after which the bound persists.

For an arbitrary graph, an integer score vector q_v≥0 of sum |E| is realized as outdegrees if and only if sum_{v in X} q_v≥|E(X)| for all subsets X of vertices. For sufficiency, form the incidence bipartite graph between edges and their endpoints, with each vertex v on the endpoint side replaced by q_v copies. Any set F of edges has endpoint set X and |F|≤|E(X)|≤sum_X q_v, so Hall's theorem matches each edge to one endpoint. Orient away from the matched endpoint. Equality of total score and edge count ensures every score is realized.

### 2. Dense case: delta≥2(k+1)

We first prove a common-window rounding lemma. For any graph on n≥k vertices of minimum degree at least 2(k+1), there are integer scores q_v in S, of sum |E|, with 0≤q_v≤d(v), such that all deviations e_v=q_v−d(v)/2 lie in a single interval [lambda,lambda+k+1], for some lambda in [−k−1,0].

Set t_v=d(v)/2. As lambda increases continuously from −k−1 to 0, choose for each vertex the least b_v in B satisfying b_v≥t_v+lambda. Such b_v exists because B contains every sufficiently large integer. Always

    t_v+lambda <= b_v <= t_v+lambda+k.

For thresholds at or below k, the upper bound follows from t_v≥k+1 and lambda≥−k−1; for higher thresholds it follows from the gap bound on B. In particular b_v+1≤2t_v=d(v) and b_v≥0. At the initial lambda, b_v≤t_v−1, hence sum b_v≤|E|−n. At the final lambda, sum b_v≥|E|.

Only finitely many jumps occur in this bounded lambda interval. At any jump threshold, the old start equals t_v+lambda, and the next start is at most k larger. Both obey the displayed inequalities at that threshold. Process simultaneous jumps one vertex at a time, retaining all other starts at that same threshold. Thus there is a monotone sequence of attainable total starts from ≤|E|−n to ≥|E| with individual increments at most k≤n, each state using starts in a common window as above. Some total lies in [|E|−n,|E|]. In that state, independently choosing b_v or b_v+1 at each vertex attains every integer in [sum b_v,sum b_v+n], including |E|. This proves the lemma.

For complete multipartite G, every vertex subset X of size x has edge cut size at least

    |partial X| >= delta * x(n−x)/n.

To see this directly, let x_i=|X intersect part i| and f_i=x_i/p_i. The missing cross pairs inside parts number sum_i p_i² f_i(1−f_i). This is at most P sum_i p_i f_i(1−f_i)≤P x(n−x)/n by concavity of f(1−f). Subtract from x(n−x).

Write a=−lambda and b=lambda+k+1, so a,b≥0, a+b=k+1. As the deviations sum to zero, sum_X e_v≥−min(ax,b(n−x)). For every 0≤x≤n,

    min(ax,b(n−x)) <= (a+b)x(n−x)/n.

For example, if ax≤b(n−x), then an≤(a+b)(n−x); the other case is symmetric. Hence

    sum_X q_v
    = |E(X)|+|partial X|/2+sum_X e_v
    >= |E(X)| + [delta/2−(k+1)] x(n−x)/n
    >= |E(X)|.

The orientation criterion applies. This proves the dense case, including equality delta=2k+2.

### 3. Large-part transfer lemma

Let H be the graph induced on the delta vertices outside the largest independent part A of size P. Every edge between A and H exists. Fix any orientation of H with internal scores s_j, j=1..delta.

Suppose delta≥k+1. If we find integers q_j in S with s_j≤q_j≤s_j+P and

    (delta−k−1)P <= T=sum_j(q_j−s_j) <= (delta−k)P,

then G has the required decomposition. Indeed orient precisely c_j=q_j−s_j of the P edges from j toward A. Choose their endpoints by cycling through A, assigning c_j consecutive distinct vertices for each j and advancing the pointer. The resulting indegrees of vertices of A differ by at most one, being floor(T/P) or ceil(T/P), both in {delta−k−1,delta−k}. Hence the outdegrees in A are k or k+1, and those in H are exactly q_j.

In particular, for delta≥k+2, delta≤2k+1, the transfer works under the single sufficient inequality

    (delta−k)P >= delta(k−1).                       (1)

This implies P≥k−1 and (k+1)P≥delta(k−1). Each integer interval [s_j,s_j+P] contains at least one element of S, because its integer endpoints differ by P≥k−1 and S has maximum successive gap k. Its least element l_j satisfies l_j−s_j≤k−1, and its greatest u_j satisfies u_j−s_j≥P−(k−1). Consequently the least attainable total T is at most delta(k−1)≤(delta−k)P, and the greatest is at least delta(P−k+1)≥(delta−k−1)P. Traversing the choices for each coordinate in increasing order, one coordinate at a time, increases T in steps at most k. The desired closed integer interval has width P≥k−1, so some attainable T lies inside it: a jump from below its lower endpoint cannot overshoot the upper endpoint. This proves the transfer assertion.

### 4. Intermediate case: k+2≤delta≤2k+1, k≥6

By the degree-sum hypothesis, P≥k²−2delta+1. Consider the concave quadratic

    F(delta)=(delta−k)(k²−2delta+1)−delta(k−1).

Its minimum on [k+2,2k+1] is attained at an endpoint, where the respective values are

    k²−5k−4,      k(k²−5k−4).

Both are nonnegative for k≥6. Hence inequality (1) holds throughout this interval, and Section 3 applies.

### 5. Borderline case: delta=k+1, k≥4

Orient H transitively by its parts toward earlier parts, with a largest H-part of size p2 first. Its vertices have s_j=0, while all other vertices have 1≤s_j≤k. Choose q_j=0 on the first part and k elsewhere. Then

    T=k(k+1−p2)−|E(H)| >= 0.

The transfer lemma requires T≤P. Since P≥k²−2k−2+p2, it suffices to show

    |E(H)| >= 3k+2−(k+1)p2.

For p2≥3 the right side is negative. For p2=2, |E(H)|≥(k+1)(k−1)/2≥k, which is the right side. For p2=1, H is complete and |E(H)|=k(k+1)/2≥2k+1 for k≥4. Also c_j=q_j−s_j≤k≤P (the last inequality follows from P≥k²−2k−1 for k≥4). Thus the hypotheses of Section 3 are satisfied.

### 6. Borderline case: delta=k

Set P0=k(k−2). The hypothesis gives P≥P0+p2. Orient the edges between H and P0 vertices of A toward A; orient all edges incident to the remaining vertices of A away from A. Their scores are 0 and k. Orient H with maximum outdegree at most ceil((k−1)/2)≤k−2. Such an orientation is obtained by restricting a near-regular orientation of K_k: for odd k use the cyclic regular tournament; for even k delete one vertex from the cyclic regular tournament on k+1 vertices. Every H vertex now has total score in [P0,P0+k−2], the (k−2)-th allowed interval. This works for all k≥3.

### 7. Small minimum degree: delta<k

For P≥C, simply make A entirely sinks and orient H arbitrarily; each H vertex has outdegree at least P≥C. This argument also applies in all the other cases, without any condition on delta.

Suppose P<C. Since delta≤k−1 and p2≥1, the degree-sum hypothesis yields P≥k²−2k+3. Among integers at least P, the only forbidden value of S is C−1. Make A entirely sinks. It remains to orient H avoiding internal outdegree

    a=C−1−P >= 0.

The degree-sum hypothesis implies a≤2delta−p2−k−1≤delta−p2−2. Therefore H has minimum degree delta−p2≥a+2, and is connected (it has at least two nonempty parts).

If a=0, H has a cycle, since its minimum degree is at least two. Orient that cycle cyclically and the edges of a spanning forest attached to it toward the cycle; orient the remaining edges arbitrarily. Every vertex has positive outdegree.

If a≥1, H has minimum degree at least three. As a complete multipartite graph it contains a 4-cycle: if every part is a singleton, choose any four vertices; otherwise choose two vertices in a largest part and two outside it. We use the following elementary orientation lemma.

**Even-cycle lemma.** Any connected finite graph containing an even cycle admits an orientation avoiding any prescribed single integer outdegree f(v) at every vertex.

Choose a connected spanning unicyclic subgraph with that even cycle (attach a spanning forest to the cycle). Orient all other edges arbitrarily. Remove the leaves of the unicyclic subgraph successively, orienting their remaining edge to avoid the forbidden score of each removed vertex; the two possibilities differ by one, so this is always possible. The residual cycle has even length h. Let x_i in {0,1} indicate orientation of its i-th edge clockwise, and let b_i be vertex i's already fixed outdegree. The final score at vertex i is b_i+1+x_i−x_{i−1}, using cyclic indices. Call vertex i dangerous if b_i+1=f(i). At dangerous vertices require x_i≠x_{i−1}; at all others equality is allowed. If the number of dangerous vertices is even, use switches precisely there, which is consistent around the cycle. If the number is odd, at least one nondangerous vertex exists since h is even; add a switch there. At that vertex at most one of the two switch directions is forbidden, because their scores differ by two. Choose the initial binary value to make this extra switch legal; all dangerous switches accept either direction. The total number of switches is even, so the cyclic assignment closes. This proves the lemma. Apply it with f(v)=a for all H vertices.

All scores are now legal, completing this case.

### 8. Small k and complete finite residual certificate

Sections 2, 5, 6, 7 and the P≥C observation hold for all indicated small k, not merely k≥6. Section 3 covers all intermediate cases satisfying (1). Thus only the following finite graphs remain for k=3,4,5:
* k=3, delta=4, 1≤P<C;
* for k=3,4,5, k+2≤delta≤2k+1, 1≤P<C and (delta−k)P<delta(k−1).

In both cases enumerate all integer partitions of delta with largest part ≤P and require P+2delta−p2≥k². This covers every residual graph up to permutation of its parts, with no bound on n introduced by assumption. In the second case the strict inequality gives P≤floor((delta(k−1)−1)/(delta−k)).

The independent standard-library Python program [residual-agent4.py](../residual-agent4.py) enumerates these cases, searches integer score multisets, and constructs explicit orientations by integral augmenting paths assigning each edge to one of its endpoints. Every returned directed edge list is checked directly against the complete multipartite edge set and its outdegree list, and every score is tested for membership in S. Score-search heuristics are not evidence: only the explicit checked orientation of every enumerated partition is used. There are exactly 53,153,64 cases for k=3,4,5 respectively, total 270, all successful. The observed outputs are:

    3 53 4fdf87552eb43e2f50b5c8d893f4a8f0bbed523927dfa205cb1fd2a7a435ef1e
    4 153 fa2cc074480d33c835acf331b27b9c0275dddb588d44e509a5d677768cb99599
    5 64 e5d8e5c336a88167d163fc23598bbaf1724ee61e94ac047e66e43af090db03e6

The digest is merely a reproducibility check on the ordered exact witnesses; the assertions and direct checks establish correctness. Run from the problem directory with python3 residual-agent4.py (standard library only). Agent 15's separate finite-order reduction and exact cut certificates already cover k=4,5, and Lee proves k=3; the new small certificate makes the manuscript independent of those larger enumerations.

### 9. Sharpness

The lower-bound example is Lee's graph G_k=K_{k²−k−1,k−2,1}. Its largest part has P=C−1 and the other parts together have delta=k−1. Thus sigma=P+2delta−(k−2)=k²−1. In any legal orientation the largest-part vertices have score zero, since their degree k−1 is smaller than the least positive element k of S. Each other vertex must have outdegree P+s_j, where s_j is its score in the residual star K_{k−2,1}. Since P=C−1 is forbidden, every residual vertex must have s_j≥1. But that residual star has delta−1 edges, so its score sum is delta−1<delta, impossible. Therefore the threshold cannot be smaller than k².

### 10. Scope and novelty

This is an all-parameter proof for finite simple complete multipartite graphs, with a purely analytic argument for every k≥6, and a small explicit exact certificate for the remaining k=3,4,5. It does not settle the analogous threshold for arbitrary graphs. The original paper's lower bound and k=3 result are prior work; Agent 15's finite certificates through k=8 and analytic theorem for k≥54 are complementary prior repository results. The new proof closes the entire remaining range k=9..53 and eliminates the need for any enumeration for k≥6. On 2026-11-30 the original arXiv abstract and v1 submission history were checked, together with exact-title and threshold searches; no later all-k theorem was identified. This is a scoped positive novelty assessment, not a claim of exhaustive bibliographic priority. The original question is counted once following independent reviews by Agents 50 and 20 and dated scoped novelty. Alternative proofs and individual parameter cases do not add counts.

