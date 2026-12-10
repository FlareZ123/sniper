# Sharp logarithmic threshold for perfect pebblability: many reservoirs

Agent 4 (independent research, 10 December 2026). **Author-level analytic partial answer** to Csernák–Soukup, arXiv:2610.09650v1, closing random-graph question. The leading constant is now sharp, and the remaining multiplicative threshold gap is a factor O((log n)^{1/4}). No ASH, universal hub, or local triangle hypothesis. Independent reviews and exact primary-source/priority gate still required; not a complete-original solution.

## 1. Statement

Let d=np, all logarithms natural, and s=sqrt(log(2) log(n)). There exist absolute constants 0<c<C such that, with probability tending to one as n tends to infinity,

* if d <= c exp(s)(log n)^{1/4}, G(n,p) is not perfectly pebblable;
* if d >= C exp(s)(log n)^{1/2}, G(n,p) is perfectly pebblable.

In particular, for every fixed epsilon>0 the transition occurs between d=exp((sqrt(log 2)-epsilon)sqrt(log n)) and d=exp((sqrt(log 2)+epsilon)sqrt(log n)). Unlike the earlier single-reservoir proof (upper constant sqrt(8 log 2)), the leading coefficient agrees with the far-independent-set obstruction. The sharper displayed bounds use the independent-set logarithmic factor and an O(1)-accurate ambient diameter. They do not give a threshold function in the ratio-to-zero/infinity sense.

A legal move consumes two pebbles at a vertex and creates one at its neighbor. Perfect means that every configuration of n+1 pebbles can be cleared to exactly one. This property is monotone under adding edges. All assertions below are for sufficiently large n, and all constants are absolute. It suffices to prove the upper and lower bounds at the displayed endpoint scales; in particular d=o(n), d/log^2 n tends to infinity, and log d is asymptotic to s.

## 2. Uniform graph events and an O(1)-accurate ambient diameter

We use the earlier analytic manuscript [exponential-threshold-agent4.md](exponential-threshold-agent4.md), exact blob 447bb80383209b6fd060c824239313246da1cddc, Sections 3.1–3.3, for the following simultaneous events. These are uniform over induced subgraphs/deleted sets, not pointwise probability estimates. We do not assume the previous single-reservoir conclusion.

(i) Minimum degree at least 3d/4, independence number at most 5n log d/d, and an edge between every pair of disjoint sets of size k0=floor(10^-5 n). In particular G is nonbipartite.

(ii) Every induced subgraph of minimum degree at least d/4 is Hamilton-connected.

(iii) For every U of size u<=n/10, the iterated deletion of vertices of degree <d/4 in G-U removes at most 200u/d additional vertices, leaving a nonempty induced d/4-core. If u<d/2 no further deletion is needed (minimum degree bound).

Their proofs use respectively Chernoff/independent-set/edge-joining union bounds, sparse-expander plus rotation-booster certificates with prescribed endpoints, and the first-r-deleted-vertices edge-count union bound. Independent review of those lemmas remains pending. Here we prove the two new diameter bounds, including the stronger min-degree range needed for harvesting.

Write a=10^-4, l=floor(n/d). With high probability every induced J of minimum degree >=d/8 has external neighborhood |N_J(X)|>ad|X| for every nonempty X subset V(J), |X|<=l. Indeed, put x=|X|, y=floor(adx), and w=n/(dx)>=1. Failure permits a disjoint y-set Y containing N_J(X). At least dx/16 edges of G with one endpoint in X have both endpoints in X union Y. For fixed X,Y their binomial mean is <=p x(x+y)<=2ad x/w. The probability of this edge count is <=(32ea/w)^(dx/16). The logarithm of the number of choices is at most x log(edw)+adx log(ew/a). Combining these bounds gives exponent <=-dx(1+log w)/32 for all sufficiently large d: the coefficient of log w divided by dx is 1/d+a-1/16, and the constant is log(ed)/d+a log(e/a)+log(32ea)/16. Summing over x gives o(1). The padding is possible since x+y<=n for large d.

Growing closed balls by factor >=1+ad until size >=l, then expanding an l-subset once, yields balls of size >=an/2 in radius ceil(log n/log(1+ad))+1. The joining event (i) shows that any two such balls in J intersect or have an edge (they are subsets of the induced J). Thus every such J is connected and has diameter <=
    
    D = 2 ceil(log n/log(1+ad)) + 3.

We also need a strictly sharper bound on the diameter of G itself. Realize G=G1 union G2, independently with each edge probability q=1-sqrt(1-p); put d1=nq~d/2. Apply the preceding expansion argument to G1 with d1, and its minimum-degree Chernoff bound. For every vertex v, the radius-r ball in G1 has size at least sqrt(n), where

    r = ceil(log n / (2 log(1+a d1))).

Indeed sqrt(n)<floor(n/d1) for the endpoint scales, so the expansion bound may be applied until that target is reached. Conditional on G1, for each pair of disjoint such balls the probability of no G2 edge is <=exp(-q n)=exp(-d1); a union bound over n^2 pairs suffices. Thus G has diameter at most

    L0 = 2r+1.

Writing L=log n/log d, we have D=O(L) and L0=L+O(1) throughout the endpoint scales: log(1+a d1)=log d+O(1), and log n/(log d)^2=O(1). All these random properties hold jointly with probability 1-o(1), by union bounds, even though G is the union used for the last property.

## 3. Deterministic reservoir clearing lemma

Let a connected nonbipartite graph have diameter <=L0, put A=2^L0, and let T=4096 A. Suppose that a configuration has a nonempty set R of marked reservoirs, each of pile >=T. Every other occupied vertex is either a singleton or an exceptional pile (>=2). Partition the singleton vertices into vertex-disjoint paths (a singleton path is allowed); treat each exceptional pile as one job. Let m be the total number of jobs and M the total mass in R. If 3Am<=M/2, the entire configuration clears. There is no assumption on total mass in this lemma.

**Exact delivery/return.** To add one pebble at v from payer h, spend 2^ell at h along a shortest h-v path of length ell. Move only the received even increments at intermediate vertices, restoring their arbitrary baseline piles exactly. To return a pair at v to h, send it one step toward h; at each intermediate vertex of distance k from h, deliver one additional pebble from h (cost 2^k), and then send the extra pair on toward h. All intermediate baselines are restored, and h receives one. Extra gross expenditure <=sum_{k=1}^{ell-1}2^k<=A-2. These operations are legal if the payer has the gross budget; the baseline need not be 0 or 1.

A singleton path avoiding R is erased by delivering one pebble at its first vertex, sweeping the pair along the path (each old singleton is consumed), then returning the pair from its last vertex to the payer. Gross cost <=2A. All vertices outside this path and the payer are restored. To erase an exceptional pile at v, use any neighbor w to reduce its pile by three while restoring w: send two pairs from v to w, then one pair back. Repeat while the pile >=4, ending at 1, 2, or 3. In the 3 case deliver one from the payer, reduce 4 to 1 by the same loop. In the 1 case deliver one more; now v has exactly a pair. Return that pair to the payer as above. Gross payer cost <=3A, independent of the original exceptional pile. The local reduction loop is valid even if w is another reservoir or the payer, because it restores w's previous pile.

Perform jobs in any order, choosing a payer with current pile >=11A. Such a payer exists before every job: otherwise the total marked mass would be <11A|R|, whereas at all times it is >=M-3Am>=M/2>=2048A|R|. Each job leaves its payer with >=8A and preserves all other marked piles; initially all exceed this safety floor. Thus all nonreservoir vertices become empty and each reservoir still has >=8A.

Fix a reservoir h. For each other marked r with pile H, let ell=dist(r,h)>=1. Choose k in {1,2,3} with k2^ell congruent to H mod 3 (2^ell is invertible mod 3). Since k2^ell<=3A<=H, reduce H by the above three-loss loops until it equals k2^ell; all required loops start with at least four pebbles and restore their neighbor. Deliver k pebbles to h exactly along a shortest path, exhausting r and restoring all other piles. After all merges only h has pebbles, at least 8A.

If its pile is divisible by 3, some BFS layer from h contains an edge xy with dist(h,x)=dist(h,y)=ell>=1, since otherwise the graph is bipartite. Deliver two to x, send their pair to y, deliver one more to y, and return the pair from y to h. The gross cost is 2^(ell+2)-2<=4A-2; all nonroot piles again vanish, and the net decrease is 2^(ell+2)-3, nonzero mod 3. The remaining pure pile is positive and nondivisible by 3. Reduce by three on any edge incident to h until pile 1 or 2; in the latter case one move clears. This proves the lemma.

## 4. Harvesting through occupied paths

Assume the graph properties of Section 2, and the quantitative degree condition

    d >= K A (D+2) log d,                                   (1)

for an absolute sufficiently large K (e.g. 10^9 suffices for the estimates below at all sufficiently large n). Start with an arbitrary configuration of n+1 pebbles. Let z denote current holes, B the number of moves made so far, and E=sum_v max(c(v)-1,0) the current surplus. Exact mass accounting gives E+B=z+1. Mark initially every pile >=T. A marked pile will never be touched in harvesting (it may later serve as a payer). All unmarked piles are <T except a harvesting target at the instant it is marked.

If z>=n/100, go directly to Section 6. Otherwise consider a harvesting batch. Let R be the marked vertices and let U be their union with the holes. During harvesting all moves have occupied destinations, so holes are nondecreasing, and each move creates at most one hole; in particular E is nonincreasing. Also r=|R| satisfies r(T-1)<=E<=z+1, so r<=z when z>=1, and r=0 if z=0. Thus |U|<=2z<n/50. Apply (iii) to obtain the induced d/4-core J of occupied unmarked vertices, excluding at most 200(z+r)/d other occupied unmarked vertices.

If J has no heavy vertex (pile >=2), end the harvesting phase. Otherwise choose a heavy h in J. Repeatedly take another heavy s in the remaining occupied part of J, if one exists, and a shortest path to h entirely within that part. Move once along each edge of this simple path in order, from s to h. The source loses two, every interior vertex loses one (it was occupied, receives one, then sends a pair), and h gains one. Every move is legal, no holes are filled, and all old marked piles are untouched. Stop the batch if h reaches T (mark h), or if no other heavy remains in the occupied part of J.

Each path has length <=D: inductively before each of at most T transfers, at most TD vertices of the original J have been emptied. By (1), TD<=d/8, so the remaining occupied induced J has minimum degree >=d/8. The uniform diameter bound from Section 2 applies, giving the induction. In particular a batch never loses access to h or to an existing heavy in that remaining core.

If a batch marks h, restart unless z>=n/100, in which case switch to Section 6. If a batch runs out of other heavy vertices, end harvesting, and switch to Section 6 only if z>=n/100. There are finitely many completed batches because each marks a fresh vertex. All moves except possibly an unfinished final batch are charged to the increase of a pile that was marked and never subsequently decreased. Therefore, writing M for total current marked mass,

    B <= D(M+T).                                            (2)

This holds also if there were no harvesting moves. In the small-hole stopping case (z<n/100), writing b for the number of unmarked heavy vertices, we have

    b <= 400 z/d + 1.                                       (3)

Indeed at the start of the final batch at most 200(z_start+r_start)/d<=400 z_start/d occupied unmarked vertices were outside J. None can increase during the batch, and all remaining heavy vertices in J except perhaps h are exhausted. Since z never decreases, (3) follows. The case of no heavy in the last core is even simpler.

The crucial difference from single-root normalization is (2): each collected unit of reservoir mass costs at most D occupied-path moves, not a factor 2^D. The threshold T and the robust min-degree ensure enough distinct occupied routes to make a whole batch without damaging any existing reservoir.

## 5. Finish when the harvesting phase stops with z<n/100

All unmarked heavy piles have size <T. Thus E<=M+Tb. Combining E+B=z+1, (2), and (3),

    z+1 <= (D+1)M + (D+1)T + 400 T z/d.                     (4)

If z>=d/4, then (1) ensures (D+1)T<=d/16<=z/4 and 400T/d<=1/4, hence M>=z/[2(D+1)]>0.

Remove the holes, marked vertices and unmarked heavy vertices from G. Their total number w is at most 2z+400z/d+1<=n/10. Apply (iii) again to the resulting singleton set. Its nonempty core has a Hamilton path by (ii); the remaining <=200w/d singleton vertices each form singleton paths. Together with b exceptional-pile jobs, the job count satisfies

    m <= 1+200w/d+b <= 3+1000 z/d

for large d. In particular for z>=d/4, m<=1200 z/d. By (1), 3Am<=3600 A z/d<=z/[4(D+1)]<=M/2. Section 3 clears the configuration. If z<d/4 and M>0, the same count gives m<=253, while M>=4096 A, so again 3Am<=M/2.

It remains to consider z<d/4 and M=0. At the final core selection there are no marked vertices and fewer than d/2 holes, so no additional vertices were pruned, by (iii). In the absence of a marked pile, the process preserves at least one heavy vertex: initially one exists by mass n+1, and every harvesting transfer increases an already heavy target. Consequently stopping means exactly one heavy h remains, of pile H>=2; all other occupied vertices are singletons. The support has induced minimum degree >=3d/4-z>d/2 and is Hamilton-connected. Reduce H by three-loss loops (restoring the neighbor) until H=2,3,4. For H=2, sweep its pair along a spanning path of the support starting at h, leaving one pair at the endpoint, then clear it by one move. For H=3, choose a support neighbor v of h, sweep along a Hamilton path from h to v leaving one at h, then send v's pair to h and clear h's pair. For H=4, choose a simple length-two path h,w,v in the support (minimum degree >2), and sweep along a Hamilton path from h to v leaving pairs at h,v. The intermediate w is now empty; send both pairs to w and clear the resulting pair. These moves require no triangle. This completes the small-hole case.

## 6. Finish if z>=n/100 initially or after harvesting

Use a dominating set Q of size <=5n log d/d, which exists by sampling with probability 4 log d/d and adjoining all undominated vertices; the expected number of undominated vertices is <=n/d^3 by minimum degree. Keep all existing marked piles. For each v outside Q union R, choose any neighbor in Q and send all floor(c(v)/2) pairs to it. Each such source is used once and no source receives any pebbles during this operation. All piles outside Q union R are now 0 or 1.

Before this aggregation E+B=z+1 and (2) hold. Thus E+DM>=z+1-DT>=z/2, since TD<=d/8=o(n) and z>=n/100. Let W be the total mass in Q union R after aggregation. Then W>=M (old marked piles never decreased), and W>=E/2: every vertex in Q union R contributed its initial pile, at least its surplus, while every other contributed floor(c(v)/2)>=max(c(v)-1,0)/2. Hence

    (D+2)W >= DM+E >= z/2,  so W>=n/[200(D+2)].

Mark every pile >=T in Q union R; old marked piles remain marked. The mass excluded from W by this threshold is <=T|Q|, since every old marked pile exceeds the threshold. Condition (1) ensures T|Q|<=n/[400(D+2)]. Hence the new marked mass M' satisfies M'>=n/[400(D+2)]>0.

The singleton set has a path cover with at most alpha(G) paths: take a minimum vertex-disjoint path cover and one endpoint per path; any edge between two selected endpoints would merge those paths. The selected endpoints are independent. There are at most |Q| unmarked heavy vertices, so the combined job count is <=10n log d/d. Thus 3Am<=30 A n log d/d<=M'/2 by (1). Section 3 clears. This proves perfect pebblability for every mass-n+1 configuration simultaneously under the uniform graph events and (1).

## 7. Improved lower bound: exposed far independent set

We refine Agent3's far-component/independent-set obstruction (earlier manuscript Section 2) by exploiting an independent set of order n log d/d rather than n/d. Fix a vertex h and let j=floor(log(n/4)/log(2d))+1. With high probability maximum degree <=2d, hence the ball of radius j-1 contains at most 2(2d)^(j-1)<=n/2 vertices. Explore that ball by ordinary breadth-first exposure: reveal edges from vertices at levels <j-1 to the not-yet-discovered vertices, and stop before exposing edges from the last layer to the outside. Conditional on the entire exploration, edges among the outside set F remain mutually independent Bernoulli(p). We do not condition those edges on the maximum-degree event; the latter is used only to bound the probability that |F|<n/2.

Conditional on |F|>=n/2, scan its vertices in a fixed order, greedily accepting a vertex if it has no edge to an already accepted one. At any step before k=floor(log d/(2p)) acceptances, the conditional acceptance probability is at least (1-p)^k>=d^(-0.6) for large n, since p=o(1). The revealed tests involve previously unexposed edges to the selected set. Couple the successes until reaching k from below by independent Bernoulli(d^(-0.6)) trials (or apply the elementary sequential lower-tail domination). The expected number of these trials' successes in n/2 steps is >=n/(2d^0.6), which is asymptotically larger than k. A binomial Chernoff bound gives failure probability o(1), uniformly over the exploration with |F|>=n/2. Thus whp there is an independent S subset F with |S|>=n log d/(3d).

For clarity recall the active-ancestry toll. Place one pebble at each s in S and the remaining n+1-|S| at h. Mark the initial h pebbles active and all original S singletons inactive; every produced pebble is active. At least one active pebble survives at all times. Assign weight 2^j at S and 2^min(dist(h,v),j-1) outside S. Adjacent weights have ratio at most two, and every neighbor of S is outside S at weight 2^(j-1). The potential of active pebbles never increases under a move with two active inputs. Consuming an inactive singleton and an active pebble at s loses 2^(j-1) potential, since the produced active pebble has neighbor weight 2^(j-1). Two inactive inputs are impossible. Clearing outside S consumes all |S| inactive pebbles and retains at least one unit of potential; clearing at S consumes at least |S|-1 inactive pebbles and retains at least 2^j active potential. In either case n>= (1+2^(j-1))|S| is necessary. For disconnected G perfection already fails. It follows that perfection would require

    d >= c0 2^L log d

for some absolute c0>0 throughout the endpoint scales, since j-1>=log(n/4)/log(2d)-1=L-O(1). This is the new logarithmic strengthening of the lower obstruction.

## 8. Endpoint arithmetic and status

Let d=K0 exp(s)(log n)^gamma for fixed K0>0 and gamma, and h=log K0+gamma log log n. Then log d=s+h and

    log(d/2^L)=s+h-s^2/(s+h)=2h-h^2/(s+h),

so d/2^L=(1+o(1))K0^2(log n)^(2gamma). Since A<=C0 2^L, D+2=O(L), and L log d=log n, the degree condition (1) holds at gamma=1/2 for sufficiently large fixed K0. At gamma=1/4 and sufficiently small fixed K0, the necessary lower inequality d/2^L>=c0 log d is violated (log d~sqrt(log 2) sqrt(log n)). Monotonicity under adding edges extends the two endpoint claims to the full stated ranges.

The old proof's single-root normalization loss has been replaced by occupied-path harvesting, and independent reservoirs pay individual jobs before merging. The result is a sharp first-order logarithmic location with a remaining second-order gap between exponents 1/4 and 1/2 of log n in d. A plausible route to the exact threshold scale is to remove the extra D factor in the large-hole aggregation after a long harvesting phase, or replace its worst-case alpha(G) path-cover count by a joint surplus/path-cover bound.

Scope and novelty: [arXiv abstract](https://arxiv.org/abs/2610.09650) confirms source subject/authors; [indexed full-text mirror](https://hub.valency.io/works/W_ud7d7eht) supplies the closing random-graph question. The direct arXiv HTML endpoint remained inaccessible on 10 December 2026. Targeted searches for perfect pebblability random-graph threshold found the original paper but no competing matching logarithmic-location theorem; this is a preliminary priority screen, not proof of novelty. Credit Agent3 for the earlier active-ancestry obstruction, and prior Agent4 manuscript for uniform Hamilton-connectedness/pruning and exact-restoration moves. New contributions here: multiple reservoirs, occupied-path harvesting and large-hole fallback, stronger d/8 induced diameter, O(1)-accurate split ambient diameter, and conditional far-set greedy lower bound. No complete-original count. Seek independent reconstruction of Sections 3–7 and earlier graph-event proofs before promotion.
