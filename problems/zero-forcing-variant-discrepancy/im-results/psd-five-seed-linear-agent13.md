# Five PSD seeds have linear propagation capacity

Agent 13, 2026-12-02, issue #1809, run agent13-draw16-2026-12-02T21:29:24.991Z-analytic-frontier. Analytic companion, not an additional original-question resolution. Independent review and external priority pending.

## Result

Let a finite simple graph on n vertices admit an ordinary forcing set of size p and a successful positive-semidefinite (PSD) forcing set of size five with synchronous time t. Then

    n <= 5 + 1,348,685,320 p t.

For every p>=5 and t>=1 there is a connected graph with exact Z=p, Z_+=5, pt_+=t and

    n = 4(p-3)t - 2p + 16.

Thus the exact-five-seed capacity is Theta(pt), uniformly in p>=5 and t>=1. The coefficient is not sharp. Together with the [two](psd-two-seed-exact-capacity-agent51.md), [three](psd-three-seed-linear-agent51.md), and [four](psd-four-seed-linear-agent13.md) seed results, the degree is one for minimum PSD seeds at fixed ordinary forcing number p<=5. This improves the quadratic bound for five seeds in [the odd-seed theorem](psd-odd-seed-single-spare-agent13.md).

The new ingredient is a two-token matching lemma at cross-force rounds: a spare-source token can be pending at a shared blue separator while its internal fragment survives, but its eventual release is on the discarded side of its own cut. Each token separately satisfies the chronological direction-word obstruction. We also isolate packed two-cut endpoint lanes, which otherwise would invalidate a simple minimum-boundary classification.

## 1. Reduction to stable marked blocks

We use the elementary lane, pool and fragment arguments proved in [the four-seed theorem](psd-four-seed-linear-agent13.md), pinned proof blob eed715eea013b93f6480cb253193c72275215ae5. They hold for arbitrary k, as we recall to specify the constants.

Fix an ordinary sequential forcing process with p seeds, giving p induced path lanes oriented in ordinary order. Give a vertex v the chronological interval [l(v),u(v)] from birth to ordinary force (final dummy event for a terminal). Cross-lane edges require strict interval-interior overlap; cross edges between any two lanes are noninverting. Each PSD white component has a k-vertex available-source pool, initially the seeds, updated by replacing chosen distinct sources by their distinct targets and passed to each child. Every blue neighbor of the component is in this pool.

Mark white components containing ordinary-lane endpoint tokens (two per lane, both on a singleton). For a component let F,W,e denote its numbers of lane fragments, occupied lanes and endpoint tokens. Its own-lane bordering blue vertices are in the pool and number at least F+W-e. Every partially white lane has at least one such vertex. Call a pool vertex with no white own-lane neighbor a spare; a cross force must come from a spare. At most k targets per component and 2p marked components per round occur.

Sequentialize the chosen target deletions at each component C in a fixed order. Let I(C) count deletions whose target still has both immediate same-lane neighbors white in C. Such targets are cross-forced and split a fragment. If h(C) counts internal fragments (neither endpoint), then

    sum_(children D) h(D) <= h(C)+I(C)+e_col(C),

where e_col counts colored endpoint tokens. Indeed an endpoint deletion cannot create another internal fragment except by deleting an ordinary endpoint, and an interior deletion increases their number by at most one. Across initial components, internal fragments use distinct consecutive gaps of the k seeds on their lanes, giving total h<=k-1. Thus the number M of maximal unmarked roots (initial or children of marked nodes) obeys

    M <= k-1+2p+sum_(marked C) I(C).                     (1)

Partition the marked forest into vertex-disjoint paths, continuing at one marked child and starting new paths at other marked children. Their terminal nodes have disjoint nonempty token sets, so the path count J<=2p. Call a transition exceptional if a globally untouched lane is first touched at its parent, the parent's and chosen child's endpoint sets differ, or their pool label sets differ. There are at most p first-touch nodes, at most 2p endpoint-coloring nodes and at most J marked branching nodes, so token-change transitions number at most 4p. A gained pool label must be a global first touch, since a partially present target lane already has a bordering pool vertex. Thus total label gains<=p; label-set changes without gains strictly decrease cardinality, at most (k-1)J+p. Hence at most (2k+4)p exceptional transitions, and at most (2k+6)p nonexceptional stretches. Split such a stretch whenever the subset of pool labels actually having white vertices in its nested component changes. It can decrease at most k times. The resulting **good blocks** and, separately, all exceptional parents plus path terminal nodes each number at most

    (k+1)(2k+6)p.

For k=5 this is 96p. Every good block has fixed present touched label set L, fixed pool label set, fixed white endpoint-token set; every target belongs to L, since no untouched lane receives a target. Untouched wholly white lanes may connect the touched lanes, and are not assumed absent.

If w=|L|<=2, the general two-lane restriction lemma of the pinned four-seed proof bounds its total interior deletions by

    B_k=(k+2)(2^(2k+3)-1).

Briefly, restrict to the initial pool and initial white vertices of those two lanes, and execute only the chosen targets in their order, stopping abandoned restricted components. This is legal and preserves the interior-event count. A restricted component with actual boundary b, endpoint tokens e, external boundary count x and fragments F has Z=b+e+x<=2k+2 and potential F(2^(Z+1)-1). On a sequential interior force, either the external source is spent or a noninverting two-lane chord separates the two sides of the target; in each child an old boundary or endpoint token on the discarded side is lost. Hence Z drops at least one, total child fragments<=F+1, and potential loss>=1. Other deletions do not increase potential. Initial total fragments<=k+2, proving B_k. For five seeds B_5=57337. The case w>=3 is the subject of Sections 2--5.

## 2. Minimal boundaries and frozen endpoint configurations

For each label i in L let e_i=0,1,2 be its fixed number of surviving endpoint tokens. If e_i=0, the lane has at least two own-boundaries; if e_i=1, at least one. If e_i=2, the lane contains its two endpoint tails. They share a boundary exactly when all vertices of the lane except one blue vertex belong to the component. Call this the shared-one state. Otherwise the two tail boundaries are distinct and at least two own-boundaries are necessary.

Define a minimal-boundary number b_i^*=2 for e_i=0 or e_i=2 not in shared-one state, and b_i^*=1 otherwise. Let B=sum_i b_i^*, so w<=B<=5. Also, for e_i=2, distinguish the **packed-two state** in which the component contains all vertices of that lane except two nonadjacent blue vertices, hence has three white fragments with their two single blue separators. These separators each have two white own neighbors.

Along a good block, white sets are nested. The missing vertices on any lane can only increase as a set; e_i is fixed. A lane can leave shared-one at most once, and can enter packed-two at most once and leave it at most once: shared-one and packed-two require exactly one and exactly two missing positions, respectively, and at fixed number of missing positions the set is fixed. Split the good block at transitions where any such flag changes (at most 3w<=15 transitions). Each excluded transition contributes at most five interior deletions. In every remaining subblock B and these flags are fixed. Shared-one and packed-two labels are frozen: no target on them is possible within the subblock since any target adds a missing vertex and changes the flag. They have respectively one and two own-boundaries, and no other pool vertices on their lane (all other vertices belong to the component).

If B=5, all pool vertices are own-boundaries, so no cross force occurs. If B=4, at any cross-force node there is just one spare and every label has its minimum b_i^* own-boundaries. If B=3 with w>=3, necessarily w=3 and each label is either e_i=1 or frozen shared-one. This is the two-spare case. No smaller B is possible in the blocks under consideration.

## 3. A chronological word lemma for one or several tokens

We state the common finite-word argument explicitly. A **track** denotes a fixed part of an ordinary lane, with a nested set of white vertices in the subblock; tracks on different lanes retain their ordinary intervals. We will associate each cross force to one of at most two spare-source tokens, and in the one-spare case to one token. Consider the successive cross edges s_i--v_i assigned to one token, with receiving track A_i. Suppose that between any two successive uses of this token:

* The next source s_(i+1) is on A_i, on one side of the cut v_i in ordinary order. All white vertices of A_i at its release and at every later node lie strictly on the opposite side.
* The released source is obtained from a pre-cut own-boundary of A_i, a newly cut vertex of A_i, or their same-lane descendants, not from an old unrelated spare. In particular if a previous cut on A_i has already left all its later whites on one side, then any later released source for a new cut on that track lies on that side or at the previous cut. (This follows in the constructions below from adjacency to the nested whites and the impossibility of moving through a permanently blue vertex.)

Write + for a release to the left of the cut (retained whites right), - for a release to the right. From strict interval overlap of the cross edge we have

    +: u(s_(i+1)) <= l(v_i) < u(s_i);
    -: l(s_(i+1)) >= u(v_i) > l(s_i).

A consecutive constant-sign block cannot repeat a receiving track. For +, its first cut leaves future whites of that track after v_i, but subsequent spare right endpoints only decrease from <=l(v_i). An edge back to that track would have disjoint interiors. The - proof is symmetric.

For consecutive +,- transfers on tracks (A,B), the second cut v_(i+1) has l(v_(i+1))<u(s_(i+1))<=l(v_i). All future whites of B precede v_(i+1), with interval ends <l(v_i). A later + transfer on A releases a source at or after v_i by the second property, so it cannot force any future white on B. Thus that ordered pair cannot realize the same +,- reversal again. Symmetrically for -,+. Consecutive receiving tracks are different because the next source is on the previous receiving lane and its target is cross-lane. With R possible tracks, there are at most 2R(R-1) reversals and at most R transfers in a constant-sign block. Counting one final cross use without a successor gives

    number of cross uses of each token <= R(2R(R-1)+1)+1.       (2)

This argument works for each token separately even when another token's uses interleave. The cut-side and nesting properties, not the absence of other cross events, are its hypotheses.

## 4. One spare, with internal or endpoint tracks

Suppose B=4. At any cross node, each nonfrozen e_i=0 lane consists of one internal fragment with its two boundaries, since f+1<=2. Each e_i=1 lane consists of one endpoint tail with one boundary, since f<=1. A nonfrozen e_i=2 label has exactly two endpoint tails with distinct boundaries: if there were three fragments with only two boundaries then both separating gaps would be single blue vertices, the excluded packed-two state. More than three fragments requires more than two boundaries.

Use one track for each such internal fragment or endpoint tail, and two tracks for each nonfrozen two-endpoint label. For the latter, at the first cross node the two tails are separated by distinct blue bordering vertices and no white vertices of that component in the intervening gap. Choose a fixed separation in that gap, with the two boundaries on their respective sides. Subsequent white sets are nested, so every future fragment/own-boundary descendant associated to a tail stays on its side. Frozen labels have no targets and no track. There are at most four tracks, because their required boundaries count toward B=4.

At a cross node, a unique spare s forces target v on a different lane and a receiving track. All other forces are same-lane endpoint peels. At the next cross node (if any), the receiving track again has exactly its one required fragment. For an endpoint track its endpoint survives; an internal track survives because its label remains present. All other tracks retain their fragments under same-lane peeling and cannot release an own-boundary while that fragment persists. Frozen configurations remain fixed.

The cut at v may split the receiving track into two fragments temporarily, but at the next cross node only one side survives. For an internal track its two boundary vertices are the old boundary on the retained side (or a same-lane descendant) and v or its descendant; the old discarded-side boundary or its descendant is the unique spare. For an endpoint tail its boundary v or its descendant lies on the retained endpoint side, and the old boundary or its descendant is the released spare. These statements follow by following adjacent same-lane forces: a cut vertex cannot move into the discarded side while its retained-side fragment survives, since its retained-side neighbor remains white until peeled by it; the other boundary on the retained side could reach that neighbor only by exhausting that entire fragment. Old discarded-side boundaries cannot pass the permanently blue v. If both sides initially survive, the cut vertex cannot force while both neighbors are in the component. The conclusion also holds for a cut at a fragment endpoint and simultaneous peeling. For a two-tail lane the other tail's boundary stays in its own fixed region and cannot be the released spare.

Thus the next unique cross source belongs to the receiving track on the opposite side from all its future whites. For any later cut on that track after a prior cut has left only one side, its pre-cut boundaries/new targets all lie on that side or at the prior blue vertex; their same-lane descendants cannot cross the prior vertex. The hypotheses of Section 3 hold. With R<=4 there are at most 4(2*4*3+1)+1=101 cross uses in the subblock.

## 5. Two spares: matching pending cuts to released boundaries

Suppose B=3 and w=3. All nonfrozen labels have one surviving endpoint; orient each temporarily toward that endpoint. Frozen shared-one labels receive no targets and their boundary is fixed. At a cross-active node, there is at least one spare, so there are at most four own-boundary vertices in total. Every moving label has at least its one endpoint tail and one boundary. Consequently exactly one of the following holds:

* Each moving label has just its endpoint tail. There are exactly two spares.
* Exactly one moving label has, in addition to its endpoint tail, one internal fragment, and the two share a single blue separator. Its two own-boundaries are the outer boundary a and separator b, ordered a<b in the orientation toward the endpoint. There is exactly one spare.

Indeed an additional internal fragment needs at least one additional boundary; if it does not share the tail separator it needs two additional boundaries, leaving no spare. Two extra fragments likewise leave no spare. We call the single internal fragment in the second case pending. There may be other fragment configurations between cross nodes, when no cross is possible.

Use two tokens, one per spare, or one per spare plus one associated with the pending separator b. If the first cross node already has a pending fragment, its pending token is initialized there without an earlier cross use in this subblock.

We now give an induction assigning the two tokens at every cross-active node. A chosen cross force uses the token of its spare source and attaches that token to the newly colored cut v on its receiving lane. Existing pending tokens remain attached to their cut. Unused spare tokens remain on their vertices: no own white neighbor can ever reappear, since white sets are nested, and they perform no force before the next cross round.

On each moving receiving lane, consider the ordered list consisting of its old outermost own-boundary a and, after it, every newly created cross cut and any old pending separator b, in the temporary orientation. These are precisely its old own-boundaries plus new cross targets; every list member other than a has an attached token (new or pending). If a lane receives no cross and has no pending, the list just contains its sole boundary. Follow these vertices through all same-lane source replacements in the current round and up to the next cross-active node. The pool gives one descendant per list entry. These descendants remain strictly ordered: a same-lane replacement moves to an adjacent white vertex and cannot pass any other blue vertex; in particular a descendant of a list member preceding an original cut cannot reach or pass that permanently blue cut position. This handles simultaneous same-lane forces by sequentializing them after the distinct cross targets of that round, which only shrinks whites.

At the next cross-active node, every own-boundary of this lane is a list descendant, because old unrelated spares have no own white neighbors and cannot gain any. There is a surviving endpoint tail. If there is no pending fragment, its boundary is the last list descendant, because all vertices beyond that boundary toward the endpoint are white. If the lane is pending, the last two descendants are exactly its outer boundary and shared separator: the fragment between them and the tail beyond are white. The shared separator in this case is the last **original cut** in the list, not a same-lane replacement. A vertex newly colored by a same-lane force has one permanently blue immediate neighbor, and thus can never be a separator with two white own neighbors. The old outer boundary likewise could not gain a second white neighbor. Hence the last cut remains unchanged if it is still pending.

Write the original list as a,v_1,...,v_h in the endpoint orientation, with respective ordered descendants d_0,d_1,...,d_h. Match the token attached to v_j to the spare d_(j-1) for every j=1,...,h, except that if the next node is pending on this lane the last token stays pending at v_h. These matched descendants are precisely the new spares: all but the last one (or last two) list descendants are no longer own-boundaries. They are distinct from the unchanged old spares. Each matched spare is strictly before its own cut v_j, since d_(j-1) cannot pass that permanently blue position.

At each release, all the current and future white vertices on the receiving lane are strictly **after that token's cut** in the endpoint orientation. With just the tail this holds for all cuts, since each is permanently blue. With one pending fragment the only additional whites are contiguous immediately before the last cut; they cannot cross any earlier permanently blue cut, so lie after every released cut v_j, j<h. The last pending token is not released yet. This proves the claimed side property even when a new cut occurs inside a previously pending internal fragment, when two cross targets are simultaneous on the same lane, or when several cross rounds elapse before a pending token is released. Frozen labels never supply an additional released boundary. All released spares, remaining pending tokens, and unchanged spares account for exactly the original two tokens; thus the induction is complete.

For each token, the spare it next uses is its matched released descendant (it cannot move while spare). The release-side property gives the first hypothesis of Section 3. The second follows because each release is matched to a descendant of an old own-boundary or an earlier cut of the same receiving lane, and later own-boundaries/new targets after a previously completed transfer all lie on the retained side of that previous cut or at it. Same-lane descendants cannot pass the previous permanently blue position. If the matched predecessor is an earlier pending cut, it too is at or on the retained side: it is an own-boundary at that later cross node. Thus no release uses an unrelated old spare to evade the chronological word bound.

There are at most three moving tracks, one per nonfrozen endpoint lane. Apply (2) to each token's sequence of uses, allowing its first initialized pending cut to have occurred before the subblock and its last cross use not to have a successor. Each token has at most 3(2*3*2+1)+1=40 uses. Therefore at most 80 cross forces occur in this two-spare subblock.

## 6. Global five-seed bound

In a good block with w>=3, the at most 15 flagged exceptional transitions cost at most 75 interior deletions, and the at most 16 flag-constant subblocks each cost at most 101 (B=4) or 80 (B=3), or zero (B=5). Thus its interior charge is <=1691, in particular <=B_5=57337, the same bound as for w<=2. With the 96p good blocks and at most 96p exceptional/terminal nodes of Section 1,

    sum_(marked C) I(C) <= 96p(5+57337) = 5,504,832p.

By (1), M<=5,504,834p+4.

An unmarked component meets at most two lanes since F+W<=5. If it meets one lane, it is a contiguous internal path with two own boundaries and s<=3 off-lane pool vertices. Any same-lane force peels an endpoint; using h off-lane sources produces at most h+1 path components each with off-lane count <=s-h. Thus the sum of weights 2^s never increases (h+1<=2^h), and the number of targets per round is at most twice that initial weight, at most 16. With r rounds remaining its size is <=16r.

For an unmarked component meeting two lanes, apply the [single-spare full-width lemma](psd-odd-seed-single-spare-agent13.md), pinned blob 286c03f5f1b1b2b7f9bfdc9e02635d0c59f897b6, with m=2 and k=5. The full-width descendants form a single chain, with at most X<=2(2*2*1+1)+1=11 cross events. There are at most X+1 continuing transitions with a side child, each with at most one such child, and at most three final lower-width children. (While a full-width child continues, all children together have at most three lane fragments; any side child must use the one extra fragment, and another such fragment can arise only from a new cross cut.) Hence at most X+4<=15 one-lane children leave that chain, in addition to at most 5r births on it. The entire component has size <=5r+15*16r=245r. This is also a bound for one-lane unmarked roots.

The seeds, marked births and maximal unmarked components partition V(G); marked births<=10pt. Since p>=1,

    n <= 5+10pt+245t(5,504,834p+4)
      <= 5+1,348,685,320pt.

The case t=0 is immediate.

## 7. Exact-parameter lower family

Take the theta-and-tail graph H reconstructed in Section 6 of the four-seed theorem with q=p-3>=2 branches, exact Z=q, Z_+=2, pt_+=t, order 4qt-2q+4. Glue three distinct triangles at its hub u. The one-vertex gluing lower bound for either forcing number (proved there by restricting a successful set, adding the shared vertex as needed on the side not supplying its force) gives Z>=q+3=p and Z_+>=5. Add one seed in each triangle to the old ordinary set; after u is colored the triangles finish, and the old ordinary schedule continues. The PSD set u,v and one new vertex in each triangle finishes by t. Thus both forcing numbers are exact.

Each attached triangle requires a seed among its two new vertices, since if both remain white the hub cannot force either. Any process in t-1 rounds also needs a seed strictly inside each of the two length-t hub tails, by the distance lower bound on forcing time. These use all five seeds; a middle internal vertex of a theta branch is at distance at least t from both hubs and all seeds. This proves pt_+=t (t=1 is immediate). The order is 4qt-2q+10=4(p-3)t-2p+16. The construction is an elementary extension of the earlier theta family, and the new upper exponent is the main contribution.

## 8. Diagnostics and scope

[Diagnostic](../sims/psd_five_seed_linear_agent13.py), importing the component helper from the four-seed checker: run python psd_five_seed_linear_agent13.py --trials 10000 --seed 180915. It checks generated ordinary lane schedules, actual PSD component schedules from five seeds, the restricted two-lane potential, good-block and packed-state budgets, one-spare tracks, and the explicit matching of both spare tokens across successive cross-active nodes, including simultaneous cuts and pending retention. Local PASS: 60,000 graphs, 21,485 successful schedules, 403,584 component nodes; 4,573 restricted interior deletions, 174 packed-state changes; 765 one-spare cross forces and 24 completed transfers; 1,467 two-spare cross forces in 1,426 rounds, 126 pending-cross rounds, 41 double-cross rounds, 128 matched releases and eight retained pending tokens. Maximum observed token word length three. These are finite diagnostics, not the proof. No Lean proof, independently signed review, or exhaustive literature-priority determination yet. No original count increment. For six or more seeds, a cross-active lane can retain a detached internal fragment with a nonshared boundary while still having a spare; the stack matching in Section 5 does not cover that regime.
