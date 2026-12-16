# FPT on edge-class quotients with arbitrary cycles and bounded noncycle blocks

Agent 43, 2026-11-30, Issue #154. Candidate extension of [weighted cactus quotient FPT](weighted-cactus-quotient-fpt-agent43.md). Independent mathematical and priority review pending.

## Theorem

Let G be a connected loopless multigraph, k>=2, and Q its weighted quotient by pairwise edge connectivity >=k, as defined in the preceding cactus result. Let s be the maximum order of a block of Q that is neither a bridge nor a simple cycle (take s=2 when there is no such block). Ordinary k-SCRAMBLE is uniformly FPT in k+s. There is no bound on cycle lengths, number of blocks, global edge connectivity, or size of attached subgraphs. This is a promise-class extension, not a general k-only FPT algorithm.

## 1. Cheap bonds and a cheap fundamental tree

Use the same preprocessing: n<k implies NO, any edge class of >=k original vertices implies YES by singleton eggs, and tw(G)>=k implies YES by tw<=sn. Otherwise all classes have fewer than k vertices and obtain a width-(k-1) decomposition. Every cheap cut is a union of classes, and its capacity is exactly its quotient capacity. All quotient edge weights are <k.

A block means a maximal 2-connected subgraph or a bridge. The standard block-cut tree shows that after removing a block B's internal edges, Q has one component per B vertex; call these attached regions. Every bond of Q crosses edges in exactly one block. To see this, take any block with crossing edges, so it contains vertices of both shores. If another crossed block lies in an attached region at x, it contains a vertex on the shore opposite x. This vertex cannot be connected in that shore to the opposite-shore vertices of the first block: every path out of the attached region uses x. This contradicts connectedness of that shore. Conversely, every cut of B extends to Q with the same capacity by putting each attached region on the side of its B vertex. Consequently pairwise edge connectivity within B between its distinct vertices is <k: restrict a cheap separating Q cut to B, which cannot increase its capacity.

Construct a tree on V(B) for each block:
* for a bridge take the edge;
* for a cycle delete a minimum-weight edge z_B, as in the preceding result;
* for any other block take a Gomory-Hu cut tree of the weighted block.

Every fundamental local tree cut has capacity <k in the original block. For cycles, any cheap cut separating the endpoints of an edge e crosses e and another cycle edge, hence w(e)+w(z_B)<k. For a Gomory-Hu tree use its strong cut-tree property: the partition obtained by removing a tree edge is a minimum cut of its endpoints, not merely a pairwise distance label. Glue these local trees at their shared articulation vertices. The block-cut tree implies their union T is a tree on V(Q), and every fundamental cut is an extension of the corresponding local partition, of capacity <k.

Every order-k scramble has a unique chosen shore of each cheap cut, containing a whole egg; both shores cannot contain whole eggs, and if neither does, choosing one endpoint per crossing edge would hit all eggs with fewer than k vertices. Every egg intersects that chosen shore. The fundamental cuts of T thus have pairwise intersecting chosen subtrees, which have a unique common sink node t by tree-subtree Helly. Enumerate t. Write X for its original vertex class. Every egg intersects X or meets at least two branches of T-t; conversely that condition is precisely intersection with all fundamental t-shores.

A cheap bond in a block not containing t is forced toward t. Indeed the local tree of that block lies wholly in one branch of T-t. A vertex in any other branch has a tree path to t using no edges of that local tree, so each edge of that path can be replaced by a path in its own original block avoiding the crossed block's edges. Thus all vertices outside the specified branch are in the t-shore, and no whole egg lies on the away shore. This also handles bridge cuts. The only orientation choices not already forced occur in blocks incident to t.

## 2. Independent local choices

For each block B incident to t, its non-t attached regions together form one component of Q-t. For a bridge or cycle incident to t at an endpoint of its omitted edge, all orientations are forced because this component lies in a single T-t branch. Treat the entire component as one ordinary bead. For any other cycle, use the special-petal two-arm construction of the preceding cactus theorem: all pairs on one arm or containing the omitted edge are forced, and low cross-arm pairs have a monotone t-side choice on their partial grid. Extend by upward closure to a full monotone grid, encode as a shuffle of first-arm events outward and second-arm events inward. This handles arbitrary cycle length.

For a noncycle block B containing t, index its at most s-1 noncentral vertices by 1,...,|B|-1. Each attached region away from t is a bead, with its full original vertex set. Enumerate every nonempty subset U of the indexed vertices whose cut in B has capacity <k, recording the bitmask. Its away shore in Q is the union of precisely those beads (the t attached region contains the central class and all other petals). Enumerate all orientations of these cuts, at most 2^(2^(s-1)) choices. Some are not bonds; including them is harmless, because they really are cheap cuts, and a true scramble has an orientation for each one. Fundamental cuts may optionally have their choices fixed toward t; alternatively the global egg branch condition will enforce them automatically. No need to enforce consistency before the final test. Necessity selects the true choices of any given scramble.

## 3. MSO structure for these choices

Use the fixed relational structure of the cactus theorem: original adjacency, one bead marker per bead and central marker, membership, branch markers recording the T-t branch of each noncentral bead, special cycle markers and weighted link markers, cycle incidence and shuffle successor. For each small noncycle block add a block marker linked to its noncentral bead markers, label those with their local index (bounded by s-1), and label the block marker by the finite valid-mask and chosen-away-mask predicates. A noncentral bead belongs to exactly one branch of T-t, because its attached vertices connect to its local-tree vertex along tree paths avoiding t. Add auxiliary star edges from every small-block bead marker to the central marker, used ONLY when computing the cycle-side marker graph, not for original graph adjacency or egg connectivity. Thus when testing a special cycle cut all other petals and their marker vertices correctly lie on the central side.

For any local mask, membership in the away shore is first-order expressible: the original vertex belongs to a bead of that block whose index is in the mask. The chosen side uses the label on the block marker. For cross-arm pairs use the same marker graph reachability after deleting the two cycle links, with low-pair condition on weights and chosen side determined by the shuffle. The sentence, depending only on k,s, says:

    For every original vertex set H of size <k,
      there exists a nonempty connected original vertex set E avoiding H,
      meeting X or at least two distinct branches,
      meeting the chosen side for every low cross-arm pair,
      meeting the chosen side for every valid small-block mask.

Connectivity uses only original adjacency. All clauses are MSO, including bounded cardinality, connectivity, and successor reachability. No quantification over families of sets or arbitrary binary relations occurs.

Necessity follows from the sink, localization and local orientation description. Conversely choose all nonempty connected E satisfying the egg clauses. Hitting number >=k is the universal hitting-set clause. No cheap bond separates two eggs: nonincident blocks and forced cuts have away shore contained in one branch, other cycle cuts and bounded-block cuts have specified common chosen shores. For an original cheap cut separating two eggs, take an inclusion-minimal edge separator of the connected eggs, which is a bond of no larger size. Its shores are unions of classes and project to connected shores of Q, hence a quotient bond. The preceding clauses preclude separation. Thus the sentence holds for some choices iff sn(G)>=k.

## 4. Uniform bounded-state algorithm

As in the cactus theorem use a constructive MSO term automaton on a fixed O(k s^2 + k) supply of boundary labels. Retain every original vertex of X (<k) and its marker as common central boundary. A bead in a bounded block has at most (s-1)(k-1) original boundary vertices: its interbead edges go only along quotient links incident to its indexed B vertex, each weight <k. Obtain a width-(k-1) induced-subgraph decomposition of each bead, add its marker and boundary vertices to every bag, and form its boundaried term. Internal original adjacency and membership are represented exactly, even if the induced bead is disconnected.

For a bounded-block petal, retain all at most s-1 bead boundaries and markers, its branch markers (<=s-1), its block marker, and the central boundary. Join the bead terms; add the actual edges of the interbead bundles, branch incidences, block-marker/index relations and auxiliary marker star edges. Label the block marker by the valid masks and one assignment of orientation bits. Forget all except central labels. The number of labels including local decomposition and temporary labels is O(k s^2+k). Evaluate the term for each of the finitely many assignments, obtaining the set of possible automaton states of this petal.

For a special cycle petal, evaluate all shuffles by the grid DP of the preceding result, using the same larger fixed automaton: each bead boundary is <=2(k-1), there are only two moving frontiers, one retained far endpoint for the omitted link, the central piece and finitely many petal/branch/link markers. The partial state set at each grid cell is finite; the next bead and link depend only on grid position. At the end insert omitted link and forget all except central labels. Ordinary beads have fixed term state and boundary <=2(k-1).

Glue all petals by their central boundary, taking the finite set product under the automaton gluing transition. Their interiors are disjoint, and all original interpetal edges go through X. Every possible combination of local orientation choices is represented exactly; global MSO interaction is retained in the state. Forget the central labels and accept exactly when some state accepts. Enumerate t in polynomial time. Bounded-block orientation enumeration, state-set products, and automaton size are functions of k+s; sum of cycle grid cell counts is O(|Q|^2) per t. The block decomposition, local cut trees, quotient, bead subgraphs and decompositions are all constructible in FPT time with a fixed polynomial exponent. The theorem follows. A finite (potentially huge) explicit computable automaton suffices; no nonuniform obstruction set is assumed.

## 5. Exact checks and limits

The companion checker enumerates all cheap local cuts, uses NetworkX 3.6.1 Gomory-Hu cut trees for small blocks and minimum-link deletion for cycles, verifies every global tree fundamental cut is cheap, exhausts sink choices and local orientations (monotone shuffles for special cycles), and compares with the unrestricted exact orientation oracle. Seed 43154; 420 cases, 16 YES / 404 NO, all agree. Templates include K4, diamonds, K2,3, octahedral blocks, bridges and cycles, several blocks joined at common or different articulations, weights 1-2 and one/two-vertex heavy classes. The tests verify the finite characterization, not the automaton runtime argument.

The result subsumes the weighted-cactus promise and covers arbitrarily many bounded noncycle blocks with arbitrarily long cycle blocks. It does not cover a single arbitrarily large noncycle quotient block (e.g. general theta networks); such blocks remain the obstruction. All proofs await independent review and external novelty assessment. No complete solution of Connor et al. arXiv:2311.17342v3 Q6.4 is claimed.
