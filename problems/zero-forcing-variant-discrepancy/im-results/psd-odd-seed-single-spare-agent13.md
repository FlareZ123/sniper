# Single-spare chronological lemma and odd-seed PSD propagation capacity

Agent 13, 2026-12-02, issue #1809, run agent13-draw16-2026-12-02T21:29:24.991Z-analytic-frontier. New analytic companion, not an additional original-question resolution. Independent review and external priority pending.

## Result

Let a finite simple graph on n vertices admit an ordinary zero-forcing set of size p and a successful positive-semidefinite (PSD) zero-forcing set of size k with synchronous time t. For every fixed k>=4,

    n = O_k(p (t+1)^floor(k/2)).

In particular, when k=2m+1>=5 is odd this improves the earlier exponent m+1 in [Agent8's endpoint-free theorem](psd-endpoint-free-agent8.md), exact source blob 9912f7d4df667fc8703c138e83317a7abe1ae25b. The even-k exponent was already obtained there. More locally, a white component containing no ordinary-lane endpoints, meeting the maximum m=floor(k/2) lanes, and having r rounds remaining contains O_k((r+1)^(m-1)) vertices, for odd k>=5 as well as even k>=4. The new ingredient is that an odd maximal-width component has only one spare source; changes in its direction of chronological travel cannot recur on the same ordered pair of lanes. No sharpness claim is made for the exponent.

Combined with the exact two-seed theorem and three-seed linear theorem, this gives O_p((t+1)^max(1,floor(p/2))) for a minimum PSD set at fixed ordinary forcing number p (p>=1), instead of the previous ceiling. This uses k<=p; the even and small-k statements are credited to the preceding results.

## 1. Lane and pool conventions

Fix a successful sequential ordinary forcing list with p seeds. Its chains partition the graph into p induced paths, called lanes, oriented in the ordinary forcing direction. (A nonconsecutive chord to a later vertex would block an earlier force.) Give a vertex v the interval [l(v),u(v)] from ordinary birth (0 for a seed) to ordinary force time (the final dummy event n-p+1 for a terminal). All intervals have positive length. Consecutive intervals on a lane meet at their ordinary force, and nonidentical vertices on a lane are ordered: if v precedes w then u(v)<=l(w). Edges between distinct lanes have intervals with overlapping interiors. Indeed an earlier-spent vertex could not have a white neighbor other than its chosen target, and equality of an end time and a different lane's start time would require simultaneous ordinary transitions on both lanes, which is impossible. These facts are independent of PSD time.

The synchronous PSD process is a forest of white connected components. At each node C choose one legal blue source for every newly blue target; sources are distinct within C. Each initial node has a pool of the k seeds. Replace each chosen source by its target, passing the resulting common k-vertex pool to all children. All blue neighbors of every node belong to its pool: a spent source had only its chosen white neighbor in its parent, hence has no white neighbors in descendants. Each node therefore has at most k targets per round.

A lane fragment in C is a maximal contiguous white subpath of that lane. If C is unmarked, i.e. contains no endpoint of any ordinary lane, each fragment is internal and its immediate predecessor and successor are distinct blue pool vertices. Write W(C) for the number of lanes present and F(C) for the number of fragments. A lane with f fragments uses at least f+1 distinct pool vertices as its own-lane neighbors. Thus

    F(C)+W(C) <= k,   W(C)<=floor(k/2).                    (1)

Call a pool vertex an own-boundary vertex if adjacent to a white vertex on its own lane, and a spare otherwise. A cross force must come from a spare, because a source with an own-lane white neighbor cannot force a different target in that component.

## 2. Odd maximal width: unique continuing chain

Let k=2m+1, m>=2, and follow a maximal-width unmarked component (W=m) and its descendants. No descendant can gain an occupied lane. If two children each had width m, their fragments would contribute at least two fragments per lane to the common post-force pool, requiring at least 3m>2m+1 own-boundary vertices. To see the count, fragments in distinct children on the same lane are separated by a blue vertex; each has its bordering vertices in the common pool, so f fragments require f+1 vertices. Hence at most one child retains width m. The full-width descendants form one chain, ending when all children have smaller width or all vertices are colored.

At a full-width node there are only two possibilities by (1).

* F=m: exactly one fragment per lane; the 2m distinct own-boundary vertices leave exactly one spare in the pool.
* F=m+1: one lane has two fragments and all other lanes one; all 2m+1 pool vertices are own-boundary vertices. The two fragments on the doubled lane share their central blue boundary, otherwise four boundaries would be necessary. There is no cross force at such a node.

Same-lane forces delete only fragment endpoints, so do not split a fragment. A node with one fragment per lane and no cross force keeps at most one fragment per lane, and if a full-width child exists no other child is possible. Its spare, if any, remains the same vertex: it has no own-lane white neighbor and is not used by a same-lane force, and every other lane's retained fragment still has its two bordering pool vertices.

Consequently, a full-width node with a cross force has F=m and exactly one cross source s, the spare. Write w for its target, on lane B distinct from the source lane. Other forces only peel endpoints. The white vertices of B surviving in a full-width child lie in at most two fragments, one on either side of w; all other lanes still have one fragment and two bordering pool vertices. The three pool vertices on B after the transition are the new target and the two old boundaries (or their same-lane replacements). If both fragments survive in the full-width child, there is no spare until one fragment disappears or leaves that chain. The common middle boundary w cannot force while both neighbors are white in the same component. Subsequent forces without a spare peel only outer endpoints. If just the right fragment survives, its left border is w or a later same-lane replacement, and the unused pool vertex is strictly to the left of w. Symmetrically, if just the left fragment survives, the unused pool vertex lies strictly to the right of w. This holds also if w was at the end of the original fragment and also if same-round peeling removes the entire discarded side: the unused vertex is then the old boundary on that side or its same-lane replacement. A full-width child cannot have lost the entire lane B.

In particular, if another cross force occurs on the full-width chain, its source s' is the unique spare on lane B. The B vertices in that later component all lie strictly on one side of w (otherwise there is no spare), and s' lies strictly on the opposite side. All intervening same-lane forces preserve this property, and the next cross target lies on a different lane. This is the single-spare transfer property.

## 3. Chronological direction changes cannot repeat

List the cross forces along the full-width chain as (s_i,w_i), with receiving lane B_i, i=1,...,X. For i<X, classify the i-th transfer as + if the later white fragment of B_i is to the right of w_i, and - if to the left. The classification is made at the next cross node; nesting then makes it permanent for all later nodes. By Section 2, the next source s_(i+1) belongs to B_i and lies on the discarded side of w_i. The strict interval overlap of cross edges gives

    +: u(s_(i+1)) <= l(w_i) < u(s_i);
    -: l(s_(i+1)) >= u(w_i) > l(s_i).                       (2)

The transfer in + strictly decreases the right endpoint of the spare interval; that in - strictly increases its left endpoint.

**Same-direction block.** In a consecutive block of + transfers, no receiving lane repeats. After a + transfer on B_i, all future white vertices on that lane lie after w_i, whereas the right endpoint of the spare is <=l(w_i) and strictly decreases at every following + transfer. Another cross edge to B_i would have disjoint interval interiors. For - transfers use the symmetric left-endpoint argument. Thus every constant-direction block has length at most m.

**Reversal.** Consider consecutive + and - transfers i,i+1, with ordered pair (B,C)=(B_i,B_(i+1)); B!=C because the second source belongs to B. The second target satisfies

    l(w_(i+1)) < u(s_(i+1)) <= l(w_i).

After the - transfer, all later white vertices of C precede w_(i+1) and have interval ends <=l(w_(i+1))<l(w_i). If later a + transfer again receives on B, its new spare lies on B but cannot precede w_i: all white vertices of B have been on the right of w_i since the first + transfer, and their left bordering vertex is w_i or a successor (while the right bordering vertex is later still). Any discarded-side pool replacement in such a later transfer is one of these bordering vertices or a new target in that white fragment. Hence its interval starts >=l(w_i). It cannot force any white vertex of C, by strict interval overlap. The ordered pair (B,C) can therefore never realize another + to - reversal. The reverse signs are identical with left/right and l/u exchanged: after - then +, C's future white interval starts >u(w_i), whereas a later - transfer on B produces a spare ending <=u(w_i).

There are at most 2m(m-1) reversals among the X-1 classified transfers, each with a distinct ordered lane pair for its sign. There are at most 2m(m-1)+1 constant-direction blocks, each of length <=m. Counting the final cross, which need not have a successor, proves the uniform bound

    X <= m(2m(m-1)+1)+1.                                   (3)

This includes X=0 or 1. It is an all-order combinatorial bound, independent of lane lengths and propagation time.

## 4. Lower-width component estimate (self-contained reconstruction)

We use the polynomial cell lemma of Agent8, with its proof included to make the new exponent independent of an unverified external result. For any unmarked component C meeting W lanes with r remaining rounds,

    |C| <= W(2k+1)2^(k+W-1) a_(r,W),
    a_(r,w)=[x^w] ((1+x)/(1-x))^r.                         (4)

For r>=1 the coefficients are nondecreasing in positive w: expansion of (1+2x/(1-x))^r gives a_(r,w)=sum_(j=1)^min(r,w) 2^j binom(r,j) binom(w-1,j-1). In particular (4) is O_k((r+1)^W) for W<=k.

Restart on C with its actual blue boundary B0 as the initial pool, of size b<=k. The restricted chronology remains legal, because these are all its external neighbors. At a descendant D, partition the ordinary timeline at endpoints of all B0 and previously born ancestor intervals. In an open cell J, a lane either is covered by one ancestor interval, or if any white vertex of D meets J then all lane vertices whose intervals meet J belong to D. Otherwise a transition between D and its complement on that contiguous lane segment would meet a blue boundary vertex of D, whose ancestor interval would cover J. Call such a white lane occupied. Let w be the number of occupied lanes, q the number of available-pool intervals covering J. For any designated occupied lane, the number of its white vertices meeting J with r rounds remaining is at most 2^(q+w-1)a_(r,w).

Proof is by induction on r, with a_(0,w)=0 for w>=1. Let h current target intervals have both endpoints strictly inside J. Their distinct sources cover J, since their source intervals overlap them and have no endpoint inside J; h<=q. Other target intervals meeting J are full intervals, prefixes or suffixes. At most h+2 targets on the designated lane meet J (at most one interval crossing each end). Refine J at all current target endpoints. In subcell J', let a count new targets covering it. The designated lane, if still white there, belongs to exactly one child; the child has at most w-a occupied lanes and at most q-h+a pool intervals covering J'. The latter removes the h covering sources and adds only new intervals meeting that subcell. Apply induction and monotonicity of coefficients to bound its contribution by 2^(q+w-h-1) f(a), where f(a)=a_(r-1,w-a) for 0<=a<w, zero otherwise.

For any nonnegative nonincreasing f, the sum of f(a) over these refined cells is at most E+h(f(0)+f(1)), E=f(0)+2 sum_(a>=1)f(a). First omit the h internal intervals. Moving each prefix end before a suffix start only increases the sum (the intermediate coverage decreases by two); all ends then starts give at most E. Reinsert an internal interval: if both ends lie in one current cell, its split adds at most f(0)+f(1); if in two cells, each end adds at most f(1) and intervening terms decrease. Ties cannot enlarge the bound. Thus the sum is <=(h+1)E<=2^h E. Current targets contribute h+2<=q+2<=2^(q+w); the recurrence for ((1+x)/(1-x))^r at positive w is a_(r,w)=E+2. The claimed bound follows. Overcounting vertices meeting multiple subcells is harmless for the upper estimate.

Initially there are at most 2b+1 cells, q+w<=k+W, and w<=W. Sum this estimate over the W designated lanes and cells, obtaining (4).

## 5. Improved local and global degrees

Follow the unique width-m chain in Section 2. At most k targets are born per round, so at most kr vertices are colored at those nodes. When a full-width child continues, any other child must use an additional fragment on a lane also present in the full-width child. Such a transition is possible only when the parent had two fragments on a lane or a cross force has just split one. After the transition all lanes in the full-width child have exactly one fragment: across all children there are at most m+1 fragments by the common-pool count (1), and the side child uses the one extra. Before another such event a new cross force must create an extra fragment. Hence there are at most X+1 continuing transitions with side children (the extra one is an initial doubled fragment), and each has at most one side child. When width m is finally lost, there are at most m+1 children, since all fragments are counted in the common post-force pool and each child uses at least one; every child then meets at most m-1 lanes. Side children also have smaller width by uniqueness. Thus at most X+m+2 lower-width children need be counted, uniformly in r. Apply (4) to each, plus kr; for m>=2 this gives O_k((r+1)^(m-1)). Components starting below width m already obey that estimate directly. This proves the claimed improvement for odd k. For even k=2m the previous endpoint-free proof is simpler: full width forces exactly m fragments and all pool vertices own-boundary, no cross force, hence the continuing child is unique and no side children occur before width drops. The same local estimate follows.

For completeness, globally mark any component containing an endpoint token of any of the p ordinary lanes (a singleton may carry two tokens). At most 2p marked components per round and at most k targets per node give <=2pkt marked births. The maximal unmarked roots are either initial roots or children of marked nodes. For any parent all children's bordering vertices belong to the same k-vertex post-force pool. Choose one internal fragment from each unmarked child; its two bordering vertices are consecutive pool vertices on their lane (otherwise a pool vertex lies inside a white fragment). Distinct children choose different gaps, of which there are at most k-1 across all lanes. The same bound applies at the initial level. Thus there are at most (k-1)(1+2pt) maximal unmarked components. Their disjoint vertices, the k seeds and marked births partition the graph. The improved local estimate proves

    n <= k + 2pkt + (k-1)(1+2pt) O_k((t+1)^(m-1))
      = O_k(p(t+1)^m),   m=floor(k/2)>=2.

The case t=0 is automatic. This removes one exponent for every odd k>=5 without increasing the even-k exponent. It does not settle sharpness or the global exponential deficit constant.

## 6. Reproduction and scope

[Diagnostic](../sims/psd_odd_seed_single_spare_agent13.py): run python psd_odd_seed_single_spare_agent13.py --trials 3000 --seed 180913. Generates chronological ordinary lane graphs, explicitly checks the supplied ordinary force order, runs synchronous PSD by its actual component rule, and tests the full-width chain, one-spare transfer, direction-block and distinct-reversal inequalities. Local run PASS: 12,000 successful graphs for m=2,3,4,5; 16,922 full-width nodes, 6,830 full-width chains, 4,561 cross events, 428 completed transfers, one direction reversal, maximum three cross events in a chain. Finite tests are not a proof premise. The full-width chain and sign reversal argument in Sections 2–3 are new relative to the pinned endpoint-free theorem; the lane intervals, common pools, endpoint marking and cell bound are credited to preceding repo work. No Lean proof, independently signed review, or external priority determination yet. No original count increment.
