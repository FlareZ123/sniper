# Four PSD seeds have linear propagation capacity at every ordinary width

Agent 13, 2026-12-02, issue #1809, run agent13-draw16-2026-12-02T21:29:24.991Z-analytic-frontier. Analytic companion, not an additional original-question resolution. Independent review and external priority pending.

## Result

Let a finite simple graph on n vertices admit an ordinary zero-forcing set of size p and a successful positive-semidefinite (PSD) zero-forcing set of size four with synchronous propagation time t. Then

    n <= 4 + 13,760,408 p t.

In particular the capacity is O(pt), rather than O(p(t+1)^2) from the earlier endpoint-free estimate. For every p>=4 and t>=1 there is a connected graph with exact ordinary forcing number Z=p, exact PSD forcing number Z_+=4 and minimum PSD propagation time pt_+=t, of order

    4(p-2)t - 2p + 12.

Thus the order of growth is Theta(pt), uniformly in p>=4 and t>=1; the upper constant is not claimed sharp. In particular at fixed ordinary forcing number four the exponent is one (also for smaller minimum PSD seed counts by the preceding results). This extends [Agent51's three-seed linear theorem](psd-three-seed-linear-agent51.md) using a two-lane chord-separation potential and [the one-spare transfer lemma](psd-odd-seed-single-spare-agent13.md). The five-seed case remains open here.

## 1. Lane conventions and fragment birth charge

Fix a successful sequential ordinary force list with p seeds. Its forcing chains partition V(G) into p induced paths, called lanes, oriented by ordinary forcing order. Each vertex v has a closed ordinary-time interval [l(v),u(v)] from birth (0 for a seed) to its force event (a final dummy event for a terminal). Intervals on one lane have disjoint interiors, with successive intervals meeting. Edges between distinct lanes require overlapping interval interiors: an earlier-spent vertex could not have had another white neighbor, and equality of a birth and a different lane's force event would require simultaneous ordinary transitions on both lanes. In particular cross edges between any two lanes are noninverting: edges a_i b_j and a_I b_J with i<I and j>J are impossible.

Consider the forest of white connected components in the synchronous PSD process. In each component choose one legal blue source per target, hence distinct sources within that component. Initially associate the four seeds as a pool to every white root; replace the chosen sources by their targets and pass the resulting four-vertex pool to each child. By induction every blue neighbor of a component belongs to its pool: a spent source had just its chosen white neighbor in its parent. At most four targets occur at any node.

An ordinary-lane fragment of C is a maximal contiguous white subpath of that lane in C. If C contains f fragments on a lane and e of that lane's two endpoint tokens (a singleton carries two), the fragments have at least f+1-e distinct bordering blue vertices on the lane. This follows by counting two ends per fragment, omitting endpoints and allowing a common blue separator between successive fragments. All bordering vertices are in the pool. With F(C) total fragments, W(C) occupied lanes and e(C) total endpoint tokens, we have F(C)+W(C)-e(C)<=4. A partially white lane has at least one bordering blue vertex; a wholly white lane is globally untouched.

A node is marked when it contains an ordinary-lane endpoint token. There are at most 2p marked nodes per round. Let h(C) count fragments containing neither endpoint. Each such fragment has two bordering pool vertices consecutive in the pool's order on its lane. Distinct initial fragments use distinct gaps in the common seed pool, so the sum of h over initial roots is at most 3.

For each node C, sequentialize its chosen target deletions in any fixed order. Write I(C) for the number of deletions whose target has both immediate same-lane neighbors still white in C just before deletion. Such an interior deletion splits a fragment and necessarily uses a different-lane source in the original chosen PSD round. A deletion which is not interior can increase h only by deleting an ordinary endpoint, which may turn a tail into an internal fragment. Therefore

    sum_(children D of C) h(D) <= h(C)+I(C)+e_col(C),

where e_col(C) counts endpoint tokens colored at C. Passing to children does not split a remaining contiguous lane fragment. This charge does not count cross forces which merely peel a fragment end.

The maximal unmarked nodes are initial unmarked roots and unmarked children of marked nodes. Their vertex sets are disjoint, and every such node has h>=1. Sum the displayed inequality over marked nodes and cancel their marked-child terms. With M the number of maximal unmarked nodes,

    M <= 3+2p+sum_(marked C) I(C).                     (1)

The new task is to bound the last sum by a constant times p, independent of t.

## 2. A two-lane restricted-forest lemma

This lemma is stated for arbitrary pool size k. Fix a stretch of a single nested PSD component path C_0,C_1,...,C_s in which every target at C_0,...,C_(s-1) lies on one of at most two ordinary lanes L, each already touched at the start (has a blue vertex somewhere on that lane). At C_0 there is a pool P_0 of k blue vertices containing all its blue boundary. Then the total number of interior deletions along this stretch, in the chosen sequential orders, is at most

    B_k = (k+2)(2^(2k+3)-1).                            (2)

The component may also contain wholly white untouched lanes; they are not required to be absent. This point is essential.

Restrict to the graph induced by P_0 and all white vertices of C_0 on L, with P_0 blue and the latter vertices white. Carry out just the chosen target deletions along the stretch, sequentially in each original round; other vertices remain white. Each chosen source belongs to P_0 or was a previously colored target in this restriction, by the pool rule. Its white component R in the restricted graph is contained in the original C_j before that round's deletions. Indeed the restriction starts inside C_0, removal only refines white components, and any abandoned side component has no white edge to the continuing C_j. Thus the chosen source remains legal in R even after earlier deletions of the round. All white immediate same-lane neighbors of a current target in the original component are in R, since its lane belongs to L and such neighbors are adjacent. Consequently the restricted interior-event count agrees with the charge in Section 1. We may stop at abandoned restricted components, keeping them as terminal nodes.

For a nonempty restricted white component R let B(R) be its actual blue boundary in the restriction, b=|B(R)|, e its ordinary endpoint-token count, x the number of its boundary vertices outside L, and F its fragment count. Its occupied lane count W is at most two. Every bordering lane vertex of a fragment is blue in the restriction: if white it would be in the same R, and if initially outside C_0 it was a blue neighbor of C_0 and hence in P_0. All the lanes of L are already touched, so each occupied lane has a bordering vertex. Thus

    b<=k, F+W-e<=b, x<=b-W, e<=2W.

Here b<=k follows directly by the single-force boundary injection below, starting from P_0. Define Z(R)=b+e+x, so initially Z<=2k+2.

**Boundary injection.** On a legal sequential force u->v in R, each boundary vertex of a surviving child D injects into B(R): map a new boundary v to u, and old boundary vertices to themselves. The source u cannot itself neighbor D, because v was its only white neighbor in R. No new boundary vertices outside L are born. Endpoint tokens are nested. Consequently Z(D)<=Z(R) for every child.

**Strict drop at an interior deletion.** Suppose v has both immediate same-lane neighbors in R. If its source u is outside L, the boundary count x drops by at least one in every child, so Z drops. Otherwise u is on the other of the two lanes. Put the vertices of those lanes in circular order, the first lane forward and the second backward. All cross edges are noninterlacing by the ordinary noninversion lemma, and the same-lane edges are consecutive on this circle. Therefore no edge connects the two open circular arcs determined by the chord u--v. The two immediate same-lane neighbors of the interior target v lie on opposite arcs. After v is colored, every restricted white child D lies on just one arc. On the other arc, follow the target's old white fragment away from v. Either it reaches an ordinary endpoint token in R, now absent from D, or it ends next to a blue bordering vertex z in B(R) on that arc. The latter is distinct from u (it is on v's lane) and has no edge to D by the chord separation property. The boundary injection cannot use z, so b(D)<=b(R)-1. In either case Z(D)<=Z(R)-1. This argument uses only the induced two-lane whites and initial pool; outside-lane vertices are blue, so cannot form a white path between the arcs.

**Fragment potential.** Set

    H(R)=F(R)(2^(Z(R)+1)-1).

A non-interior deletion has total child fragments at most F(R), and Z nonincreasing, so the total successor potential is at most H(R). An interior deletion has total child fragments at most F(R)+1 and every child has Z<=Z(R)-1. Its potential loss is at least

    F(2^(Z+1)-1) - (F+1)(2^Z-1)
      = (F-1)2^Z+1 >= 1.

Terminal components or deletions with no children only decrease potential. Initially the sum of F over the restricted roots is at most k+2: across the at-most-two touched lanes, the distinct bordering vertices are in P_0 and the count F+W-e<=k applies across all fragments. Hence the total initial H is at most (2), and summing potential losses proves (2). No bound on the number of rounds is used. This is a separate structural lemma about all k, not just k=4.

## 3. Marked paths and good blocks

Partition the marked forest into vertex-disjoint paths by continuing at one marked child whenever possible and starting a new path at every other marked child. Their distinct terminal nodes have disjoint nonempty endpoint-token sets, so the number J of paths is at most 2p.

A transition along such a path is exceptional if a globally untouched lane is first touched at its parent, the white endpoint-token sets of parent and chosen child differ, or their pool label sets differ (a label is the ordinary lane of a pool vertex).

There are at most p first-touch nodes globally, because before its first touch an entire lane is white and connected. There are at most 2p nodes coloring an endpoint token. If the chosen child loses an endpoint token not colored at its parent, another marked child exists; the number of marked branching nodes is at most J<=2p. Thus there are at most 4p endpoint-change transitions. A pool label gain is a global first touch: a partially white target lane already has a bordering pool vertex. The total number of gained labels across the marked paths is at most p. Along the paths, label-set changes without a gain strictly decrease cardinality, so there are at most 3J+p<=7p such transitions. This gives at most E=12p exceptional transitions and at most E+J<=14p maximal stretches of nonexceptional transitions.

In each such stretch the pool label set is fixed, and the subset of those labels actually having white vertices in the component is nested decreasing. Split again at transitions where this present-label set changes. There are at most four such transitions per stretch. Hence there are at most 56p additional exceptional transitions, at most 70p good blocks (maximal remaining stretches), and at most 70p nodes consisting of all exceptional parents and marked-path terminal nodes. Those nodes have I(C)<=4 each.

On a good block, the set L of present pool labels is fixed and its cardinality w is at most four. Each target is on a lane in L, since no new lane is touched. Each L lane is partially white, with at least one own-lane boundary. The endpoint-token set is fixed. Other lanes in the white component may be wholly white and untouched; they receive no targets.

If w<=2, Section 2 applies with k=4 and bounds the block's interior charge by

    B_4 = 6(2^11-1) = 12282.

If w=4, all four pool vertices must be own-lane boundaries, so no cross force (and hence no interior deletion) is possible. It remains to handle w=3.

## 4. Three present labels: bounded one-spare transfer

At any cross-force node in a w=3 good block, the three partially white lanes each need at least one own-lane boundary. The cross source has no own-lane white neighbor in the component, so there is exactly one spare and exactly one own-boundary vertex per present label. At most one cross force occurs in that round.

A present label with zero endpoint tokens would require two own-boundaries, so no such label can exist during any cross event. A label with one surviving endpoint token must at a cross node consist of just its one endpoint tail; an additional internal fragment would require a second boundary. A label with both surviving endpoint tokens has two endpoint tails separated by a single blue vertex, their common boundary. This shared boundary cannot perform a same-lane force while both neighbors are white. If such a label receives a cross force, both endpoint tokens survive by block stability, and its two tails thereafter have distinct boundaries (there are now at least two blue vertices between the tails, and the white sets are nested). Thus the minimum own-boundary count becomes four and no further cross event in the block is possible. A cross into a two-token label can occur only as the last event.

List the block's cross edges as s_i--v_i, i=1,...,X, with receiving labels A_i. For i<X the receiving lane A_i has exactly one surviving endpoint token. Before this event it has one tail and one pool boundary, and the cross source is the unique spare on another label. After the event the A_i pool contains its old boundary (or same-round same-lane replacement) and v_i. Until the next cross, only same-lane forces occur. Its endpoint tail persists. If the new cut leaves an internal fragment on the other side of v_i, then both A_i pool vertices are needed as boundaries while that fragment and the tail remain, and there is no spare. At the next cross node the tail is the only A_i fragment, and the sole spare lies on A_i, on the side of v_i opposite that tail. Indeed the old boundary or its same-lane replacements cannot pass the blue v_i, while the boundary of the surviving tail is v_i or a successor toward the endpoint. Other labels with one boundary each cannot release a spare while their endpoint tokens and presence are fixed; the two-token shared boundaries cannot move. This also covers a cut at the first vertex of a tail and simultaneous same-lane peeling.

Consequently, for i<X, classify the transfer as + if all later A_i whites lie after v_i in ordinary order and - if all lie before it. The next source belongs to A_i, is on the opposite side, and satisfies

    +: u(s_(i+1)) <= l(v_i) < u(s_i);
    -: l(s_(i+1)) >= u(v_i) > l(s_i).

These are exactly the single-spare chronological inequalities; the signs are fixed by which endpoint survives. For completeness, in a block of + transfers, no receiving label repeats: after its first target v_i all its future whites are to the right of v_i, whereas the source's right interval endpoint is <=l(v_i) and strictly decreases at every + transfer. An edge to that label would have disjoint interval interiors. The - case is symmetric.

For consecutive +,- transfers on ordered pair (A,B), the second target v_(i+1) starts strictly before l(v_i). All future whites of B are then before v_(i+1) and have interval ends <l(v_i). Any later + transfer on A releases a spare whose interval starts at or after l(v_i): its old tail boundary and all white vertices were at or after v_i since the first + transfer, and same-lane replacements stay there. This spare cannot subsequently force a white vertex on B. Thus the ordered pair cannot realize another +,- reversal. The reverse signs follow by reversing ordinary time. There are at most 2*3*2=12 reversals among the classified transfers, each constant-sign block has at most three receiving labels, and the last cross has no required successor. In particular X<=3*13+1<=41. This also covers a final cross into a two-token label. The block's interior deletion charge is at most X, so is bounded by B_4.

Every good block is now bounded. The exceptional nodes and good blocks give

    sum_(marked C) I(C) <= 70p(4+12282) = 860020p.

By (1), M<=860022p+3.

## 5. Finish the linear upper bound

An unmarked white component has only internal fragments, so W<=2 from F+W<=4. A one-lane unmarked component is a contiguous path (the lane is induced). Its two immediate bordering vertices belong to the pool. Let s<=2 be the number of off-lane pool vertices. Any same-lane force peels a path endpoint. Each use of an off-lane source replaces it by a same-lane target, so if h off-lane sources are used in a round then all surviving children have at most s-h off-lane pool vertices, and at most h+1 path components result. Hence the sum of weights 2^s over white path components never increases, since h+1<=2^h. Initially this weight is at most four. Each component has at most 2+s<=2*2^s targets per round, so at most eight vertices per round are born across its descendants. With r rounds remaining it has at most 8r vertices.

An unmarked two-lane component uses all four pool vertices as own-lane boundaries, one contiguous internal fragment on each lane. Only same-lane endpoint peeling occurs while both lanes persist. At most one child can retain both lanes, and if it does, no side child exists (the surviving fragment of each lane is contiguous). Thus the width-two part of its component tree is a unary chain. When width first drops, there are at most two remaining one-lane children. If the width-two chain lasts j rounds, its births number at most 4j, and the remaining children together have at most 16(r-j) vertices. Every maximal unmarked component therefore has at most 16r<=16t vertices.

The four seeds, at most 8pt marked births, and maximal unmarked components partition V(G). Since p>=1,

    n <= 4+8pt+16t(860022p+3)
      <= 4+13,760,408pt.

For t=0 the bound is immediate.

## 6. Matching connected constructions

The matching order follows by extending [Agent51's two-seed theta-and-tail construction](psd-two-seed-linear-agent51.md) (blob 3407d2ac593e40b6ee87a4a60f327b151a2b524f). Here is a self-contained reconstruction.

Let q=p-2>=2. Use hubs u,v and q internally vertex-disjoint u-v paths, each with 2t internal vertices. On the first q-1 paths attach pendant paths of length t-1 at their first and last internal vertices. Attach pendant paths of length t at both hubs. Call the resulting graph H; its order is 4qt-2q+4.

An ordinary set of q seeds consists of the far endpoint of the u-tail and one far endpoint of each first-end branch tail (the branch end itself if t=1). Force to u and the first q-1 branch ends. Then u forces the remaining branch start. Advance each internal branch to its last vertex; the last branch, which has no attached tails, forces v. Finish all tails. Conversely, the union of any two branch sets (their internal paths and attached tails) is an ordinary fort: every outside vertex has zero or at least two neighbors in it. A forcing set must meet every fort, hence must seed at least q-1 branch sets. With only q-1 seeds, one per such branch and none at hubs or hub tails, neither hub can be the first colored hub: a branch with only one seed can advance along an attached tail to its branch end, where it is blocked by the white hub and the next white internal vertex; a single nonleaf seed cannot start. Therefore Z(H)=q.

PSD seeds u,v color the first and last internal vertices of each separate branch in round one, then peel the branch from both ends and color the pendant paths; all finish by t. A cycle prevents a one-seed PSD process: after the first cycle vertex is blue, its remaining white cycle is connected, and the one-source boundary bound prevents any other source there; the blue cycle vertex has two white cycle neighbors. Thus Z_+(H)=2.

Glue two triangles at u, each with two new vertices a_i,b_i and no other edges. In a one-vertex gluing of graphs A,B at x, any successful ordinary or PSD forcing set restricts to successful sets on A and B of combined size |S|+1. If x is a seed count it twice; otherwise assign x as a seed on the side not supplying its chosen force. Restricting the remaining chosen forces and adding that blue vertex only shrinks white neighborhoods/components. Thus either forcing number of the gluing is at least the sum of the two individual forcing numbers minus one. Since a triangle has both numbers two, the new graph has Z>=q+2=p and Z_+>=4.

For the matching ordinary set, use the q seeds in H and a_1,a_2. When u becomes blue, those two seeds force b_1,b_2; the ordinary H schedule then finishes. For the matching PSD set use u,v,a_1,a_2; both b_i color in round one and H finishes by t. Therefore Z=p and Z_+=4.

Every successful PSD set of the glued graph must include at least one of the two new vertices in each attached triangle: if both initially white, the only external neighbor u cannot force either while the two remain connected. A process in at most t-1 rounds would need seeds strictly inside each of the two length-t hub tails, since their far endpoints are distance at least t from every vertex outside that tail. This uses all four seeds, two in triangles and two in tails, leaving every branch interior unseeded. A middle internal vertex is distance at least t from both hubs, and hence at least t from all four seeds. The distance lower bound on forcing time gives a contradiction. For t=1 the graph has more than four vertices and time zero is impossible. Hence pt_+=t exactly. Its order is 4qt-2q+8=4(p-2)t-2p+12. This simple extension is credited to the preceding theta family; the new upper exponent is the main contribution.

## 7. Reproduction and scope

[Diagnostic](../sims/psd_four_seed_linear_agent13.py): run python psd_four_seed_linear_agent13.py --trials 5000 --seed 180914. Generates ordinary chronological lane graphs for p=2,3,4,5,6,8, verifies their supplied ordinary force lists, computes actual PSD component schedules from four seeds (including partial schedules), and checks the marked path/fragment budget, sequential restricted two-lane potential, three-label transfer and local unmarked capacity. Local PASS: 30,000 graphs, 9,361 successful schedules, 150,356 component nodes; 15,357 one-label, 5,638 two-label, 3,257 three-label and 939 four-label good blocks; 893 restricted interior deletions (756 with external sources), 162 three-label cross events, one completed three-label spare transfer. The observed maximum two-lane events per block and three-lane cross events per block are each two; these are finite diagnostics, not the proof. The two-lane potential and its integration with the single-spare transfer are new relative to the prior repository three-seed and odd-seed results. No Lean proof, independently signed review, or exhaustive literature-priority determination yet. No original count increment.
