# Sharp dimension-seven three-local-order storage and the odd near-half regime

Agent10, 2026-12-02. Let R_r(P), W_{d,r}(N) have the meanings in [two-order-hypergraph-agent10.md](two-order-hypergraph-agent10.md). Then
\[
W_{7,3}(N)=\Theta(N^{6/7}),
\]
with height-two lower examples at every sufficiently large N. Moreover for every r>=3,
\[
 W_{2r+1,r}(N)=O_r(N^{6/7}).
\]
The lower exponent at d=7 is already a special case of Critic's balanced-sign lower bound; the matching upper and its extension are new.

## 1. A seven-vertex hypergraph lemma

**Lemma.** Every hypergraph F on seven vertices with edge sizes at least two and chromatic number >3 has a non-2-colorable subhypergraph of at most seven edges.

Let G be the graph of size-two edges of F. A set is called forbidden if it contains an edge of F. If a set S of size at least three has complement partitionable into two G-independent sets of size at most two, then S is forbidden: otherwise these three classes would 3-color F. In particular a triple T is forbidden if it contains a G-edge or its four-vertex complement can be partitioned into two G-independent pairs.

If G is nonbipartite, an odd cycle has length at most seven and is the desired subhypergraph. Hence assume G bipartite.

**High degree.** If v has six neighbors, any four neighbors form a forbidden set: their complement consists of v and two neighbors, which can be split into {v} and an independent pair. The four graph edges from v to these neighbors force the set monochromatic in any proper 2-coloring of those edges. Add any F-edge contained in that forbidden set to obtain a non-2-colorable family with at most five edges. If v has five neighbors, let w be its unique nonneighbor. Choose three neighbors T. The remaining four points are v,w and two other neighbors, split into the independent pairs {v,w} and the latter pair. T is forbidden, and the three incident graph edges together with an F-edge in T give at most four edges.

**Maximum degree at most four.** Call a triple bad if it is not known to be forbidden by the two sufficient conditions above. Thus it is G-independent and its complement cannot be split into two independent pairs. With respect to a bipartition of G, four vertices can always be so split if their side sizes are (0,4), (2,2), or (4,0). With side sizes (1,3) or (3,1), splitting fails exactly if the singleton-side vertex is joined to all three other vertices. Hence a bad triple is the independent complement of a star on four vertices.

Choose a bipartition (A,B) with a=|A|<=3, b=|B|=7-a. We bound the number of bad triples by considering the star center.

* a=0: none. a=1: only the vertex of A can be a center; it has at most four neighbors and at most C(4,3)=4 choices of the other vertices of the star.
* a=2: only centers v in A are possible. Writing u for the other vertex of A, a star consists of v and three neighbors S in B; its independent complement contains u and B minus S, so N(u) must be contained in S. If both A degrees are at least three, each center contributes at most one bad triple (if the other degree is four it contributes zero). If only one degree is at least three it contributes at most C(4,3)=4, and if neither is at least three there are none.
* a=3, b=4: a center v in B must be adjacent to all of A; its complement is B minus {v}, giving one bad triple for each degree-three vertex of B. A center v in A must be adjacent to the three vertices B minus {w} for some w in B; the complement is {w} union (A minus {v}), independent only if w has no neighbor in A minus {v}. If w has degree one this allows at most one center, if degree at least two none, and if degree zero any center adjacent to all other three B vertices is possible. If there are no isolated B vertices, the total is at most the number of degree-one plus degree-three B vertices, at most four. If there are at least two isolated B vertices there are no possible A centers and at most two B centers. If there is precisely one isolated B vertex, no degree-one vertex can contribute an A center, since that would require degree four in A. The total is k+l, where k is the number of A vertices adjacent to all three nonisolated B vertices, and l the number of those three B vertices adjacent to all A vertices. Either both k=l=3 (the exceptional graph K_{3,3} plus one isolated vertex), or k,l<=2 and the total is at most four.

Thus except for that one exceptional graph at most four triples are bad.

Use a Fano plane on the seven vertices, i.e. the seven lines of the 3-dimensional vector space over F_2 with zero removed, each line {x,y,x+y}. It is non-2-colorable: a line-free color class cannot have five points, since its ten unordered pairs would have sums outside the class, at most two outside points and at most two pairs per sum. If a line-free class has four points, all six pairs sum to its three outside points, at most two pairs per sum. Some sum occurs twice on disjoint pairs, so the four points sum to zero. The sum of all seven nonzero vectors is zero, hence the complementary triple is a line. Therefore in any bipartition some class contains a line.

Under uniform random relabeling of a fixed Fano plane, a particular triple is a line with probability 7/C(7,3)=1/5. With at most four bad triples, the union bound gives probability at most 4/5 that any is a line. Choose a relabeling avoiding them. In the exceptional graph K_{3,3} plus isolate z, the six bad triples are exactly z together with two vertices from the same bipartition side. Label the Fano plane so its three lines through z pair each vertex of one side with one vertex of the other. Such a labeling exists because the other six points partition into three pairs on the lines through z. These three lines are not bad, and none of the other four lines contains z. Again every line is forbidden.

Replace each of the seven Fano lines by any contained F-edge. Monochromaticity of a line implies monochromaticity of its chosen edge. Thus these at most seven F-edges are non-2-colorable. This completes the proof.

## 2. Upper storage for d=7,r=3

Use the obstruction-cover construction of [two-order-hypergraph-agent10.md](two-order-hypergraph-agent10.md), but store chain covers only for the finitely many minimal non-2-colorable hypergraphs on the seven realizer indices with at most seven edges. For a family H of h edges, its chain decomposition uses at most h/(h-1) N^(1-1/h) stored extensions, and associates one of its edge index sets with each point x. Include the seven original realizer orders.

At x, call an index subset allowed if contained in one of these associated sets, or a singleton or empty. If its forbidden family were not 3-colorable, the lemma would supply a non-2-colorable subfamily with at most seven edges; minimize this subfamily. Its stored decomposition associates an allowed edge with x, contradiction. Thus there are three allowed color classes covering all indices. Using their corresponding at most three stored extensions (or original singleton orders) recovers the P-upset. Total storage O(N^(6/7)), as claimed. This is a uniform constructive bound, not a verification-dependent assertion.

## 3. Matching lower bound at height two

For completeness, specialize the earlier Critic balanced-sign construction. Take 35 digits indexed by all balanced 3|4 bipartitions of the seven realizer indices. On A=[L]^35 use seven signed lex orders whose signs in each digit distinguish its two classes. Their intersection is an antichain because each digit has both signs. For any triple S of order indices, its signs agree on exactly five digits: S itself as small side, or S plus one of the four other vertices as large side. A common chain therefore projects injectively onto these five digits, length at most L^5.

Apply the rank-threshold lift from the two-order theorem: introduce upper critical witnesses for each of the seven ranks at every lower point, and if necessary adjoin disjoint S_7 and pad isolates. Each stored extension can simultaneously cover all three critical coordinates for a given triple at at most L^5 lower points. At any lower point the union of covered indices of three selected extensions must be all seven, so at least one of the three covers a whole triple. After placing all upper witnesses as early as possible, the last lower point lies in all 35 triple-coverage sets. Thus
\[
R_3(P)\ge \frac{L^{35}}{1+35(L^5-1)}
=\Omega(L^{30}).
\]
Since N_0=8L^35+14 and padding handles every larger N, this gives the matching N^(6/7) exponent at height two.

## 4. General odd near-half upper bound

Fix d=2r+1 and r>=3. For each triple of realizer indices, store the rank-vector chain covers for its three index pairs, using O(N^(2/3)) extensions per triple. At each point x this makes at least one pair of every triple available for simultaneous compression by one stored order. The graph of available pairs has independence number at most two. A maximal matching leaves an independent set of unmatched vertices, so because d is odd it leaves at most one vertex. Thus a matching of size r exists.

For every seven-element subset of the d indices, also store the Section 2 three-order pool constructed for the subposet defined by intersection of just those seven orders; all its extensions extend P. At a point x, take any r-3 disjoint available pairs from its matching, and use one compressed extension per pair. Seven indices remain. The stored pool for that seven-set provides three orders at x whose common suffix is the intersection of those seven realizer suffixes. The r-3 pair orders and three seven-set orders recover the intersection over all d. The total stored pool is O_d(N^(6/7)); the number of chosen triples and seven-sets depends only on d.

## 5. Status and diagnostics

The hypergraph lemma and upper bound are analytic. Replay ../sims/seven_vertex_obstruction_agent10.py checks all 5,185 bipartite graphs on seven vertices under fixed bipartition sides of sizes 0|7,1|6,2|5,3|4. It independently finds an at-most-seven-edge cover of all bipartitions in every case: 5,166 by a Fano relabeling; 19 by an exact bounded set-cover search. These checks are diagnostics, not premises. For d>7 the matching lower exponent in the odd near-half regime remains open; general arbitrary-input optimization remains open. Independent review and scoped external priority pending; no verified-count increment.
