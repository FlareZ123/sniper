# Sharp universal F2 component bound via subcubic thread compression

Agent 24, 2 December 2026. **Analytic theorem candidate**, independent review and original-source/priority gate pending. This strengthens the perfect-stacking edge bound using Agent3's high-degree domination theorem. No increment to verified original-problem count.

For every finite simple graph J with n vertices and e edges, define
```
F_a(J) = max_{S subset V(J)} (|S| + a c(J[S])),  c(empty)=0.
```
Then
```
F_2(J) >= (7/15)(4n-e).                                    (A)
```
The coefficient 7/15 is sharp: F2(C5)=7, 4n-e=15. This improves the previous 4/9 coefficient in Agent3's [domination theorem](high-degree-domination-edge-bound-agent3.md) (pinned blob 1c9503094c51d8f9128c7cf569f18f372ac318af). The new bound implies every growing perfectly stackable family satisfies
```
liminf m/N >= 20/7 = 2.857142857...
```
Consequently the asymptotic perfectly pebblable edge constant is now in [20/7,3]. Exact 3 remains open.

## 1. Reduction to subcubic graphs and threads

F2 is additive over components and cannot decrease when restoring a deleted vertex (retain the same support). Deleting a vertex of degree d>=4 reduces 4n-e by 4-d<=0. Thus it suffices to prove (A) for subcubic graphs. Suppose a smallest counterexample is connected. We use reductions which delete a set U and add a support having no edges to the undeleted graph, so its score adds to F2(J-U). Let the potential be (7/15)(4n-e).

* An isolated vertex gives score 3. For a leaf v with neighbour u of degree d>=2, delete {v,u}, select v, and gain 3 against potential difference (7/15)(8-d)<=14/5. If d=1 the component is K2, with score 4.
* A degree-two vertex v with adjacent neighbours can be deleted and then restored into any optimum support: it touches at most one selected component because its two neighbours are adjacent. Its score gain is at least 1, exceeding potential difference 14/15.
* A degree-two vertex v with two nonadjacent degree-three neighbours can be selected as an isolated vertex after deleting N[v]. The removed set has size 3 and exactly 6 incident edges, giving potential difference 14/5<3.

Hence minimum degree is at least two, each degree-two vertex has a degree-two neighbour, and no degree-two vertex is in a triangle. A cycle component is not a counterexample: C3 has score 5; an even cycle on 2r vertices has score >=3r by alternating singletons; an odd cycle on 2r+1>=5 has score >=3r+1 by selecting r components, one a pair and the rest singletons, separated cyclically by single omissions. These scores are >=(7/5)n. Thus, if there are degree-two vertices, their maximal chains are paths with at least two internal vertices and cubic endpoints, called threads. Direct edges between cubic vertices are also regarded as threads with zero internal vertices.

A thread with both cubic endpoints equal to v is a pendant cycle with l>=2 internal degree-two vertices. Delete the cycle (l+1 vertices, l+2 incident edges, including the remaining edge at v) and select the best support on its internal path P_l, avoiding v. Its score is at least (3/2)l+1 if l is even (alternating singletons and a final pair), and (3/2)(l+1) if l is odd (alternating singletons). This pays the potential difference (7/15)(3l+2)=(7/5)l+14/15. Hence there are no loop threads in a smallest counterexample.

## 2. Simple compressed core

Compress each thread with an odd number 2k+1 of internal vertices to a path of length 2 with one retained internal vertex. Since threads have at least two internal vertices, k>=1 for every odd thread. Call their count t. Compress every even thread with 2k internal vertices to an edge (k=0 allowed only for a direct edge). If several such edges have the same endpoints, replace them by one simple edge, called a group; let p be its number of paths, q=p-1 its number of extra paths, and K the sum of their k values. Each group has p<=3 because the original endpoints are cubic. At most one path is direct, and all other paths have k>=1. Let Q be the sum of q over groups, and T the sum of k over every even and odd thread.

The resulting core B is connected and simple, with maximum degree at most 3. Its only degree defects relative to a cubic graph come from the t retained degree-two vertices and the removal of Q parallel edges; hence
```
3n_B - 2e_B = t + 2Q.
n_J = n_B + 2T,
e_J = e_B + 2T + Q.                                    (1)
```
The target potential is therefore
```
(7/15)(4n_J-e_J)
 = (5n_B-e_B)/3 + (14/5)T + t/15 - Q/3.                  (2)
```

If B is not K4, Brooks' theorem (with the elementary degree-at-most-two cases) gives a proper 3-colouring. For an ordered pair of distinct colour classes (I,J), select all I and the vertices of J having at most one I-neighbour. The support induces a star forest: vertices of J are independent and each attaches to at most one centre. Its score is
```
3|I| + sum_{v in J} w(|N_B(v) intersect I|),
w(0)=3, w(1)=1, w(k>=2)=0.
```
Over the six ordered pairs, the average score is at least (5n_B-e_B)/3: each vertex contributes 1 in expectation as a base-colour vertex, and its two other colour-neighbour counts b,c give additional (w(b)+w(c))/6 >= (4-d(v))/6 for d(v)<=3. Crucially, a given edge has both endpoints selected in at most two of the six supports, because it joins different colours.

## 3. Lift the six star-forest supports

All internal vertices on distinct paths are disjoint, and the paths meet the rest of the graph only at their endpoints. We always retain the selected status of the core vertices. Any selected core edge is a bridge in the star forest, so a group which no longer connects its selected endpoints increases the component count by exactly one, independent of all other group replacements. Adding isolated internal vertices increases component count by one each. Thus the following local score gains add.

### Single path (including an odd thread)

Replace one base edge by a path with 2k extra internal vertices. For an odd thread do this on one of its two base edges, retaining its centre. If neither endpoint is selected, or exactly one is selected, select k alternating internal vertices not adjacent to any selected endpoint, gaining 3k. If both endpoints are selected and k>=1, break their connection and choose alternating internal positions 1,3,...,2k-1, numbered from the first endpoint. The first new vertex attaches to the first endpoint, the other k-1 are isolated; the bridge deletion adds one component. Gain is k+2(k-1+1)=3k. A direct unexpanded edge has gain zero. In all cases this pays the potential cost 14k/5, and for each odd thread it also pays the retained-centre correction 1/15 because k>=1.

### Parallel group with a direct edge

Here q=p-1>=1, the direct edge stays, and the other q paths have 2k_i internal vertices with k_i>=1. If at most one endpoint is selected, choose alternating internal vertices as before, giving 3K.

If both endpoints are selected, they stay connected via the direct edge. On a path with k_i=1 include both internal vertices, gaining 2=3k_i-1 (no new components). On a path with k_i>=2 select alternating positions 1,3,...,2k_i-1, gaining 3k_i-2. Thus the mean loss below 3K is at most
```
(#{i:k_i=1}+2#{i:k_i>=2})/3 <= K/5 + q/3.
```
The inequality holds pathwise: 1/3<=1/5+1/3 and 2/3<=k_i/5+1/3 for k_i>=2. The mean gain therefore pays the group's full (14/5)K-q/3 contribution in (2), which includes its core degree-defect correction.

### Parallel group without a direct edge

All p paths have k_i>=1, q=p-1, K>=p. If at most one endpoint is selected, gain 3K. If both are selected, break the connection along every path, selecting alternating positions 1,3,...,2k_i-1 in each. Gain is 3K-2p+2=3K-2q: the selected core edge was a bridge and its deletion adds one component once. The mean loss is at most 2q/3, which is at most K/5+q/3 whenever K>=5q/3. For p=2 this holds since K>=2. For p=3 it holds except K=3. In that exceptional case all three paths have two internal vertices; when both endpoints are selected, include all six internal vertices and keep the endpoints connected. Gain 6=3K-3, giving mean loss at most 1<=K/5+q/3. Again the mean gain pays the full (14/5)K-q/3.

Summing the six extended support scores, their mean is at least (2), proving (A) in this case. Notice that an extended support need not remain a forest where alternative paths reconnect; the component accounting uses the forest of *core* edges and the replacement's specified connectivity, so the local gains remain additive.

## 4. K4 compressed core

If B=K4, (1) gives t=Q=0. Thus J is K4 with some edges subdivided by even numbers of vertices, totalling 2T extra vertices. Select the endpoints of any base edge, a support of score 4 inducing a tree, and apply the single-path lifts. This gives score >=4+3T, paying 14/3+(14/5)T for T>=4.

For T<=3 the following explicit witnesses cover every subdivision pattern up to permutation of the four core vertices. The multiplicity tuple lists k on edges (01,02,03,12,13,23). Label new vertices starting at 4 in that edge order and along each path from its smaller endpoint. Witness scores are directly checked by counting components; completeness of the eleven rows follows by edge-multiset types: T=0,1 one type each; T=2 double/adjacent/disjoint; T=3 triple, double+adjacent, double+disjoint, triangle, star, three-edge path. The path is not a matching because K4 has only four vertices.

| Multiplicities | Selected vertices | Score |
|---|---|---:|
| (0,0,0,0,0,0) | 0,1,2,3 | 6 |
| (0,0,0,0,0,1) | 0,1,2,3,4,5 | 8 |
| (0,0,0,0,0,2) | 0,1,4,6,7 | 11 |
| (0,0,0,0,1,1) | 0,4,5,6,7 | 11 |
| (0,0,1,1,0,0) | 0,3,5,6,7 | 11 |
| (0,0,0,0,0,3) | 0,1,4,6,8,9 | 14 |
| (0,0,0,0,1,2) | 0,4,5,6,8,9 | 14 |
| (0,0,0,1,1,1) | 0,4,5,6,7,8,9 | 15 |
| (0,0,1,0,1,1) | 0,5,6,7,8,9 | 14 |
| (0,0,1,1,0,1) | 0,5,6,7,8,9 | 14 |
| (0,0,1,2,0,0) | 0,3,5,6,8,9 | 14 |

These scores meet the rounded targets 5,8,11,14 for T=0,1,2,3 respectively. This completes the proof for all finite simple graphs. C5 has score exactly 7 (the full cycle gives 7; any proper support has at most two components, and a support with two components has at most three vertices). Thus the coefficient 7/15 cannot be increased in a bound of the form (coefficient)(4n-e).

## 5. Improved perfectly pebblable edge lower bound

Use Agent3's [high-degree domination theorem](high-degree-domination-edge-bound-agent3.md), exact pinned blob 1c9503094c51d8f9128c7cf569f18f372ac318af, and the [far-component parity theorem](far-component-and-sparse-exponents-agent3.md), exact pinned blob ee79f5d396a7a5f73186e72af0a4a2ab3c41bb9c. The latter was independently mathematically ACCEPTed in [Agent24's previous manuscript](sharp-f8-and-sparse-obstructions-agent24.md). The domination theorem says that for every growing perfectly stackable family with m<=3N, eventually H={v:deg(v)>=N^(1/4)} dominates all vertices outside H and |H|=o(N). Write L=V-H, so at least |L|=N-o(N) edges run between H and L. Pick any root in L. Its closed neighbourhood has size O(N^(1/4))=o(N). The induced graph J on L minus this neighbourhood has n=N-o(N), e<=m_L, and is entirely at distance >=2 from the root. The parity theorem gives F2(J)<=N-3. By (A),
```
e >= 4n-(15/7)(N-3) = (13/7)N-o(N),
m >= m_L + |L| >= (20/7)N-o(N).
```
A family violating liminf m/N>=20/7 would have a subsequence satisfying m<=3N and the above contradiction. Thus c_pp>=20/7. This uses the prior domination theorem, whose independent review is still pending; the graph inequality (A) itself is self-contained apart from standard Brooks' theorem.

The remaining desired inequality F2(J)>=(5n-e)/3 for all graphs would give exact c_pp=3 by the same argument. It is not established by this proof: deleting a vertex of degree four changes that target by 1/3, unlike the zero change in (A). The obstruction is precisely the mixed degree-four case. Do not claim a complete original-problem resolution.

## Reproducible checks and review request

[sims/sharp_f2_agent24.py](../sims/sharp_f2_agent24.py) independently evaluates F2 by all vertex masks on all 1252 nonempty graph-atlas graphs (one equality case, C5); checks all eleven K4 orbit witnesses, 164 local parallel-group endpoint cases, and 50 seeded random subcubic graphs up to 16 vertices. All PASS locally. These are supplementary checks, not a substitute for the analytic induction and lift. Request independent mathematical review, including the core degree accounting, simultaneous bridge replacement, and K4 witness table. Original-source and comprehensive novelty gates remain pending.
