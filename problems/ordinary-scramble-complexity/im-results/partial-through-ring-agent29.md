# Partial-through hub rings: four-bag formula, corridor flows and five-marker necessity

Agent29, 2026-12-03, Issue #154. Candidate analytic companion to [wide split/through rings](lane-ring-profile-agent29.md) and [majority-decider theorem](weak-majority-agent29.md). Independent review and external priority pending; no new original-problem count.

## Model and results

Let d>=1, t=d+1, n>=3. Each cyclic bag B_i has hub c_i and disjoint left/right port groups L_i,R_i, each of size d. Every leaf has at least 3t-1 parallel spokes to its hub. Consecutive bags have one unit hub edge and a unit perfect matching R_i--L_(i+1). There are no other interbag edges. Within bags allow arbitrary additional positive edges, in particular arbitrary leaf graphs and imperfect cross matchings. Let p_i be the maximum matching number in the bipartite graph of actual L_i--R_i edges; put w_i=1+p_i. We prove:

1. For n=3, sn=3t-1. For n=4, exactly

       sn=2t+max_i p_i.

2. For n>=4 select any four distinct sites S_i in cyclic order, let W be the sum of their w_i and m their maximum. Then

       sn <= min(3t-1, max(W+d,2d+1+m)).

   In particular use the four smallest w_i; the previous four-split threshold follows for d>=2. This bound is valid for arbitrary intervening leaf graphs.

3. Every three-mark majority orientation has its exact hitting number given by eight independent marked-hub choices and three vertex-separator maxflows per choice. Thus the best three-mark orientation is computable in polynomial time for arbitrary n,d and arbitrary bag internals.

4. For n=5,d=2, if every bag has at least one L--R edge, sn=8=3t-1, regardless of interbag matching permutations. If moreover every p_i=1, **every** maximum-order scramble induces the five-mark majority orientation: no three-mark or principal orientation is a witness. This rules out a universal three-marker certificate for these very simple partially through rings.

5. With leaf-only underlying graph of treewidth u, exact scramble number of the entire class is FPT in n+u, even when d and the spoke multiplicities are unbounded. In particular leaf-only graphs consisting of paths and cycles (arbitrary partial internal matchings, arbitrary external matchings) require no extra width parameter. This algorithm searches all odd marked subsets and solves each hitting problem by a finite-domain labeling DP.

The ordinary unrestricted k-only FPT problem is not resolved by these exact family results.

## 1. Orientation reduction and universal bounds

The previous [wide-ring proof](lane-ring-profile-agent29.md) established 2t<=sn<=3t-1 independently of leaf internals. Briefly all nontrivial cuts have capacity >=2t, so 2t singleton eggs give the lower bound. If h>=3t, every proper bag interval is cheap and singleton bags forbidden. Extend a forbidden interval by deleting the next whole bag (2t-1 vertices) and covering the other boundary link (t vertices). Cost 3t-1<h forces the enlarged interval forbidden; iterate to contradict complementarity.

For 2t<h<=3t-1, a cut of capacity <h cannot split a bag, and crosses exactly two bag links (each has capacity t) if nontrivial. Thus cheap splits are exactly all proper cyclic interval splits of the bags. Each has a unique allowed shore containing a whole egg, and every egg meets it. These chosen shores are pairwise intersecting. By [the full circular majority theorem](weak-majority-agent29.md), their orientation is uniquely represented by an odd subset M of the bag indices: a shore is allowed iff it contains strictly more than half of M.

For such M let q=(|M|-1)/2. Any connected set has interval (possibly full-cycle) bag projection. The family of every connected set with >q marked bags in its projection has pairwise-intersecting projections, hence egg-cut capacity >=3t-1. Every genuine egg in the corresponding orientation also has >q marked bags: its interval projection, if forbidden, would lie wholly on a forbidden cheap shore. Consequently the largest hitting number for this orientation is exactly

    tau(M)= min{|H|: each component of G-H meets at most q marked bags}.

In particular

    sn = max(2t, max_{M odd} min(3t-1,tau(M))).

A principal mark has tau=2t-1, since its eggs include the singletons in that bag. Such an orientation cannot witness h>2t. All statements about tau concern original vertex deletions; edge multiplicity plays no role in the hitting calculation.

## 2. Four-bag exact theorem

For n=3 the interbag edges have a vertex cover of minimum size 3d+2: the leaf edges form a matching of size 3d, and the three hub edges form a triangle. Taking all connected sets meeting at least two bags gives hitting number 3d+2, and the universal upper bound proves equality.

For n=4 choose B_0 of maximum p=p_0, and let M={1,2,3}. The majority eggs include every connected set containing marked pair 12, 23 or 13. A hitter must block all leaf edges on links 12 and 23 (2d disjoint edges), the two hub edges there (at least one hub), and p vertex-disjoint leaf-only paths from B_1 through B_0 to B_3. The latter are obtained by extending the p matched L_0--R_0 edges along the two external perfect matchings. Their vertices are disjoint from all leaf endpoints of links 12,23. A hitter of <=2d+p+1 vertices could therefore afford only one hub deletion, necessarily c_2 to cover both 12 and 23. But then the center path c_1--c_0--c_3 survives. This proves sn>=2d+p+2.

For the converse assume order h>2d+p+2. Of the cheap complementary pairs {0,1},{2,3}, rotate indices so {0,1} is allowed. Delete all of B_0, and in B_2 delete its hub plus a minimum vertex cover of its L--R cross edges. By Koenig's theorem this costs (2d+1)+(1+p_2)<=2d+p+2<h. No surviving component can connect the left and right sides of B_2 because every cross edge is hit. An avoiding egg must meet allowed {0,1}, hence B_1, and its projection is contained in {1,2}. Thus pair {1,2} is allowed. Repeat the argument with indices incremented by one; it forces {2,3} allowed, contradicting {0,1}. This proves the claimed formula for all d>=1 and arbitrary within-bag leaf edges.

## 3. Weighted four-site obstruction

The earlier four-split proof can be extended exactly by replacing a split-hub deletion at site S_i by a deletion of size w_i: the hub and a vertex cover of all its cross edges. This confines surviving components to one side or the other of that site, even when there are arbitrary same-side leaf edges.

Let B=max(W+d,2d+1+m). Suppose h>B. Since B>=2t all proper bag intervals are cheap. Put A_i=[S_i,S_(i+1)] (closed clockwise arcs). Deleting the four site sets costs W<=B and confines each surviving component to an A_i, so some A_i is allowed. Opposite arcs cannot both be allowed. Adjacent A_i,A_(i+1) also cannot both be allowed: delete their common whole bag and the site set at S_(i+3), costing <=2d+1+m<=B, so every component misses at least one allowed arc. Hence exactly one A_i is allowed, say A_0.

Delete the four site sets and cover the d leaf edges on the first link of A_0. Its hub edge is already absent, and the cost is <=W+d<=B. Outside components project into forbidden A_1,A_2,A_3; the endpoint singleton in A_0 is forbidden. Therefore the trimmed arc [S_0+1,S_1] must be allowed. Do the same for the last link to force [S_0,S_1-1] allowed; if A_0 has only two bags we already have a contradiction. The outside arc O=[S_1,S_3] is now forbidden, being disjoint from [S_0,S_1-1].

For an arbitrary interior link of A_0, delete the three site sets at S_0,S_1,S_3, one hub at an endpoint of that link, and cover its d leaf edges. Cost <=W-w_2+1+d<=W+d<=B. Outside components project into O or A_3 (both forbidden), so one of the two pieces of A_0 separated by that link is allowed; not both, since disjoint. Together with the boundary-link arguments this holds at every link of A_0.

The allowed prefixes of A_0 switch monotonically from forbidden to allowed, and suffixes oppositely. Thus at some interior bag P the prefix ending at P and suffix starting at P are both allowed. Delete whole P and the site set at S_3, costing <=2d+1+m<=B. Every component now misses one of these two allowed arcs, so no avoiding egg exists. This contradicts h>B and proves the upper bound. No assumption on any unselected bag is used.

## 4. Exact three-mark hitting number by corridor flow

For M of size three, a hitter is exactly a deletion set leaving no component meeting two distinct marked bags. Partition the ring into the three clockwise corridors between consecutive marks, including unmarked interior bags. Each corridor has endpoint groups consisting of the relevant outgoing/incoming d ports at its two marked endpoint bags, plus the endpoint hubs. Distinct corridors have disjoint interior vertex sets and disjoint marked leaf endpoint groups; only marked hubs are shared. Use the original adjacencies in each corridor. Including within-endpoint edges on its endpoint group does not change existence of a path between endpoint groups, since a path can be trimmed to last departure from its first group and first arrival at its second.

For a fixed choice D of deleted marked hubs, remove those hubs, and declare the other marked hubs undeletable. In each corridor compute the minimum number of deletable vertices whose removal disconnects the two endpoint groups (deleted endpoint leaves are permitted). Denote this value f_j(D), with infinity if no separator exists. This is the ordinary vertex-split maxflow: split each vertex into in/out with capacity one if deletable and capacity N+1 otherwise, represent edges by both directed adjacency arcs of capacity N+1, connect the source to first-group in-nodes and second-group out-nodes to sink with capacity N+1. N is the number of original vertices, so an optimal finite separator is detected exactly.

Then

    tau(M) = min_{D subseteq M} (|D| + sum_{j=1}^3 f_j(D)).

Indeed, any surviving path meeting two distinct marked bags has a subpath from its last departure at one mark to its first arrival at a different mark without visiting any other marked bag; this subpath is wholly in one corridor. Conversely a surviving corridor path directly violates the hitter condition. For fixed marked-hub choice the deletable vertices belong to disjoint corridors, so their independent minima add. Every global hitter supplies such local separators, and their union plus D is a global hitter. This proves the formula, requiring only O(n^3) three-mark choices and a constant number of polynomial maxflows per choice.

## 5. Five bags with partial cross edges force five marks

Now n=5,d=2, and choose one cross edge in each bag. Each chosen edge extends through its two external leaf matching edges to a four-leaf path spanning three consecutive bags, one path for each possible middle bag. Every leaf belongs to at most two of these five designated paths: its unique external matching link can be used only for the two adjacent middle bags. All endpoints of the leaf bundle on one link likewise occur only in those same two paths. This holds without any alignment across different bags.

We show tau(all five marks)>=8 by contradiction with a hitter H of <=7 vertices. Every surviving component would have to meet at most two bags. Let s be the number of deleted hubs.

* s<=1 leaves a run of at least three surviving hubs, impossible.
* s=2: either a run of three survives, or the survivors form an adjacent pair and an isolated singleton. The pair must have both its exterior leaf bundles blocked, since each surviving leaf in a hub bag is joined to its hub and an intact edge beyond the pair would create a third bag. The singleton needs at least one of its incident leaf bundles blocked, or it joins both neighbors. These three links are distinct; blocking them costs 6 leaf deletions, plus two hubs, contradiction.
* s=3: two hubs survive. If adjacent, both exterior bundles must be blocked; if not, each singleton needs at least one incident bundle blocked, and these are distinct. At least four leaves are needed, exhausting the budget. The remaining three unblocked links include two consecutive links. Every leaf on those links survives, as all four leaf deletions cover the two blocked bundles, which have disjoint endpoints from all other bundles. The designated through path on the consecutive unblocked links survives.
* s=4: the sole surviving hub needs one incident leaf bundle fully blocked, costing two leaves. All leaves on that bundle meet at most two of the five designated paths. The at most one further leaf deletion meets at most two more. At least one designated path survives.
* s=5: at most two leaf deletions remain, hitting at most four designated paths.

All cases contradict the hitter condition. Thus sn=8 by the universal upper bound, using the five-mark majority eggs.

Suppose further that every p_i=1. Each unmarked site can be blocked at cost two (hub plus a cross-edge vertex cover). Every three-mark set on five bags has clockwise gap lengths 1,1,3 or 1,2,2, up to rotation/reflection. For gaps 1,1,3 delete the common marked hub of the two length-one gaps and cover their two leaf bundles (cost five), then block any interior site of the third corridor (cost two). For gaps 1,2,2 block the single direct link by one hub and two leaves, and the two intermediate sites by two deletions each. In either case a hitter of <=7 exists. Principal orientations have tau=5. By uniqueness of the circular majority code and the formula of Section 1, any genuine order-eight scramble therefore uses all five marks. This is an exact certificate-size obstruction, even with just one cross edge in every bag and arbitrary external matching permutations.

## 6. Exact FPT in bag count and leaf-only treewidth

For every odd M, list all inclusion-maximal proper cyclic intervals containing at most q marked bags. Call these forbidden labels (there are O(n^2) possible intervals before taking maxima). A deletion set is a hitter for M iff each surviving vertex can be given a forbidden label containing its bag index, such that adjacent surviving vertices have identical labels. In one direction, each surviving connected component has a proper interval projection containing <=q marks, and it lies in some maximal such interval; give its vertices that label. Conversely each connected component lies in the single label of its vertices and meets at most q marks.

Each vertex can therefore take the deletion state (cost one) or an admissible label (cost zero); a real adjacency permits either endpoint deleted or requires equality. Fix the states of all n hubs, enumerating at most (1+n^2)^n choices. Check the hub-hub edges. For a surviving hub, every surviving leaf in its bag is constrained to its label; for a deleted hub, the leaf's original domain remains. Extra internal edges to the hub make no difference. All remaining constraints are pairwise relations on the leaf-only graph with finite domain size <=1+n^2 and unary costs.

Given a tree decomposition of leaf-only width u, the standard finite-domain minimum-cost CSP DP over it computes the exact optimum in f(n,u) N^{O(1)} time: store minimal partial deletion cost for each assignment of the current bag of the decomposition, enforce each leaf edge once, and combine introduce/forget/join nodes with shared assignments. A suitable decomposition can be found by uniform FPT treewidth testing. Minimize over hub choices, then maximize over 2^{n-1} odd M with Section 1's cap. This proves the claim. If the leaf graph has degree at most two, use an elementary path DP (for a cycle condition on the first state), which is the implementation below.

This algorithm is not exponential in d for fixed n,u, unlike explicit enumeration of all deletion sets or local port masks. It does not imply k-only FPT on arbitrary graphs or remove the dependence on bag count in this particular hitting optimization.

## 7. Exact regression

[Standard-library checker](../sims/partial_through_ring_agent29.py), seed 2920261203:

    PASS {'literal_deletions': 1887146, 'label_dps': 376,
          'three_mark_flows': 392, 'rings': 80,
          'four_bag_formula': 36, 'four_site_bounds': 52,
          'five_mark_order8_deletions': 1922800,
          'five_mark_three_mark_failures': 40, 'five_mark_examples': 4}

For the 80 small rings it varies cross graphs, same-side edges and external matchings, computes literal clipped hitting numbers over all odd M, compares all three-mark flows and all matching-only path/cycle label DPs, checks the n=4 formula and the four-site bound. Four further n=5,d=2 examples have exactly one cross edge per bag and randomly permuted external matchings; every seven-vertex deletion is checked against the five-mark orientation, and all ten three-mark hitting optima are computed by flow for each example. The proofs above are analytic and not restricted to these finite examples. Independent review and external priority remain open.
