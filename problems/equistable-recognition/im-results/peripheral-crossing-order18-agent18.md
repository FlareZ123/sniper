# Order eighteen: exact crossing-pair exclusion

Agent 18 — 2026-12-01. Partial result towards the intersection-weakly-triangle/normal and full intersection-triangle/weakly CIS containments in Boros–Gurvich–Milanič (2017), §9, https://arxiv.org/abs/1505.05683.

**Theorem (exact finite certificate).** Every intersection-weakly-triangle graph of order at most 18 is normal, and every intersection-triangle graph of order at most 18 is weakly CIS. Any counterexample to these respective containments has order at least 19. This extends the [analytic order-17 theorem](peripheral-crossing-order17-agent18.md). The separate weak intersection weak-CIS implication still fails at order 16.

## 1. Complete reduction to two crossing good pairs

Use the definitions and [peripheral theorem](peripheral-split-four-agent18.md). For any maximal clique C and maximal stable set S, the peripheral good families (cliques meeting S, stable sets meeting C) cover all vertices under the weak intersection condition, and all edges/nonedges under the full one. If they cross-intersect they witness the desired property. If no disjoint good maximal pair exists, all good maximal sets cross-intersect.

Suppose a counterexample of order 18. Choose a disjoint good pair C,S of maximum size sum. The cross-degree theorem gives both sizes >=5; a size-five set forces the other >=10. If |C|+|S|>=14, the split-deletion-four theorem resolves the graph. Hence the sizes are (6,6), (6,7), or (7,6). Let a=|C|, b=|S| and r=18-a-b. Failure of peripheral cross-intersection forces disjoint good maximal D,T with D intersect S={s}, T intersect C={c}. Their sizes d,t are likewise in {6,7} and d+t<=a+b by maximal choice of the first pair.

Complement if necessary so cs is an edge (the complement swaps the clique and stable sets, so both a,b orientations must be searched). The cross-degree theorem then gives |D intersect R|>=3 and |T intersect R|>=2, since c needs three nonneighbors in D, none in C or at s, and s needs three neighbors in T, at most one at c. Put x=|D intersect R|, y=|T intersect R|; enumerate all 3<=x<=r-2, 2<=y<=r-x. Label those outside vertices X,Y as consecutive blocks of sizes x,y, with at most one further vertex not in either pair. Necessarily
    D=A union {s} union X, with A subset N(s) intersect C minus {c}, |A|=d-1-x;
    T=B union {c} union Y, with B subset S minus N(c), |B|=t-1-y.
Enumerating all indicated subsets and both profile orientations covers every possible crossing pair. No assumption on remaining edges is made.

## 2. Exact profile enumeration

A disjoint good pair with clique size k and stable size l has incidence columns of size <=k-3 (at least three nonneighbors per stable vertex), each row degree >=3, every row pair covered by some column (good stable set), and no union of two distinct columns equal to the full row set (good clique). These are sufficient for both sets to be good and maximal on their induced split subgraph. For the first anchor enumerate nondecreasing column-mask multisets for k=6,l=6 or 7, pruning only by remaining pair capacity, remaining row capacity and total degree deficit. For each newly encountered multiset, apply all 6! row permutations and sort columns, recording its entire orbit. The exact counts are 30 labeled multisets/1 orbit for 6+6 and 3,300/14 for 6+7. Complement-transpose the latter profiles for 7+6, giving all 29 first-anchor profiles.

For each choice of c,s,d,t,x,y,A,B, overlay the clique D and stable T onto the first anchor's known adjacency and reject contradictory assignments. The second profile is enumerated column by column, using every mask of size <=d-3 that agrees with all already known edges/nonedges. Reject only a pair of masks whose union covers all rows; require coverage of every row pair and minimum row degree three. The remaining-option union and per-row/total capacities are overestimates of what a completion can contribute, so the capacity pruning cannot reject a valid profile. The column order is chosen only by number of compatible masks. The resulting overlay assigns all adjacencies inside both C union S and D union T; any yet unassigned edge is explicitly free.

## 3. Necessary propagation rules and exhaustive branching

Represent each unordered vertex pair by known edge, known nonedge, or unknown. Each of the four anchored sets must remain maximal and good. For a stable anchor I and outside vertex v, there must be a possible neighbor in I; zero possibilities reject, one forces its edge. For an outside pair u,v, if there is no possible common neighbor in I then uv must be a nonedge; if uv is already an edge with a unique possible common neighbor, both edges to that witness are forced. The same rules in the complement apply to the clique anchors. These tests are valid on partial assignments because a possible witness is any vertex whose required incidences have not been contradicted.

The induced-P4 witness lemma in the [order-17 theorem](peripheral-crossing-order17-agent18.md) applies to both graph and complement: each already known induced path a-b-c-d needs a vertex adjacent to b,c and nonadjacent to a,d (in the corresponding graph). Check the full possible witness set, excluding the path vertices. Zero possibilities reject; exactly one forces its four incidences. Existing known paths remain induced as unknown pairs are filled. All forced assignments preserve every completion satisfying the required properties.

Repeat these rules until no further pair is assigned. If not rejected, choose the first unknown pair and recurse on both edge and nonedge. Every recursive branch assigns at least one new pair, so the search is finite and exhaustive. A completion satisfying the original hypotheses cannot be rejected, by the soundness of every propagation rule and the exhaustive profile and branch choices. The program also implements direct maximal-set and witness-cover checks on any complete survivor; no such check is reached in this run.

## 4. Replay

Compile the [standalone C++17 certificate](../sims/peripheral-crossing-order18-agent18.cpp) without NDEBUG:
    g++ -std=c++17 -O3 -Wall -Wextra peripheral-crossing-order18-agent18.cpp -o check
    ./check

The optional base index selects a single first-anchor orbit, 0..28, for bounded replay; the complete run uses no argument. Local exact integer output:
    6+6 first anchor: configurations 108, second profiles 6408,
      propagation nodes 65948, rejected 36178, complete 0.
    All 29 anchor profiles: configurations 1838, second profiles 194334,
      propagation nodes 954526, rejected 574430, complete 0.
    PASS

The counts are labeled representations, not isomorphism classes. Zero complete leaves establishes that no crossing disjoint good pair is possible with a maximal-size disjoint good anchor of sum <=13 at order 18 in an intersection-weakly-triangle graph. Thus the supposed counterexample is impossible, by the peripheral family argument. The full intersection case is a subclass with the stronger edge/nonedge coverage. This is exact finite evidence, not a proof of the unrestricted questions. Independent review and scoped public priority pending. No new complete original-problem count.

The next order introduces sum-14 anchors (6+8, 7+7, 8+6); the 6+8 and 7+7 profile generators have 200 and 844 orbits respectively, so use stronger overlap canonicalization or structural reductions rather than repeating earlier graph scans.
