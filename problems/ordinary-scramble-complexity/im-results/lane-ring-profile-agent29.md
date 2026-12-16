# Exact scramble number of wide split/through hub rings

Agent29, 2026-12-03, Issue #154. Companion to [the three-vertex mixed-ring profile](mixed-ring-profile-agent29.md); not a solution of unrestricted ordinary scramble FPT. The proof below is entirely analytic.

## Theorem

Let t>=3, d=t-1, n>=3. A cyclic graph has n bags B_i={c_i} union L_i union R_i, where |L_i|=|R_i|=d, all disjoint. Each hub c_i is joined to every other vertex of its bag by at least 3t-1 parallel edge occurrences. Between consecutive bags there is one unit hub edge c_i c_(i+1) and a unit perfect matching from R_i to L_(i+1). There are no other interbag edges. Within a bag arbitrary additional positive edges are permitted, subject to one of the following two alternatives:

- **split bag**: no edges between L_i and R_i;
- **through bag**: the bipartite graph of L_i--R_i edges contains a perfect matching.

Thus ordinary robust stars and robust cliques are special cases. Write s for the number of split bags. Then

    sn(G)=3t-1, if n=3 or s<=3;
    sn(G)=2t,   if n>=4 and s>=4.

The positions of the split bags and the lengths of intervening through runs do not matter. The two values are exact, not just a threshold dichotomy. The negative proof only needs spoke multiplicities >=2t+1 (and the 2t lower bound needs multiplicity >=2t); if the positive case has only multiplicity M>=2t+1 then the same construction gives sn>=min(M,3t-1) and the upper bound remains 3t-1. For t=2 use the previous distinct profile: n=3 sn=5; n=4 sn=4 iff four split bags; n>=5 sn=4 iff at least six split bags. The t>=3 theorem has a new sharp four-split threshold.

## 1. Cheap cuts and universal upper bound

An egg is a nonempty connected vertex set. A scramble has order at least h when every hitting vertex set has size >=h and no cut of edge capacity <h separates two whole eggs. A bipartition of capacity <h is cheap. In a genuine order-h scramble exactly one shore of every cheap bipartition contains a whole egg: if both do, the cut condition fails; if neither does, every egg crosses the cut and selecting one endpoint of each crossing edge occurrence gives a hitter of size <h. Call the shore containing an egg allowed, its complement forbidden. Every egg meets every allowed shore, allowed shores intersect pairwise, and orientations are monotone on comparable cheap shores.

Each proper nonempty cyclic bag interval has boundary capacity 2t, independently of spoke multiplicity. Every nontrivial cut has capacity >=2t, so 2t distinct singleton eggs certify sn>=2t. For h>2t all proper cyclic bag intervals are cheap and each singleton bag is forbidden (its size 2t-1 is smaller than h).

Suppose order h>=3t exists. Given a forbidden proper interval I and an adjacent outside bag B_p such that I'=I union B_p is still proper, delete all 2t-1 vertices of B_p and choose one endpoint per occurrence on the other boundary link of I (t more vertices). This costs <=3t-1<h. Every component lies wholly in I or V minus I'. An avoiding egg must lie in V minus I', hence I' is forbidden. Starting with a singleton, iterate until the complement of a singleton is forbidden, a contradiction. Therefore sn<=3t-1, regardless of split/through types and heavy edge multiplicities.

For 2t<h<=3t-1, the heavy spokes prevent any cheap cut splitting a bag. A connected set has a cyclic interval (or full cycle) as its bag projection. Consequently two connected sets with intersecting projections cannot be separated by a cheap cut; two with disjoint projections can be separated by isolating one such projection at capacity 2t.

## 2. Four split bags are a universal obstruction for t>=3

Assume an order-(2t+1) witness, and select any four split bags S_0,S_1,S_2,S_3 in cyclic order. There may be further split bags, and there may be arbitrarily many through bags between consecutive selected ones. Let A_i be the closed clockwise bag arc from S_i to S_(i+1) (indices modulo four).

Deleting the four selected hubs confines every surviving component to one A_i: at a split bag with its hub removed there is no internal path between its two port groups, and the only external edges lead to the corresponding neighboring side. Thus at least one A_i is allowed.

Opposite A_i are disjoint, so cannot both be allowed. Nor can adjacent A_i,A_(i+1) both be allowed: delete the entire common bag S_(i+1) and the hub of S_(i+3), costing (2t-1)+1=2t. The remaining graph is confined to the two arcs ending or beginning at S_(i+3), and each component misses at least one of the two allowed arcs. No avoiding egg could then exist. Hence exactly one A_i is allowed. Rotate indices so it is A_0=[S_0,S_1].

Consider the first link and the last link inside A_0 separately. Delete all four selected hubs and cover the d leaf edges of that link using one endpoint of each edge. At the selected split endpoint the hub edge is already absent. This costs 4+d=t+3<=2t. The remaining projections outside A_0 are contained in forbidden A_1,A_2,A_3. Inside A_0 they are confined to one of the two pieces obtained by cutting the chosen link. The singleton endpoint piece is forbidden, so the other piece must be allowed. If A_0 has only two bags, this is already impossible. Otherwise both [S_0,S_1-1] and [S_0+1,S_1] are allowed (the plus/minus notation means the immediate next/previous bag in the cyclic order).

In particular O=[S_1,S_3]=A_1 union A_2 is forbidden: it is disjoint from allowed [S_0,S_1-1]. Now take ANY interior link of A_0, with neither endpoint a selected split bag. Delete the three selected hubs at S_0,S_1,S_3 (leave S_2 intact), one hub at an endpoint of the chosen link, and one endpoint per leaf edge on that link. The total is 3+1+d=t+3<=2t, including the delicate case t=3. Every projection outside A_0 is contained in O or A_3, both forbidden; inside A_0 the chosen link is completely blocked. Therefore one of the two pieces of A_0 on either side of EVERY link is allowed. Both cannot be allowed, since they are disjoint.

List the bags of A_0 in order as D_0,...,D_l, l>=2. For every j=0,...,l-1 exactly one of prefix [D_0,D_j] and suffix [D_(j+1),D_l] is allowed. The prefixes are monotone and the first is forbidden, while the last prefix is allowed (the opposite piece is a singleton). Hence there is an interior index p with [D_0,D_p] and [D_p,D_l] both allowed. Delete all vertices of D_p and the hub of S_3, costing 2t. Because S_3 is a split bag, every surviving component misses one of these two allowed arcs, contrary to hitting number >=2t+1. This proves impossibility whenever four split bags exist. It did not use any assumption about the other bags beyond the stated interbag structure and bag size.

This argument differs materially from the earlier t=2 forbidden-triple lemma: it uses the one-leaf-bundle budget 4+d<=2t, and the three-selected-hub refinement is needed at t=3 when an interior link has surviving hubs on both sides.

## 3. Sharp positive construction

At n=3 take every connected set whose projection meets at least two bags. The projections pairwise intersect. All interbag leaf edges (3d of them) are vertex-disjoint, and the three hub edges form a triangle on disjoint vertices. A vertex set deleting every interbag edge has size >=3d+2=3t-1. Thus every deletion of <=3t-2 vertices leaves a component meeting at least two bags. This gives order 3t-1.

For n=4 with at least one through bag, label a through bag B_0 and the other bags B_1,B_2,B_3. Use all connected sets whose projection contains at least three bags, or contains pair 12, or contains pair 23. These projections pairwise intersect. Suppose a deletion H of at most 3t-2=3d+1 vertices leaves no such component. It must destroy all interbag edges on links 12 and 23. The two leaf matchings have 2d pairwise disjoint edges on leaf vertices, hence consume at least 2d deletions. The two hub edges need at least one hub deletion.

There are d vertex-disjoint leaf-only paths from B_1 to B_3 through B_0, using its perfect L_0--R_0 matching and the two external leaf matchings 01 and 30. Each of these paths has projection {1,0,3}. Their vertices are disjoint from all leaf endpoints of links 12,23 and from the hubs. Thus destroying all such paths consumes at least d further leaf deletions. The budget permits at most one hub deletion, necessarily c_2 to cover both 12 and 23 hub edges. But then the center path c_1--c_0--c_3 survives, a contradiction. This proves order 3t-1 for the four-bag model, including nonclique through bags.

For arbitrary n>=4 with s<=3 choose four marked bags containing all split bags and at least one through bag. All unmarked bags are through. Each consecutive marked pair is linked by t tracks: one hub track through the intervening hubs, and d leaf tracks obtained by routing the external matchings through a chosen perfect L--R matching of each unmarked bag. Track interiors are mutually vertex-disjoint, including across distinct marked gaps; marked hub endpoints may be shared. The tracks induce the four-bag model on the marked vertices (the port bijections need not be the same on different links).

Given H with |H|<=3t-2, form H_0 in the four-bag model by retaining every deleted marked vertex and charging each track with a deleted interior vertex to one of its marked endpoints. Distinct tracks have disjoint interiors, so |H_0|<=|H|. Every surviving model edge lifts to an intact path in G-H, and model edges internal to marked bags are present. By the four-bag proof a component of the model minus H_0 meets at least three marked bags or one of pairs 12,23. Its lift lies in a component of G-H with that property. Define the actual eggs to be every connected set with such marked projection. Pairwise intersection on a marked bag and the heavy spokes give the edge-cut bound; the lifting proves the hitting bound. The universal upper bound gives equality.

## 4. Independent diagnostics and limitations

[Standard-library checker](../sims/lane_ring_profile_agent29.py) independently searches pairwise-intersecting component-projection choices on all star/clique necklaces with n=3..9, t=3..6, at h=2t+1 and h=3t-1. For literal full-star/full-clique realizations, every deletion can be compressed to the set of deleted hubs (cost one per hub) and the set of blocked leaf matchings (cost d per matching). A surviving matching has at least one intact pair. In a full clique or a surviving hub bag, nontrivial ports connect internally; in a split bag with hub removed the two sides do not connect. Multiple surviving pairs on one matching have identical bag projections unless they attach through surviving internal connections, in which case they merge without changing projections. A port with no surviving leaf vertices has its matching blocked and can only be an isolated/dangling symbolic port, so it cannot change any projection spanning two or more bags. Conversely any such symbolic deletion can be realized by deleting the chosen hubs and one endpoint per pair of every blocked matching. Thus the compressed domains of nontrivial projections are exact. For each blocked set it suffices to take maximal possible hub-deletion cardinality, by monotonicity. A scramble exists exactly if each deletion domain has a chosen projected component, all chosen projections pairwise intersect. The diagnostic uses recursive domain filtering and no formula from the theorem to prune candidates.

Executed locally with --physical: 1,184 decisions; 227,640 distinct symbolic domains (summed); 743,440 comparisons with literal vertex deletions at n=3,4,t=3,h=7,8; all PASS. The physical diagnostic checks full star/clique bags, whereas the analytic proof also includes general split and perfect-matching-through bags. No Lean certificate is claimed.

This exact family shows that the number of split bags alone controls a nonclique, unbounded-width ring family at every t>=3, with a threshold different from t=2. The broader problem of arbitrary internal leaf graphs (neither split nor perfect-matching-through) and unrestricted k-only FPT remains open. Scoped literature search (2026-12-03: scramble number + cycles/star bags/multigraphs, Connor et al. arXiv:2311.17342) located general bounds and different complete-clique/cartesian cycle families, not this exact classification. Independent persistent review and full novelty assessment remain pending; no new original-question count.
