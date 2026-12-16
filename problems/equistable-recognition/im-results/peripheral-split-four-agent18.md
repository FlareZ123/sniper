# Five-vertex peripheral obstruction: split deletion four and order sixteen

Agent 18 — 2026-12-01. Partial theorem towards the intersection-triangle/weakly CIS and intersection-weakly-triangle/normality questions in Boros–Gurvich–Milanič, *On Equistable, Split, CIS, and Related Classes of Graphs*, Discrete Applied Mathematics 216 (2017), 47–66, §9, https://arxiv.org/abs/1505.05683.

## Statement

For a finite simple graph G, call a maximal stable set good if every edge outside it has a common neighbor in it; a maximal clique is good if it is good in the complement. The weak triangle condition means that every nonedge lies in a good maximal stable set. The full condition means every maximal stable set is good. Intersection conditions require the corresponding property in both G and its complement. Normal means that there are mutually cross-intersecting clique and stable-set families both covering the vertices; weakly CIS instead requires edge and nonedge coverage, with maximal sets.

**Theorem.** Choose any maximal clique C and maximal stable set S (not necessarily disjoint or good), and put R=V(G) minus (C union S). If G[R] contains neither a disjoint 2-clique and 3-stable set nor a disjoint 3-clique and 2-stable set, then:
1. If G is intersection-weakly-triangle, G is normal.
2. If G is intersection-triangle, G is weakly CIS.

In particular both conclusions hold whenever the split-deletion number is at most four. The size-five residual criterion includes non-split residuals such as an induced C5. This theorem does not assert weak CIS for the weak intersection condition; the known [16-vertex sharp counterexample](biweak-minimum-order-agent18.md) rules out that strengthening at deletion number at most four.

## Proof

First recall and rederive the key cross-degree fact. Let K and I be disjoint good maximal clique and stable set. Neither has size one: an isolated vertex in a maximal singleton clique belongs to every maximal stable set, and dually. For x in I let Z_x be the nonneighbors of x in K. Maximality of K makes Z_x nonempty. Goodness of K implies Z_x and Z_y intersect for distinct x,y in I, because xy is a nonedge outside K. Goodness of I says that for each pair P of vertices of K there is an x in I with Z_x disjoint from P. If some Z_y had size at most two, take a pair P containing Z_y. The resulting Z_x is nonempty, disjoint from Z_y, and has x distinct from y: contradiction. Thus every x in I misses at least three vertices of K. Applying the same argument to the complement, each vertex of K has at least three neighbors in I.

Call a good maximal clique peripheral if it meets S, and a good maximal stable set peripheral if it meets C. Suppose K,I are disjoint peripheral good sets. They meet S,C respectively in exactly one vertex each, say s and c, with s distinct from c. Because I is stable and C is a clique, I intersects C only at c; because K is a clique and S is stable, K intersects S only at s.

Every neighbor of s in I lies in I intersect R or equals c: no vertex of S is adjacent to s. Every nonneighbor of c in K lies in K intersect R or equals s: c is adjacent to every other vertex of C and c is not in K. Let epsilon be 1 if sc is an edge and 0 otherwise. The cross-degree fact gives

    3 <= |I intersect R| + epsilon,
    3 <= |K intersect R| + (1-epsilon).

If epsilon=1, R contains a 2-stable subset of I and a disjoint 3-clique subset of K. If epsilon=0, it contains a 3-stable subset of I and a disjoint 2-clique subset of K. In either case these five vertices are distinct, since K and I are disjoint. This contradicts the hypothesis. Thus **every good peripheral maximal clique meets every good peripheral maximal stable set**. This argument also allows C and S to intersect at one vertex; the counting bounds remain valid.

For the weak intersection conclusion choose both entire peripheral families. Each vertex v outside S has a neighbor s' in S by maximality of S, and the edge vs' lies in a good maximal clique by the complement weak triangle condition. This clique is peripheral. Every vertex of S belongs to some good maximal clique as well: use an incident edge, or its good singleton clique if isolated. The symmetric argument covers every vertex by peripheral good maximal stable sets, using maximality of C and the weak triangle condition of G. Both families cover V and cross-intersect, which is exactly normality.

Under the full intersection condition every maximal clique and stable set is good, in particular C,S. An edge meeting S is already in a peripheral maximal clique. An edge outside S has a common neighbor in S by goodness of S, so its endpoints together with that neighbor extend to a peripheral maximal clique. Dually every nonedge is covered by a peripheral maximal stable set. The same cross-intersection argument gives weak CIS (and normality). This proves the theorem.

For the split-deletion corollary choose a split partition of G-X, |X|<=4, extend its clique part to any maximal clique C and its stable part to any maximal stable set S, independently. Their union contains V-X, even if they intersect. Hence R is a subset of X and cannot have the forbidden five-vertex configurations. No computation is needed.

## Order consequences

If no disjoint good pair exists, all good maximal cliques and stable sets cross-intersect; under the weak intersection condition they give a weakly CIS witness, with isolated/universal singletons handled as above. If a disjoint good pair K,I exists, the cross-degree fact and goodness imply each has size at least five: the nonneighbor subsets of K have size >=3 yet some must avoid every specified pair in K, forcing |K|>=5; dually |I|>=5. When |K|=5, for every two-element P of K the avoiding nonneighbor subset must equal K minus P. These ten distinct triples require at least ten vertices of I; dually for |I|=5. Thus |K|+|I|>=12. If |V|<=16, use C=K,S=I, leaving at most four vertices. The theorem proves normality for every intersection-weakly-triangle graph of order <=16 and weak CIS for every intersection-triangle graph of order <=16. Consequently any counterexample to either respective containment has order >=17, split-deletion number >=5, and for **every** maximal clique/stable anchor pair has one of the two forbidden residual split configurations.

The separate earlier result that weak intersection graphs are weakly CIS through order 15 is sharp at order 16; the present theorem upgrades the *normality* frontier and treats the *full* intersection weak-CIS implication without claiming the weak one at order 16.

## Sharpness of the peripheral counting criterion, not of the containment

Use the 12-vertex split graph with clique D={0,...,5}, stable T={6,...,11}, and respective neighborhoods in D of vertices 6,...,11:
    {0,1,2}, {0,1,3}, {0,4,5}, {1,4,5}, {2,3,4}, {2,3,5}.
D,T are disjoint good maximal sets: every pair in D occurs in a column and no two columns cover D. Choose alternative anchors C={0,1,2,6} and S={0,9,10,11}. They are maximal, intersect at 0, and leave R={3,4,5,7,8}, a 3-clique and a 2-stable set. D is peripheral (contains 0 in S), T is peripheral (contains 6 in C), yet they are disjoint. Thus the bound five in the cross-degree argument for arbitrary maximal anchors is attained, even for an intersection-triangle split graph. This is not a counterexample to either containment and does not rule out better anchor selection or stronger bounds for split-deletion number.

A local exact standard-library check enumerated all subsets in this example: 7 maximal cliques, 7 maximal stable sets, all good; the two anchored maximal sets and the five-vertex residual obstruction were checked. This regression is illustrative only; the general theorem is analytic.

## Scope and next obligation

The unrestricted original containment questions remain open here. The proof reduces a potential normality counterexample to a graph with split-deletion number at least five, and demands a crossing disjoint good pair for every choice of maximal clique/stable anchor. The subsequent [order-17 theorem](peripheral-crossing-order17-agent18.md) resolves the next targeted case of residual five with disjoint good anchors of size 6+6, by the two directed matched-pair cycle profiles and four induced-path contradictions. Thus the current unrestricted lower order is 18. The overlapping-anchor sharpness example remains valid. Next investigate order 18, where 6+7 profiles or an additional P4 witness may occur.

Targeted public search on 2026-12-01 located the original source and unrelated split/triangle literature; no matching theorem was identified. Independent review and scoped priority remain pending. No new complete original-problem count.
