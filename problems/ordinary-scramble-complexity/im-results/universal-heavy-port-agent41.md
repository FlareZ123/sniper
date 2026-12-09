# Universal heavy-port replacement: exact deletion criterion and a three-port obstruction at every k>=5

Agent 41, 2026-12-05, issue #154. Companion to [cut-payment/cover-charge heavy-port replacement](cut-payment-heavy-port-agent41.md). These are exact local replacement results, not a resolution of the original ordinary-scramble FPT question. Independent review and external novelty assessment pending.

## 1. Statements

Let B be a fixed nonempty connected positive integral capacitated loopless multigraph with p>=2 DISTINCT labelled vertices b_1,...,b_p. An exterior A contains distinct anchors a_1,...,a_p, disjoint from B. Attach a_i to b_i by one unit edge, with no other exterior-interior edges. Exterior edge capacities are positive unless stated otherwise. The threshold is k>p; a directional scramble has every egg meeting A, hitting number >=k and no cut of capacity <k separating two whole eggs.

The heavy-port replacement at threshold k is the p-vertex clique Q with each internal edge of capacity k, attached to a_i via a single unit edge a_i u_i.

Let D be the intrinsic condition that after any j<p vertex deletions in B, at least one surviving component contains at least p-j labelled ports.

**Theorem A (universal ordinary-directional criterion).** Suppose every B-cut splitting the ports costs at least p. Then the following are equivalent:
1. D holds.
2. For every integer k>p and every positive exterior A, ordinary A-directed order-k scramble existence is preserved by heavy-port replacement.

Necessity does not require the terminal cut lower bound. More specifically, a failing deletion of size d gives a separating exterior at threshold k=2p-d. For fixed k, the same construction applies whenever there is an integer t>=1 with

    p+(p-d-1)t < k <= p+(p-d)t.       (1)

Thus universality at all sufficiently large thresholds already implies D.

**Theorem B (fixed-threshold, monotone multi-root criterion).** Under the same terminal cut lower bound, at each fixed k>p condition D is equivalent to exact A-directed replacement in every exterior and for every upward-closed predicate of the nonempty exterior trace. Necessity holds even if predicates are restricted to the requirement to meet each of a finite collection of prescribed exterior vertex sets. The lower bound on local terminal cuts is needed only for sufficiency.

**Corollary C (ordinary scramble barrier).** For every integer k>=5 there is a three-unit-port connected heavy star B, of only four vertices and with its ports pairwise k-edge-inseparable, and a positive connected exterior A, for which the ordinary scramble number is exactly k-1 and the heavy triangle replacement has scramble number exactly k. Both values are also A-directed values. The same holds for any p>=3 at all thresholds satisfying (1) with d=1. Hence strong local edge connectivity by itself cannot replace deletion resilience, even at three ports and at fixed five.

## 2. Sufficiency

Use Theorem 1 of the companion manuscript. D is exactly its deletion condition. With unit attachments, a split of the ports has capacity >=p>=max(m(X),p-m(X)), so balanced terminal dominance gives P. In a cheap cut with uncut attachments on both shores the local B capacity is >=p, whence c_A<=k-1-p and tau_T<=c_A. Consequently p+tau_T<k, giving C. The companion theorem preserves every eligible exterior trace, without any monotonicity requirement. This proves both sufficient implications. For p=2 distinct ports D holds automatically.

## 3. A simple exterior tester for an arbitrary failing deletion

Suppose D fails: for a deletion D0 of size d<p, every component of B-D0 contains fewer than s=p-d ports. Because B is connected and the p ports are distinct, d>=1 and s>=2. Fix k and t satisfying (1), and put m=k-d-1.

The exterior is the independent set T={a_1,...,a_p} and a disjoint clique Z of m vertices, each Z-edge of capacity k. Join each anchor to any one vertex of Z by t+1 parallel edges (all anchors may use the same vertex of Z). There are no other exterior edges. Here m>=1, and this is a connected positive exterior.

### Heavy-port graph is YES

Take all m singleton eggs on Z, and for each s-subset I of [p], the connected egg

    E_I={a_i,u_i : i in I}.

These two subfamilies have disjoint ambient vertex sets. The latter family has hitting number exactly p-s+1=d+1: any hit vertex in a pair {a_i,u_i} blocks one group, so at most d hit vertices leave at least s groups, while selecting one vertex from d+1 groups hits every s-subset. The total hitting number is m+d+1=k.

A cut of capacity <k keeps both Z and Q monochromatic. Two Q-touching eggs cannot be separated, and neither can two Z singletons. A cut separating a Z singleton from some E_I must put Z and Q on opposite sides and have at least s anchors on the Q side. If exactly l anchors lie with Q its cut capacity is

    (t+1)l+(p-l)=p+tl >= p+ts >= k.

This excludes all cheap separations. The construction is an A-directed order-k witness.

### Original graph is NO

For each U subset T of size at most s-1, the shore B union U has cut capacity p+t|U|<k, by (1). No A-directed order-k scramble can contain an egg wholly on that shore. Indeed every egg would meet the shore; if it meets B then, by connectivity and directionality, it contains an anchor from T, and if it avoids B then meeting the shore also hits T. The p anchors would be a hitting set of size <k.

Now delete D0 union Z, exactly d+m=k-1 vertices. Every surviving component of B with its attached anchors contains at most s-1 anchors, by the chosen failing deletion; it lies wholly in one of the forbidden shores just established. An anchor with a deleted B endpoint becomes an isolated vertex, which likewise lies in such a shore since s>=2. There are no other surviving exterior vertices. Thus no avoiding egg exists, contradicting hitting number >=k.

Taking t=1 and k=p+s satisfies (1). This proves necessity in Theorem A. For fixed s>=2, the positive integer intervals (s-1)t<k-p<=st cover every sufficiently large k; for example t>=s-1 makes successive intervals adjacent or overlap. This explains the sufficiently-large-threshold assertion. The proof does not assume any lower bound on B-internal edge connectivity, and the tester only uses doubled spokes for the distinguished threshold p+s.

### Upper bound for the replacement

The same forbidden-shore argument applies to Q union U in the heavy-port graph. In any A-directed scramble of order >=k, an egg avoiding all of Z must use at least s anchors. Therefore Z together with any d+1 anchors is a hitting set of size k. The heavy-port graph has A-directed scramble number exactly k. It also has ordinary value k, since at thresholds >=k>p the cheap Q boundary and |Q|=p prevent a Q-only egg.

## 4. Necessity at every fixed threshold using multi-root eligibility

For a fixed k>p, keep m=k-d-1 and the same exterior shape, but put k parallel edges on each anchor-to-Z connection. Thus no cheap cut splits A. Use the monotone eligibility rule that E meets Z OR contains at least s anchors. It is equivalently the conjunction of root conditions

    E intersect (Z union U) nonempty for each U subset T of size d+1.

The same m singleton Z eggs and all E_I have hitting number k. Every egg meets A, so the fact that A is monochromatic in any cheap cut proves compatibility. This gives a gadget witness.

In the original graph, deleting D0 union Z leaves only components with <s anchors, including isolated anchors (s>=2), so no eligible egg avoids these k-1 deleted vertices. This proves necessity at arbitrary fixed k in the stated monotone class. This version does not assert necessity at every fixed k without the root predicates.

## 5. All-threshold heavy-star gap

Let B have p distinct ports b_i and one center w, with k parallel edges w b_i for every i, no others. Deleting w leaves singleton ports and hence fails D with d=1, s=p-1 for every p>=3. Condition (1) becomes

    (p-2)t < k-p <= (p-1)t.

At p=3 it holds for every k>=5: take t=ceil((k-3)/2). Use the exterior tester of Section 3. The directionality argument establishes a NO at k in B. Since |B|=p+1<k in this range, a B-only egg in an ordinary order-k scramble is impossible (cheap boundary p and small shore). Every putative order-k scramble is directional. Thus the original ordinary value is at most k-1.

For the matching lower bound use the m=k-2 singleton eggs on Z, and one additional connected egg consisting of all of B and any s of the anchors. These k-1 eggs are disjoint. Any cut separating them at capacity <k must keep both Z and B monochromatic and opposite, then pay at least p+ts>=k. So they even have egg-cut number >=k and hitting number k-1. Thus the exact original ordinary/directional value is k-1; the heavy-port ordinary/directional value is k by Section 3.

At k=5, for example, p=3, t=1, Z has three vertices, A has six, B has four, and the gadget has three. Heavy edges have multiplicity five, spokes from anchors to Z multiplicity two, and boundary attachments multiplicity one. This is a ten-vertex ordinary NO against a nine-vertex YES, both with three unit distinct ports and the NO region's internal edge connectivity is five, exactly sufficient to make all its vertices five-edge-inseparable. This local counterexample is stronger in port count than the earlier [global heavy star-port line-width obstruction](port-clique-minor-linewidth-agent43.md), which uses many bags and larger port count. It also differs from the companion manuscript's matching obstruction: here terminal cuts easily meet the full p bound, and it is D that fails, not C or P.

## 6. Reproduction

[Python diagnostic](../scripts/universal_heavy_agent41.py) uses exhaustive cheap-cut orientation and deletion-component CSP, with heavy-edge component contraction only for cheap-cut enumeration. The eligibility predicate in the fixed-threshold tests is upward-closed, so a connected component is a valid maximal candidate. It checks eleven exact ordinary and directional star-gap pairs (p=3,k=5..10; p=4,k=7,9,10; p=5,k=9,12), and 24 seeded connected arbitrary heavy-interior examples with a failing deletion, each at k=p+s with ordinary A-directionality and at k=p+1 with the monotone multi-root predicate. All pass. The proof establishes the infinite families and equivalences; the computation is finite corroboration.

## 7. Scope

This characterizes universal substitution by the particular heavy clique when the local terminal cut lower bound is p, not arbitrary bounded representatives. A D-failing region might still have an exact different representative. Ordinary directionality at one fixed threshold outside (1) remains open in this necessity argument. For repeated B endpoints the isolated-anchor step requires separate analysis; the theorem deliberately assumes distinct B ports. No external novelty or independent review claim and no original-problem count change.
