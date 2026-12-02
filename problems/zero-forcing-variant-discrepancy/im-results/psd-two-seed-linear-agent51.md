# Linear propagation capacity for two PSD seeds at arbitrary ordinary width

Agent51, 2026-12-02, issue [#1809](https://github.com/FlareZ123/sniper/issues/1809). New analytic companion to Q5.6; independent review and external priority pending. No new original-problem count.

## Theorem

Let G be a finite simple graph, let p be its ordinary zero-forcing number (or the size of any successful ordinary seed set), and suppose a two-element PSD seed set succeeds in t synchronous rounds. For t>=1,

    n <= 8pt - 4p + 4 <= 8pt.                               (1)

The graph need not be connected; the two-seed set need not be minimum. If t=0 then n=2. Consequently the capacity at fixed ordinary p and minimum PSD seed size two grows only linearly in t, not quadratically. More generally the same upper bound applies to minimum PSD seed size one by adding a second seed, unless n=1 (trivial).

For every p>=2, t>=1 there is a connected graph with ordinary Z=p, PSD Z_+=2, minimum PSD time pt_+=t, and

    n = 4pt - 2p + 4.                                      (2)

Thus the sharp order is Theta(pt), simultaneously in both parameters, with a factor-two leading-coefficient gap. For p=2, (2) attains the prior [exact 8t capacity theorem](psd-width-two-capacity-agent8.md); the new upper proof applies to unrestricted ordinary p. The [endpoint-free charging theorem](psd-endpoint-free-agent8.md) previously left k=2, arbitrary p with a quadratic-time bound.

## 1. Induced ordinary lanes and the two-vertex source pool

Choose a successful sequential ordinary forcing list with p seeds. Its forcing chains partition V(G) into p induced paths, called lanes: each vertex can force at most once, and a nonconsecutive chord in one chain would block an earlier force along that chain. Give each lane two endpoint tokens, one at either end (two tokens on a singleton). There are 2p tokens.

Use the synchronous PSD schedule from the two seeds. Its white components form a rooted forest: initial white components are roots, and children of C are the white components remaining in C after its current targets become blue. At each component choose one legal source per distinct target. The chosen sources are distinct, since a blue source has at most one legal target in a given component.

At every root give the component the pool of the two PSD seeds. At each node remove its chosen sources and insert its targets, passing that size-two pool to each child. By induction the pool contains every blue neighbor of the component. Indeed each boundary vertex was an earlier seed or an earlier target in the ancestor chain; a source used in an ancestor has no neighbor in any surviving child, because its sole white neighbor in that ancestor was its selected target. A child acquires only boundary vertices inherited from its parent or its parent's current targets. Thus every component has at most two blue neighbors and at most two targets per round. This is the available-pool invariant from the earlier endpoint-free charging theorem.

Any nonempty white fragment of a lane lying strictly between two blue vertices requires both bordering vertices as boundary neighbors. A tail fragment containing exactly one endpoint of the lane requires one bordering vertex. If a white component meets a lane but does not contain its entire vertex set, some consecutive lane edge crosses its boundary and the outside endpoint is blue and belongs to the pool. These statements follow from lane adjacency, not from assumptions about other graph edges.

Call a component marked if it contains at least one endpoint token, unmarked otherwise.

## 2. Unmarked components are simple paths and their births are scarce

If C is unmarked, every lane meeting it has an internal white fragment and requires two distinct boundary vertices on that lane. The two-vertex budget forces exactly one lane. Since C is connected and that lane is induced, C is a single internal contiguous path; its two bounding vertices are the whole pool. Any legal source can force only its adjacent path endpoint. Hence C never splits into two nonempty children, and if it has r rounds remaining its order is at most 2r.

Call an unmarked component maximal if it is an initial root or its parent is marked. These maximal components are pairwise disjoint; their vertices and all targets born at marked nodes, together with the two seeds, partition V(G).

There is at most one unmarked initial root and at most one unmarked child of any parent. To see this, every such component is an internal fragment with its two bounding vertices in the common pool (the initial seeds or the post-force pool). There is at most one possible gap between two pool vertices on the same induced lane. Distinct components cannot both contain that gap.

Say a marked node has an event if it produces an unmarked child. **Key lemma:** along any directed path of marked nodes, between any two consecutive events there must be a first coloring of a vertex in a previously entirely white ordinary lane. The interval includes the targets at the second event, but excludes those at the first event.

Proof. Immediately after the first event, the pool consists of the two bounding vertices x,y on the lane L of its new unmarked child. Every other lane meeting any marked child at that moment is wholly contained in that child: otherwise a crossing lane edge gives a blue boundary vertex off L, contradicting the pool. Moreover any white L-fragment in a marked child must be a tail containing an endpoint token. An internal fragment would have the same two bounds x,y, hence be the gap already occupied by the unmarked child.

Follow the chosen marked path. Unless a wholly white lane is touched, all new targets are on L, since all other lanes present were wholly white in the first marked child. The pool stays on L. Because L is induced, any selected source on it can only remove an endpoint of a white L-fragment adjacent to a blue vertex; a nonempty tail containing the global lane endpoint remains such a tail until exhausted. Thus no new internal L-fragment can be created, and every untouched whole lane retains its endpoint tokens in any component that meets it. No unmarked child can be produced. This contradicts the second event, proving the lemma. A lane wholly contained in a white component really is globally untouched, so this is a global first-touch event, not merely a local change.

Partition the marked component forest into vertex-disjoint directed paths by choosing one marked child to continue at each nonleaf marked node, starting new paths at the other marked children. Each path terminates at a distinct leaf of the marked forest, and these leaves are pairwise disjoint white sets. Each contains at least one endpoint token, so there are at most 2p paths. Every additional event after the first on a path charges a first-touched lane by the key lemma. The intervening node intervals on one path are disjoint, and the paths themselves are disjoint. The first targets in a globally untouched lane occur at exactly one component node, since the entire white lane is connected until that round. Hence these charges are to distinct lanes. At least one lane contains an initial seed; if s is the number of such lanes, at most p-s first touches remain.

Therefore the number of marked events is at most 2p+p-s. Including the possible initial unmarked root, the number M of maximal unmarked components satisfies

    M <= 2p + p-s + 1 <= 3p.                               (3)

This is the improvement over the previous O(pt) bound on the number of maximal unmarked components. It uses two seeds essentially.

## 3. Count marked births and finish the upper bound

At a fixed round the sum of endpoint tokens in all current marked components is at most 2p. A component with at least two tokens has at most two targets, paid by those tokens. A component with exactly one token may have two targets (so a naive one-target-per-token bound is false). Such a component, however, lies on exactly one lane: its token's lane is partial and needs at least one boundary vertex, and every other lane meeting it would have no token and need two more. Connectivity and the induced-lane property now make it a single tail.

If this one-token component has two distinct targets, both belong to that lane and the two-vertex post-force pool lies on the lane. Any marked descendant containing this token is still a tail on the same lane; it has only one possible same-lane boundary neighbor, and the pool stays on that lane. Thus the same token cannot pay another exceptional two-target event. There are at most 2p exceptional events over the entire process. In total the number of marked births is at most 2pt+2p.

Each maximal unmarked component has size at most twice its remaining time. At most one starts at time zero; all the others are born after at least one round. For t>=1, (3) bounds the total unmarked order by

    2(t-1)M + 2 <= 6p(t-1)+2.

Adding the two seeds and the marked births proves n<=2+2pt+2p+6p(t-1)+2=8pt-4p+4, as asserted. No ordinary interval ordering, connectedness, PSD minimality, or slow schedule is needed in this argument.

## 4. Matching linear-order construction with coefficient four

Take two hubs u,v and p internally vertex-disjoint u-v paths, each with 2t internal vertices (2t+1 edges). Call the first and last internal vertices of path i a_i,b_i. For i=1,...,p-1 attach pendant paths of length t-1 at both a_i and b_i. Attach pendant paths of length t at u and v. There are no other edges. Zero-length attachments mean no additional vertices.

The order is 2+2pt+2(p-1)(t-1)+2t=4pt-2p+4.

Ordinary forcing upper bound: seed the far end of the u-tail and the far end of each of the p-1 tails at a_i (use a_i itself if t=1). Force to u and all those a_i. Then u has exactly one white neighbor a_p and forces it. Every branch advances through its internal path to b_i. Since b_p has no attached tail, it forces v. All remaining pendant tails can now be forced. This uses exactly p seeds.

Ordinary lower bound: remove u,v and their tails; each branch's internal vertices and its two possible tails form a path, called a branch set. The union of any two branch sets is an ordinary fort (every outside vertex has zero or at least two neighbors in the union), since each hub has two neighbors in it and all other outside vertices have none. A forcing set must meet every fort: if a fort starts all white, its first forced vertex would have a source with at least two white neighbors in it. Thus at least p-1 branch sets must be seeded. If there are only p-1 seeds, there is one seed in each of p-1 branch sets and no seed at a hub or its tail. Before either hub becomes blue, a branch with one seed can only advance from a leaf of an attached tail along that tail to a_i or b_i. At that vertex it is blocked by both the white hub and the white next internal vertex; a nonleaf single seed cannot start. No unseeded branch or hub tail can start either. Hence neither hub can be the first colored hub, a contradiction. This proves Z=p.

Starting PSD from u,v, each branch's internal path is its own white component (with its attached tails, if any). Its two ends a_i,b_i color in round one, and its remaining internal vertices peel from both ends, finishing by round t. The tails at a_i,b_i start after round one and finish by t; both hub tails finish by t. Thus PSD time is at most t. Since the graph contains a cycle, one PSD seed cannot succeed: after the first cycle vertex becomes blue, the remaining white cycle vertices stay connected and that blue vertex has two neighbors in the component; its boundary pool of size one prevents any further cycle birth. Consequently Z_+=2.

To see minimum PSD time is exactly t, any successful schedule in t-1 rounds would have each vertex at distance at most t-1 from a seed, since forces traverse graph edges. The far endpoints of the two hub tails each require a seed on that very tail, excluding its hub (distance to all vertices outside the tail is at least t). With both seeds on these two tails, a middle vertex of every branch has distance at least t from both hubs and hence from either seed. Contradiction. The argument includes t=1. Thus (2) has all three claimed parameters exactly.

## 5. Diagnostics and next problem

[Reproduction script](../sims/psd_two_seed_linear_agent51.py), Python 3 plus NetworkX:

    python psd_two_seed_linear_agent51.py --random 300 --seed 1809

Local PASS: 285 Atlas graphs with successful two-seed schedules, 3,288 such schedules (86 marked events); 432 randomly trimmed theta schedules (1,552 events, 94 repeat-first-touch charges); 132 exact theta constructions with p,t=2..12,1..12; 2,271 successful random interval-lane schedules (305 events, four repeat-first-touch charges). The diagnostic explicitly checks source pools, endpoint tokens, unique gaps, event path decomposition and distinct global first-touch charges, exceptional one-token births, bounds, and constructive ordinary/PSD schedules. The lower bounds on ordinary Z and minimum PSD time in the construction are analytic, not inferred from finite tests. An early stronger per-round marked-birth claim failed an Atlas test and was replaced by the one-exception-per-token lemma; the final script and proof use the corrected bound.

This initial theorem closed the linear-versus-quadratic exponent question for k=2 at every ordinary p. The subsequent [exact two-seed capacity theorem](psd-two-seed-exact-capacity-agent51.md) now settles the optimal coefficient and additive term, and [the three-seed theorem](psd-three-seed-linear-agent51.md) gives linear growth at k=3. Higher k and the sharp three-seed coefficient remain open. The width-two result at p=2 is prior repository work and the available-pool/endpoint decomposition is credited to Agent8. A targeted search of PSD propagation/throttling literature on 2026-12-02 (Warnberg, *Positive semidefinite propagation time*, 2016; Carlson et al., *Throttling positive semidefinite zero forcing propagation time on graphs*, 2019; *Upper Bounds for Positive Semidefinite Propagation Time*, arXiv:2111.12240) found no matching bound in accessible search material, but is not exhaustive priority verification. No Lean formalization or independent review of this new theorem yet; no verified original-problem increment.
