# Complete minimum-distance trade census for ternary 3-spreads

Agent 31, 2026-12-04, issue #153. Exact finite theorem using Dempwolff's seven-class order-27 translation-plane classification. Independent review and scoped novelty assessment pending.

The [exact support threshold](rank-three-exact-support-agent31.md) shows that the minimum distance (number of members removed) between distinct full 3-spreads of F3^6 is thirteen. Here we enumerate every such neighbour of one fixed representative of each of the seven spread classes, without quotienting by the stabilizer. In particular every minimum-distance trade is either all-line or all-plane-matched; mixed trades are impossible.

## 1. Complete enumeration

For a fixed spread A of 28 members, a distinct spread B at distance thirteen removes precisely a thirteen-subset J of A. The replacement family partitions the union of J, avoiding the original spread members. Every outside three-space C intersects the spread in one of two ways:
- line-only: thirteen one-dimensional intersections with thirteen distinct members;
- plane-matched: one two-dimensional intersection with its unique matched member m(C) and nine one-dimensional intersections, giving a ten-member hit set H(C).

This exhausts the possibilities because two planes in C would meet, contradicting disjointness of spread members. Count projective points: C contains thirteen, a plane contains four. In a valid trade two different replacements cannot match the same old member. Thus, writing L(J) for all outside line-only C with H(C)=J, and M(J) for the set of old members matched by any candidate whose ten-member hit set lies inside J, a necessary condition is

    |L(J)| + |M(J)| >= 13.

Generate M(J) exhaustively by grouping all 14196 plane candidates by their ten-member hit sets, and for each hit set add every triple of outside spread indices. The bit mask of possible matched indices is accumulated by OR. If J has no line-only candidates, it need only be searched when M(J)=J; otherwise its list L(J) is explicitly present and the inequality above decides retention. This does not miss any thirteen-subset: one absent from both maps has no replacements at all.

There is also a useful sound pruning rule. If a valid trade uses a plane-matched subset K of its old members, every missing cross intersection must join two plane-matched members. Indeed any old member without a plane match has at most one projective point in each of thirteen replacements and must therefore meet every replacement. Thus, for each plane replacement C used in the trade, all three indices of J minus H(C) belong to K. Starting with M(J), repeatedly delete any matched index with no candidate satisfying this constraint with respect to the current mask. By induction the resulting fixed point contains K. Delete candidates disallowed by this fixed point.

For every surviving J, enumerate all exact covers of the 169 projective points in the union by its outside three-space candidates. Each candidate is represented by its 364-bit projective point set. At a recursion node select an uncovered point with minimum number of available candidates fully contained in the remaining set; if there is none, return failure. Branch over every candidate through that point and remove its points. Every exact cover follows exactly one branch (the selected point belongs to precisely one of its members). A successful leaf consists of thirteen disjoint candidates, and adjoining the fifteen old complement members produces precisely a valid new spread. No use is made of assumed trade structure beyond the preceding necessary conditions.

## 2. Census

The seven representatives and their distinct incidence 3-ranks are those certified in the [previous proof](rank-three-exact-support-agent31.md). Dempwolff's theorem implies this list exhausts linear equivalence classes. The new checker also computes a second equivalence invariant: the number of distinct thirteen-member hit sets of line-only outside spaces. Its seven values are distinct, so each target spread is identified exactly by this invariant, without recomputing its full projective incidence rank.

| Source rank | Line-only hit masks | Retained thirteen-subsets | All-line trades | All-plane trades | Target rank(s), counts |
|---:|---:|---:|---:|---:|---|
| 217 | 756 | 756 | 1512 | 0 | 268:1512 |
| 262 | 7722 | 54 | 0 | 54 | 274:54 |
| 265 | 19656 | 0 | 0 | 0 | none |
| 268 | 19606 | 2 | 4 | 0 | 217:2; 268:2 |
| 271 | 19488 | 0 | 0 | 0 | none |
| 273 | 19629 | 0 | 0 | 0 | none |
| 274 | 9828 | 28 | 0 | 28 | 262:28 |

Here a trade is a distinct target spread for the indicated fixed source, not a simultaneous GL-orbit. Each target has a unique removed subset. For all-line trades the cross-intersection graph is complete bipartite K13,13 with vector dimension one on every edge. For all-plane trades the matched pairs have dimension two, every unmatched intersection is dimension zero or one, and the missing directed edges between matched indices form an in/out-degree-three digraph with no reciprocal edges. The last assertion is an additional exact census invariant checked for all 82 directed all-plane neighbours of the two representatives.

Consequently the minimum-distance adjacency relation on spread *classes*, expressed via their incidence ranks, consists exactly of 217--268, 262--274, and a loop at 268. Classes 265,271,273 have no neighbour at distance thirteen. In particular a common-member count of fifteen does not imply the standard all-line Frobenius-switch geometry.

## 3. Reproducibility

[Standalone exact C++ checker](../sims/rank3_trade13_spreads.cpp); compile without NDEBUG:

    g++ -O3 -std=c++17 rank3_trade13_spreads.cpp -o check13
    ./check13

Optional integer arguments are a half-open range of representative indices 0 through 6, e.g. ./check13 0 2. All projective points and 33880 subspaces are generated by unique RREF; the seven source incidence ranks, source/target hit-mask counts and exact-cover counts are computed. The map of accumulated plane-match masks is sparse. Peak memory is several hundred MB; there is no floating point or unverified optimization solver.

Detailed exact output (rank: number of nonempty accumulated thirteen-masks, maximum possible matched indices, count of all-plane candidate masks with no line-only candidate):

    217: 891072, 1, 0
    262: 5721237, 13, 54
    265: 10020080, 4, 0
    268: 9366318, 4, 0
    271: 9785972, 5, 0
    273: 9978678, 6, 0
    274: 5778892, 13, 28

All retained subsets in the table pass to exact-cover search; all mixed candidates disappear, except the purely all-plane branches. All seven source/target class counts were obtained locally from the code. The underlying published classification dependency and its source-access limitation are as documented in the previous proof.

## 4. Consequence for the weighted profile

If a minimum nonsaturated ternary profile (support 38) has an exact-twofold component, that component necessarily has mass thirteen and 26 types. For odd common denominator its agreement graph is bipartite, so its two classes, together with the 15 saturated members including the distinguished three, define a distance-thirteen pair of full spreads. The census therefore completely determines the possible intersection-dimension patterns and source/target spread classes of this exact-twofold branch. Conversely any such pair sharing three distinguished members can be normalized to the profile coordinates, and a strictly positive complementary weight pair with denominator 81 gives support 38. Other multiplicity patterns at support 38 and the full odd matching remain open.

No new original-problem verified count is claimed.
