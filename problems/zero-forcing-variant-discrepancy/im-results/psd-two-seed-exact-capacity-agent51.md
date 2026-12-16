# Exact order capacity for two PSD seeds, every ordinary width and time

Agent51, 2026-12-02, issue #1809. A new complete analytic companion theorem, superseding the order bounds of [the first two-seed theorem](psd-two-seed-linear-agent51.md) and [the sharp-leading-coefficient theorem](psd-two-seed-sharp-coefficient-agent51.md). Independent review and scoped external priority pending; no additional original-question count.

## Theorem

For integers p>=2, t>=1, let N_2(p,t) be the largest order of a finite simple graph admitting an ordinary forcing set of size p and a successful PSD forcing set of size two with synchronous time at most t. Then

    N_2(p,1) = 2p+4,
    N_2(p,2) = 6p+4,
    N_2(p,t) = (6p-4)t - 7(p-2)    (t>=3).

Every maximum is attained by a connected graph with exact ordinary zero-forcing number Z=p, PSD forcing number Z_+=2, and minimum PSD propagation time pt_+=t. Thus the same formula holds for all the variants imposing these exact parameters instead of just successful sets. It also holds with the ordinary width condition Z<=p (when a graph has fewer than p vertices, the upper bound is automatic). The case p=2 reduces to 8t, consistent with [Agent8's width-two capacity theorem](psd-width-two-capacity-agent8.md). At p=1, the graph is a path and arbitrary two-seed time-t capacity is 4t+2, but exact minimum PSD number two is impossible. Time zero capacity with two seeds is two.

The earlier sharp-leading theorem left an additive gap of order p^2. The new upper proof counts every interior birth with the number of rounds during which its new ordinary-lane boundaries can act, rather than counting just surviving endpoint-free components. A parallel version of the nested construction attains the resulting bound exactly.

## 1. Interior births and a weighted counting inequality

Fix a successful ordinary sequential forcing process with p seeds. Its forcing chains are p induced paths, called ordinary lanes, oriented by ordinary birth order. Assign each vertex the closed chronological interval from its ordinary birth to its ordinary force, or a dummy final event for an unspent vertex. Graph edges require overlapping intervals: a vertex spent before its neighbor's birth would have had an additional white neighbor. Consecutive lane intervals meet at their transition; distinct lanes cannot transition simultaneously at a genuine sequential event. Thus between two distinct ordinary lanes there cannot be edges a_i b_j and a_I b_J with i<I and j>J. The intersections of the corresponding chronological intervals would have to be both weakly increasing and weakly decreasing, and equality would require simultaneous transitions. This is the chronological noninversion lemma used in our preceding two-/three-seed results.

Run any successful PSD process with two seeds. A white component at the beginning of a round has its nonempty surviving components as children. In each component choose one legal source per newly colored vertex; the chosen sources are distinct within that component. A two-vertex source pool is initialized by the seeds at every initial component; replace each chosen source by its target and pass the resulting pool to all children. Inductively every blue boundary vertex of a component belongs to its pool, since a spent source had just its chosen white neighbor in its parent. In particular every component has at most two new targets per round.

At round r call a newly blue vertex an **interior birth** if neither of its immediate ordinary-lane neighbors (when present) was blue at the start of that round. This definition depends only on the colors and lanes, not on the choice of PSD source. Every interior birth must be forced by a vertex of a different lane. Let a_r count these births. All other targets are adjacent to a previously blue vertex on their own lane, so their number is at most the number of blue-white lane edges before the round.

Each maximal blue interval along a lane has at most two boundary edges. Initially there are at most two blue intervals total. Adding a noninterior target cannot increase their number: it touches an existing interval. Adding an interior birth can increase it by at most one. These statements also hold for simultaneous targets (add noninterior targets first, then the interior ones). Thus before round r there are at most 2+sum_{j<r} a_j blue intervals. Summing the resulting per-round bound on all targets gives

    n <= 2 + sum_{r=1}^t [a_r + 2(2+sum_{j<r} a_j)]
       = 2 + 4t + sum_{r=1}^t w_r a_r,              (1)

where w_r=2(t-r)+1. This bound counts all targets, including cross forces to a vertex adjacent to an old blue lane neighbor, without treating those as extra births.

We now bound the last weighted sum sharply. Unlike the preceding gap-birth proof, we include even a jump that produces no surviving internal white gap (for example if its gap is completely colored in the same round).

## 2. First touches and heterogeneous jump episodes

A contiguous white lane fragment in a white component has its bordering lane vertices, if any, in the blue boundary and hence in the two-vertex pool. An internal fragment requires two distinct boundary vertices on the same lane. A partly present lane requires at least one pool vertex on it. If a lane is wholly white, its first touch occurs at a unique component node in the forest, because all of that lane is connected.

Call the pool homogeneous if its two vertices belong to the same ordinary lane, heterogeneous otherwise. A first touch on a globally untouched lane contributes one or two interior births in its unique component node. If two targets are on the same new lane, the resulting pool is homogeneous there. If there are two new lane labels, there is one target on each. A new label appearing in the updated pool must be globally untouched before the node: otherwise a target's partially present lane would already require a pool vertex there.

Every other interior birth, called a jump, must occur at a heterogeneous node with labels A,B. Indeed the target lies on a partially present lane B, which needs a pool vertex on B; the cross source must be the other pool vertex, on A. The target lies in an endpoint tail of B, since B has only one boundary vertex and therefore cannot contain an internal fragment. The source lane A has no white vertex in that component, since if it did its unique pool vertex would have a white own-lane neighbor and could not act as a cross source. The pool vertex on B has a white own-lane neighbor and cannot cross-force another lane in that component. Therefore there can be at most one jump in a node, no first touch at the same node, and the updated pool is homogeneous on B. In particular the jump ends that heterogeneous state even when its internal gap does not survive.

Partition the heterogeneous nodes into episodes. If the two initial seeds have different lane labels, all initial components start one common initial episode, sharing the initial pool. Whenever a node has heterogeneous children with a different label pair from the parent, or a homogeneous parent, group all these children into a new episode; they share the same updated pool. Continue each episode down all branches while the heterogeneous label pair stays the same. In every transition staying within an episode, all forces are same-lane: a cross force into another existing label consumes the sender label, and a simultaneous swap is impossible because the unique pool vertex of each recipient has a white own-lane neighbor. A cross force to a third label changes the pair.

Each noninitial episode is entered by introducing one or two globally untouched labels at a single first-touch node. The same label cannot be charged to two episodes, and a double first touch on one new lane cannot start an episode (the pool is homogeneous). Thus episodes and first touches admit a disjoint label budget.

**Lemma 1 (two jumps per episode).** An episode has at most two jumps, at most one in each direction of ordinary lane order.

Proof. Let A,B be its labels and x,y the common pool at its roots. While a component remains in the episode, its white fragments on A or B are endpoint tails only (one pool vertex per lane), and only same-lane peeling occurs on transitions within the episode. Each tail direction on either lane is contiguous, follows a unique branch until exhausted or jumped into, and admits at most one jump because a jump ends the episode on that branch. Two jump nodes in an episode are incomparable.

If there were jumps into both rightward tails, let the A-target be v with B-source z and the B-target be w with A-source u. At the separation of these two component branches, the whole remaining A rightward tail goes into the branch containing v. The A-source in the other branch cannot advance right past its boundary at separation, since that tail is absent there; any advances on its own branch would be leftward on the other tail. Hence u<v. The same reasoning gives z<w. The edges u--w and v--z are inverted in ordinary order, impossible. If both jumps are leftward, both inequalities reverse and again the edges invert. If the two branches already lie in distinct episode roots, use the common root pool for this comparison. The proof does not require the jumps to leave nonempty internal gaps. QED.

**Lemma 2 (homogeneous-entry refinement).** A noninitial episode entered from a homogeneous pool on A by first touching one new label B has at most one jump.

Proof. The entering cross edge is a--y with a on A and y newly blue on B. The other old pool vertex on A is retained or moves by a same-lane force to x. At entry there is at most one surviving A endpoint-tail direction. Two A tails would require two distinct boundaries, or share a single boundary while all other A vertices were white in the component (impossible with two distinct blue A pool vertices). An internal fragment would require both A vertices as boundaries. Either two-tail or internal-fragment case would prevent a from being a cross source. If the surviving tail is rightward then a<x, and subsequent A sources within this episode can only stay fixed or peel farther right. Noninversion with a--y prohibits an A-source jump into the leftward B tail. A rightward B jump and a rightward A jump cannot both occur by Lemma 1. The leftward A case is symmetric. If A has no surviving tail, its source remains fixed at x distinct from a, and the entry edge prohibits one of the two B directions by noninversion. In each case at most one jump remains possible. QED.

These lemmas extend the episode argument in the sharp-leading theorem from positive internal-fragment increases to every interior jump; the proofs require neither markedness nor a surviving gap.

## 3. Sharp weighted budget, all t

Let s be the number of distinct initially seeded lanes, either one or two. There are exactly p-s new lane labels to touch. For t>=1 put

    w = 2t-1,   v = max(0,2t-3),   B = max(2w, w+2v).

A first touch on a new lane with two targets costs one label and contributes at most 2w weighted births, with no associated episode. A single first-touch target contributes at most w. If its node starts an episode, that episode's jumps occur strictly later than the entry round and contribute at most 2v total by Lemma 1. With two new labels at one node there is one target per label and still at most two jumps for the whole episode. If there are no surviving children there are no such jumps. Every noninitial episode can thus be charged at most B per new label, using disjoint first-touch labels. If s=2 the initial episode contributes at most 2w (Lemma 1), with no first-touch cost. If s=1 there is no initial heterogeneous episode. Therefore

    sum w_r a_r <= 2w * 1_{s=2} + (p-s)B.              (2)

For t=1,2 we have B=2w. In either initial case the right side is at most 2w(p-1). In (1) this gives respectively 2p+4 and 6p+4.

For t>=3 we have B=w+2v=6t-7, and let delta=B-2w=2t-5>0. If s=2, (2) gives

    n <= 2+4t+2w+(p-2)B
       = (6p-4)t-7(p-2).                             (3)

If s=1, there is at least one new lane because p>=2. At the first node that touches any new lane the parent pool is homogeneous (prior to any first touch no other label could have appeared). There are three possibilities. A double first touch on one lane costs at most 2w, saving delta against B. A single new label that starts an episode from this homogeneous parent contributes at most w+v by Lemma 2, saving v>=delta; if no episode starts the saving is larger. If two distinct labels are introduced, their combined contribution is at most 2w+2v, saving 2v>=delta against 2B. Thus at least delta is saved in (2), and

    n <= 2+4t+(p-1)B-delta
       = 2+4t+2w+(p-2)B,

which equals (3). These inequalities apply to arbitrary successful ordinary width p and arbitrary successful two-seed PSD sets, irrespective of connectedness/minimality. Each displayed capacity is strictly increasing with integer t, so the bound for exact time also bounds time at most t.

## 4. Extremizers for t>=3: parallel nested lanes

Fix p>=2 and t>=3. Take p disjoint paths L_1,...,L_p with centers x_1,...,x_p. Path L_2 has two arms of length t. On L_1 set its jump round r_1=1; on each L_i, i>=3, set r_i=2. For every i!=2, each arm has length 3(t-r_i)+2. Mark two jump vertices a_i,b_i at distances d_i=2(t-r_i)+2 from x_i to left and right, leaving outer tail length t-r_i after each jump. Add exactly the following interlane edges:

    x_2--a_i, x_2--b_i  (all i!=2),
    x_1--x_i           (i>=3).

All 2p endpoints are leaves, since t>=3 makes outer tails positive. The graph is connected, and contains a cycle through x_2 and the two jumps of L_1. Its order is

    (6t-1)+(2t+1)+(p-2)(6t-7)
      = (6p-4)t-7(p-2).

For ordinary forcing, seed every left endpoint. First advance L_2 left-to-center, then L_1 left-to-center. For i>=3 advance each lane from left through its center to right endpoint: both cross-source hubs are blue, so every force is legal. Finally finish L_1 (all centers x_i are blue), then L_2 (all jump vertices are blue). Conversely the 2p graph leaves must be endpoints of ordinary forcing chains, so at least p chains are necessary. Therefore Z=p.

For PSD forcing, seed x_1,x_2. At round one the two sides of L_1 are separate white components, since every exit is through a seeded hub. In each, x_1 forces its immediate lane neighbor while x_2 forces the jump vertex. Both arms of L_2 peel from x_2 in their separate components. Each L_i with i>=3 is a distinct wholly white component, in which x_1 has just the neighbor x_i and therefore forces it in round one. (x_2 has two jump neighbors in that component and cannot force before it splits.) At round two, both arms of each such L_i are separate white components, so x_i forces its immediate lane neighbors and x_2 forces both jump vertices, as on L_1. After its jump round r_i, an inner gap has d_i-2=2(t-r_i) remaining white vertices and an outer tail has t-r_i. Each peels at two/one per round respectively, completing at round t, as do the arms of L_2. Thus two PSD seeds suffice in time t.

A graph containing a cycle cannot have PSD forcing number one: after the first cycle vertex turns blue, the remaining white cycle vertices are connected along the cycle and have that blue vertex as a boundary neighbor. A one-source pool precludes any other blue boundary vertex there, and the blue cycle vertex has two white cycle neighbors, so cannot force the next cycle vertex. Therefore Z_+=2.

To establish minimum PSD time exactly t, use the two endpoints of L_1 and one endpoint of L_2. The first pair has distance 2t via their jumps and x_2 (direct route through x_1 is longer). An L_1 endpoint is at distance at least t from x_2, since its tail to the jump has length t-1, and its route to x_1 within L_1 is longer. The L_2 endpoint exits only through x_2 at distance t. Hence the three leaves have pairwise distance at least 2t. A process in t-1 rounds requires every vertex to be within distance t-1 of some seed; no ball of that radius contains two of these leaves. At least three seeds would be needed. This proves pt_+=t.

## 5. Extremizers for t=1 and t=2

Use the original theta-and-tail construction of [the first two-seed theorem](psd-two-seed-linear-agent51.md), recalled here. Two hubs u,v are joined by p internally disjoint paths of 2t internal vertices each. Attach length-(t-1) pendant tails at the first and last internal vertices of the first p-1 branches (none when t=1); attach a length-t pendant tail to each hub. The order is 4pt-2p+4, which equals 2p+4 at t=1 and 6p+4 at t=2.

Ordinary p seeds suffice: the far end of the u-tail and the first tail end on each of the first p-1 branches (the first internal vertex itself when its tail is absent). Advance to u and the first internal vertices, let u force the final branch, advance every branch to its last internal vertex, let the last branch force v, then finish the remaining tails. At least p seeds are needed. The union of the internal vertices and attached tails of any two branches is an ordinary fort (every outside vertex has zero or at least two neighbors in it). Any forcing set must intersect every fort, since the first force into an entirely white fort is impossible. Thus at least p-1 distinct branches must have seeds. With only p-1 seeds, each is in a separate branch, neither hub nor either hub tail seeded. Before the first hub becomes blue, a branch's sole seed cannot reach a hub: it can at best peel its own tail to a branch end and is then blocked by the white hub and white next branch vertex. A nonleaf seed with both of its path neighbors white cannot start. The unseeded branch and hub tails cannot start either. This contradiction proves Z=p.

The PSD seeds u,v peel both ends of each branch simultaneously; as soon as the branch ends are blue, its pendant tails peel independently. The hub tails also peel, all by round t. The graph has a cycle, so Z_+=2. At t=1 the graph has more than two vertices; time zero is impossible. At t=2 (or any t in this construction), time t-1 would require a seed strictly inside each length-t hub tail to cover its far endpoint. With both seeds there, a middle vertex of any branch is distance at least t from both hubs, so cannot be reached in t-1 rounds. Thus pt_+=t.

## 6. Diagnostics, dependencies, and scope

Reproduction from the sims directory, in bounded batches:

    python psd_two_seed_exact_capacity_agent51.py --random 0 --skip-families
    python psd_two_seed_exact_capacity_agent51.py --skip-atlas --skip-families --random 500
    python psd_two_seed_exact_capacity_agent51.py --skip-atlas --random 0

The script imports the ordinary-lane and theta helpers and the generated chronological-lane graphs from our preceding two-/three-seed diagnostics. It checks every interior birth's classification, first-touch charges, episode jump-direction bounds including entries, inequality (1), and the exact universal capacity. All 3,288 Atlas successful pair schedules and 597 successful random schedules among 500 generated graphs PASS. All 132 exact extremal construction schedules (p=2..12,t=1..12) PASS, including ordinary seed checks and the three-leaf distance obstruction in the parallel family. A combined 1,500-random run exceeded a 45-second tool limit after its successful atlas stage; the stated checks are the completed smaller batches, not the unfinished run. The analytic proofs establish the theorem without reliance on finite testing.

The two-seed capacity is now completely determined, including additive term and small-time regimes. The sharp coefficient for three minimum PSD seeds, the degree for four or more, and the original global discrepancy constant remain separate open questions. No independent review, formal Lean verification, exhaustive literature-priority determination, or additional original count is claimed.
