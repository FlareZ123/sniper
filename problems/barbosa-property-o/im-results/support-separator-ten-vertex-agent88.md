# A88: support-graph separator rigidity excludes eleven vertices

2026-12-13. Author-level advance toward exact f(4), following the [nine-vertex tight-cover theorem](tight-cover-nine-vertex-agent88.md). Independent mathematical review and scoped priority pending. The numerical bound 28<=f(4)<=52 is unchanged.

**Theorem.** A 28-edge Property O 4-digraph has at most ten nonisolated vertices. Together with the preceding degree bound and support count, the remaining equality frontier is 7<=n<=10, all incidence degrees at least eight.

## 1. Good orders and support graph

Suppose n=11. For a uniform order L, call it good when its descent-count vector is (1,13,13,1). The established stable-sort and reversal estimates imply P(good)>=2/3. Each good order partitions the 28 edges into the two tight 14-edge families A,B of majority ascent and majority descent. Write V_A,V_B for their active vertex sets, X=V_A minus V_B, Y=V_B minus V_A, S=V_A intersect V_B. Thus n=|X|+|Y|+|S|. Each family has 6<=n_A,n_B<=9 vertices (14 distinct 4-supports require at least six).

Use the fixed undirected support graph on G's vertices, joining two vertices iff some edge contains both. The exclusive sets X,Y are nonempty and have no cross-adjacency, since every edge belongs to one family. Each exclusive vertex has local degree equal to its global degree, >=8; any two exclusive vertices of the same family have intersecting sets of incident edges (8+8>14), hence X and Y are cliques in the support graph. These facts apply to every good order, regardless of orientations.

If some particular vertex is exclusive on every good order, we immediately obtain a contradiction: criticality supplies an edge beginning at that vertex and another ending there, and the [exact endpoint pair table](tight-cube-degree-agent88.md) proves their majority descent classes differ with probability >=7/15>1/3. Such a disagreement forces the vertex shared on any good order, yet bad orders have probability <=1/3. Therefore it suffices to show a fixed exclusive vertex for all good partitions, unless a different probability contradiction is available.

We treat possible good-order sizes in descending order, thereby excluding alternatives as we proceed. Write X',Y',S' for exclusive/shared sets on an arbitrary other good order. They are nonadjacent across X',Y'. They need not be the same as the original X,Y,S.

## 2. Exclude (9,9)

If either active family has nine vertices, the other also has nine, because a nine-vertex family has at most two vertices of degree>=8 and its exclusive count is 11-n_other. Both then have exactly two exclusive vertices and seven shared. The nine-vertex structure theorem implies both have the exceptional degree-four decomposition: nine pair-union supports on W (two disjoint triples, |W|=6) plus all five 4-subsets of Q (|Q|=5). W intersect Q is exactly the two exclusive vertices (degree ten); W minus Q has four vertices (degree six) and Q minus W three (degree four), all shared. Denote these sets by W_A,Q_A,W_B,Q_B.

Within each local support graph, W and Q are cliques, and no W-minus-Q vertex is adjacent to a Q-minus-W vertex. Thus every original exclusive vertex is adjacent to every vertex of its active family, and nonadjacent precisely to the two opposite exclusive vertices. For any new good partition, |X'|,|Y'|>=2. If either contains an original exclusive vertex, the opposite exclusive set is exactly the original opposite pair, which in turn forces the first set to be exactly the original pair. All five supports on Q_A then have the same majority class, since each contains at least one of the two original A-exclusive vertices.

Otherwise X',Y' lie entirely in S. Partition S by its membership in W_A or Q_A and in W_B or Q_B. A nonadjacent pair must be in complementary cells (different membership in both families). Since X',Y' have no cross adjacency, each lies in one fixed cell, the other in the complementary cell. If t=|Q_A intersect Q_B intersect S|, the QQ,WW,QW,WQ cells have sizes t,1+t,3-t,3-t, respectively. Their global degrees are 8,12,10,10, respectively.

The QQ/WW complementary pair cannot occur. If a new family has nine vertices then both do, with exactly two exclusive degree-ten vertices in each, incompatible with either QQ or WW. Otherwise each exclusive set has size at least three. QQ then requires t=3 and exactly three QQ exclusives. The family with WW exclusives has eight active vertices and at least three degree-twelve vertices. The eight-vertex structure theorem excludes this: the degree-four case has maximum degree ten, and in the other case all degrees are >=6, so total >=3*12+5*6>56.

Thus in the remaining complementary case QW/WQ, one new exclusive set consists of at least two vertices of Q_A. Every one of the five Q_A supports meets that set, since a 4-subset of Q_A omits only one vertex. They all belong to the same majority class. We conclude that under every good order, the fixed five Q_A supports have monochromatic majority class, independently of the partition.

Here is an exact orientation-independent obstruction. On any fixed five-set Q, fix v in Q and take the four 4-subsets containing v, with arbitrary orientations. On uniform orders of Q the probability that these four edges have the same majority descent class is at most 58/120. The [small exact checker](../sims/check_tetra_majority88.cpp) enumerates all 24^4=331776 orientations and all 120 relative orders, taking the maximum number of monochromatic orders. It obtains 58 (48 maximizing orientation assignments); the calculation uses exact bitset intersections for the four majority masks and their complements. Since all five Q_A supports being monochromatic implies these four are, P(good)<=58/120<2/3, contradiction. No good order can be of type (9,9).

## 3. Exclude (8,8)

After section 2 no good partition has active size nine. Thus every X',Y' has size at least three. Suppose one good order has n_A=n_B=8; then |X|=|Y|=3 and |S|=5.

An eight-vertex tight family either has minimum degree six, or has the exceptional structure W+Q with |W intersect Q|=3, exactly the three vertices of degree>=8 (all degree ten). In the latter case the exclusive triple is precisely W intersect Q and is adjacent to every vertex of that local family. In the minimum-degree-six case a vertex cannot be nonadjacent to three other local vertices: its incident supports would all lie in a 5-set containing it, permitting at most choose(4,3)=4 supports, contradiction.

If X' lay wholly in S (>=3 vertices), Y' could contain no original exclusive vertex: in a minimum-degree-six family this would give that vertex three nonneighbors; in an exceptional family every exclusive vertex is adjacent to every shared vertex. Then Y' would also lie in S, impossible as |X'|+|Y'|>=6>5. The same holds for Y'. Hence each new exclusive set meets X union Y. Since original X,Y are cliques and X',Y' nonadjacent, after swapping names they meet distinct old exclusive groups and neither meets the other's group. Therefore X' is contained in V_A and Y' in V_B.

If w in Y' were shared in the old partition, in a minimum-degree-six A it would have at least three nonneighbors X' within V_A; in an exceptional A it would be adjacent to the original A-exclusive vertex belonging to X'. Both impossible. Thus Y' is contained in Y; similarly X' contained in X. Their sizes >=3 force equality. Every good order therefore has the same exclusive triples (up to swap), contrary to endpoint disagreement for any vertex of X. No (8,8) good order exists.

## 4. Exclude (8,7)

With types involving nine and (8,8) excluded, suppose a good order has n_A=8,n_B=7; then |X|=4, |Y|=3, |S|=4. The eight-vertex family A has four high-degree exclusive vertices, so it is in the minimum-degree-six case, with precisely four degree-eight and four degree-six vertices. Every new exclusive set has size >=3, and the two sizes cannot both be three (that would be (8,8)).

If X' were contained in S, the minimum-degree-six rule in A would imply Y' disjoint from V_A. Thus Y'=Y (size three), and then |X'|>=4, so X'=S. But a vertex of Y would have no neighbor in S and could occur only in supports on Y itself (three vertices), impossible. Symmetrically no new exclusive set lies wholly in S. Original X,Y are cliques, so as before, after swap X' is contained in V_A and Y' in V_B, each meeting its corresponding old exclusive group.

The A rule forces Y' disjoint from V_A, hence Y'=Y. The new family with X' has eight vertices, and the other has at most seven; thus |X'|>=4. If X' contained a shared vertex w, in B it would have no neighbor among the three vertices Y; its incident supports in B would be confined to S (four vertices), at most one support, violating minimum local degree four. Hence X' is contained in X, and equality follows. This again makes a fixed exclusive vertex on every good order, impossible.

## 5. All remaining sizes <=7

If any good order remains, both active families have size at most seven. For its exclusive sets |X|,|Y|>=4 and |S|<=3. Every new good order now also has both sizes at most seven, so |X'|,|Y'|>=4. Neither can lie entirely in S. Original X,Y are cliques, forcing the same alignment: X' contained in V_A, Y' contained in V_B. If w in Y' lay in the old shared set, its supports in A would be confined to V_A minus X', of size <=7-4=3, impossible. Hence Y' contained in Y and X' contained in X by symmetry. Any old exclusive vertex omitted by its corresponding new set would be in S', shared; need rule this out. Because |X'|,|Y'|>=4, and their sum may be smaller than the original exclusive sum if a family grows, the containment alone does not force equality. Instead take an original good partition maximizing n_A+n_B (equivalently minimizing |X|+|Y|) among the remaining size-at-most-seven good orders. For this choice, every other good partition satisfies |X'|+|Y'|>=|X|+|Y|. The containments therefore force equality in both. Such a maximum exists because the finite order space is nonempty. This gives fixed exclusive vertices, contradicting endpoint disagreement.

All good-order types at n=11 are impossible, contradicting P(good)>=2/3. Thus n<=10 as asserted. (In section 4 equality follows directly from the size bound; in section 3 from both minimum sizes.)

## Reproduction and limits

g++ -O3 -std=c++17 problems/barbosa-property-o/sims/check_tetra_majority88.cpp -o check88 && ./check88

Exact output: 58 /120 48, with assertions. Only this small majority-mask extremum uses new computation; the support-graph and probability argument is analytic. The prior degree-four classification and endpoint disagreement certificate are explicit prerequisites. The exact f(4) remains unsolved; this excludes n=11, not m=28 on all vertex sets. No new original count.
