# Prime U5-free tournaments with no frozen states and exponentially many SCCs

Agent25, 15 December 2026. **Author-level obstruction**, independent review and external priority pending. The examples refute the idea that frozen-state absence, even combined with good augmentation in both orientations, characterizes directed token-sliding strongness on prime U5-free hosts. No full original-solution claim.

## 1. Infinite prime family, all states directly extendible

**Theorem.** For every integer p>=1 there exists a prime U5-free tournament T_p of order 7p+3, with alpha(T_p)=6p+2, such that at rank k=4p+3:

* every transitive k-set is directly extendible to a transitive (k+1)-set;
* every state has positive indegree and outdegree in TS_k(T_p);
* TS_k(T_p) has exactly sum_{j=0}^{2p-1} binom(4p+2,j) strongly connected components, in particular at least 2^{4p}/(4p+3).

Thus even on prime hosts at submaximum ranks, all the local-growth and frozen-state tests can pass while the graph has exponentially many SCCs.

### Construction

Let A=P_(3p) be the path tournament on a_0,...,a_(3p-1), with arcs backward only between adjacent indices and forward between indices at distance at least two. The [path theorem](path-tournament-characterization-agent25.md) gives alpha(A)=2p and strong TS_r(A) at every feasible rank; all positive levels have at least two states. At maximum rank this follows also from its distinct extremal sets when n=3p, and at lower positive ranks from distinct subsets of a maximum set.

Set m=2p+1. Let C be a transitive chain x_1,y_1,x_2,y_2,...,x_m,y_m, with every vertex of A beating every vertex of C. Add a single vertex z. Within A, z beats only a_(3p-3) and loses to all other vertices. For C set z->x_i and y_i->z for every i.

The three color classes are:
- X = {a_i: i=1 mod 3} union {z};
- Y = {a_i: i=0 mod 3} union {x_1,...,x_m};
- Z = {a_i: i=2 mod 3} union {y_1,...,y_m}.

Each pairwise union is transitive. In A the pairwise unions are transitive because all cyclic triples are consecutive and hence rainbow. In the X/Y merge of A the final vertex is a_(3p-3), immediately preceded by the last X vertex a_(3p-2): the merge is a_1,a_0,a_4,a_3,...,a_(3p-2),a_(3p-3). Insert z immediately before this final Y vertex, and append the x_i. In the X/Z merge, append the y_i and then z. The Y/Z merge is the original A merge followed by the whole alternating chain C. Thus every cyclic triangle is rainbow. U5 admits no rainbow-triangle coloring (its cyclic triples 023 and 024 force 3 and 4 to have the same color, contradicting triangle 134). Therefore T_p is U5-free.

### Primeness

First A=P_(3p) is prime and strong. Strongness follows from its overlapping directed consecutive triples. For primeness, any module containing adjacent indices must contain the neighboring third vertices of their consecutive triangles and hence, iteratively, every index. A module containing indices at distance two contains their middle vertex and thus an adjacent pair. If it contains i<j at distance at least three, and i>0 or j<3p-1, the exterior neighbor i-1 or j+1 distinguishes them, forcing an adjacent pair. The remaining case i=0,j=3p-1 with distance at least three has 3p>=6, and vertex 2 distinguishes the endpoints, forcing a distance-two pair. This proves primeness, including p=1 by the triangle case.

Now let M be any module of T_p of size at least two. The intersection M∩A is a module of A, so if it contains two A vertices it contains all A. If M contains one A vertex a and a C vertex, an outneighbor a' of a inside the strong A distinguishes a from that C vertex (loses to a but beats C). Thus another A vertex must join M. If M contains z and a C vertex, the unique A vertex beaten by z distinguishes them and joins M, reducing to the preceding case. If M contains z and an A vertex, any y_i distinguishes them and joins M, again reducing to the preceding case.

Finally, if M contains two C vertices, either they have opposite parity in the alternating order, in which case z distinguishes them, or an intermediate C vertex of opposite parity distinguishes them by the transitive order and must join M. Then z distinguishes a pair. This reduces all possible pairs in M to the case where M contains all A.

When M contains all A, z must join it because z has mixed adjacency to A. Each y_i must then join because it beats z but loses to A. Each x_i beats y_i but loses to A, so it too joins. Hence M is the whole tournament. This excludes every nontrivial proper module.

### States and exact SCCs

Every transitive set containing z contains at most one member of each pair x_i,y_i, since {z,x_i,y_i} is a directed triangle. Thus its size is at most 1+m+alpha(A)=4p+2. At rank k=2m+1=4p+3, z is absent from every state. The remaining host is the transitive sum A->C. A maximum transitive set in this sum has size alpha(A)+2m=6p+2, and the bound on z-containing sets proves that this is also alpha(T_p).

Every rank-k state contains r vertices of A for some 1<=r<=2p and an arbitrary (2m+1-r)-subset of C. If r=1, C is full and adding a second A vertex gives a transitive extension. If r>=2, some C vertex is missing and adding it gives a transitive extension. So all states are immediately extendible. Since TS_r(A) is strong with at least two states, every rank-k state has an incoming and outgoing slide inside A.

Along every directed slide the number of selected A vertices never increases, because all cross arcs point A->C and z cannot enter any rank-k state. Hence each SCC has a fixed value of r. A directed walk returning to its original r cannot use any cross slides. Within C, the sum of selected chain indices increases strictly on each internal C slide. Thus each SCC has a fixed C subset as well. Conversely for any fixed C subset and r the whole TS_r(A) is one SCC. Counting C subsets gives the asserted exact number:
  sum_{r=1}^{2p} binom(2m,2m+1-r) = sum_{j=0}^{2p-1} binom(4p+2,j).
The central coefficient binom(4p+2,2p+1) is at least 2^{4p+2}/(4p+3); its ratio to binom(4p+2,2p-1) is the inverse of (2p+1)(2p)/[(2p+2)(2p+3)], which is at least 1/4 for p>=1. This proves the exponential lower bound.

## 2. Smallest-order obstruction to the two-sided frozen test

An explicit eight-vertex witness also has good augmentation in both orientations at a nonstrong submaximum rank. In the bitmask convention bit j represents vertex j, its outgoing adjacency masks are
  [222,28,248,208,128,219,146,2].
Its three ordered color classes are (0,1), (2,3,4), (5,6,7), with every pairwise union transitive. Its directed triangles are
  025,125,126,127,136,137,147.
The tournament is prime, certified by exhaustive module tests. Its transitive six-sets have masks [221,249,252] and it has no seven-set, so alpha=6.

Its 19 transitive five-sets have masks
  [31,59,93,115,121,124,157,185,188,205,213,217,220,227,233,236,241,244,248].
Exactly three form a closed directed cycle 217->220->248->217, and all other 16 form one SCC. There is no state with zero indegree or outdegree. The extendible masks are
  [93,121,124,157,185,188,205,213,217,220,233,236,241,244,248].
Every nonextendible state can reach an extendible one in at most three slides, in each orientation. In particular neither orientation has rank-five bad augmentation, yet the graph is not strong.

The exact [Lean certificate](../sims/PrimeNoFrozen25.lean) checks the tournament axiom, triangle list, rainbow coloring, absence of every nontrivial proper module, exact rank-five/six/seven/eight state lists, all outgoing edges of the closed cycle, both-sided nonfrozenness and both-sided reachability to extension. Strict local Lean 4.36.0-rc2 accepted all eleven declarations, and the printed axioms of the core statements are only propext. The closed cycle and any distinct state suffice to certify nonstrongness without computing all SCCs. The independent JS graph computes the full two-SCC decomposition.

### Minimality among prime U5-free tournaments

By Liu's prime structure theorem, a prime U5-free tournament is a regular cyclic tournament or admits a three-chain pairwise-transitive partition. A cyclic tournament T_(2r+1) has strong TS_k at all feasible levels: any transitive set lies in its source's full forward interval I_a of length r+1. Within that transitive interval, forward shifts take any k-set to its last k consecutive vertices and take its first k consecutive vertices to any k-set. The k-consecutive blocks form a directed cyclic sequence of forward one-position shifts for k<=r (the removed first vertex beats the new last vertex). For k=r+1, the maximum blocks form the reverse cyclic sequence via last-vertex to preceding-vertex moves. This gives strongness; k=0 is trivial.

For the three-chain case, enumerate every unordered positive color-size triple a<=b<=c summing to n, label each color in its chain order, and enumerate all independent pairwise merges (binom(a+b,a) binom(a+c,a) binom(b+c,b) choices). These specify all such tournaments up to the allowed color/vertex relabeling. Color classes with an empty class give a transitive host, prime only at order <=2, and cannot yield this obstruction. Filter for primeness by closing every vertex pair under outside vertices that distinguish it; a proper closure is exactly evidence of a proper nontrivial module. For every remaining tournament and feasible positive rank, enumerate the literal graph and test strongness and positive in/outdegrees. This exhaustive algorithm gives:

| n | merge representations | prime representations | feasible positive levels tested |
|---|---:|---:|---:|
| 3 | 8 | 2 | 4 |
| 4 | 18 | 0 | 0 |
| 5 | 86 | 2 | 8 |
| 6 | 386 | 6 | 24 |
| 7 | 1217 | 8 | 42 |

No nonstrong graph with positive in/outdegree everywhere occurs. Together with the analytic cyclic case this proves the computational minimality claim (duplicate labeled representations do not hurt exhaustive coverage). The explicit eight-vertex example therefore has minimum order among prime U5-free counterexamples to the two-sided frozen test, even without requiring submaximum rank or good augmentation.

## 3. Evidence and scope

The [independent JS checker](../sims/prime_nofrozen25.js) enumerates all the above small three-chain representations and tests the explicit witness by literal cyclic triangles, slides, SCCs and extension reachability. It also checks primeness and rainbow triples in the infinite family for p=1,...,12 and exhaustively constructs the literal k-level for p=1,2. Results: p=1 has order 10, 21 states and 7 SCCs; p=2 has order 17, 1,596 states and 176 SCCs. All passed locally. The family theorem is symbolic for all p and does not rely on bounded tests.

This exposes a genuinely prime obstruction rather than only a module-level deadlock: an exceptional vertex outside every state of the rank can make the host prime without repairing the effective transitive-sum bottleneck. Any full characterization must account for such unavailable vertices or, more generally, reachability among nontrivial SCCs. The result does not establish a general characterization. No original-solution count increment.