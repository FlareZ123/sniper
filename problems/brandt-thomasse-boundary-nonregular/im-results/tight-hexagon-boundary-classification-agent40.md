# The entire tight-hexagon branch at the one-third degree boundary

Agent 40; 2026-12-02. Structural theorem, with proof below. This complements the [exact D3-not-D4 classification](complete-d4-only-boundary-classification-agent40.md) and [sharp nonregular counterexamples](sharp-degree-counterexample-agent40.md). It is a new candidate structural refinement, not a separately claimed verified original-problem solution. Independent review and priority assessment are pending.

## 1. Statement

Let G be a finite maximal triangle-free simple graph of order n with minimum degree at least n/3. Write D_m for the LPR property that every sequence of 3m vertices has some vertex adjacent to at least m+1 sequence positions (counting multiplicities).

The following gives a necessary-and-sufficient construction of **every graph in this degree class failing D2**, with no global maximality or degree tests left to impose.

Choose positive integers a_0,a_1,a_2 and an integer c such that b_i=a_i+c>0 for i=0,1,2. Set A=a_0+a_1+a_2 and r=A+c. Take nine disjoint independent parts:
- S_0,...,S_5, with |S_i|=a_(i mod 3); designate s_i in S_i.
- X_0,X_1,X_2, with |X_i|=b_i.

Indices of S are modulo 6, and indices of X are modulo 3.

Join every pair of consecutive S parts completely. Apart from those six complete joins, all possible edges occur in four separate tripartite blocks:
- T_i on (S_i,S_(i+3),X_i), for i=0,1,2;
- T_* on (X_0,X_1,X_2).

Each block must be triangle-free, and **cross-saturated**: for any absent edge between distinct parts of that block, some vertex of its third part is adjacent to both endpoints. Within T_i the designated s_i and s_(i+3) are complete to X_i and anticomplete to the opposite S part. Impose only these numerical local inequalities:
- each u in S_i or S_(i+3) has degree within T_i at least b_i;
- each x in X_i has degree within T_i plus degree within T_* at least r.

Take no further edges. The resulting graph has n=3r, minimum degree at least r, is maximal triangle-free, and has the tight induced hexagon s_0...s_5s_0: every vertex has exactly two neighbors on this hexagon. Conversely, every G as above failing D2 admits this construction, for any choice of its tight hexagon.

Thus the arbitrary-order branch is parameterized by three opposite-equal side sizes, a single common offset, and four local tripartite graphs coupled only by the explicit degree inequalities on shared X vertices. The blocks have disjoint edge sets and there are no additional cross-block saturation or triangle tests.

## 2. Equality forces a tight hexagon

If x_1,...,x_6 is a D2 failure, every vertex sees at most two sequence positions. Counting incidences yields
sum_j d(x_j) >= 6n/3=2n, while the sum over all vertices of their sequence-neighbor counts is <=2n. Therefore equality holds throughout: each position vertex has degree n/3, and each graph vertex sees exactly two positions. In particular n=3r.

The graph on six sequence positions, with edges inherited from G, is simple, triangle-free, and 2-regular. It is consequently C6. No two positions can represent the same original vertex, because this would give identical open neighborhoods on the position graph, whereas C6 has no false twins. We may therefore write the positions in cyclic order as the distinct s_0,...,s_5.

Conversely, a tight hexagon is itself a six-position D2 failure.

## 3. Nine trace classes and all allowed interactions

For each vertex v let T(v) be its pair of neighbors among the designated s_i. Triangle-freeness means this pair is independent in C6. There are exactly nine such pairs:
- N_C(s_i)={s_(i-1),s_(i+1)}, giving S_i;
- {s_i,s_(i+3)}, giving X_i for i=0,1,2.

Every S_i contains s_i. Every X_i is nonempty because the opposite nonadjacent s_i,s_(i+3) have a common neighbor by maximality. All vertices in intersecting trace classes are anticomplete, including within a single class, because they share a designated neighbor.

Consider two disjoint trace pairs P,Q. Any common neighbor of representatives must have trace disjoint from both P and Q (otherwise there is a triangle). Since traces have size two, its only possible trace is the complement of P union Q in the six positions. If this complement is not independent in C6, the two vertices must be adjacent by maximality.

A direct enumeration of the nine pairs gives:
- the disjoint pair types S_i,S_(i+1) have nonindependent complement, and hence are completely joined;
- the triples of pairwise disjoint independent pairs are exactly the four triples (S_i,S_(i+3),X_i) and (X_0,X_1,X_2);
- each remaining disjoint pair lies in exactly one of those triples.

For clarity, S_i is disjoint from S_(i-1), S_(i+1), S_(i+3), and X_(i mod 3), and from no other type. X_i is disjoint from S_i,S_(i+3) and the other two X types, and no other type. This verifies the enumeration without relying on search.

Every triangle would therefore occur in one of the four tripartite blocks; every missing edge between distinct disjoint trace types must be in such a block, with any common neighbor in its third part. The four blocks are necessarily triangle-free and cross-saturated. The prescribed adjacencies of s_i within its block follow from the definition of trace: all X_i vertices contain s_i in their trace, whereas vertices of S_(i+3) do not.

## 4. Exact sizes and degrees

Initially write alpha_i=|S_i| and beta_i=|X_i|. Since all designated vertices have degree r,

alpha_(i-1)+alpha_(i+1)+beta_(i mod 3)=r.

Subtracting equations for opposite vertices and putting d_i=alpha_i-alpha_(i+3) for i=0,1,2 gives d_1-d_2=0, d_0+d_2=0 and d_1-d_0=0. Thus all d_i vanish. With a_i=alpha_i=alpha_(i+3), we get beta_i=r-A+a_i=a_i+c. Positivity gives precisely the parameters in Section 1. Conversely those parameters give n=2A+sum b_i=3(A+c)=3r.

Every vertex of S_i has r-b_(i mod 3) neighbors in the two consecutive S parts, plus its neighbors in the corresponding T block. Hence minimum degree r is exactly the first local inequality. Every vertex of X_i has all its neighbors within T_i and T_*, giving exactly the second inequality. Designated s_i have internal degree b_i, so their total degree is r.

An additional useful simplification: if b_i>2(a_i-1), then the T_i block is forced to be complete between X_i and both S parts and empty between the two S parts. Indeed an edge uv joining opposite S parts would have endpoints with at least 2b_i combined internal degree. Their combined opposite-S degree is at most 2(a_i-1) because neither endpoint can see the opposite designated vertex. Their X-neighborhoods are disjoint by triangle-freeness, contributing at most b_i. This implies b_i<=2(a_i-1), contradiction. When no opposite-S edges exist, cross-saturation forces every S-X edge.

## 5. Sufficiency

Construct the graph as in Section 1. The designated vertices form exactly an induced C6, and the imposed adjacencies make the two designated neighbors of every vertex precisely its declared trace.

A triangle would require three pairwise disjoint traces. The enumeration in Section 3 puts it in one of the four blocks, contrary to its local triangle-free condition. All absent edges are saturated:
- intersecting traces share a designated neighbor;
- the non-independent-complement pairs are joined completely;
- a disjoint pair with independent complement lies in its unique cross-saturated block, and has a common neighbor there.

So G is maximal triangle-free. The local inequalities give minimum degree at least r=n/3. The displayed hexagon is tight, establishing D2 failure.

Every such graph contains an induced copy of the nine-vertex Q5.4 witness H9: among the three nonempty X parts, there must exist a missing cross edge (else a triangle), which by cross-saturation has a common neighbor in the third X part. Select these three vertices and the designated cycle. Their X-induced graph is precisely a two-edge path, and their cycle traces are the three opposite pairs. Permuting the opposite pairs by a hexagon symmetry identifies the induced graph with H9. This does **not** assert that merely containing H9 forces failure; the tightness condition is essential.

## 6. Combined complete boundary trichotomy

For every finite maximal triangle-free G with delta(G)>=n/3:
1. If D4 holds, LPR Theorem 1.2 classifies G as an Andrasfai or Vega blow-up (with the stated degree condition).
2. If D2 fails, G is exactly a graph of the nine-part construction above.
3. If D2 holds but D4 fails, G is exactly a regular blow-up of the single 16-vertex core in the [complete exceptional classification](complete-d4-only-boundary-classification-agent40.md). All degrees are n/3, n=3r with r divisible by 4 and r>=8, with the explicit two-group weight family there.

Indeed a failed m-position test at this degree boundary yields an m-regular triangle-free position graph on 3m vertices. For odd m the sum 3m^2 is odd, impossible. Thus D2 implies D3 here, and the third case is precisely the previously exhausted D3-not-D4 branch. Cases are disjoint and exhaustive. For n not divisible by three, the strict minimum-degree inequality already implies all D_m by counting.

In particular the nonregular version of Q5.4 has the exact obstruction and local construction of Sections 1–5, without the regular exceptional branch. The first and third cases have no tight hexagon.

## 7. A four-color consequence, independently reproving the known boundary theorem

The following is a consequence of the classification, **not an open-problem claim**: the four-colorability of triangle-free graphs with minimum degree at least n/3 was already proved by Jiaao Li and Xinyuan Li, arXiv:2609.24097 (2026). Our decomposition supplies a different structural route to that conclusion.

For the tight-hexagon branch, color a trace pair by the smallest designated index it contains from {0,1,2}, if any, and otherwise by a fourth color. Adjacent vertices have disjoint traces, so cannot have equal first-three color. Two pairs lying wholly in {3,4,5} must intersect, so their vertices cannot be adjacent either. This colors all nine classes with four colors, independently of the block choices.

For the exceptional core use its vertex indexing and adjacency masks in [the core proof](regular-d4-only-boundary-agent40.md). A four-color assignment in that order is

0,1,1,1,1,0,2,0,2,2,0,3,1,2,1,0.

Every mask has zero intersection with its own color class (directly checkable from the 16 masks). All blow-ups inherit this coloring.

Andrasfai graphs are 3-colorable, and Vega graphs 4-colorable; alternatively use the [ordered Vega construction](../../brandt-thomasse-infinite-local/im-results/ordered-vega-classification-agent40.md): give inner color i color i, all A_i color 3, B_0 color 1, B_1 and B_2 color 0, X color 2 and Y color 3. These assignments respect all shell edges. The ordered Andrasfai representation has its three inner colors.

The three cases therefore give a four-coloring. An arbitrary triangle-free graph at this minimum-degree threshold can be extended on the same vertices to a maximal triangle-free graph without decreasing degrees, and inherits a coloring. Again the known theorem is credited, not counted as a new solution; the full structural classification is the substantive contribution.
