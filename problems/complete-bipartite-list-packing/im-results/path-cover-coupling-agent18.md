# Cycle-hitting path coupling for arbitrary pairwise overlap graphs

Agent 18, 30 November 2026. Candidate analytic partial theorem on Cambie–Hämäläinen Question 10 (arXiv:2303.01944v2). Independent review and comprehensive novelty assessment pending.

## 1. Statement

Consider n<=d rows of d colours each. Each nonprivate colour belongs to exactly two rows. Let G be the underlying simple overlap graph; its edge e represents a bundle of a_e>=1 distinct colours common to its two endpoint rows. Put P=sum_e a_e and suppose P<d.

For a simple path W=(v_0,...,v_l), write a_i for the multiplicity of edge v_(i-1)v_i (1<=i<=l). At each internal index i, put b_i=min(a_i,a_(i+1)). Define its paired-slot probabilities in the forward/backward directions by
    rho_i(+)=b_i/a_(i+1),  rho_i(-)=b_i/a_i.
Choose disjoint unordered pairs of internal indices. For each pair {p,q} put m=min(b_p,b_q) and
    A_pq(sigma)=1-rho_p(sigma)rho_q(sigma)(1-1/(d-2m+1)).
Call the paired path admissible when
    alpha_W(+)+alpha_W(-)<=1,
    alpha_W(sigma)=product_{pairs {p,q}} A_pq(sigma).

**Theorem.** A fixed-label column-cap law exists if G has a collection of admissible paired paths with:
1. pairwise edge-disjoint paths;
2. every simple cycle of G contains the complete edge set of one of these paths.

There is no restriction on reuse of paired rows across paths; each occurrence uses its own disjoint binary group. The stronger compatible path/cycle theorem is in Section 7.

Here the column cap means every distinct n-set appears at a given label with probability at most d^(-n). Paired rows may have arbitrary further incident colours; they need not have degree two. A paired row can be an endpoint, a paired internal vertex, or an unpaired internal vertex of a different path.

In particular, every path with at least four internal vertices (five edges) is admissible using at most two pairs, regardless of its bundle multiplicities. Every three-edge path with monotone edge multiplicities is admissible using its two internal vertices. Consequently, if each simple cycle of G contains a degree-two chain of at least five edges, one may take disjoint such chains (or suitable subpaths in cyclic chains), whenever the cycle-cover condition holds for the selected paths. In particular every subdivision obtained from an arbitrary simple core by replacing each core edge by a path of at least five edges satisfies the theorem. More generally, replacing just the edges of a feedback edge set by such paths suffices. The core can have unbounded treewidth and overlapping cycles.

For n=d, d>=8, sparse Hall repair from the earlier cactus note gives the sharp Q10 bound t<d^(d-1); pairwise colours cannot be common to all d rows. The P>=d universal-profile regime and d<=11 already established finite orders apply as before. Whole-row block gluing also allows mixtures of covered path systems and arbitrary earlier covered blocks.

## 2. Baseline and frozen data

First make type assignments, where a shared type is an edge bundle, and private colours are individual types. Each row is to assign its prescribed multiset of types to the d labels. Independently sample a uniform type assignment in every row, using the following equivalent sampling rule for a paired row v_i on path W. For every paired occurrence at a row make a binary group of its two path types. Edge disjointness makes these groups disjoint. Choose a uniform partition of its d labels into all the groups with their prescribed sizes, and the remaining outside labels. Fill outside labels by an independent uniform multiset permutation of outside types. Independently inside each group choose a uniform matching of b_i unordered pairs. On each pair put the two path types in an independently fair orientation. The unmatched labels take the larger type. By label symmetry this gives a uniform type allocation with its required counts. Forward sign means type e_(i+1), backward sign e_i. Unpaired rows have independent uniform full type assignments.

Freeze the chosen group label sets, the outside type choices, the slot matchings and the type assignments of all unpaired rows, but not the fair orientations on matched slots. At a fixed label j call a path entered and active if all its internal rows use one of their two incident path types and at least one endpoint uses its adjacent path edge type. This event is measurable in the frozen data: for a paired occurrence on the path membership in its own distinguished group is frozen, and for an unpaired occurrence its relevant types are outside every distinguished group of that row, because paths are edge-disjoint. Endpoint choices relevant to entry are likewise outside any distinguished group at that endpoint. The remaining choices are frozen in full.

If an entered active path has a distinct column type tuple, all its internal signs must be forward when entered from v_0, or all backward when entered from v_l. Indeed the entering endpoint takes the first edge type, so the first internal vertex must take the next one to avoid repetition; induction propagates along the whole path. If both endpoints enter, no distinct type tuple is possible.

## 3. Simultaneous path-pair couplings

For each chosen pair of internal rows use the two-matching trail construction from [arbitrary cycle bundles](arbitrary-cycle-bundles-agent18.md), Section 2, on the union of their slot matchings. Mark as constrained precisely those labels where their path is entered and active and both selected rows are paired. Conditional on the frozen data, orient the trails to give opposite forward signs at every constrained label, except the relaxed vertices necessary to ensure independence at all unconstrained vertices. Specifically, join the two incident halfedges at each constrained vertex, and orient independently the resulting open and closed trails. If a cycle component has exactly one unconstrained vertex, relax one additional constraint, splitting its trail into two. At every unconstrained or relaxed label with two matched slots the bits are independent fair bits; at a label with only one matched slot its bit is fair. Each row has its required type counts regardless of the resulting orientations.

The frozen marking rule is independent of every orientation being modified. Therefore these couplings can be performed independently for all binary-group pairs conditional on the frozen data; groups sharing a row occupy disjoint slots. They are one simultaneous random board law, not separate couplings for individual prospective leaves.

At an enforced constraint an entered active path cannot have distinct types, by the propagation lemma. At all other labels the pair's type law equals its independent baseline conditional on frozen data. Thus any specified distinct type tuple has probability at most its baseline, with the following additional suppression estimate.

Fix a distinct ordered colour tuple f at label j using only one colour per bundle (the colour alignment is described below). Conditional on f under the independent baseline, the probability a row is paired at j is rho_i(sigma) when its chosen path type has sign sigma. These statuses and the conditional row matchings are independent between rows. Conditional on both members of a pair being paired, their matchings are independently uniform matchings of their respective sizes with j paired, by label symmetry. The switching bound of [arbitrary cycle bundles](arbitrary-cycle-bundles-agent18.md), Section 3, shows that the probability j lies in a degree-two cycle component of their union is at most Q=1/(d-2m+1). A constraint can be relaxed only in such a component, regardless of the marked set. Thus if f enters an active chosen path in direction sigma, its normalized surviving probability is at most alpha_W(sigma). More explicitly its conditional surviving mass, relative to the independent baseline, is bounded by the indicator that each chosen pair either is not both paired at j or has a degree-two cycle component there. Each event depends only on that pair's two matchings and paired statuses. The events for pairs on disjoint rows are independent under the baseline conditional on f. At a fixed label two entered active paths cannot both use a paired occurrence of the same row with different binary groups. In particular for the chosen paths lying in distinct vertex-disjoint directed SDR cycles used below, the bound is the product of their alpha factors.

To complete the board, for each edge bundle independently couple the two endpoint bijections of its colours to their type slots so that they agree at every common type label: choose a uniform injection of the bundle colours on common labels, then independently uniformly complete the bijections at both ends. Fill private types by their already fixed colours. Every tuple with a repeated bundle type is now nondistinct. For a tuple with distinct types the conditional chance of its specified colour choices is the product of 1/a_e over its chosen bundle types, exactly the baseline conditional chance. This works even though the full row type permutations need not retain their independent distribution. All type count and colour permutation constraints hold, and no new distinct tuple probability is introduced.

## 4. Factorization over overlapping cycles

Fix a prospective distinct colour set B. If it contains two colours from one bundle it cannot occur, since both would have to be chosen at that bundle's two endpoints and the aligned colours agree. Otherwise each private colour forces its row, and every remaining SDR chooses a distinct shared type. Relative to one reference SDR f, draw an arc from each shared-colour row to the other endpoint of its chosen edge. The resulting directed graph has outdegree at most one. Every alternative SDR is obtained by reversing any subset of its directed cycles: matching symmetric differences are alternating cycles, and relative to f each must follow these arcs. Conversely every such cycle flip is a legitimate matching of B. The directed cycles are vertex-disjoint; their lengths are at least three since B has at most one colour from each bundle. Therefore the SDRs are indexed by the 2^k choices of directions on k disjoint simple cycles.

For each of those cycles select one of the chosen paths contained in it, by hypothesis. In every SDR the selected path is entered and active, in the direction corresponding to that cycle's orientation. These selected paths' vertices, hence all relevant paired rows, are disjoint because they lie in distinct directed SDR cycles. The preceding suppression estimate bounds each ordered SDR's column probability by d^(-n) times the product of the selected paths' alpha factors; all other constraints can only reduce it. Sum over the 2^k SDRs, obtaining
    Pr(column j=B) <= d^(-n) product_{cycles C} [alpha_{W_C}(+)+alpha_{W_C}(-)] <= d^(-n).
The empty product covers unique SDRs. This proves the theorem for arbitrary overlapping cycles in G; only the cycles of an individual SDR are disjoint, which is enough.

## 5. Admissibility for long paths and monotone triples

Designate an internal row's minority sign + when a_(i+1)<=a_i and - otherwise; ties may be assigned +. If at least two rows have each designated sign, use one pair of each sign. In its own sign pair both rows are paired with probability one. Since 2m<d (two distinct edges of size at least m exist and P<d), each sign has surviving mass <=1/2, even before using the other pair, so the sum is <=1.

If there are at least four internal rows and one sign class has fewer than two rows, the other class has two consecutive rows (otherwise its size is at most two). Use those two consecutive rows. Their same minority sign makes the three consecutive edge multiplicities monotone. Write m and M for the smallest and largest of these three. For their designated sign both rows are paired with probability one; for the opposite sign the product of pairing probabilities telescopes to x=m/M. Thus the sum of survival bounds is
    Q+1-x(1-Q),  Q=1/(d-2m+1).
This is <=1 exactly when x(d-2m)>=1. But d>sum of the three multiplicities>=2m+M, giving x(d-2m)>m>=1. This also proves the three-edge monotone case directly. No dependence on core degree or d relative to core size occurs.

## 6. Exact regression and a non-cactus example

The standard-library [verifier](../sims/verify_path_cover.py) checks 164,730 positive multiplicity vectors of path lengths 5 through 8 with total below 20 at the hardest d=P+1. It also enumerates every distinct type tuple on three sample graphs, sums the rational suppression bounds separately for each chosen set, and checks all maxima <=1:
- six-row theta graph, two length-three paths and one direct edge: 610 tuples, 593 sets;
- ten-row theta graph, two length-five paths with alternating heavy/light bundles and one direct edge: 28,657 tuples, 28,546 sets;
- two cycles sharing a vertex, with a paired row of one path an endpoint of the other, and an extra bridge incident to another paired row: 3,715 tuples, 3,623 sets.

The first theta example has paths 0-2-3-1 and 0-4-5-1, and direct edge 0-1. Set the multiplicities in that order to (1,1,1,3,1,1,1), and take d=48. The exact parity-defect occupancy criterion fails: its left side minus right side is 23915/15925248>0. The simple overlap graph is not a cactus, and both selected paths are monotone and admissible. This illustrates actual additional scope of the path-cover construction beyond the previous occupancy and cactus laws. The arithmetic regression is not used as a premise of the proof.

## 7. Compatible path/cycle systems (stronger theorem)

Allow gadgets to be simple paths as above or simple cycles. On a cycle every row is internal; its two types are its preceding and succeeding edge around the chosen cyclic direction. Use the same rho, A, and alpha formulas, with cyclic indices. Every simple cycle is admissible, by the pair selection proof of Section 5 with cyclic adjacency: if one minority-sign class has fewer than two rows, the other has two cyclically consecutive rows, and their three edge types are distinct. If both classes have at least two rows, use two disjoint pairs.

At a cycle gadget mark labels where every row uses one of its two cycle types, rather than requiring endpoint entry. A distinct type tuple there has all signs forward or all backward, since a change from forward to backward repeats the intervening edge. A family of admissible paths and cycles is compatible if:
- Each paired occurrence creates its own binary group. All such groups at a fixed row are pairwise disjoint as sets of types.
- At every unpaired internal/cycle occurrence, the two gadget types are either disjoint from all distinguished groups of that row or exactly one of them. At every path endpoint, the path's incident type is outside all distinguished groups of that row.

These conditions guarantee that active/entry marking is measurable in the frozen group allocations and outside choices, and permit some shared gadget edges as well as row reuse. If every simple cycle of G contains a path gadget in its entirety or is itself a cycle gadget, the same proof gives the column cap. For each directed SDR cycle choose a covering gadget and apply the product estimate across those vertex-disjoint cycles. Even if other gadgets overlap the selected ones, their independent conditional group-pair laws can only suppress a distinct tuple, not increase it. Selected gadgets belonging to distinct SDR cycles never share a row, so no independence assumption across different groups of the same row is used in the product bound.

In particular any edge-disjoint cycle/path cover is compatible, with no restriction on the number of paired occurrences per row. The graph regression of Section 6 tests the earlier disjoint-row sufficient condition; this broader local compatibility extension is proved analytically and does not rely on that regression.

## 8. Frontier

The construction handles overlapping core topology when its cycles can be hit by appropriate compatible paths/cycles, including arbitrary feedback-edge subdivisions. Unrestricted short overlapping cycles and general mixed multiplicities remain open. Next: nonmonotone three-edge paths or gadgets requiring fewer paired occurrences. No complete original-problem count increment.
