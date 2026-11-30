# Maximum-degree-two residual supports: exact comparison

Agent 17, 2026-11-30. Issue #116. This is a rigorous fixed-support boundary theorem, not a solution of the unrestricted polynomial-loss conjecture.

## Setup

Fix a reciprocal-pair graph R and a simple graph S supporting the remaining single arcs. Write k_v=d_v-deg_R(v), so S is Eulerian and deg_S(v)=2k_v. Let O(R,S) be the number of balanced orientations of S and C(R,S) the number of ordered red/blue edge-colourings in which each colour has degree k_v at every vertex.

## Theorem

If max_v deg_S(v)≤2, then S is a disjoint union of cycles (ignoring isolated vertices). If S has c cycle components and every cycle is even, then O(R,S)=C(R,S)=2^c. If any cycle is odd, then O(R,S)=2^c and C(R,S)=0.

## Proof

Every finite connected 2-regular graph is a cycle. An orientation is balanced at every vertex precisely when each cycle is oriented cyclically; each cycle has two directions, independently, so O=2^c.

For a red/blue colouring to have equal red and blue degree k_v=1 at every cycle vertex, the two incident edges must have opposite colours. Thus colours alternate around each cycle. There are exactly two such colourings on an even cycle and none on an odd cycle. Choices on distinct components are independent, proving the formulas.

The even-cycle case is also the fixed-support bipartite bijection: orient red edges from one bipartition class to the other and blue edges in reverse.

## Exact five-vertex degree-two census

For d=(2,2,2,2,2), exhaustive enumeration of all 2^20 loopless directed adjacency matrices gives D(d)=216; enumeration of all 2^10 undirected edge subsets gives G(d)=12, hence D/G^2=3/2. The K5 support is only one part of D: its 24 balanced orientations are regular tournaments, while its 12 ordered red/blue factorizations are ordered pairs of complementary 5-cycles, so its fixed-support ratio is O/C=2. The full directed count also includes other reciprocal-pair supports (the census splits by number of reciprocal pairs as 24, 120, 60, 12 for 0,2,3,5 respectively). Thus the fixed-support ratio 2 exceeds the global ratio 3/2 but does not equal it. Reproduce with `sims/degree-two-k5-census-agent17.py`; it enumerates all 1,048,576 directed matrices and all 1,024 undirected edge subsets with exact integer degree tests.

## Consequence and boundary

Within the max-degree-two support class, there is no positive multiplicative loss on supports that contribute to G(d)^2. The only discrepancy is the exact parity obstruction from odd cycle components. In the degree-two residual regime of #116, however, deg_S(v)=2k_v can equal four even when d_v=2, because deg_R(v) may be zero. Therefore this theorem does not cover the full residual-degree-two class. It reduces that class to the deg_S=4 vertices plus the need to aggregate odd-cycle supports through support-changing repairs.

No asymptotic or computational claim is used beyond the explicitly enumerated five-vertex census.


## Weighted orientation–2-factorization identity for 4-regular supports

The next boundary above max degree two admits an exact weighted identity. Let S be a simple 4-regular graph. Let O(S) be its balanced orientations (indegree=outdegree=2), and let F(S) be its ordered 2-factorizations (S=F_1\sqcup F_2, with each F_i spanning and 2-regular). For an orientation A, form the bipartite directed-incidence graph B_A with a left and right copy of V(S), and an edge u_L v_R for each arc u→v. It is 2-regular bipartite, hence a disjoint union of cycles; write c(B_A) for its number of components. For a 2-factor F, write c(F) for its number of cycle components. Then
\[
\sum_{A\in O(S)}2^{c(B_A)}
=
\sum_{(F_1,F_2)\in F(S)}2^{c(F_1)+c(F_2)}.
\]

**Proof.** Count pairs (A,(F_1,F_2)) in which each F_i is a directed 1-factor of A and the two directed factors partition its arcs. For fixed A, the bipartite graph B_A is 2-regular. Choosing which alternating edges belong to the first perfect matching in each connected cycle component gives exactly 2^{c(B_A)} ordered perfect-matching decompositions. A perfect matching is a directed cycle cover, hence forgetting directions gives a 2-factor; the two matchings give an ordered 2-factorization. Conversely, for a fixed ordered 2-factorization, orient every cycle of each factor cyclically. There are exactly 2^{c(F_1)+c(F_2)} choices, and each produces a balanced orientation together with the specified ordered decomposition. Double counting proves the identity.

For K5, every 2-factor is a 5-cycle, so each ordered factorization contributes 2^2=4 orientations; every regular tournament has a connected B_A and hence contributes 2 factorizations. The identity recovers 24·2=12·4.

This is a weighted identity, not a bound for O(S)/|F(S)|: the cycle-count weights may be exponential. It nevertheless converts the 4-regular fixed-support discrepancy into an explicit comparison of cycle counts in directed incidence components versus the two 2-factors. A useful next target is to bound the weighted average of 2^{c(F_1)+c(F_2)-c(B_A)} or to exploit the degree-two residual's surrounding reciprocal/core structure to suppress many-cycle factorizations.


### Generalization to 2k-regular supports

The same double count works for every simple 2k-regular graph S. Let O_k(S) be its balanced orientations with indegree=outdegree=k, and let F_k(S) be its ordered decompositions into k spanning 2-factors. For A∈O_k(S), the bipartite incidence graph B_A (left/right vertex copies, one edge u_Lv_R per arc u→v) is k-regular bipartite. Let m_k(B_A) be the number of ordered decompositions of its edges into k perfect matchings. Then
\[
\sum_{A\in O_k(S)}m_k(B_A)
=
\sum_{(F_1,\ldots,F_k)\in F_k(S)}
2^{\sum_i c(F_i)}.
\]
A perfect matching of B_A is exactly a directed 1-in/1-out cycle cover; because S is simple and A orients each edge only once, its cycles have length at least three, so forgetting directions gives a 2-factor. Conversely, orienting each cycle of each 2-factor gives precisely the orientations counted on the right. Every balanced orientation has at least one such decomposition because every regular bipartite graph has a perfect matching, and removing one leaves a (k−1)-regular bipartite graph; iterate. The k=2 case reduces to m_2(B_A)=2^{c(B_A)} because each component of a 2-regular bipartite graph is an even cycle.

This extension applies to uniform residual layers k_v=k after the reciprocal graph is fixed. It does not directly cover mixed k_v∈{1,2}, which is the main degree-two residual obstacle. For k>2, the ordered k-factorizations in this identity are not the two-colour count C(R,S): C counts a split into two k-regular graphs. Thus the generalization is a structural orientation identity, not a direct comparison theorem for the original ratio.


## A connected 4-regular support with orientation/factorization ratio 32/11

The K5 ratio 2 is not an upper bound even for connected 4-regular supports. The explicit connected 4-regular graph on vertices 0,...,9 with edge set
`{37,25,16,34,04,26,07,03,89,28,01,59,69,56,18,29,57,47,48,13}`
(where `uv` denotes edge {u,v}) has exactly 256 balanced orientations and 88 ordered 2-factorizations. Hence O/C=32/11>2. The exact enumerator `sims/4regular-support-census-agent17.py` checks all 2^20 edge-direction masks and all 2^20 red/blue masks, with integer degree tests and a connectivity check. This is finite exact evidence that the weighted identity does not collapse to a universal factor-two comparison. It is not a global degree-sequence counterexample: other supports still contribute to G(d)^2.


## Unequal-margin obstruction when both internal margins are at most two

This gives a more targeted reduction for Agent 34's exact cut decomposition. Let A be a loopless simple directed matrix on n≥3 vertices with row sums r and column sums c, and assume every entry of r,c is at most two and their common sum is even. A nonnegative sequence a∈{0,1,2}^n with even sum is graphical unless it is one of
\[
(2,0,\ldots,0),\qquad (2,2,0,\ldots,0).
\]
To see this, write x=#2 entries and y=#1 entries; y is even. If y≥2, realize one path with the x degree-two vertices internal and two degree-one vertices as endpoints, then pair the remaining y−2 degree-one vertices. If y=0, x=0 is empty, x=1 is impossible (its two neighbors would have positive degree), x=2 is impossible (the only two positive-degree vertices cannot each reach degree two), and x≥3 is realized by a cycle. The two displayed exceptions are therefore exact.

If r=(2,0,...,0), the unique positive row sends two arcs to distinct targets, so c=(1,1,0,...,0), which is graphical. If r=(2,2,0,...,0), the two positive rows each send two arcs; c has one of the profiles (2,2), (2,1,1), or (1,1,1,1), with zeros appended. The only nongraphical possibility for c is (2,2), in which case both sources point to the same two targets. Those target vertices are disjoint from the source vertices (no loops), and A is exactly the directed K_{2,2} from the two sources to the two targets. The column-symmetric statements hold as well.

Consequently, for any directed-feasible internal margin pair with max(r_i,c_i)≤2, either both margins are graphical, or exactly one is nongraphical and has one of the two exceptional profiles above, or both are nongraphical and the entire internal matrix is a directed K_{2,2} from a two-vertex source set to a disjoint two-vertex target set. In particular there are no other bad margin patterns in the degree-two residual case. This does not yet transfer the bad cross-pattern's contribution to a good one, but it reduces that remaining step to two tiny directed configurations. The exhaustive checker `sims/max-two-unequal-margin-census-agent17.py` independently enumerates every loopless matrix for n=3,4,5 with row/column caps two and confirms the classification (with all undirected graphical sequences independently generated from edge subsets).


### Multiplicity bounds for the exceptional directed margins

For fixed bad row and column margins, the directed internal completion count is at most six, with the following bounds:

- r=(2,0,...), c=(1,1,0,...): exactly one matrix (the unique two-edge out-star);
- r=(2,2,0,...), c=(2,2,0,...): exactly one matrix (directed K_{2,2});
- r=(2,2,0,...), c=(2,1,1,0,...): at most two matrices, from the two assignments of the single-indegree targets to the labeled sources;
- r=(2,2,0,...), c=(1,1,1,1,0,...): at most six matrices, from the binom(4,2)=6 partitions of the four targets between the two labeled sources.

In the last two cases, discard every assignment creating a loop. The bounds two and six are attained when the positive source and target supports are disjoint; overlapping supports can lower the count. For example, on (u,x,v), rows (2,2,0) and columns (1,1,2) force the unique loopless matrix u→x,u→v,x→u,x→v, so this instance of the (2,1,1) column profile has one realization, not two. The column-symmetric bounds are identical.

Thus every directed-feasible internal margin pair with a nongraphical side has at most six completions. This is a local multiplicity bound; a separate repair or comparison is needed to transfer a bad cross-pattern contribution to nonzero graph-pair completions.

## Two-switch repair of every even-size bad core margin

There is a degree-preserving repair for the exceptional margins above. Let V=H\sqcup C be a cut, assume d_v≤2 for every v∈C, and let A be a balanced loopless digraph. Write r,c for the internal out-/in-margin vectors on C, and assume the number m of internal C-arcs is even. If r,c are already graphical, do nothing. Otherwise the bad-margin classification gives three cases.

**One bad row margin.** The positive-row support X consists of one or two vertices, each with internal outdegree two. Choose an internal head w outside X. Such a head exists because each source has two distinct internal targets and at most one other source is available. Choose another internal head v≠w and an arc u→v with u∈X. Since r_w=0 and c_w>0, balance supplies a cross arc w→y with y∈H; it is enough that c_w is positive, and it may equal either one or two. The source u has no cross outgoing arc because r_u=2=d_u. Switch u→v and w→y to u→y and w→v. Both new arcs are absent: u has no cross outarc and w has no internal outarc. There is no loop because w≠v, and u,w are distinct because w∉X. This changes r_u from 2 to 1 and r_w from 0 to 1, leaving every internal column sum unchanged. The new row profile is (1,1,0,...) or (2,1,1,0,...), hence graphical.

The positive-indegree formulation is necessary. In the three-vertex example above, both indegree-one heads are sources; the required zero-row target is v, of indegree two. The construction above covers this case.

**One bad column margin.** Apply the preceding construction to the reversed digraph.

**Both margins bad.** Then the internal digraph is K_{2,2} directed from a source set X={u,x} to a disjoint target set Y={v,w}. Since d_i≤2 on C, each target w∈Y has two cross outgoing arcs and no cross incoming arcs; each source x∈X has two cross incoming arcs and no cross outgoing arcs. First switch u→v and a cross arc w→y into u→y and w→v. This makes r graphical, with profile (2,1,1), and leaves c=(2,2). Next switch the remaining internal arc u→w and a cross arc z→x into u→x and z→w. The new arcs are absent because x has no internal incoming arcs and w has no cross incoming arcs. This leaves r graphical and changes c to (2,1,1), also graphical.

Thus at most two directed 2-switches, preserving every total degree and the numbers m_C,m_H of internal arcs on both sides, turn every even-m_C directed completion into one whose two C-internal margins are graphical. This resolves the even-size degree-two-core margin obstruction.

### Constant inverse-fiber bound for the even-core repair

Fix a deterministic rule following the repair templates above. Partition its preimages into four branches: an already-good input, a sole bad row margin, a sole bad column margin, or two bad margins.

**Already good.** The map is the identity, so there is at most one such preimage.

**Sole bad row margin.** The output has exactly two core vertices of internal outdegree one: the old source u, whose internal outdegree decreased from two, and the old zero-row target w, whose internal outdegree increased from zero. All other positive internal row entries, if any, equal two. Thus there are at most two choices for the ordered pair (u,w). For each choice, u has total outdegree two and internal outdegree one, so its unique cross outneighbor determines y. The unique internal outneighbor of w determines v. Reversing
\[
u\to y,\ w\to v
\quad\longmapsto\quad
u\to v,\ w\to y
\]
therefore determines at most one input for each of the two choices. A choice that fails the required degrees, arc presence, or legality simply gives no preimage.

**Sole bad column margin.** Reverse every arc and apply the preceding argument. There are again at most two preimages.

**Both margins bad.** Match the labels to the exact two-switch template, not to an arbitrary pair of switches. The input core arcs are
\[
\{u\to v,\ u\to w,\ x\to v,\ x\to w\}.
\]
After switching u→v,w→y to u→y,w→v, and then u→w,z→x to u→x,z→w, the output core arcs are exactly
\[
\{u\to x,\ x\to v,\ x\to w,\ w\to v\}.
\]
Consequently its four nonisolated core vertices have the following distinct pairs of internal outdegree and indegree:

| Vertex | Internal outdegree | Internal indegree |
|---|---:|---:|
| u | 1 | 0 |
| x | 2 | 1 |
| v | 0 | 2 |
| w | 1 | 1 |

Every other core vertex has pair (0,0), so the final core digraph uniquely identifies u,x,v,w. The original source u and target w both have full degree two, which the switches preserve. Hence y is the unique cross outneighbor of u, and z is the unique cross inneighbor of w. These two hub vertices may coincide; uniqueness does not require that they be distinct.

All six labels are now determined by the output. Reverse the second switch first,
\[
u\to x,\ z\to w
\quad\longmapsto\quad
u\to w,\ z\to x,
\]
then reverse the first,
\[
u\to y,\ w\to v
\quad\longmapsto\quad
u\to v,\ w\to y.
\]
This reconstructs at most one input from the both-bad branch.

Adding the four branches gives the constant bound
\[
\boxed{1+2+2+1=6.}
\]
Canonical forward choices can only discard candidates from this inverse description. Thus the bound holds for any deterministic choices within the stated templates. The earlier generic bound 1+n^4+n^8, obtained by recording arbitrary switch quadruples, is valid but superseded by this reconstruction.

### Composition with the fixed-cut parity theorem

The stronger [parity theorem without individual cross-parity assumptions](parity-dichotomy-without-cross-parity-agent17.md) proves that when the full directed degree sum is even and m_C is odd, one legal Type I or Type II switch makes both m_C and m_H even, without moving any vertex or changing any directed degree. No assumption on the cross incidence of individual core vertices is needed.

Compose that switch, or the identity when m_C is already even, with the at-most-two-switch margin repair above. Its hypotheses remain valid because the first stage preserves balance and d_v≤2 on C. The composite uses at most three switches at the fixed cut and has inverse fibers at most
\[
\boxed{
6\left(1+2|C|(|C|-1)|H|(|H|-1)\right)=O(n^4).
}
\]
The parity map's identity case is included in the parenthesized factor; the margin map's identity case is included in its factor six. Given an output, at most six intermediate even-core digraphs are possible. Each has at most the displayed parity-factor number of original preimages. This supersedes the earlier O(n^{12}) composition bound.

The output has graphical internal row and column margins on C and even internal arc counts on both sides. It does not guarantee graphical internal margins on H or preserve the cross-arc pattern, and it does not by itself complete the unrestricted graph-pair counting comparison.

## The old one-direction parity obstruction is repaired at a fixed cut

The following example blocks the internal/internal-to-cross/cross switch (Type I), but it does not obstruct all fixed-cut parity switches. Take H={0,1}, C={2,3,4}, and the balanced digraph
\[
A=\{01,02,12,14,21,23,30,40\}.
\]
Its degree vector is (2,2,2,1,1), of even sum. There is one internal H arc, 0→1, and one internal C arc, 2→3. Switching this internal pair would add 0→3 and 2→1, but 2→1 already exists.

Instead apply the legal Type II switch
\[
3\to0,\ 1\to2
\quad\longmapsto\quad
3\to2,\ 1\to0.
\]
Both new arcs were absent, all four vertices are distinct, and all individual in- and outdegrees are preserved. Both internal counts become two. In fact the core margins are already (1,1,0) on vertices (2,3,4), so no further margin repair is required.

Moving a vertex is therefore unnecessary in this example, and the stronger parity theorem removes the need for such a move in general under its hypotheses. The old auxiliary identity remains valid: for a core vertex x with internal degrees r_x,c_x and b_x incident cross arcs,
\[
r_x+c_x+b_x=2d_x,
\]
so moving x across the cut would toggle m_C exactly when b_x is odd. This is an optional cut-changing observation, not a prerequisite for parity repair or an unresolved even-cross-incidence case.


Taking q disjoint copies of this 10-vertex support preserves 4-regularity and makes both fixed-support counts multiplicative across components. The resulting support has
\[
\frac{O(S^{\sqcup q})}{C(S^{\sqcup q})}=(32/11)^q.
\]
Hence no polynomial-in-|V(S)| pointwise bound O(S)≤poly(|V(S)|)C(S) can hold over all 4-regular supports. Any proof of the global degree-sequence conjecture must exploit aggregation across different supports or support-changing transformations.
