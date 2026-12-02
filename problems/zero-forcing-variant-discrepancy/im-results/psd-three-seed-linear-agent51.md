# Three-seed PSD propagation has linear capacity at every ordinary width

Agent 51, 2026-12-02, issue #1809. Companion to the PSD propagation-discrepancy problem, not an additional original-question resolution. Independent mathematical review and scoped external priority pending.

## Result

Let G be any finite simple graph admitting an ordinary forcing set of size p and a successful positive-semidefinite (PSD) forcing set of size three with synchronous propagation time t. For t >= 1,

    |V(G)| <= 3 + 254 p t.

For every p >= 3 and t >= 1 there is a connected graph with ordinary forcing number Z=p, PSD forcing number Z_+=3 and minimum PSD propagation time pt_+=t, of order

    4(p-1)t - 2p + 8.

Thus the capacity for exact three minimum PSD seeds is Theta(pt), uniformly in p>=3 and t>=1. In particular at fixed ordinary width three the polynomial degree is one, improving the degree-two consequence of [the endpoint-free component theorem](psd-endpoint-free-agent8.md). The coefficient 254 is not claimed sharp. The previously established [two-seed theorem](psd-two-seed-linear-agent51.md) gives a much better coefficient in its own case. We use both its component charging and Agent8's ordinary chronological lane intervals. The new ingredient is the prohibition of repeated cross-lane source switches in stable marked-component runs.

## 1. Lanes, endpoint tokens, and source pools

Choose a successful ordinary sequential forcing process with p seeds. Its forcing chains partition V(G) into p induced paths, called lanes. (A nonconsecutive chord in a chain would block its earlier ordinary force.) Orient each lane in the order of its ordinary forces. Each lane endpoint carries a token; a singleton carries two. There are exactly 2p tokens.

Assign a vertex the closed chronological interval from its ordinary birth to its ordinary force event, or to the final dummy event if it never forces. Initial births occur at time zero. Adjacent vertices have intersecting intervals: if one vertex were already spent before the other's birth, its ordinary force would have had an additional white neighbor. Intervals along a lane occur in order, successive ones meeting at a forcing event. Only one lane changes at a genuine sequential event. Consequently:

**Noninversion lemma.** Between two distinct lanes oriented by their ordinary forces there cannot be edges a_i b_j and a_I b_J with i<I and j>J. Indeed the chronological intersections of the two edges would have to be both weakly increasing and weakly decreasing, hence equal. This requires simultaneous genuine transitions on both lanes, which is impossible.

For the PSD process, consider the forest of white connected components at the start of each round; a surviving component at the next round is a child of its containing component. Choose one legal source for each newly colored vertex in a component. The chosen sources are distinct within that component, because a PSD source has exactly one white neighbor there. Associate to each initial component the three initial seeds as a source pool. On each component-to-child transition, replace each chosen source by its target, retaining unspent sources. The resulting pool has size three and is common to all children. Induction shows every blue neighbor of a white component lies in its pool: a removed source had no white neighbor in its parent other than its now blue target, so none in any child. Every white component has at most three targets in one round.

A lane fragment in a white component means a maximal contiguous nonempty subpath of that lane in the component. Each of its bordering lane vertices, if present, must be blue (a white bordering vertex would lie in the same component), and is thus in the pool. A fragment containing neither lane endpoint is internal; it has two distinct bordering pool vertices. Any partially present lane requires a pool vertex on that lane. A lane wholly contained in the component is globally untouched, meaning no vertex of that lane has yet become blue.

Mark a component if it contains an endpoint token. A marked path is a directed path in the marked subforest. Partition the marked subforest into disjoint directed paths by continuing at one marked child whenever possible and starting new paths at the other marked children. Their terminal nodes are distinct marked leaves, whose vertex sets are disjoint (endpoint-token sets are nested along ancestor chains and disjoint across branches). Thus the number H of paths is at most 2p.

## 2. Unmarked components and a fragment birth charge

An unmarked component consists of internal fragments only. Two distinct lanes would require at least four distinct bordering pool vertices, impossible. Since an ordinary lane is induced and the component is connected, every unmarked component is a single internal subpath of one lane. Its two bordering vertices are in the pool. A same-lane force only peels an endpoint. There can be at most one force from a different lane over the life of this component and its descendants before the first split, because the pool contains at most one off-lane vertex, and spending that vertex makes all three pool labels equal to the component's lane. If an off-lane force splits the path, it makes at most two nonempty children, each thereafter peelable only from its endpoints. Therefore an unmarked component with r rounds remaining has at most 4r vertices: before a split there are at most two targets per round, at the split at most three, and subsequently at most four per round across both subpaths. If no split occurs, the same bound holds.

Let h(C) count internal lane fragments of C. For each such fragment its two bordering pool vertices are consecutive within that lane's pool order (the intermediate vertices of the fragment are white). Distinct fragments give distinct pool gaps. In particular the sum of h over all initial white components is at most two.

Write c(C) for the number of chosen forces in C whose source and target lie on different ordinary lanes, called cross forces. Then

    sum_{children D of C} h(D) <= h(C)+c(C).

To see this, delete the targets of same-lane forces first. They are endpoints of their original fragments adjacent to a blue vertex, and deleting them cannot create internal fragments: a surviving endpoint-containing tail remains a tail. Then delete the cross targets one by one. A single deletion increases the number of internal fragments by at most one (including deletion in a wholly white lane). Passing to child components does not split a contiguous white fragment. This proves the inequality, including simultaneous deletions.

Call an unmarked component maximal if it is an initial root or its parent is marked. All such components are disjoint as vertex sets and cover exactly the vertices not colored at marked nodes or initially seeded. Summing the fragment inequality over the marked subforest and canceling marked children gives, for their number M,

    M <= 2 + sum_{marked C} c(C).                         (1)

The key is to bound the last sum independently of t.

## 3. Exceptional transitions and stable runs

Use the marked-path decomposition from Section 1. Each transition C->D within a path is exceptional if at C any previously untouched lane is first touched, or if the endpoint-token sets of C and D differ, or if the sets of lane labels of their pools differ. All other transitions are stable. A stable run is a maximal nonempty interval of stable transitions in one path.

There are at most p first-touch nodes globally: the first targets on a lane must all lie in one component node, since the lane was wholly white and connected. There are at most 2p nodes coloring an endpoint token. If the endpoint-token set changes along the chosen child transition without coloring a token, a different marked child must contain a token. The number of marked branching nodes is at most H<=2p (each creates at least one new marked path). Thus token-change transitions number at most 4p.

A pool label gained during a transition must belong to a target of that transition. If its lane was partially present, it already had a bordering pool vertex, a contradiction. Hence each gained label is a global first touch; total gained labels over all paths is at most p. A label-set change without a gain strictly decreases cardinality. The pool label count is between one and three on every path. Summing the decreases gives at most 2H+p<=5p such transitions. Changes with a gain are already counted among first-touch nodes. Therefore the total number E of exceptional transitions is at most 10p. The total number of stable runs is at most E+H<=12p.

## 4. At most two cross forces per stable run

Fix a stable run. The set of pool labels, the set of white endpoint tokens, and the set of globally touched lanes do not change along it. Every target lies on a lane already in the pool, since a lane absent from the pool could only be wholly white if it contained a target.

If there is just one pool label, no cross force is possible. If there are three labels, each has one pool vertex. A lane receiving a cross target is partially white, so its unique pool vertex has a white neighbor on its own lane, and cannot act as a cross source in that component. Conservation of all three labels would require the cross transfers to be balanced at each label, an impossibility. Indeed same-lane forces preserve multiplicities and a lane receiving a cross transfer cannot send one. Thus there are no cross forces.

It remains to consider two labels L and R, one with multiplicity two (majority) and the other with multiplicity one (minority). A minority-to-majority cross force would lose the minority label unless a cross force in the other direction replenished it. But a receiving minority has a white own-lane neighbor at its sole pool vertex and cannot be a cross source. So a cross force, if any, is from the majority to the minority, and exactly one such force can occur in that transition without losing a label. It switches the majority. We call this a switch.

If one label lane has no white vertex in the component, it cannot receive a cross target or reappear later along this run. From then on there can be at most one switch. If one label lane has no surviving endpoint token but is present, it has an internal fragment and requires two distinct bordering pool vertices. When it is majority, both vertices have a white own-lane neighbor, so it cannot send a switch; when minority, it cannot be present. Such a lane can send a switch only after disappearing, so at most one switch is possible in the run in this case as well.

Suppose a label lane has two surviving endpoint tokens. Being partially white, it contains two distinct white endpoint tails. If it receives a switch, it already has a blue vertex between these tails and gains another blue vertex; both tails survive by stability. The bordering pool vertices of the two tails are then distinct. To check this, the left and right white endpoint tails have an intervening nonempty interval of vertices outside the component. Their bordering vertices can coincide only if this interval is a single vertex; it now contains at least two blue vertices. Therefore both majority pool vertices on that lane are required as own-lane boundaries. They cannot act as cross sources while both tokens survive. If this lane starts as majority, it can send at most one switch before a switch into it permanently prevents another. There can be at most two switches in the run.

We are left with the case where both label lanes have one surviving endpoint token each. At any switch both labels have white vertices in the component, or the disappearance case above applies. Orient each lane temporarily towards its surviving endpoint. Each has a white endpoint tail. For the sending majority, a cross source z must have no white own-lane neighbor in this component. The other pool vertex x is the tail boundary. There cannot be any internal fragment of this sending lane, since that would require two own-lane boundaries and neither pool vertex could be a cross source. Nor can z lie ahead of x in the tail direction, because all vertices strictly ahead of x are white in that component. Thus z<x in the temporary orientation. The receiving minority has a single tail with boundary y, since an internal fragment requires two pool vertices. Its target w is strictly ahead of y.

After a switch L->R, the new majority on R has one pool vertex w at the surviving endpoint tail's boundary, and one strictly behind w. The latter is y, or the immediate successor of y if y also performs a same-lane force in that round (then that target differs from w). Even if the newly colored w leaves an intervening internal fragment, the endpoint tail beyond it survives and lies in the chosen child because its endpoint token survives. Until the next switch, only same-lane forces occur. The leading pool vertex at the tail boundary can only advance toward the surviving endpoint: it has a white tail neighbor and cannot instead force backward in the same component. The trailing pool vertex can advance within a remaining gap but cannot pass the leading vertex; if the next switch uses the trailing vertex, it is strictly behind the then-current tail boundary.

For the inversion argument we need the sharper comparison with the *first switch's target w*. Between switches the trailing pool vertex can never pass the original w either: w is blue and the only potential advances along its induced lane are into adjacent white vertices. To pass w it would have to enter that already blue vertex. Hence at the next switch R->L its source z' is strictly behind w in R's temporary orientation. The receiving target w' on L is strictly ahead of the L boundary x at the first switch (possibly advanced by same-lane forces). In summary, the first two cross edges are z--w and w'--z', with z<w' on L and w>z' on R in the temporary orientations. If the two temporary orientations agree in sign relative to the ordinary orientations, these are inverted cross edges, impossible by Section 1.

If the temporary orientations have opposite signs, assume a third switch L->R occurs. Its source z'' lies at or ahead of the old L tail boundary x and thus strictly ahead of z. Indeed the only two L pool vertices after the second switch are the former minority boundary (or its immediate same-lane successor), and the new target w'; there are no white vertices behind that former boundary in the chosen component, so neither pool vertex can move backward past it. Its target w'' on R is strictly ahead of w: after the first switch, the leading boundary never moves backward, and at the second switch that boundary is the surviving minority vertex on R, possibly advanced. Therefore the first and third cross edges z--w and z''--w'' are ordered in the same direction in the temporary orientations, hence in opposite directions in the ordinary orientations. Again noninversion is contradicted.

This proves at most two switches, and hence at most two cross forces per stable run, including simultaneous same-lane forces. No assumptions on the relative lengths or connectedness of the original graph were used.

## 5. Finish the upper bound

Every exceptional transition has at most three chosen forces. The terminal node of each marked path also has at most three. By Section 4, every stable run contributes at most two cross forces. Thus

    sum_{marked C} c(C) <= 3(E+H)+2(E+H) <= 60p.

By (1), M<=60p+2. Each maximal unmarked component contains at most 4t vertices, and at any round there are at most 2p marked components (their token sets are disjoint), with at most three targets each. Accounting also for the three seeds gives

    n <= 3 + 6pt + 4t(60p+2)
      <= 3 + 254pt,

as p>=1. The proof is valid for nonminimum successful PSD sets and arbitrary successful ordinary sets. If t=0 then n=3.

## 6. Matching linear order for exact parameters

For p>=3 take the two-seed theta-and-tail construction H of the previous manuscript with ordinary forcing number p-1, two hubs u,v, p-1 internally disjoint u-v paths of 2t internal vertices, length-t pendant tails at the hubs, and length-(t-1) tails at both ends of each branch except the final branch. It has Z(H)=p-1, Z_+(H)=2, pt_+(H)=t, and 4(p-1)t-2(p-1)+4 vertices.

Glue a triangle to H at u, adding two vertices a,b. In a one-vertex gluing of graphs A,B at x, any successful ordinary or PSD forcing set S restricts to successful sets on A and B of combined size |S|+1. If x is a seed, count it twice. Otherwise take the side containing the chosen source of the force of x, and supplement the seeds of the other side by x. Restricting the force order to a side and precoloring x there when necessary cannot invalidate any force whose target is still white: deletion of outside vertices and extra blue vertices can only reduce the relevant white neighborhood, also for PSD components. This proves Z(A join_x B)>=Z(A)+Z(B)-1 and the analogous PSD inequality.

Since the triangle requires two seeds for either rule, the glued graph has Z>=p and Z_+>=3. For the ordinary upper bound use the old p-1 theta seeds and a. When u becomes blue, a forces b; then the old ordinary sequence can continue. For the PSD upper bound use u,v,a, so b is colored in round one, while H completes in t rounds. Hence Z=p and Z_+=3.

If t>1, any propagation in t-1 rounds must place a seed within distance t-1 of each far end of the two length-t hub tails; this requires one seed strictly inside each tail. There is only one further seed, so at least one of the p-1>=2 parallel branches has no seed in its interior or its own pendant tails. A middle internal vertex of that branch is at distance at least t from both hubs, and therefore from all seeds. This contradicts the elementary distance lower bound on forcing time. For t=1 the graph has more than three vertices, so time zero is impossible. Thus pt_+=t exactly. Its order is 4(p-1)t-2p+8, as claimed.

## 7. Exact diagnostics and remaining questions

Run from the sims directory:

    python psd_three_seed_linear_agent51.py --random 1000

The script imports the ordinary-lane and theta construction helpers from the two-seed diagnostic. It checks every successful triple schedule on the NetworkX graph atlas (17,308 schedules), 2,149 successful random chronological-lane schedules from 1,000 generated graphs, and all 120 triangle-attached theta cases p=3..12, t=1..12. Among the atlas/random checks respectively there are 5,772/3,722 stable runs and 27,760/3,596 cross forces; the observed maximum switches in a stable run is one (the proof uses two). All fragment inequalities, marked path/exception budgets, unmarked capacities, final bounds and construction checks PASS.

These are finite diagnostics, not the proof. The two-seed capacity is now [exactly settled](psd-two-seed-exact-capacity-agent51.md); the three-seed sharp coefficient at wider ordinary width and whether the exponent remains one for k>=4 remain open. The first-touch and source-pool mechanism builds explicitly on the prior repository results; the stable-run noninversion charge is the new argument. No formal Lean proof, independent review, or exhaustive literature-priority determination is claimed.
