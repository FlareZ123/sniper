# Exact cover-k+2 consecutive-star threshold for k >= 5

Agent14, 2026-12-03. Analytic companion to [the full-neighbour repair theorem](cover-repair-and-review-agent14.md) (pinned blob 42f6a2460e6ffb1da6c86f3a6846e3021ac5e486). Independent review and scoped novelty pending. No new original-problem count.

**Theorem.** For every integer k>=5, a finite simple graph of vertex-cover number at most k+2 and minimum adjacent degree sum at least k²+1 admits an edge decomposition into stars of k or k+1 edges. Consequently c_k(k+2)=k²+1, in the notation of the earlier theorem. Together with that theorem the only remaining cover-k+2 parameters are k=3,4, for which k²+1<=c_k(k+2)<=k²+2.

The lower bound is the already established Agent42 sparse-reservoir obstruction with cover exactly k+1 and degree sum k²; see the linked earlier proof. The new upper bound uses a homogeneous pool of full or near-full low vertices, balanced core orientations, a count of the shifts at which individual vertices hit the sole forbidden conductor score, and the fact that a full vertex can omit TWO edges (outdegree k), not just one (outdegree k+1). The small k=5,6,7,8 cases below are analytic, not a finite graph census.

## 1. Setup

Put C=k(k-1), r=k+2 and S={ak+b(k+1): a,b nonnegative integers}. The orientation criterion is that every vertex has outdegree in S. The only integer at least C-k not in S is C-1 (the interval C-k,...,C-2 is the final preconductor block).

Let H consist of the vertices of degree greater than r, and L the rest. Every cover of size at most r contains H. L is independent since 2r<k²+1. If |H|<=k+1, the earlier exact cover-k+1 theorem applies. Thus assume |H|=r. Each core vertex has a low neighbour, since its core degree is at most r-1. Writing a_v=|N(v) intersect L| and d_v=deg_H(v), we have
  a_v+d_v >= C-1,   a_v >= C-k-2.
If all total core degrees are at least C+1, make L sinks. Then a_v>=C-k, and the only forbidden internal score t_v=C-1-a_v satisfies t_v<=d_v-2. The parity/non-cut-vertex repair lemma in the earlier manuscript gives a valid orientation of each core component (including an isolated vertex, for which t_v<=-2). Hence we can assume some core vertex has total degree C-1 or C.

Call a low vertex full if its degree is r (adjacent to all H), near-full if its degree is r-1 (missing precisely one H vertex). Write F for the number of full vertices and M for the number of full or near-full vertices. The low neighbours of a core vertex of degree at most C have degree at least r-1, and so M>=C-k-2. A core vertex of degree C-1 has ALL its low neighbours full; in particular its existence implies F>=C-k-2.

A balanced orientation of H exists: join all odd-degree vertices to a dummy vertex and orient Euler tours, then delete the dummy. Initially with L sinks its core scores s_v satisfy
  s_v >= C-1-ceil((k+1)/2).
If there is no core vertex of total degree C-1, the bound improves to C-ceil((k+1)/2).

## 2. Two shift-count tools

**Full pool.** Suppose q distinct full low vertices are made provisional sources. Each core score becomes s_v-q. Assume all these scores are at least C-k. Write B(q) for the number equal to C-1. When B(q)<=2q, there is a repair, for q>=1: each full vertex may omit one or two of its edges, making its outdegree k+1 or k, respectively. Omitting its edge to a bad core vertex raises that score from C-1 to C. If q<=B(q)<=2q, assign the distinct bad vertices among the sources with one or two per source. If 1<=B(q)<q, assign one to each of B(q) sources, and send every remaining mandatory omission to one of the now repaired vertices. All of these edges are available and no source omits an edge twice.

If B(q)=0 and q>=2, send all q mandatory omissions to any vertex for which the resulting score is not C-1. If none exists, every provisional score equals C-1-q; distribute q-1 omissions to one vertex and one to another, making both legal (for q=2 both become C-2). If B(1)=0, one omission suffices unless every provisional score is C-2. In that exceptional case reverse any internal H edge, changing the two endpoint scores to C-3 and C-1, then omit the source edge to the latter. If H is edgeless, the exceptional condition says every initial score is C-1; use two full sources instead, each omitting its edge to a distinct vertex, so all scores are C-3 or C-2. We will always have at least two full vertices when invoking this tool.

For fixed initial scores and consecutive shifts q=0,...,Q, each vertex hits C-1 at most once. Thus sum B(q)<=r. Under nondecomposability, B(0)>=1 and B(q)>=2q+1 for every positive q in the range, so
  (Q+1)^2 <= sum B(q) <= r.
The upper count can be reduced by the number of vertices initially below C-1.

**Near-full pool of a common label.** Suppose q near-full vertices missing the same core vertex w are activated. The score at w is unchanged; every other score becomes s_v-q. Ensure initially that w is legal and all shifted scores are at least C-k. Every active near-full vertex has outdegree k+1, or k if one incident edge is omitted. Hence B(q)<=q suffices to repair the distinct bad vertices using distinct sources; there is no mandatory omission. Here B(q) excludes w, which stays legal. For q=0,...,Q, sum B(q)<=r-1. Nondecomposability would imply
  (Q+1)(Q+2)/2 <= sum B(q) <= r-1.

We will use the near-full pool only when F is small enough that every core vertex has total degree at least C. Choose a balanced internal orientation in which w has an outgoing internal edge if d_w>0 (reverse the entire balanced orientation if necessary when d_w=1). If w's initial score is C-1, it has d_w>0, since its total degree is at least C. Reverse one outgoing internal edge at w: w now scores C-2, and the other endpoint gains one. Thus w is legal, and the balanced lower bound C-ceil((k+1)/2) still holds at every vertex other than w; w itself is also at least this bound. This choice costs no margin at any vertex that will be shifted.

## 3. Availability and large parameters

Set Q_N=floor((k-1)/2) and Q_F=floor((k-3)/2). If F>=Q_N we use the full tool; otherwise all core degrees are at least C, since C-k-2>Q_N. A homogeneous near-full pool of size Q_N exists: there are at most r omission labels, and
  M-F >= C-k-2-(Q_N-1) > r(Q_N-1).
The strict inequality follows from C-k-2=k²-2k-2 and (r+1)(Q_N-1)<=(k+3)(k-3)/2.

For k>=9 in the full case, shift up to Q_F. The balanced lower bound after shifting is at least C-k. Also (Q_F+1)^2>r, because Q_F>=3 and r<=2Q_F+6. This contradicts nondecomposability.

For k>=7 in the near-full case, choose the label w with Q_N copies and use the orientation in Section 2. Every shifted score is at least C-k for q<=Q_N. Since Q_N>=3 and r-1<=2Q_N+3, the triangular count (Q_N+1)(Q_N+2)/2>r-1. This proves the near-full case.

## 4. Full pool for k=5,6,7,8

Here F>=Q_N>=2. For k=7,8 the balanced orientation permits Q_F=2, and the nondecomposability lower count is 9. If k=7, then r=9; a single initial score below C-1 reduces the upper count to 8, giving a contradiction. If no score is below C-1, use Q_N=3 instead. For k=8, r=10; two initial scores below C-1 likewise suffice for the contradiction with Q_F=2. If at most one initial score is below C-1, we can shift up to 3 after the following possible correction. The only offending value is s_v=C-6, one less than C-k+3=C-5. Its internal indegree is at least 5, since its total degree is at least C-1. Reverse an incoming internal edge from another core vertex, which has score at least C-1. This raises v to C-5 while the donor stays at least C-2. Now the full tool applies with Q=3, and 16>r.

For k=5,6, Q_F=1, the balanced lower bound is C-k+1, so q=0,1 are admissible. If these do not yield a solution, B(0)+B(1)>=1+3=4. These bad sets are disjoint, hence at most r-4=k-2 vertices have initial score below C-1; call this low-score set T. To use q=2, we need every initial score at least C-k+2. Only vertices P with score exactly C-k+1 need to gain one, and P is contained in T. Each p in P has internal indegree at least k-2, so it has at least one incoming neighbour outside T. We can choose one such incoming edge per p, with each donor outside T used at most k-3 times. Indeed the capacitated Hall condition is automatic for subsets of P of size at most k-3; the only larger possible size is k-2, when that subset is all of P=T. For t=k-2 vertices the total incoming degree is at least t², with at most t(t-1)/2 contributed internally. Thus there are at least t(t+1)/2>t incoming edges from outside T, so there are at least two outside donors, giving capacity 2(k-3)>=t. Hall with each donor replaced by k-3 copies now gives the choices.

Reverse these selected edges. Each p gains one; every donor started at least C-1 and remains at least C-1-(k-3)=C-k+2. All other scores already meet the new floor. The full tool with Q=2 gives the contradiction 9>r (r=7,8 respectively).

## 5. Near-full pool for k=5,6

Now F<Q_N=2. Choose a homogeneous near-full pool of two copies and a balanced orientation with its omitted vertex w made legal as in Section 2. If q=0,1,2 do not give a solution, then at least 1+2+3=6 distinct vertices other than w hit C-1. This uses the fact that the bad sets at distinct shifts are disjoint.

For k=6, r=8. At most one of the seven other vertices has initial score below C-1. The homogeneous pool can actually be chosen of size at least 3, since M-F>=22-1=21>2r. Use such a label from the outset. The initial lower bound at shifted vertices is C-4. If a vertex of score C-4 exists, it is the sole low-score vertex outside w, and has internal indegree at least 4. Reverse an incoming edge from a neighbour other than w (every such donor has score at least C-1). The vertex rises to C-3 and the donor stays at least C-2. Otherwise all initial scores at shifted vertices were already at least C-3. Consequently Q=3 is admissible and the near-full tool contradicts nondecomposability, as 10>7.

For k=5, r=7. All six shifted vertices hit C-1 exactly once at q=0,1,2, with bad-set sizes exactly 1,2,3. Their initial scores are therefore in {C-1,C,C+1}. Activate a third full or near-full vertex (any unused one of the M>=13 vertices). If it also misses w, then all six shifted scores are in [C-4,C-2] and w is unchanged. Otherwise the only possible bad vertices are w and the omitted vertex of this third source, if it is near-full and that vertex was bad at q=2. All other shifted vertices lose one more and are legal. The score at w was at least C-3 before activation and is still at least C-4, so there is no lower-gap problem. Repair a bad w by omitting the third source's edge to w; repair a bad omitted vertex of the third near-full source by omitting one of the first two sources' edges to it. If the third source is full, it must omit at least one edge: use its edge to w if w is bad; if no bad vertex remains, use its edge to the unique vertex that was bad at q=0, now scoring C-4 (and then C-3). These operations give legal outdegrees at all three sources and throughout H.

This finishes every k>=5. No step requires enumerating graphs or invoking a new external theorem beyond Hall and Euler orientations. The remaining small parameters k=3,4 are not asserted solved here; the general unrestricted degree-sum problem is still open.
