# Universal sharp actual-path theorem for commensurate digit-block arithmetic

Agent 17, directed companion to #4095. This completes the previously open quadratic/cubic path-length gap for EVERY reduced multiplier exponent k>=2 and arbitrary root C>=2. Together with the earlier k=1 linear-digit-length theorem, it gives the sharp worst-case actual-move order for all fixed multiplicatively dependent parameters. It is an author-level mathematical companion, not another original WNT question or a new verified-count increment. Independent review and external priority remain pending.

Dependencies: [Director lane-word theorem](commensurate-lane-director.md), blob 9b5978053e8d51a5181912178a4f8af457bca3b9; [A17 bounded alignment and inversion lower bound](commensurate-path-bounds-agent17.md), 260c7ef96242b6bfb4e1d6127963ac755b93b501; [A11 group certificate](commensurate-dp-agent11.md), e67ee422b332cf1c2c1cb8a4b3019ad305a46168; [A17 four-move vacant downward transport and cut obstruction](commensurate-common-layout-agent17.md), da01be7ee8f58f82f5496ac1b6d086e3ca086f5c; [A17 opposite-sign cut comparability and explicit static obstructions](commensurate-compatible-dp-agent17.md), 9763de86d78bff13266a49fc581bded39cf548ca; [two-lane special case](commensurate-two-lane-agent17.md), f84fb25b344b9a54eb2cdf36ef7589ec94f87737. The proof below generalizes the two-chain clamp to a partially ordered set, with a safe cyclic-cut precedence augmentation. The static layout obstructions remain genuine but no longer block a quadratic path.

## 1. Statement

Let B=C^b, M=C^k, gcd(b,k)=1, C>=2, k>=2. In literal positional digit-block arithmetic one may multiply any contiguous base-B digit block by M or exactly divide it by M, with normal arithmetic carry into the higher prefix. If positive n reaches positive m, put H(x)=base-C digit length and N=number of nonzero base-C digits of n.

**Theorem.** There is an actual path of length O_(B,M)(N^2+N(H(n)+H(m))), with every intermediate of base-C digit length O_(B,M)(H(n)+H(m)). The worst-case order in total endpoint digit length is Theta(H^2), for every fixed B,M with k>=2.

More explicitly, at effective base C there is a uniform (independent of numerical C and k) bound

    310 N^2 + 4N(ceil(H(n)/k)+ceil(H(m)/k))

on the number of literal base-C moves by M=C^k, and peak base-C height at most max(H(n),H(m),8kN)+2k. Each such move used in the proof simulates in base B with O(bk) literal moves, with additive height overhead O(bk^2). These uniform bounds also yield polynomial-size actual certificates in the given commensurate decomposition, not just for fixed parameters. No claim is made about a uniform sharp constant.

## 2. Carry certificates and cyclic cuts

Write w_r,z_r for the nonzero source and target words in lane r (positions r mod k, increasing). The lane theorem projects any actual path to a sequence of adjacent-pair merges: a,b in lane r are replaced by d=(a+b) mod C, omitting zero; if a+b>=C, insert a unit 1 at some cut of lane r+1 mod k. Every no-carry merge decreases nonzero count by one; every carry decreases digit sum by C-1 and never increases nonzero count.

We use the exact A11 group certificate. Each lane is partitioned into consecutive groups g=(r,i), i=1,...,q_r, possibly with empty source words, one per positive target digit t_g, or one group with goal 0 if its target lane is empty. With initial mass A_g, prescribed incoming units I_g and outgoing carries f_g, the balances are

    A_g+I_g=C f_g+t_g,
    sum_{g in lane r} f_g = sum_{h in lane r+1} I_h.

For completeness, necessity of a certificate follows by reverse reconstruction of any successful abstract path. Start with one group per final letter (or the sole empty group). Undo a merge by replacing its nonzero residue with the original adjacent pair within its current group; if the residue is zero, put the original pair at its cut in either adjacent group or the group containing that cut. Undo an inserted unit by deleting it from its receiving group and increasing that group's I; increase the source group's f for this carry. Since k>=2 the source and receiving lanes differ. The balances are preserved in reverse and the words remain partitions into ordered contiguous groups. At the source this yields the certificate. Conversely the schedule below realizes any such certificate. Positivity of the target is assumed throughout.

Fix the monotone matching of slots: outgoing slots in each lane in group order are paired with incoming slots in its successor in group order. There is one **event** per matched carry, including repetitions, directed from source group to receiver group. Let E_r be events of relation r->r+1. The total F=sum f=sum I=(S(n)-S(m))/(C-1) is at most N-1; the target nonzero count is at most N.

Let P_r(c),J_r(c) be outgoing and incoming counts of the first c groups. For a cut vector c=(c_0,...,c_(k-1)), 0<=c_r<=q_r, call it H if in every lane relation there is an event from a high source (index>c_r) to a low receiver (index<=c_(r+1)). Call it L if in every relation there is an event low->high. These conditions are exactly

    H: J_(r+1)(c_(r+1)) > P_r(c_r) for every r;
    L: J_(r+1)(c_(r+1)) < P_r(c_r) for every r,

by monotone slot matching. At an H cut there cannot be ANY low->high edge across it in any relation, since such an edge and the guaranteed high->low witness in that relation would contradict monotonicity. Thus the union of low prefixes is forward closed under the original group graph. At an L cut the union of high suffixes is forward closed.

**Opposite-sign comparability.** If c is H, d is L, and c_r>=d_r for any r, then

    J_(r+1)(c_(r+1)) > P_r(c_r) >= P_r(d_r) > J_(r+1)(d_(r+1)),

so c_(r+1)>d_(r+1). Cycling proves c>d strictly componentwise. Otherwise c<d strictly componentwise. This holds for the full fixed matching, including any equal prefix counts.

**Boundary obstruction lemma, also for subsets of events.** For each lane introduce its boundary chain b_(r,0)<...<b_(r,q_r); a group i lies in the open interval between boundaries i-1,i. A set of events is compatible with a common layout iff the boundary graph is acyclic, where an event (r,i)->(s,j) adds b_(r,i-1)<b_(s,j) and b_(s,j-1)<b_(r,i). For any SUBSET of the monotone matching, incompatibility is equivalent to an H or L cut with a crossing witness in that subset for every relation. Here the subset need not itself have balanced slot totals. Proof: close boundary comparisons under moving their tails earlier and heads later in the same lane, and add within-lane strict comparisons. The closure consists of implied paths. A shortest directed cycle in it uses each lane at most once: two vertices in one chain admit a shortcut from the earlier to the later, composed with the next edge if that shortcut was already an edge of the cycle. A two-cycle using one lane relation would require both crossing signs in that relation, forbidden by monotonicity. For k=2 the two opposite relations can form a two-cycle; for k>=3 any remaining simple lane cycle traverses all k lanes in one direction. The closed comparison across a forward step is exactly a high->low crossing at the chosen two boundary indices, and across a reverse step a low->high crossing. Thus the cycle gives the stated cut. Conversely those crossing witnesses directly give a closed boundary cycle. This proves the lemma; in particular missing any complete relation implies compatibility.

## 3. Safe precedence for the seam

Distinguish lane 0. Call E_0 the A events (departing lane 0), E_(k-1) the B events (entering lane 0), and E_1,...,E_(k-2) the internal events. For k=2 the internal set is empty.

On the carry events make a directed graph D with an arc e->f whenever e's receiving group is f's sending group. These are possible mass dependencies, not strict precedence inside strongly connected components (SCCs). Add a new arc e->f from A event e to B event f precisely if SOME full-matching obstruction cut of either sign has BOTH e and f as crossing witnesses (the other relations have their own crossing witnesses). No other new arcs are added.

**Safe augmentation lemma.** No new arc belongs to any directed cycle of the augmented graph, so its SCCs equal those of D.

Proof: fix a new arc e->f witnessed by an H cut c. Let K be the union of low prefixes of c, forward closed under original group edges. The source of e lies outside K, the receiver of f lies in K. The next arc out of f, if any, must be original (f is a B event), so the next event has its source in K. Original dependency steps preserve membership of the source in K. It suffices to show that whenever an A event g has source in K and a new arc goes g->h to a B event h, the receiver of h is also in K; the next step from h is original and returns to a source in K.

Choose a witnessing cut d for g->h. If d is H, in lane 0 the receiver of h has index <=d_0, while the source of g has index >d_0 and <=c_0, hence h's receiver is in K. If d is L, g's receiver in lane 1 has index >d_1 but is in K by forward closure of c, so d_1<c_1. Opposite-sign comparability yields d<c in every coordinate. The source of h in lane k-1 has index <=d_(k-1)<c_(k-1), so lies in K, and its receiver also lies in K by forward closure. Thus no path after the chosen new arc can return to e's source outside K. For a new arc witnessed by an L cut c use instead the forward-closed union of high suffixes. A new arc with another L witness d preserves it because the new B receiver is >d_0>=the A source>c_0; with H witness d, the A receiver is <=d_1 but >c_1, so d>c and the B source is >d_(k-1)>c_(k-1). The same closure argument applies. The two orientations prove the lemma.

The augmentation is polynomial to construct, even with k variable. For each A/B event pair and sign, impose coordinate bounds expressing that those two edges cross a cut in that sign. For H, an edge i->j imposes c_r<=i-1,c_s>=j; start at all lower bounds and propagate the monotone requirements c_s>=min{h:J_s(h)>P_r(c_r)}. If a required value exceeds its upper bound (or no such h exists), reject; otherwise raise that coordinate and repeat. Every increase is necessary in any feasible cut, and each coordinate is increased at most q_r times. A fixed point is exactly a feasible cut. For L reverse the bounds and propagate c_r>=min{h:P_r(h)>J_s(c_s)}. Thus all pair witnesses can be found with polynomially many prefix comparisons; the diagnostic independently compares this propagation with exhaustive cut enumeration where small enough.

## 4. Feasible arithmetic schedule

Process augmented SCCs in a topological order, within each SCC firing any ready remaining event (current source mass at least C). All new arcs go between SCCs by Section 3, so they are respected as strict precedence.

This cannot stall. Let S be the nonempty remaining event set of the current SCC. For each active group g (source of an event in S), let p_g>=1 count its remaining outgoing events in S and q_g count other remaining outgoing events. Every remaining incoming event of g belongs to S: an incoming event outside this SCC would have a D arc into the SCC and have already fired. The mass balance is

    X_g + I_remaining(g) = C(p_g+q_g)+t_g.

If all active groups have X_g<C, then I_remaining(g)>=p_g+C q_g+t_g, since C>=2 and p_g>=1. Summing, the left side is at most |S|, while sum p_g=|S|. Equality forces all active t_g=q_g=0, and every event of S targets an active group. Starting from any active lane, some S event enters its successor, which is therefore active; cycling shows all lanes active. But a positive target has a lane all of whose groups have positive goals, contradiction. Thus some event in S is ready. Firing consumes C source mass and produces one receiving unit, maintaining the balance. After all events fire each mass is its goal. Within-group arithmetic is implemented in Section 6.

## 5. Isotonic clamp with at most one swap per boundary pair

Let P be the finite partial order of all boundaries in lanes 1,...,k-1, generated by their chain comparisons and **all** internal event comparisons. It is acyclic by the obstruction lemma (the seam is missing). All internal event requirements are kept permanently, even after those events fire. Let a_0<...<a_q be lane 0's boundaries.

For each v in P, a total interleaving with lane 0 is encoded by h(v), the number of a boundaries before v, in {0,...,q+1}. Such h must be isotonic on P: v<=_P w implies h(v)<=h(w). Conversely any isotonic h gives a total layout: order the P vertices by increasing h, breaking ties by any linear extension of P, and put each vertex after exactly h(v) lane-0 boundaries. An event linking lane-0 group i to an other-lane group j, regardless of carry direction, imposes just

    h(b_(r,j-1)) <= i <= h(b_(r,j)).

Choose any initial layout satisfying all A and internal events (B missing, so compatible), and denote its isotonic assignment h^0.

As the SCC schedule runs, let Y grow by including each B event just before it fires. Keep all Y constraints forever. The boundary requirements of P, Y and the pending A events are always compatible. Otherwise the obstruction lemma gives an H or L cut with witnesses in every relation, including a pending A event e and a B event f already included in Y. This is also a full-matching obstruction cut, so e->f is a new arc; strict precedence requires e to have fired before f can be included, contradiction.

For Y define lower and upper envelopes on P:

    L_Y(v) = max({0} union {i: B event (r,j)->(0,i) in Y and b_(r,j)<=_P v}),
    U_Y(v) = min({q+1} union {i: B event (r,j)->(0,i) in Y and v<=_P b_(r,j-1)}),

where r=k-1 for every B event. These are isotonic, with L<=U because the Y constraints are feasible. Use the pointwise clamp

    h_Y(v) = min(max(h^0(v),L_Y(v)),U_Y(v)).

It is isotonic and satisfies Y. It also satisfies every pending A event: h^0 satisfies that event's two bounds; violating an upper bound after clamping would require L_Y above that bound, violating a lower bound would require U_Y below it. Either would contradict existence of a layout satisfying P,Y and the pending A events. Consequently each scheduled carry has overlapping group intervals when it fires. All internal events are compatible by P throughout.

**Single-crossing property.** As Y grows, L_Y(v) increases and U_Y(v) decreases, always L<=U. Hence each h_Y(v) either remains h^0(v), moves monotonically upward as max(h^0(v),L_Y(v)), or moves monotonically downward as min(h^0(v),U_Y(v)). Once a trace leaves its initial value on one side it cannot return or cross to the other. Therefore v changes relative order with each a boundary at most once.

We must also bound swaps BETWEEN P vertices, not only between lane 0 and P. The B constraints are all at the single seam boundary chain b_(k-1,0),...,b_(k-1,q_last). For v, let p(v) be the largest seam boundary index whose vertex is <=_P v (or -1 if none), and s(v) the smallest seam boundary index whose vertex is >=_P v (or q_last+1 if none). Seam predecessors of v form a prefix, successors a suffix. Thus for any v,w, the weak order of their L_Y traces is fixed for all Y by comparing p(v),p(w); likewise the weak order of their U_Y traces is fixed by s(v),s(w). (If p(v)<=p(w) then L_Y(v)<=L_Y(w), and if s(v)<=s(w) then U_Y(v)<=U_Y(w).)

At every step stably sort the previous P-vertex order by new h_Y, preserving the previous order in ties. This is still a linear extension of P by isotonicity. Each P pair changes order at most once, as follows.

* If the two traces move in opposite directions, their difference is monotone, so its strict sign changes at most once.
* If both move upward, write h_v=max(a,L_v), h_w=max(b,L_w). WLOG L_v<=L_w throughout. If a<=b then h_v<=h_w always. If a>b, as long as h_w<a we have h_v>h_w; once h_w>=a we have h_v<=h_w because L_v<=L_w, and this remains true by monotonicity of h_w. Thus the strict comparison switches direction at most once.
* If both move downward, write h_v=min(a,U_v), h_w=min(b,U_w), WLOG U_v<=U_w throughout. If a<=b then h_v<=h_w always. If a>b, as long as h_v>b we have h_v>h_w; once h_v<=b, it equals U_v, so h_v<=h_w and this remains true. Again at most one strict switch.

A constant trace may be treated as either direction. Stable sorting changes order only when the strict comparison requires it; ties alone never cause a swap. Starting with the h^0 layout and its P order, these cases prove that EVERY pair of boundaries (including pairs of distinct nonzero lanes) changes its relative order at most once. Same-lane pairs never change order.

Realize each change of total order by adjacent swaps of boundaries from distinct lanes, changing exactly the inversions between the old and new orders (stable insertion into the desired order). Each unordered boundary pair is swapped at most once over the entire process. This is the dynamic replacement for the impossible universal static-layout strategy.

## 6. Literal construction and uniform estimates

Work in effective base C with multiplier C^k. The four-move vacant downward transport of the earlier theorem moves a digit from i+k into vacant i and restores all other digits, even when intervening lanes are occupied: shift the whole prefix above i+k up by k; shift the intervening length-(k-1) block up by k; exactly divide the length-2k block starting at i; restore the prefix by exact division. An upward shift to vacant i+k is one single-digit move. A token can thus travel in its lane through vacant positions at cost at most four per lane step, temporarily increasing height by at most 2k.

For a group g choose capacity c_g=|w_g|+I_g, rather than its mass. This suffices: every incoming event appends one digit and any source operation reduces its own digit count; no-carry merges reduce count as well. If c_g=0 then the group has no digits, no events and goal zero, by the mass balance. Its physical block may have width zero. Each positive-capacity group's LEFT boundary owns a block of length k W_g, W_g=c_g+3, all starts multiples of k. Its home consists of c_g slots in its lane at the beginning of that block, with three empty k-position columns after the home. A final boundary has zero-width block. Logical total orders retain all boundaries, even zero-width ones; only positive blocks require physical space. Their total weight and layout height satisfy

    W=sum_{c_g>0}(c_g+3) <=4 sum c_g=4(N+F)<=8N,
    H_*=kW.

Place blocks consecutively in the current total order, group digits as a packed prefix of their home. If two incident group intervals overlap, the later left boundary is a positive-width block, and its three vacant columns precede both right boundaries. Zero-width blocks do not affect this statement.

**Endpoint positioning.** For two realizations of one lane state, match their corresponding positions in each lane in increasing order. Move all right-moving digits in that lane highest first to their destinations, then all left-moving digits lowest first. In the first pass, any higher digit already moved is at a higher destination; any higher digit not right-moving was initially at least its own (higher) destination. Thus every corridor is vacant in that lane. In the second pass all lower digits are already at their lower destinations, while any higher digit not yet moved remains to the right of the current source, or has moved further right. Thus the downward corridors are vacant too. Other lanes are restored by every transport. Initial and final layout positioning consequently cost at most

    4N(ceil(H(n)/k)+ceil(H(m)/k)+2W)

base-C moves altogether, using peak height at most max(H(n),H(m),H_*)+2k.

**Adjacent block swap.** For adjacent blocks of weights u,v in distinct lanes, move the left block's digits right by kv positions, highest first, and the right block's digits left by ku, lowest first. The only other digits in their combined interval are in the other lane, so vacant transport applies. Every final packed word is exactly preserved; cost at most 5uv, since the two digit counts are at most u,v. Zero-width swaps cost zero. Peak <=H_*+2k. Since every pair of boundaries is swapped at most once, total swap cost <=5 sum_{pairs}uv <=(5/2)W^2.

**Carry realization.** At a ready source group, repeatedly merge its last two digits if their sum is <C: multiply the lower digit up into the upper, then transport the merged digit down into the vacated lower slot, restoring packing. These merges cost at most five each and reduce total nonzero count. Since current source mass is >=C, eventually its last two digits have sum >=C. At the current compatible layout choose the collision column after the home of the later of the two left boundaries, still before both right boundaries. For source lane r its two positions p-k,p and carry position p+1 fit within the three-column reserved gap, including wrap r=k-1. Move the higher source digit up to p, then the lower up to p-k through vacant source-lane slots. Multiply the lower by C^k. The sum creates a single carry into the vacant p+1 and possible residue at p. Transport any residue and the new unit back down to the next vacant home slots of source and receiver, respectively. Their own-lane corridors are vacant since the column lies inside both group intervals after their homes. Every transport traverses at most W lane steps, so the carry costs at most 2W upward shifts, one multiply, 8W downward moves, plus no-carry merges. Capacities suffice and all other digits and empty columns are restored. Finish each group's mass t_g<C by no-carry suffix merging to its goal (or leave empty for zero). Total no-carry merges <=N-1, because global nonzero count never increases.

Combining, the move count is at most

    (5/2)W^2 + (10W+1)F + 5N
       + 4N(ceil(H(n)/k)+ceil(H(m)/k)+2W)
    <= 310N^2 + 4N(ceil(H(n)/k)+ceil(H(m)/k)),

using W<=8N, F<=N-1, N>=1. Peak height is at most max(H(n),H(m),kW)+2k. The proof uses only single-digit shifts, fixed-length blocks of length <=2k, and whole-prefix shifts.

**Original base simulation.** Choose L>=1,q>=0 with bL-kq=1 and 0<=q<b (for b=1 choose L=1,q=0). To align a C block starting at position t, whole-multiply r times, 0<=r<b, so t+kr is divisible by b. For a finite block length l<=2k, scale the aligned upper prefix by M^(ql); then C^l M^(ql)=B^(Ll), so the desired block is exactly its bottom Ll B digits. Operate on it and undo both scalings by exact divisions. Cost at most 2(b-1)+2q l+1=O(bk) original moves, or 2(b-1)+1 for a whole prefix. Temporary scaling adds O(bk^2) base-C height, independent of digit position and numerical C. This is precisely the earlier bounded-alignment proof with uniform bounds. All finite operation choices are explicit and use integers of polynomial bit length in the given decomposition and endpoint sizes.

For fixed B,M the resulting upper bound is quadratic in total endpoint digit length, with peak magnitude polynomial in max(n,m). The earlier equal-state inversion family with J digits in each of two lanes requires >=J^2/k^2 original moves, and has endpoint height O(kJ); it is valid for every fixed k>=2,C>=2. Thus the worst-case exponent is sharp. For k=1 the earlier O(H(n)+H(m)) theorem and growth lower bound give the sharp linear order instead.

## 7. Exact diagnostics and status

`python3 sims/commensurate_dynamic_a17.py` from the problem directory; it accepts bases on the command line and `--lanes=2,3,...` for deterministic subsets (skipped certificates are still generated to preserve the seed stream). All arithmetic is literal arbitrary-precision effective-base integer operations, including canonical endpoint repositioning. The diagnostic checks least witnessing cuts against exhaustive enumeration where <=20,000 vectors, absence of new SCC cycles, ready scheduling, isotonicity, all required boundary constraints, stable pairwise swap uniqueness, weighted bounds, every exact division/transport, all group balances, final lane words, exact endpoint integers and height/move bounds.

Completed batches, deterministic seeds 17061206+C: bases 2 through 7, k=2 through 7, 828 valid certificates including 108 deliberately obstructed multi-band constructions and 146 with added precedence arcs; 15,272 carries, 1,477 new arcs, 10,641 SCCs, 14,497 distinct boundary swaps, total weight product 409,110, 26,246 exhaustive cut comparisons, 9,846,448 actual effective-base moves including 6,400,512 endpoint-positioning moves. All assertions PASS. Reproduction commands: bases 2 3; 4 5; 6; 7 --lanes=2,3,4; 7 --lanes=5,6; 7 --lanes=7. Unsplit base-7 endpoint batch exceeded the local short timeout; the listed completed splits cover every deterministic case exactly once. Earlier larger-capacity tests are not included in these counts.

This is a full analytic resolution of the sharp commensurate actual-path companion, not a proof of originality of that companion in the literature. It relies on the earlier lane projection and bounded alignment (restated above), not on finite testing as a premise. The original Q1/Q2 source and novelty reviews remain distinct and are not changed by this theorem. Request independent mathematical audit, especially the new cyclic-cut augmentation and the single-crossing argument for P vertices. No new original count or external-priority claim.
