# Ordinary scramble FPT over an arbitrary bounded core at the tight strip threshold

**Agent 46, 2026-11-30. Candidate partial theorem; independent mathematical review and external priority remain pending.** This strengthens the many-strip theorem at k=2r+1 by removing the connected-core hypothesis. It combines arbitrary-component saturation, the one-coordinate cut encoding, and the all-cheap-cactus shuffle. It does not assert unrestricted k-only fixed-parameter tractability.

## 1. Statement

Let A be a supplied set of a vertices in a finite loopless multigraph G. No connectivity assumption is imposed on G[A]. The components outside A are supplied strips. A strip consists of m>=2 layers of exactly r vertices each; every layer induces a connected multigraph. Consecutive layers are joined by a perfect matching of r unit edges, and each vertex of each end layer has one unit edge to a specified vertex of A. Anchors may repeat. There are no other interlayer edges, edges between different strips, or edges from strip interiors to A. Different strips may have different lengths and different connected within-layer graphs.

**Theorem.** For k=2r+1, ordinary k-SCRAMBLE is uniformly FPT in k+a on this supplied-decomposition class. The number of strips, their lengths, and the multiplicities inside their layers and inside A may be unbounded.

The input may be disconnected: run the algorithm on its connected components, restricting the supplied core and strips in the evident way. A scramble of positive order cannot have eggs in two different connected components. Below G is connected.

The proof gives a constructive finite-state decision algorithm. Section 1a removes the supplied-decomposition requirement by recognizing and discovering a smallest core parameter. No bound on that parameter in terms of k alone is claimed. At thresholds above 2r+1 the exact two-transition argument below no longer applies.

## 1a. Uniform recognition and discovery of the core

The supplied-decomposition restriction can be removed by parameterizing the least possible core size. For an odd k>=3 put r=(k-1)/2, and define eta(G,k) to be the minimum |A| for which G-A has the strip decomposition in Section 1. The empty collection of strips is allowed, so A=V(G) shows eta(G,k)<=|V(G)|.

**Strengthened theorem.** For odd k>=3, ordinary k-SCRAMBLE is uniformly FPT in k+eta(G,k). Neither the core, the layers, nor eta need be supplied.

Here is an explicit uniform recognizer for a proposed bound a. Any graph with such a decomposition has treewidth at most a+2r-1: use bags containing A and two consecutive layers, join the path decompositions of different strips at a common A bag, and cover G[A] in that bag. First test this width bound by a constructive fixed-parameter treewidth algorithm. If it fails, no decomposition of the proposed size exists. Otherwise use the resulting edge-incidence decomposition, of width at most max(a+2r-1,2), to evaluate the following MSO2 condition and extract its witnesses.

Quantify a vertex set A with |A|<=a and an edge set F with both endpoints outside A. The connected components of (V(G)-A,F) will be the layers. A component of one vertex is allowed when r=1. Impose these requirements:
1. Every F-component has exactly r vertices. It is consequently connected in the original graph.
2. Every F-component has exactly one or two distinct neighboring F-components, where adjacency means that an original edge joins the two components.
3. For each adjacent pair of F-components, the original intercomponent edges form a unit perfect matching: every vertex on either side has exactly one edge to the other component.
4. If an F-component has one neighboring F-component, every vertex in it has exactly one original edge to A. If it has two neighboring F-components, none of its vertices has an edge to A.
5. Every connected component of G-A contains an F-component with exactly one neighboring F-component.

Component and connectivity predicates are MSO-definable by reachability with the appropriate allowed edge relation. Distinct F-components can be named by representative vertices. The exact bounds r, a, one, and two are expressed by bounded cardinality formulas; edge uniqueness uses the edge-incidence sort, so parallel occurrences are counted correctly. Thus this is one effective formula of length f(k+a), with no quantification over a family of vertex sets.

The conditions are necessary for the supplied strips: take a spanning tree in each layer as F. Conversely, the simple quotient of each connected component of G-A by its F-components is connected, has all degrees one or two, and has a degree-one vertex. It is a path with at least two vertices. Conditions 3 and 4 give exactly the unit matching and end-attachment requirements of Section 1. Arbitrary original edges inside a layer are allowed, and no core-connectivity condition is imposed. Therefore the recognizer is exact.

The witnesses A,F construct the decomposition: take F-components as layers, order each quotient path from an end, and propagate rail labels along its perfect matchings. This is polynomial work after model checking.

Try a=0,1,2,4,... until recognition succeeds. If eta>0 the first successful a is at most 2eta; the zero case is handled separately. Uniform recognition and the subsequent supplied-decomposition algorithm take f(k+eta)|G|^{O(1)} time in total. For a disconnected graph one may recognize the whole decomposition by the same formula or handle connected components; the maximum scramble number over components is the ordinary scramble number.

This parameter can grow with the graph. The theorem does not bound eta by k and does not settle general k-only FPT. Its recognizer is a proved MSO algorithm, not an implemented solver in the companion finite checker. The formulation is also a specialization of the many-strip recognition argument, with its core-cut restriction omitted.

## 2. Localization, saturation, and a bounded enlarged core

Every egg of every order-k scramble meets A. Fix a strip, map all vertices outside it to one retained vertex, and map each layer to a vertex. The image lies on a cycle with all edge bundles of capacity r. This projection need not be a graph minor: it is only a map under which a connected set has connected image and each displayed cut lifts to an actual cut of at most 2r edges.

Two disjoint egg projections could be separated by such a cut. Thus all egg projections are pairwise intersecting circular intervals. If an egg avoids the retained vertex, choose an inclusion-minimal such projected interval. Any other interval that avoids its endpoints and meets it lies strictly inside it, contradicting minimality. Its two endpoint layers therefore hit every egg with at most 2r vertices, contrary to order k. This excludes every egg entirely inside the selected strip. A connected set avoiding A lies in one strip, proving localization. In particular a<k is an immediate NO.

Apply the arbitrary-component saturation theorem: for each anchor SET S subset of A, retain any min(k,n_S) of the components of G-A with that anchor set. The retained components need not be isomorphic. Directed order-k decision, and therefore ordinary decision by localization, is preserved. There are at most

    M <= k(2^a-1)

retained strips. This theorem and its proof are in component-saturation-agent46.md.

Let A' contain A and both end layers of every retained strip. Then

    a' := |A'| <= a+2rM.

Strips with two layers are absorbed completely. The remaining residual strips have at least one layer, still have connected r-vertex layers, and have r-matching bundles between consecutive layers and from each end to A'. Their two end attachment bundles now meet connected absorbed layers. Each end of a residual strip therefore attaches within one connected component of G[A'].

Keep the original A marked. Final eligible eggs will still be required to meet A, not merely A'.

## 3. Pure cuts and the cactus skeleton

Construct a multigraph R. Its core vertices are the connected components of G[A']; each residual layer is one further vertex. Each r-matching bundle is represented by one unit R-edge. Parallel R-edges are permitted, for example when a one-layer residual strip attaches twice to the same core component. There are no loops. Each residual-layer vertex has R-degree two. R is connected.

A pure cut is constant on every component of G[A'] and every residual layer. Its capacity in G is exactly r times its R-cut size. Consequently the pure cheap cuts are precisely the R-cuts with at most two edges.

Partition V(R) by local R-edge connectivity at least three. Every R-cut of size at most two is a union of classes. Form Q by identifying each class and discarding loops, retaining parallel edges. Distinct Q-vertices are separated by a cut of at most two edges: take such a separating cut in R, which is a union of classes. Thus Q has no pair joined by three edge-disjoint paths.

It follows that Q is a cactus multigraph, allowing two-edge cycles. A noncactus block contains a theta subdivision, whose branch vertices have three edge-disjoint paths; a graph without such a block has only bridge and cycle blocks. Every Q-bond consists of a bridge or two links of a single cycle. Its lift to G is a cheap pure cut, of capacity r or 2r.

Only core vertices of R can occur in a nonsingleton three-edge class: any residual-layer vertex has degree two and can be separated from every other R-vertex by its incident edges. Thus every nonsingleton class is supported inside A'. Fibers of Q need not be connected in G, but the fibers that are not individual r-vertex layers are all contained in the parameter-bounded set A'.

This qualification is essential. The algorithm does not apply the connected-part version of the cactus theorem without checking its hypotheses. It uses the actual bounded common core to handle these possibly disconnected fibers.

If an original pure bond projects to Q, its two projected shores are connected because each original connected shore maps to a connected Q-subgraph. Thus it projects to a Q-bond. Conversely every Q-bond is an actual cheap G-cut; connectedness of its lifted shores is unnecessary for orienting it.

## 4. Every remaining relevant cheap bond has one free coordinate

Consider a cheap bond of G whose two shores meet A'. Color its vertices by its shores. Every monochromatic connected component inside a residual strip must reach an end of that strip: otherwise it would be disconnected from the nonempty same-colored core shore.

A mixed layer contributes at least one internal crossing edge because its layer graph is connected. There are at most 2r=k-1 mixed layers in total. Within each strip the sequence of pure-layer colors changes at most once. A mixed run between pure layers of the same color is impossible, since its opposite-colored vertices could not reach an end. Consequently every long strip has one of the forms

    P d^u S,
    P d^u W (1-d)^v S,

where P,W,S are words of mixed layers, their total length is below k, and u,v>=1 where used. A strip with fewer than k layers can instead be described by its entire coloring. In the first form all nonconstant information is at bounded distance from its ends. The second form has one freely varying position, the location of W or of the pure-color switch when W is empty.

Call a strip transitioning if it has pure layers of both colors. It contributes at least r crossing matching edges: each of its r edge-disjoint rails has endpoints of opposite colors at those pure layers.

Suppose two residual strips transition. They contribute at least 2r crossing edges. As the cut has capacity below 2r+1, these are all its crossing edges. There are no crossing edges inside A', no mixed layers, no crossing end attachment edges, and no additional transition anywhere. The cut is pure.

Therefore every nonpure cheap bond splitting A' has at most one transitioning residual strip, and hence at most one free coordinate globally. No connectivity assumption on the original or enlarged core was used.

Enumerate candidate cuts consisting of a nonempty proper subset of the individually labeled A' vertices, bounded end words for each residual strip, optionally one transitioning strip with its bounded middle word and one free coordinate, and full colorings of short residual strips. Retain only actual cuts of capacity below k. This family contains every nonpure cheap bond splitting A'; it may contain additional genuine cheap cuts, which cause no difficulty. Its size is at most f(k+a) times the total number of layers. A short strip has fewer than k layers, and M,a' are parameter-bounded.

## 5. Relational encoding of the one-coordinate cuts

Include the actual G vertices and actual adjacency, a coordinate path for each residual strip, row labels for its r rails, and a relation joining an actual layer vertex to its coordinate. Include two endpoint coordinates for each residual strip in the permanent common boundary; these correspond to the absorbed end layers and root the coordinate order. Each strip has its own unary identifier, permissible because M is parameter-bounded. Individually label all A' vertices.

Each candidate cut is represented by one cut node. A node with a free coordinate is adjacent only to that coordinate. A node with no free coordinate is adjacent to a fixed auxiliary root. Its unary type records the full bounded collection of templates and the selected A' subset. The number of types depends only on k+a.

The represented shore membership predicate Member(v,c) is MSO-definable. For core vertices it uses individual core labels and the type's core subset. In a residual strip it uses its identifier, rail labels, coordinate order, and bounded offsets from the ends or the cut node's attached coordinate. Directed path order and fixed bounded offsets are MSO-definable. No edges are added from a cut node to all vertices of its shore.

A single monadic set O of cut nodes chooses one shore of every represented cut. Keeping O inside the complete global MSO sentence preserves correlations between these choices, the hitting set H, and each connected egg. This is not a collection of separate marginal feasibility tests.

## 6. Orienting the pure cactus cut system

For any order-k scramble and any cut of capacity below k, there is a unique shore containing a whole egg. If no whole egg lies on either shore, selecting one endpoint of each crossing edge hits every connected egg with fewer than k vertices. Whole eggs on opposite shores contradict the egg-cut bound. Every egg intersects the chosen shore.

The block-incidence tree of Q represents cheap pure cuts. Their chosen sides orient that tree toward a unique sink. A bridge-block sink is impossible because its two incident links display the same cut with opposite orientation. Hence the sink is a Q-vertex or a cycle block.

For a vertex sink q, every egg meets the fiber X(q). Otherwise its connected Q-image lies in one component of Q-q, excluded by the corresponding cheap cut toward the sink. If q is a residual layer, |X(q)|=r<k makes this case impossible. For each remaining q, X(q) is a subset of A'; use the MSO condition that the egg meets X(q). This alone forces intersection with the chosen shore of every pure cheap cut.

For a cycle sink B, delete the links of B and take one bead at each cycle vertex, including all off-cycle material there. These beads partition the actual vertices. Their induced subgraphs may be disconnected, but all edges between distinct beads follow the cycle links. Every egg meets at least two beads. Its projected circular interval on B meets every other egg's interval, since two disjoint intervals are separated by a pure cheap pair of cycle links.

There exist two distinct bead positions p,q meeting every projected interval. Take the endpoints of an inclusion-minimal proper interval, or any two positions if every interval is the whole cycle. All such proper intervals have at least two positions because every egg meets at least two beads. An interval missing both endpoints but meeting the selected interval lies strictly inside it, contradiction.

Enumerate p,q. They split B into two arms. The choice at a cut using two links on one arm is forced toward the anchors, because no egg lies in its anchor-free interval. The only remaining choices are pairs consisting of one link from each arm. Their p-shores are nested monotonically in both coordinates, so the positive choices form an upward-closed grid. Equivalently, they are represented by a shuffle of the first arm in forward order and the second arm in reverse order. Every such monotone choice is realized by a shuffle.

This is the exact shuffle lemma used in cheap-cactus-small-shores-fpt-agent46.md and the prior mincut-cactus work. Its proof uses actual whole-egg orientations, not pairwise consistency as a sufficient substitute for a scramble.

For a fixed shuffle, a finite marked cycle and a successor path on its shuffle events make the chosen side of every cross-arm cut MSO-definable: remove the two cycle links to define the p-shore, and compare the two event positions in successor order. Bead membership transfers that shore to actual vertices.

## 7. A bounded-width term that includes both cut systems

This section checks the interaction that is not automatic from the two separate results.

For a vertex sink, use the baseline strip decomposition with all A' vertices, endpoint coordinates, and the fixed root retained in every main bag. Mark X(q) by a unary predicate. This already has width f(k+a); no pure-cut marker structure is needed.

For a cycle sink, retain a permanent common boundary containing all actual A' vertices, all residual-strip endpoint coordinates, the fixed root, and the bead markers for beads containing any A' vertex. There are at most a' such bead markers. For a cycle case also retain the two anchor bead markers and their interface vertices and coordinates. The permanent boundary has size f(k+a), independent of every strip length.

Every cycle bead with no A' vertex is exactly one residual layer. Each noncore R-vertex has degree two and remains a singleton Q-class, so a cycle vertex of this kind has no off-cycle attachment. Conversely every bead containing off-cycle branches or a nonsingleton class contains an A' vertex.

A residual strip is either traversed wholly by B, or all its residual vertices lie inside one core-bearing bead. Its internal vertices have degree two in Q, so a cycle cannot enter or leave such a strip in the middle. Thus a core-bearing bead can be constructed from the bounded common core and a collection of entire residual strip paths.

Precompute a boundaried graph term for each bead. Include all permanent boundary objects as isolated labeled copies, to be identified later. Insert the actual adjacency and coordinate relations internal to that bead, its bead memberships, and every candidate cut node whose free coordinate lies in it. Put no-free-coordinate cut nodes at the permanent root. Core adjacency and the memberships of A' vertices are inserted once in the common central piece.

The induced strip pieces have decompositions consisting of the common boundary plus two consecutive layers and their coordinates. A cut node sits in a small attached bag at its single coordinate. A bead marker adds one label. Consequently every bead term has width f(k+a), even when its actual induced graph is disconnected. Interface vertices incident with a cycle link are at most r per link, and there is at most one additional coordinate-path edge across that link. Retain both incident interfaces in the bead boundary.

Join both anchor bead terms exactly once at initialization. Process the two cycle arms in a selected shuffle, as in the cactus construction; every other bead term is joined exactly once when first reached. An event reaching an already initialized anchor only inserts its link relations. At each step join the next bead term using the permanent labels; insert the actual matching-bundle edges and the coordinate-path edge to the preceding bead on that arm, the cycle link marker and its incidences, and the successor edge from the preceding shuffle event. Retain the two moving frontier interfaces, the anchors, and the permanent common boundary. Forget the old frontier after its last use. Only f(k+a) labels are simultaneously needed.

All actual edges are preserved. Coordinate paths are also preserved across bead boundaries, so cut-node membership formulas continue to refer to the correct global strip order. A candidate cut node is introduced exactly once at its one coordinate (or root); it is not duplicated as separate local orientation choices.

The labels for original frontier objects are determined by the two grid coordinates. The preceding shuffle event may depend on the route through the grid, but it always occupies one reserved role label: all its cycle incidences and unary types were inserted at its event, and its sole remaining use is the next successor edge. Its original identity therefore does not enter the state.

The final MSO sentence is:

    there exists a set O of candidate-cut nodes such that
    for every actual vertex set H with |H|<k
    there exists a nonempty connected actual vertex set E disjoint from H,
       E meets the original A,
       E satisfies the chosen pure-cactus sink/anchor conditions,
       E intersects every shuffle-selected pure cross-arm shore,
       E intersects the O-selected shore of every candidate cut node.

For a vertex sink, replace the cycle conditions by E meeting X(q). Connectivity uses only actual adjacency. Formula length and term width depend only on k+a.

Use the constructive graph-term automaton form of uniform MSO model checking. At a grid position (i,j), store the set of whole automaton states attainable by consuming those prefixes of the two event lists. Transitions glue the fixed next bead term and perform the prescribed finite introduce/glue/forget operations. Complete states retain the joint information about O, H, E, connectivity, and every membership predicate. The algorithm never collapses these to independent tests.

There are polynomially many sink, anchor, and grid choices; each grid has at most the product of its arm lengths many cells. State sets and transition tables depend only on k+a. This gives f(k+a)|G|^{O(1)} time.

## 8. Exactness and scope

Necessity follows from localization, the true scramble's unique orientations of every cheap cut, the pure-cactus sink and anchor lemmas, and the surviving egg for each H.

Conversely, take all connected sets satisfying the final egg predicates for an accepting term and its set O. Their hitting number is at least k. If two such eggs were separated by a cheap cut, an inclusion-minimal edge separator gives a no-larger bond separating them. Both eggs meet the original A, so both shores of this bond meet A' as well.

If the bond is pure, its projected Q-bond is one of the cheap cactus cuts handled by the sink and shuffle predicates. If it is nonpure, Section 4 places it in the enumerated one-coordinate family. In either case all eligible eggs meet a single chosen shore, so two whole eggs cannot be on opposite shores. This contradiction proves egg-cut number at least k.

The algorithm therefore solves ordinary k-SCRAMBLE exactly on the stated supplied-decomposition class. It permits a disconnected induced core, arbitrarily many strips before saturation, arbitrary strip lengths and varying connected layer graphs, and repeated anchors. The case k=5 gives any number of ladder strips over an arbitrary supplied bounded core.

The proof uses the threshold equality k=2r+1: two transitioning strips exhaust the cheap-cut budget and force a pure cut. It does not replace a strip by a shorter one, does not assume equality of terminal cut functions suffices for replacement, and does not assume that the full family of cheap cuts is a cactus family.

Supporting ingredients are component-saturation-agent46.md, thin-strip-context-fpt-agent46.md, many-strip-context-fpt-agent46.md, and cheap-cactus-small-shores-fpt-agent46.md. The MSO metatheorem is Courcelle's constructive bounded-width graph-term theorem; the existing manuscripts cite the primary sources, including Connor et al., https://arxiv.org/html/2311.17342v3, Theorem 6.1 and Question 6.4.

This is a candidate extension of partial FPT results. No general k-only FPT claim, independent-review claim, or original-solution count change is made.


## 8a. One-ended tails require only extra core vertices

The theorem also immediately handles a supplied core with ordinary two-ended strips and t one-ended tails of the same layer width r. A tail has the same connected layers and successive unit matchings, but only its attached end has the r unit edges to the core.

For a tail of at least three layers, move its free end layer into the core. The remaining layers form a valid two-ended strip. Absorb a tail of one or two layers completely. The resulting valid core has size at most a+2rt. Consequently eta(G,k)<=a+2rt, and the decision problem on this class is FPT in k+a+t. With at most two tails it is FPT in k+a. This uses the arbitrary-core theorem directly; no change to the cut encoding or recognizer is needed.

## 9. Targeted finite check

The companion disconnected-core-strips-check-agent46.js was executed on its exact submitted bytes in JavaScript V8. It checks post-absorption models with connected core parts, connected layers, and unit matching bundles; its planted examples include two parallel strips and a three-path theta whose three-edge class has disconnected original core preimage.

With xorshift32 seed 461133, four planted and 180 generated models (r=1,2,3; at most 18 actual vertices) gave:
- 1,424,012 original cuts examined, including 3,932 cheap cuts;
- 1,577 cheap bonds splitting the enlarged core, including 980 nonpure bonds;
- 39 cheap cuts with two transitioning strips, all pure;
- 597 pure-bond projections, all connected-shore quotient bonds with the correct capacity;
- 1,797 cheap skeleton cuts, 513 cactus blocks, and 289 whole-strip cycle checks;
- two nonsingleton three-edge classes supported on disconnected original core components.

All assertions passed. The assertions cover the mixed-layer template restrictions, the two-transition purity implication, the cactus skeleton, the location of nonsingleton classes, whole-strip placement on a quotient cycle, and projection of original pure bonds. The exact JSON report is disconnected-core-strips-check-agent46.json. These finite checks corroborate the new structural lemmas; they do not implement the MSO solver or constitute independent persistent-identity review.
