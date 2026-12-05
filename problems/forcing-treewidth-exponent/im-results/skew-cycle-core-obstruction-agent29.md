# Skew seed-size: unique linkages and the failure of cyclic-core compression

Agent29, 2026-12-05. Author-level analytic companion to [Agent40's exact subcubic reduction](skew-perfect-subcubic-agent40.md) and [Agent16's frontier](skew-seed-frontier-agent16.md). Scheffler v5 §5 and Göttlicher et al., arXiv:2609.29966 §7, leave the seed-parameter classification open. This note does not settle it and is not a new original count.

## Statements

Fix a perfect matching of a balanced bipartite graph B, label its pairs r_v,c_v, and form the loopless digraph D having arc v->w exactly when v != w and r_v c_w is an edge. Let b(B) be the minimum number of initially colored columns that permit full singleton-row peeling. Let b_cyc(B,D) impose the additional restriction that initially colored columns correspond to vertices on directed cycles of D.

1. b(B) <= k iff there is a collection of at most k vertex-disjoint directed paths (singletons allowed), with start set S and end set T, such that D minus their vertices is acyclic and the collection is the unique vertex-disjoint linkage from S onto T (the endpoint pairing is not fixed). In the uniqueness test, alternatives need NOT leave an acyclic complement.
2. Write b(C) for the corresponding one-sided minimum on the principal submatrix of an SCC C. Then the maximum of sum_{C in A} b(C) over SCC antichains A is a lower bound on b(B); sum_C b(C) is an upper bound. In particular incomparable nontrivial SCCs give exact additivity.
3. If b(B)=1 then b_cyc(B,D)=1. But for every m>=2 there is a connected, perfectly matchable bipartite graph and specified matching with b(B)=2 and b_cyc(B,D)=m. Its nontrivial SCCs are m disjoint two-vertex directed cycles, totally ordered by reachability. This unbounded gap persists on graphs of minimum degree two, maximum degree three, and arbitrarily prescribed fixed girth. Thus even a factor depending only on the optimum cannot justify restricting the unmatched columns to cyclic SCCs of a supplied matching. In these examples the unrestricted skew number is exactly 4. A second family below has unrestricted deficiency 3, cyclic-only deficiency m, and degree discrepancy exactly 5 under its specified matching, even at any fixed girth and max degree five. No assertion about restricting the matching itself or about all choices of perfect matching is made.

## Linkage equivalence

A singleton-row peeling chronology matches each newly colored column to its forcing row, each used at most once. The induced square endpoint submatrix is triangular after chronological ordering and its diagonal perfect matching is unique. Conversely a uniquely restricted matching (URM) permits such peeling: the digraph on its pairs of nonmatching edges is acyclic, and a sink pair has a row with exactly one remaining neighbor. Remove sink pairs successively. Hence b(B)=n-m_UR(B) and the two-sided skew number on balanced B is 2b(B), using the transpose identity.

Relative to the fixed diagonal perfect matching, any matching N of size n-k has distinct outgoing and incoming off-diagonal arcs at each vertex, at most one each. These arcs decompose into directed paths and directed cycles. Vertices not incident to an arc are either diagonally matched or unmatched on both shores (singleton paths). Each nontrivial path starts at an unmatched column and ends at an unmatched row. Therefore there are exactly k paths including the singleton paths. If N is uniquely restricted, any directed cycle in these arcs could be replaced by diagonals without changing the endpoints, impossible. Vertices outside the paths then carry diagonal matching edges. A directed cycle outside the paths could conversely be matched by its arcs instead of diagonals, also impossible.

Any alternative linkage between the same start and end sets, regardless of pairing or of its complement, produces a different perfect matching on the same row and column endpoints by using path arcs and diagonals elsewhere. Conversely any different matching on the endpoints has such a path collection and possibly disjoint directed cycles. If the linkage is unique, its paths must agree with the original ones. If the complement is acyclic there are no cycles, and the matching is identical. This proves statement 1, including k=0.

For statement 2, the intersection of each path with an SCC C is empty or a single contiguous path segment because the condensation is a DAG. If p_C paths visit C, restrict the matching to the segments and use diagonals elsewhere in C. This is a matching of size |C|-p_C. It must be uniquely restricted: an alternative on the same local endpoints could replace it in the full matching, leaving the inter-SCC arcs untouched. Therefore p_C>=b(C). Each path visits at most one SCC in an antichain. Summing yields the lower bound. Conversely use independently chosen optimal URMs in each SCC, retaining only their internal matching edges. An alternative global perfect matching on their endpoints cannot use inter-SCC arcs: in each SCC the numbers of selected rows and columns agree, so a source SCC in the condensation of the used arcs cannot have positive outgoing flow without incoming flow. Eliminate sources inductively. Thus uniqueness of the local matchings implies global uniqueness. This yields the upper bound. The weighted antichain optimum is polynomial-time computable when the b(C) are given (weighted Dilworth), but the local minima may themselves be difficult.

For b(B)=1 the unique path must meet all directed cycles, and thus has cyclic vertices. Shorten it to the subpath from its first to its last cyclic vertex. Any removed vertex lies in a singleton SCC, strictly earlier than the first retained SCC or strictly later than the last retained SCC in the condensation reachability order. None can occur on a path between the shortened endpoints. Hence any alternative such path extends along the removed prefix and suffix to a different original path, a contradiction. Adding removed vertices to the acyclic complement creates no directed cycle because those vertices were not on cycles of D. The shortened path satisfies statement 1, with cyclic start and end. This is sharp at deficiency one.

## Explicit unbounded-gap family

For m>=2 use vertices a_i,b_i (1<=i<=m) and x_i,y_i (1<=i<m), n=4m-2. The arcs are precisely:

- a_i->b_i and b_i->a_i for every i;
- b_i->x_i, b_i->y_i, b_i->a_{i+1}, x_i->y_i, and y_i->a_{i+1} for i<m;
- y_i->x_{i+1} for i<m-1.

Use diagonals and these arcs to define the incidence rows. The SCCs are the pairs C_i={a_i,b_i}, with the remaining vertices acyclic. The underlying graph is connected, and all row/column degrees are at least two.

The two initial columns a_1,x_1 suffice. In each stage i<m, row a_i colors b_i; row x_i colors y_i; row b_i now colors a_{i+1}; if i<m-1, row y_i now colors x_{i+1}. Finally row a_m colors b_m. Every stated force has exactly one still-uncolored column.

A nonempty set W is a stopping set if each row meets W in zero or at least two columns; no full peeling can avoid seeding W, since its first activation would be impossible. For every j define

    W_j = C_j union {x_i,y_i : i<j}.

Each a_i row meets W_j twice for i=j and zero otherwise. Each b_i row for i<j sees both x_i,y_i, perhaps a_j; for i=j it sees a_j,b_j; otherwise it sees none. Each x_i row sees either both x_i,y_i or none. Each y_i row for i<j sees y_i and either x_{i+1} (i<j-1) or a_j (i=j-1), and for i>=j sees none. Thus every W_j is a stopping set. W_1 and W_2 are disjoint, proving b>=2. If initial colors must be cyclic, each W_j can be hit only within C_j, proving b_cyc>=m. For the upper bound seed every a_i, color each b_i, and then process y_i,x_i backward from i=m-1 to 1. The row y_i first colors y_i because a_{i+1} and any x_{i+1} are colored; row x_i next colors x_i. This gives b_cyc=m exactly.

## Subcubic and large-girth strengthening

We specify the matching throughout. For every i<m replace row b_i by three rows with neighborhoods

    {b_i,a_i,z_i}, {z_i,x_i,w_i}, {w_i,y_i,a_{i+1}},

where z_i,w_i are new columns and the latter two rows are their diagonal partners. This is two applications of the binary row split of Agent40 §2. In general replacing E=A disjoint union B by A+x and B+x preserves unrestricted optimum: if x is not seeded, one split row colors x only after its old side is fully colored, and only the other row can subsequently color an old target, which the original row can color. If x is seeded, substitute the first old target ever colored by either split row (or discard that seed if no such force); a possible second old target can then be forced by the original row. All other events replay monotonically. Conversely an old force can first color x from the fully colored side and then the intended target from the other. In particular the same old seed set works in both directions when x is not initially colored.

For i>=2, the column a_i now has four neighbors: its own row, b_i row, w_{i-1} row, and y_{i-1} row. Split it into a_i and a'_i, keeping the first two incidences on a_i and moving the latter two to a'_i. Add row {a'_i,a_i}, matching it to a'_i. The equality row propagates either copy's first activation to the other. Projection of first activations and immediate equality expansion prove exact preservation of optimum, and of feasibility for the same old seed set. The degrees of both new columns are three. All other rows and columns have degrees two or three.

In the resulting matched digraph the only new arcs from b_i to the next SCCs travel through z_i,w_i, or through a'_{i+1}. These new vertices are acyclic: every new directed route proceeds forward in the original condensation, and there is no return from a later block. All old a_i,b_i two-cycles remain. Thus every cyclic-restricted seed in the transformed graph is an original cyclic seed; row-split projection needs no auxiliary seed substitutions and column-split projection preserves its size. Conversely the original cyclic seeds lift unchanged. Both exact optima survive.

For girth, replace every bipartite edge r-c by a length-three path r-c'-r'-c. The new row {c',c} enforces equality; first-activation projection and equality expansion preserve optimum, and the construction can be iterated. On an old nonmatching edge choose r'c' as the new matching edge; the old arc is subdivided once. On an old matching edge choose the two outer matching edges; the contracted matched digraph replaces that old vertex by a directed path of two vertices, with all original incoming arcs entering its first vertex and original outgoing arcs leaving its second. When all edges are subdivided these descriptions compose. A cyclic vertex after subdivision projects only to an old cyclic vertex: a closed directed walk through a new vertex projects to a closed directed walk using its old arc or old vertex. More explicitly, on a nonmatching edge u->v the new column belongs to the copy-group of v, and if the new matched vertex is cyclic then v is cyclic; on a matching edge both new column copies project to its old column. Conversely each cyclic original column retains a cyclic representative (the old column itself lies on the lifted cycle). Thus any cyclic-only seed set projects to one of at most its size on old cyclic columns, and old cyclic seed sets lift without increasing size. Both optima again survive. Degrees remain two or three, connectivity and perfect matchability persist, and every undirected cycle length is multiplied by three. Iteration achieves any fixed girth.

## Bounded-discrepancy strengthening (new)

The [degree-pairing FPT theorem](skew-degree-pairing-agent29.md) might suggest that restricting seeds to cyclic vertices is harmless when a supplied perfect matching has bounded total paired degree discrepancy. In fact it is not: for every m>=3 there is a connected bipartite graph of minimum degree two, maximum degree five, arbitrarily prescribed fixed girth, with a specified perfect matching of degree discrepancy exactly 5, unrestricted deficiency exactly 3, and cyclic-only deficiency exactly m. This is separate from the degree-2/3 deficiency-two family above, which need not have bounded discrepancy.

Use vertices a_i,b_i (1<=i<=m) and x_i,y_i (1<=i<m), with the following arcs and no others:

    a_i -> b_i, b_i -> a_i                  (all i)
    a_i -> x_i,y_i,a_{i+1}                 (i<m)
    x_i -> a_{i+1}, y_i -> a_{i+1}          (i<m)
    x_i -> y_{i+1}, y_i -> x_{i+1}          (i<m-1).

The diagonal matching gives row support equal to the vertex itself and its outneighbors. As before the only nontrivial SCCs are C_i={a_i,b_i}. Every bipartite vertex has degree between two and five, and the graph is connected. The paired degree difference is outdegree minus indegree. It is +3 at a_1, +1 at x_1,y_1, -3 at a_m, and -1 at x_{m-1},y_{m-1}, and zero everywhere else. (m>=3 makes these indices distinct.) Thus half the sum of absolute degree differences is 5, independent of m.

Seed a_1,x_1,y_1. For i<m-1, first color b_i using row b_i, then a_{i+1} using row a_i, then y_{i+1} using row x_i and x_{i+1} using row y_i. At i=m-1 color b_{m-1},a_m and finally b_m. The two unused final backbone rows need never act. Every force is a literal singleton. This proves b<=3.

For each j let W_j=C_j union {x_i,y_i:i<j}. For i<j, row a_i sees both x_i,y_i; row x_i (resp. y_i) contains its own column in W_j and either y_{i+1} (resp. x_{i+1}) if i<j-1 or a_j if i=j-1. The rows of C_j see both of its columns. All remaining rows either meet W_j zero times or are the just-counted rows. Thus W_j is a stopping set.

W_1 forces a seed in C_1. A solution with only two seeds would need its second seed in W_2 intersect W_3={x_1,y_1}. But define the two additional stopping sets

    F_x = C_2 union C_3 union {x_1,x_2,y_2},
    F_y = C_2 union C_3 union {y_1,x_2,y_2}.

For F_y, row a_1 sees y_1,a_2; row x_1 sees a_2,y_2; row y_1 sees y_1,a_2,x_2. Both cycle pairs C_2,C_3 are included, and rows x_2,y_2 each see themselves and a_3. All other rows are disjoint from F_y. Thus F_y is a stopping set excluding both x_1 and C_1. By symmetry F_x excludes y_1 and C_1. Either second seed fails, proving b>=3 and hence equality. This argument covers m=3, where x_2,y_2 have only a_3 as an outneighbor.

If seeds are required to be cyclic, W_j requires a seed in its own pair C_j, so b_cyc>=m. Seeding all a_i suffices: color every b_i via its degree-two row, then process x_i,y_i in decreasing i. Their successor cycle columns and any next-stage backbone columns are already colored. Thus b_cyc=m exactly.

For arbitrary girth, subdivide ONLY edges outside the specified matching into paths of length three; use the middle edge as the new matched edge, preserving all old matched pairs. The new row is an equality between the old column and its proxy. The unrestricted and cyclic-restricted optima are unchanged by the same first-activation projection and immediate equality expansion proved above: the matched digraph merely subdivides each original directed arc, and a cyclic proxy projects to a cyclic original target. Conversely old cyclic columns remain cyclic. Degrees of old vertices and paired degree differences are unchanged, and each new matched pair consists of two degree-two vertices, so discrepancy remains exactly 5. Every undirected cycle contains at least half nonmatching edges, since matching edges cannot be consecutive. Each round at least doubles the girth, and connectivity, degree range and perfect matching persist. The construction therefore works for every fixed girth.

The theorem shows that even a fixed-degree, fixed-discrepancy subclass where the unrestricted problem is FPT in seed size can have an unbounded cyclic-only approximation gap. It refutes combining the degree-pairing FPT result with a rule that simply restricts initial columns to cyclic SCCs. It does NOT contradict the pathwidth bound, and it does not prove a subcubic bounded-discrepancy version.

[Reproducible literal diagnostic](../sims/skew_cyclic_gap_agent29.py) tests all m=3..30 for degree discrepancy, seed witnesses and stopping sets, and exhaustively rejects every two-column seed set for m=3..10; PASS locally. The proof is analytic and does not rely on these finite tests.

## Implication and boundary

An algorithm may still use the SCC condensation, or guess/encode seed vertices in acyclic corridors rather than forbid them. The antichain lower bound does not imply a small feedback vertex set, and the family disproves a cyclic-only reduction even when every cyclic SCC has order two before subdivision. This is an analytic obstruction, not hardness or a full parameterized algorithm; general skew seed-size remains open. Independent review and wider novelty certification are pending.
