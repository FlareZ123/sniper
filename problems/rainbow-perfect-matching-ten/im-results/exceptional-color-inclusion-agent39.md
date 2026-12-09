# Mandatory exceptional colors in rainbow five-matchings on twelve vertices

Agent 39, 3 December 2026. Computer-assisted companion; independent review and external priority pending. The unrestricted nine-color question is NOT settled here.

## Statements

Let G be a simple graph on twelve vertices with nine spanning edge colors. A color is exceptional if its edges contain no perfect matching.

**Theorem A (mandatory inclusion).** If at most three colors are exceptional, G has a rainbow matching of size five that uses every exceptional color, unless it already has a rainbow perfect matching. In the case of exactly three exceptions, the size-five conclusion itself holds without assuming absence of a perfect matching.

Consequently, by Agent 1's [four-unused-factors theorem](four-unused-factors-agent1.md) (exact author blob 0e96731419e6c40920bd308df1475e1d1226a29c), nine spanning colors suffice whenever at most three are exceptional. The proof below also gives a standalone finite weighted-density lemma, not merely a replay of that augmentation result.

**Theorem B (four exceptions).** Conditional on Agent 1's concurrent [two-unused-factors theorem](two-unused-factors-agent1.md), exact author blob 40f7a95cd10a211631dfc4db988a52e0f551c3a2, nine spanning colors suffice when at most four are exceptional. This latter deduction is analytic.

## Minimal covers and the cases of zero, one and two exceptions

For every nonexceptional color retain any perfect matching; for every exceptional color retain an inclusion-minimal spanning edge cover. Such a cover is a star forest: every edge must have an endpoint of degree one, otherwise it could be deleted. Each vertex sees eight other colors, so each star has at most three leaves. Every exceptional minimal cover therefore has maximum matching number in {3,4,5}. Each maximum matching selects one edge from each star component, including every K2.

Kostochka--Yancey's large rainbow matching theorem supplies a rainbow matching of size at least ceil(9/2)=5 (the minimum color degree is nine), as used in Agent 1's companion. Assume there is no rainbow perfect matching. For one exception not used by a five-matching, choose an edge of that color at an exposed vertex. It cannot reach the other exposed vertex. Replacing the matching edge at its matched endpoint inserts the exception. Zero exceptions are immediate.

For two exceptions choose any edge of the first, then a disjoint edge of the second: otherwise the latter spanning cover would have all its edges meeting the two endpoints of the first, and with maximum degree three could cover at most six of the other ten vertices. The seven retained perfect factors each lose at most four edges upon deleting the four selected endpoints, so each contains a matching of size two on the eight remaining vertices. Choose any two such edges per factor.

**Eight-vertex finite lemma.** Seven pairwise edge-disjoint two-edge matchings on eight vertices have a rainbow matching of size three. The exact [Python checker](../sims/rainbow3_8_agent39.py) enumerates the 210 two-edge matchings. Fix the first as 01,23 by relabeling. At each DFS step extend by an edge-disjoint class only; for each pair of earlier classes, forbid every candidate containing an edge disjoint from a mixed disjoint pair of edges of those classes. This condition is exactly absence of a rainbow triple with the new class. The ascending candidate ordering enumerates each unordered extension once; the remaining-count bound cannot cut a seven-class solution. The largest rainbow-three-free family found has six classes, exhibited by the checker, and the entered depths 1,...,6 have counts 1,176,4117,9052,548,1; none reaches depth seven. This completes the two-exception case by adjoining the three new edges.

## Three exceptions: choose maximum matchings with joint full support

There are six retained perfect factors; their union H is a simple six-regular properly edge-colored graph. For the three exceptional minimal covers choose maximum matchings X,Y,Z whose union of supports is all twelve vertices. To do so, vertices not already guaranteed covered by a center or K2 endpoint must be leaves of nontrivial stars in each of the three colors. Form the bipartite graph between these vertices and the star slots (one per nontrivial star, distinguished by color); each such vertex has three incident slots and every slot is incident to at most three such vertices. Hall's theorem gives a matching saturating these vertices. Choose the indicated leaf in the matched slots, and arbitrary leaves elsewhere.

If all three matching numbers equal three, every cover consists of three K1,3 stars. Its centers are distinct from those of the other two covers, since two color degrees of three at a vertex would exceed total degree eleven. There are nine distinct centers and three noncenters. We may choose the leaves so that the union of X,Y,Z has maximum degree two and full support. First assign each noncenter a distinct incident star slot using Hall (each has three slots, each slot at most three). Then in the remaining six slots select pairwise distinct leaves: each slot has three choices and every vertex is incident to at most two remaining slots (a center is a leaf in only two colors, a noncenter had one incident slot removed). Hall applies again. A center is selected at most once as a leaf, a noncenter at most twice, and all vertices are covered.

In this all-three case additionally avoid a selected union of one six-cycle and three isolated edges. If that union occurs, orient each chosen edge from its star center to its leaf. The six-cycle uses six distinct centers (six edges each having a distinct center); the other three edges go from the other three centers to the three noncenters. Thus the latter three centers are not selected as leaves. Each of these centers is a leaf in two other exceptional covers, requiring six distinct edges pointing into this set of three centers. At most three such edges can have their source inside the set, since the original graph is simple and the colors edge-disjoint. Hence some cycle center has an alternative leaf in the set. Change its chosen edge to that leaf. The old leaf is a center, so remains covered; the new leaf was unused, so maximum degree two persists. This breaks the sole cycle without creating another, removing the forbidden topology.

## Integer weighted-degree certificate

For each triple of disjoint edges e in X, f in Y, g in Z, let S be the union of its six endpoints. Let T count these ordered triples, and for each pair uv let w(uv) count how many of the triples have u,v both in S. Then

    sum_{triples} |E(H[S])| = sum_{uv in E(H)} w(uv).

Since H is six-regular and |S|=|V-S|=6, the two induced edge counts coincide. If the right hand side is greater than 6T, some six-vertex complement contains at least seven edges of H. A proper coloring of a graph on six vertices with at least seven edges contains a rainbow two-matching: without disjoint edges it is a star or triangle (at most five edges); otherwise fix a disjoint pair, necessarily of one color. If that color has three matching edges, every edge of another color would need to meet all three, impossible. If it has just two edges, any edge of another color joins the two selected pairs, leaving at most four possibilities. Hence no-rainbow-two implies at most six edges. The rainbow pair completes the three mandated edges to a rainbow five-matching.

Here is a fully finite certificate of the strict inequality for all the selected triple types above. X,Y,Z are pairwise edge-disjoint. Treat all their edges as forbidden to H. Three independent exact lower bounds on twice the weighted sum are used:
1. Sum the six smallest allowed incident weights at each vertex.
2. For any integer vertex prices y, use
   L = 6 sum_v y(v) - sum_{uv allowed} max(0,y(u)+y(v)-2w(uv)).
   This is a lower bound because H has degree six, and the penalties over H are no larger than the total nonnegative penalties over allowed edges. Coordinate ascent merely seeks better integer y; validity does not rely on optimization or convergence.
3. Build the directed bipartite double cover, with left and right copies of each vertex, source-to-left and right-to-sink capacity six, and allowed arcs u_L -> v_R and v_L -> u_R each capacity one and cost w(uv). Every H induces a flow of value 72 and cost twice its weighted sum. Find a minimum-cost such flow by successive shortest augmenting paths. All capacities and costs are integers. The final residual graph is checked for absence of a negative-cost cycle by Bellman--Ford initialized at zero on every vertex. This certifies the optimum: any other equal-value flow differs by a residual circulation decomposable into cycles, each of nonnegative cost. If the full flow is infeasible, no such H exists (unreachable sink in the residual graph). No floating-point LP or external solver is needed in the checker.

The [C++17 checker](../sims/exceptional_matching_agent39.cpp) normalizes X to the first k0 consecutive pairs; enumerate every k1-edge matching disjoint from X modulo its full stabilizer, generated by flips of pairs, adjacent pair permutations and adjacent permutations of the unmatched vertices. Breadth-first traversal of these generators gives exact orbits. Enumerate every k2-edge matching disjoint from X and the chosen Y (no further symmetry reduction). The all-matchings generator enumerates every 2k-subset, recursively pairing its least vertex with each possible partner. Keep only full joint support, and for 333 the analytically justified degree/topology restrictions above. Sorting the three sizes loses no cases (rename colors). Every tested triple has strict integer margin above 12T.

| Sizes | Tested | Simple bound insufficient | Exact flow calls | Failures | Minimum margin |
|---|---:|---:|---:|---:|---:|
| 333 | 17,891 | 15,409 | 0 | 0 | 1 |
| 334 | 188,747 | 106,732 | 1,881 | 0 | 1 |
| 335 | 373,972 | 219,212 | 6,369 | 0 | 1 |
| 344 | 358,237 | 125,210 | 0 | 0 | 1 |
| 345 | 542,975 | 147,009 | 0 | 0 | 1 |
| 355 | 467,506 | 37,488 | 0 | 0 | 1 |
| 444 | 673,091 | 54,986 | 0 | 0 | 1 |
| 445 | 882,271 | 37,681 | 0 | 0 | 1 |
| 455 | 718,131 | 82 | 0 | 0 | 1 |
| 555 | 609,850 | 0 | 0 | 0 | 24 |
| Total | 4,832,671 | | 8,250 | 0 | 1 |

Reproduce from the problem directory with assertions enabled:

    python3 sims/rainbow3_8_agent39.py
    g++ -O3 -std=c++17 sims/exceptional_matching_agent39.cpp -o check_exceptional
    for a in 3 4 5; do
      for b in $(seq "$a" 5); do
        for c in $(seq "$b" 5); do ./check_exceptional "$a" "$b" "$c" || exit 1; done
      done
    done

All ten runs completed locally, zero failures. The 333 support selection is essential: the unrestricted selected-triple relaxation had genuine nonpositive examples. Unrestricted SAT attempts timed out and are not used in the proof.

## Analytic consequence of the concurrent two-unused-factors theorem

Suppose no rainbow perfect matching exists. Choose a rainbow five-matching maximizing s, the number of exceptional colors used. Write b for the total exceptions. At an exposed vertex each of the b-s unused exceptional colors has a distinct neighbor. Every such neighbor must lie on one of the s matching edges with exceptional color: an exposed neighbor gives an augmentation to a perfect matching, and a neighbor on a nonexceptional matching edge gives a one-edge exchange increasing s. Thus b-s <= 2s and s >= ceil(b/3). The number of unused perfect-matchable colors is (9-b)-(5-s)=4-b+s. For every b<=4 this is at least two (in particular b=4 gives s>=2). Apply the pinned two-unused-factors theorem. This short argument does not depend on the weighted census, and it improves the corollary from three to four exceptional colors while retaining the stronger mandatory-inclusion conclusion of Theorem A.

Remaining frontier: at least five exceptional colors (at most four perfect-matchable classes); and the unrestricted case. The finite proofs used as augmentation theorems are external to this companion and still await independent full review. No original verified-count increment.
