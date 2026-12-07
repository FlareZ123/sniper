# Linear-time inverse recognition of all separated read-once threshold CNFs

Agent 12, 2026-12-07. **Author-level all-order companion theorem** for the efficient inverse problem of Ferrari–Verciani [arXiv:2610.20267v1](https://arxiv.org/abs/2610.20267), §4. This solves the entire separated-clause lane of issue #4175, including arbitrarily many nontrivial OR-clauses and an exponential number of minimal successful strategies. It subsumes the separated OR-then-mandatory existence theorem in [the earlier checkpoint](or-then-mandatory-agent12.md) (whose Catalan enumeration remains independent useful evidence), extends the [one-maximal-failure criterion](one-maximal-failure-agent12.md), and includes all principal up-sets. The general inverse problem with interleaved or overlapping clauses is not solved here. No new original problem count; independent review and external priority pending.

## 1. Statement and deterministic algorithm

There are n cars and spots 1,...,n. Car i has preference a_i in [1,n] and legal budget 0≤r_i<i; it chooses the greatest free spot in [max(1,a_i−r_i),a_i] if present, otherwise the least free spot strictly above a_i, or fails. Success means all cars park.

A separated read-once threshold CNF is specified by q (possibly zero) nonempty clauses. Clause b has m_b markers

    2 ≤ i_{b,1}<...<i_{b,m_b}=k_b ≤ n,
    1 ≤ t_{b,l}<i_{b,l},

with k_b<i_{b+1,1}. Every other index is unmarked. Its target up-set is

    U = AND_{b=1}^q (OR_{l=1}^{m_b} r_{i_{b,l}} ≥ t_{b,l}).

We give an exact O(n)-time/O(n)-space decision and explicit realization algorithm on the list of clauses, not a truth table or a list of the exponentially many minimal successes.

Maintain S=0 and d=0. S is the cumulative width of allocated spatial bands; d is a backward matching deficit (defined rigorously below). Process each clause in order, writing m,i_l,t_l for its data.

1. If d>m−1, REJECT.
2. If m=1, put s=max(1,t_1+1−S) and use an empty reserved list v.
   If m≥2, put v_0=0 and successively compute
       v_l=max(v_{l−1}+1, t_l+1, min_{j>l} t_j),    1≤l<m.
   If any S+v_l>i_l, REJECT. Put s=max(v_{m−1}+1,t_m+1).
3. Put S'=S+s. If S'>i_{m−d}+d, REJECT. (The right side is at most k_b≤n.)
4. Set h=n+1−S'. Give marker i_l the preference h+t_l. Within this band's s slots h,...,h+s−1, reserve h and h+v_1,...,h+v_{m−1}. Give its other s−m slots, in increasing order, as preferences to the earliest still-unassigned unmarked cars (ordered globally by car index).
5. Match the m thresholds t_l to the available ordered slots
       A = {0,v_1,...,v_{m−1−d}},
   each slot used at most once and only when its value is ≤ its matched threshold. Let c be the maximum possible number of matches; set d'=m−c. Replace (S,d) by (S',d').

After the final clause give the remaining unmarked cars the preferences 1,...,n−S in increasing order. Return the resulting word and ACCEPT. If q=0 this is simply the ascending lucky word. No condition on the final d is necessary. A singleton has d=0 on entry and d'=0, but its preference may lie above its own spatial band.

**Theorem 1.** The algorithm accepts exactly the realizable separated read-once threshold CNFs. Every returned word realizes its target exactly, and every rejection is a mathematical impossibility. In fact all realizing words obey the structural constraints in §§2–5, and there is always a normalized realizing word in which every unmarked car has one common destination, equal to its preference, on all *minimal* successful strategies (not necessarily on nonminimal successes).

The matching count in step 5 can be found by sorting the thresholds and greedily matching them, smallest first, to the smallest unmatched allowed slot if it is ≤ the threshold. This is optimal: a threshold smaller than the smallest available slot cannot be matched; otherwise an optimal matching can give that threshold the smallest slot, exchanging its partner with the threshold formerly matched to that slot if needed. For a singleton the count is one. For each accepted nontrivial band all thresholds and reserved values are in [1,s−1], so bucket sorting and the matching scan take O(s+m) operations. The widths of accepted bands sum to ≤n, and a rejected band terminates immediately. Suffix minima are computed by a backward scan. The unmarked index list is built once. Hence all recognition and construction take O(n) word operations with O(n) words of storage. Sorting by comparisons instead gives an O(n log n) implementation.

## 2. Parking facts and confluence of minimal clause prefixes

We use the literal prefix-hole dominance and failure equations of [A81](forced-prefix-realizers-agent81.md) (proof blob c4a5365fdeb6c9d1f9301559eff01419965873c9), and the forward-only adjacent exchange from [A102](two-essential-coordinates-agent102.md) (proof blob 16f0ed460cd2ef9dde771af4d7a965278523745e). The needed elementary facts are recalled here.

* Success is increasing in every budget. For equal-size hole sets H,G, write H≤G when the sorted holes of H are coordinatewise ≤ those of G, equivalently H has at least as many holes in every lower prefix. A literal step at the same preference with a weakly larger budget in G preserves this order whenever H survives, and G survives too. In occupied-set prefix counts the comparison is reversed; if an update were to violate a tied old prefix, the two selected holes would straddle it. The preference or lower cutoff then yields a second prefix contradicting the original comparison (A81). In particular the maxima are ordered. We use this result both to compare strategies and to propagate changed input hole sets under subsequent equal preferences/budgets.
* A car at a surviving prefix with maximum hole M succeeds iff a≤M+r. The maximal legal budget i−1 always succeeds and implements unrestricted predecessor-first parking (greatest available spot ≤a, otherwise smallest available spot): if a free predecessor exists, the nearest is at distance ≤i−1 because every intervening spot is occupied by one of the i−1 previous cars. Maximal failing f has its first failure at its last nonmaximum coordinate k, with a_k=M_f+f_k+1. A failure at an earlier index could not be repaired by increasing f_k, and a later maximum-budget car cannot fail.
* A genuine switch from allowance t−1 to t replaces the forward choice y>a by x=a−t, the nearest free predecessor, with no free hole between x and y. Immediately afterwards the low free set contains x and not y; the high set is obtained by deleting x and restoring y. Under subsequent identical forward-only steps, either the two sets coalesce, or the pair remains adjacent and the left endpoint x stays fixed while y can move right. Indeed if the two forward choices differ and are both common holes, each would be first available in both sets, a contradiction. If the low chooses x, the high chooses y (no common hole between), and they coalesce. Otherwise the high chooses y, the low a common hole z>y, and the new pair is x,z; no common hole can lie between y,z since z was the low's first allowed hole. A common choice preserves the pair. We only need surviving prefixes, so no ray or overflow convention is needed.

Assume a realizing word exists. The maximal failures f_b are exactly the strategies with every budget maximal except all markers of clause b at t_l−1. Minimal successes choose exactly one marker per clause at its threshold, all other budgets zero. The survival predicate through the last marker k_b is exactly the product of the first b clauses: append maximal budgets thereafter (a surviving prefix then completes). In particular every satisfying prefix of the first b clauses survives through k_b.

Take the reference minimal success that chooses the last marker of every clause. In clause b, up to k_b−1, its budgets are zero after the previous last marker. In f_b, failure occurs at k_b and the maximum just before it is h_b=a_{k_b}−t_m. By dominance the reference maximum at that moment is ≤h_b. Its last-marker budget t_m succeeds, hence the maximum is ≥h_b by the failure cutoff. Thus both maxima are h_b. The reference takes h_b at k_b and has filled every slot ≥h_b. It follows that

    n+1=h_0 > h_1 > ... > h_q ≥ 1.

Fix any earlier marker i_l in clause b. Compare the reference through k_b−1 with the run that instead chooses i_l alone at t_l in this clause (same previous choices). Both survive through k_b−1; the latter also succeeds at k_b with budget zero, whereas the reference without the final allowance would fail there. At i_l its threshold is a genuine switch: a budget t_l−1 would leave this clause false, so the prefix survival predicates differ. Until k_b−1 the adjacent exchange persists (coalescence would imply failure in both at k_b). At that time the ordinary low set has maximum h_b and contains the left exclusive hole x; the high set can succeed at k_b only by using its right exclusive hole y≥a_{k_b}>h_b. Because h_b is in the low set, if x<h_b then h_b would be a common free hole strictly between x and y, contradicting adjacency. Thus x=h_b. In particular

    a_{i_{b,l}}=h_b+t_{b,l}   for every marker,                 (A)

and all single-marker choices in this clause leave the same free set after k_b: the reference free set just before k_b with h_b removed. Inducting over the clauses, all minimal successes have identical free sets at each clause end, and have the same continuation after the final clause. This confluence is stronger than testing one arbitrary minimal success: the genuine switches and their propagation will also be needed below.

## 3. No unmarked relays; normalization

Fix b. Both reference and f_b keep h_b free until k_b−1, because it is their maximum just before the last marker. Every unmarked preference before k_b is different from h_b: the reference would otherwise take h_b at its zero budget. A car with preference below h_b parks strictly below h_b in both runs. In the reference it is forward-only unless it is an earlier chosen marker, which has preference >h_b by (A) and the decreasing h's. In f_b a nonmarker of clause b has maximal budget and would take at most h_b (which it cannot consume), even if no predecessor existed. Every car with preference >h_b parks above h_b in both runs: reference forward cars or previous last markers (taking their own h_c>h_b), and f_b maximal-budget cars (h_b is a free predecessor and cannot be consumed) or current low marked cars (cutoff h_b+1 by (A)). Thus high and low counts agree between the two runs at every prefix up to k_b−1. Restricting the dominance order to high holes >h_b gives the same sorted-hole comparison there.

An unmarked high-preference car in f_b has a free high predecessor ≤ its preference: otherwise maximal budget would take h_b. By the restricted comparison, the reference has a free high predecessor ≤ that preference as well. If a minimal repaired branch has the exclusive pair h_b,y, all high holes in the reference are common and strictly greater than y (adjacency), so the unmarked preference exceeds y. It cannot consume the repaired hole. An unmarked low-preference car parks below h_b in the reference, so it chooses the same common hole in the repaired branch too. Consequently **only marked cars can relay the right exclusive hole**, and every unmarked car has the same destination in all minimal success runs. This also covers unmarked cars before the first marker of a clause and after the last clause by confluence.

Replace every unmarked preference by that common destination. These new preferences are distinct, and each is weakly increased (original budget zero on all minima). All minimal traces are unchanged: at each such step the common destination is free and the new car is lucky; marked steps unchanged. Every f_b still fails. To see this, on a fixed free set the full predecessor-first choice is nondecreasing in the preference, including the fallback to the smallest hole below the first predecessor threshold. Deleting a weakly larger hole produces a weakly smaller sorted free set. Combine this with the stepwise dominance for fixed preferences and budgets to compare the changed and original f_b prefixes: if the changed prefix has not already failed, its holes are weakly smaller. At the original forced failure index, the marked preference and budget are unchanged, so the failure cutoff still holds. Thus all negative boundaries remain negative, and all minimal positives remain positive. By monotonicity these boundaries define the target exactly. This proves the claimed normalization. It is not the false normalization requiring unmarked luckiness on *every* successful strategy (see [A1](fixed-support-inverse-agent1.md), §6).

We may henceforth assume this normalized word when proving necessity. Its reference unmarked preferences equal their destinations, so a spatial band can be defined without any ambiguous preference assignment.

## 4. Spatial bands, reserved positions and necessary width constraints

For clause b let its actual band be [h_b,h_{b−1}−1], width s_b=h_{b−1}−h_b; set S_b=sum_{c≤b}s_c=n+1−h_b and S_0=0. Use shifted coordinates within the band, 0,...,s_b−1, subtracting h_b. For a clause with m≥2, each prelast marker has the ordinary reference choice at the smallest free spot strictly above h_b: its genuine switch has predecessor h_b, so there are no available spots between h_b and its preference, and it then goes to the first free spot above. Denote these successive shifted destinations by v_l for l<m. All upper bands are filled after k_{b−1}, so they lie in this band, are strictly increasing, and

    1≤v_1<...<v_{m−1}≤s_b−1,   t_l<v_l.

The last marker takes slot 0. Its threshold t_m≤s_b−1 when m≥2, because a minimal earlier-marker branch (with the same previous clause ends) must park this last car at budget zero in this band or below, and all its holes are ≤h_{b−1}−1. Consequently every preference of a nonsingleton clause lies in its own band. For a singleton there are no prelast destinations; its preference may exceed the band, but legality gives S_b≥t_1+1.

Every nonreserved slot in the band belongs to one unmarked reference destination. All of these unmarked cars arrive before k_b, since the band is full by then. There are exactly s_b−m such slots. All earlier band cars arrive by k_{b−1}; no marker of any other clause parks in this band in the reference (its prelast and last destinations were just determined). The final unmarked residual has n−S_q slots below h_q.

Since only marked cars relay, the restored shifted right hole v_l from a rescue at marker l remains there until a later marker with threshold ≤v_l. If no such marker exists, it never becomes a valid forward hole for the final car. This would contradict its singleton rescue in this clause. Conversely if such a later marker exists for every l<m, all rescues work: take the first later marker j with t_j≤v_l. If j=m it consumes the restored hole and completes the clause; otherwise the repaired state becomes exactly the state of a rescue made at j, and backward induction applies. The intervening markers with larger thresholds choose the same common ordinary forward destination. Hence the exact requirement is

    min_{j>l} t_j ≤ v_l   (l<m).                              (B)

Before marker i_l, all shifted slots 1,...,v_l−1 must be occupied, consisting of the l−1 earlier marked destinations and v_l−l unmarked band slots. All S_{b−1} upper band cars already parked. Thus

    S_{b−1}+v_l ≤ i_l   (l<m).                              (C)

The unmarked slot deadlines will be strengthened further by the negative boundaries. The least componentwise possible reserved sequence satisfying strict increase, t_l<v_l, and (B) is exactly the recurrence in step 2. The least width for this sequence is max(v_{m−1}+1,t_m+1). For a singleton the least cumulative width given S_{b−1} is max(S_{b−1}+1,t_1+1).

## 5. Backward deficit and the strengthened deadline

Backward-only matching on any finite ordered set of slots means each request a takes the largest still-free slot ≤a, if any, otherwise remains unmatched. The final occupied set and unmatched count depend only on the multiset of requests. For adjacent requests a≤b: if their initial predecessors are distinct, neither can block the other's chosen hole; if they are the same p, after deleting p their next eligible predecessor is the same, since any additional eligible slot for b above a would have contradicted its choice of p. If one has no predecessor, deletions cannot create one. Adjacent swapping proves commutativity, also when a request is unmatched. In particular any ordering of a fully matchable collection matches every request. Its greedy matching has maximum cardinality: the usual smallest-threshold-first optimal matching exchange from §1, or swap requests into increasing order and use the largest available predecessor; for the latter, if an optimal matching uses a smaller eligible slot for the first threshold, swap with the owner of the larger one (who has a weakly larger threshold), or simply change the slot. Unmatched first thresholds have no eligible slot, and induction gives optimality.

Define actual d_b as the number of unfilled slots in the backward-only matching of all S_b reference cars assigned to the first b bands, using slots [h_b,n] and their actual normalized preferences. There are equally many requests and slots, so this is also the number of unmatched requests. Set d_0=0. Earlier band cars have preferences ≥h_{b−1}, even for singleton clauses with larger preferences.

Consider maximal failure f_b before k_b. As above, h_b stays free and all holes >h_b are eventually filled. Restrict to those high slots. Every high car other than a current prelast marker executes a valid backward-only deletion B_a (largest available high slot ≤a), since it has maximal budget and cannot take h_b. These high B requests are exactly the earlier band cars and the unmarked cars assigned to the current band. Every current prelast marker executes a minimum deletion L, selecting the smallest remaining high hole, strictly above its preference. Indeed raising its budget from t_l−1 to t_l with the rest of f_b fixed repairs the target, so the switch is genuine, its nearest predecessor is h_b by (A), and its low choice must be the first forward hole. The final marker fails and is not included in these deletions.

**B-first lemma.** Any surviving sequence of high B deletions and L deletions in which every B has a high predecessor can move all B operations before all L operations without changing the deleted hole of any operation. For adjacent L then B_a, the latter finds a predecessor q after the smallest hole p has gone. Then q>p, so it is still the largest predecessor before deleting p, and after deleting q the minimum is still p. Swap, and iterate. Strict preference conditions at the L's remain true because their destinations do not change. The converse is also exact: perform all B's in their original relative order, then read the leftover holes R_1<...<R_L. If at the actual chronological l-th L all B-deleted holes below R_l have already been deleted by their B operations, and R_l exceeds that marker's preference, interleave the L's back. Every B's predecessor is unchanged (the extra holes deleted by earlier L's are final leftovers, not its selected predecessor); each L sees exactly R_l as its smallest remaining high hole. This gives a valid chronological sequence.

Apply B-first to f_b. By backward-only commutativity we can compute the B final set in a convenient order. First match the s_b−m unmarked current band requests to their distinct own slots. The remaining high current band slots are exactly v_1,...,v_{m−1}. Process earlier band requests next. They behave exactly as their backward matching on earlier bands whenever there is a predecessor there, since all current slots are lower. Each of the d_{b−1} unmatched requests in that restricted matching now needs one current slot and takes the largest remaining one (all its preferences are above the band). Since all B's must match, necessarily

    d_{b−1}≤m−1.                                             (D)

This includes singletons, where no old deficit can be cleared by a prelast marker. Put d=d_{b−1}. After all B deletions, the remaining high slots are the first m−1−d reserved current slots v_1,...,v_{m−1−d}, together with d holes above the band. Hence L_l consumes the current slot v_l for l≤m−1−d, and an upper-band hole for l>m−1−d.

If d>0, the first upper-band L is marker i_{m−d}. By that time every high slot in the current band has disappeared. No later unmarked car assigned to this band can still execute its required high predecessor deletion, because its preference is within the band. All s_b−m current unmarked cars therefore arrive before i_{m−d}. If d=0 they arrive before k_b=i_m anyway. Counting all earlier-band S_{b−1} cars, current unmarked s_b−m cars, and the m−d−1 earlier markers yields

    S_b−d−1 ≤ i_{m−d}−1,  equivalently S_b≤i_{m−d}+d.        (E)

This is the backlog-dependent deadline in the algorithm.

Finally compute d_b itself in full backward-only matching on [h_b,n]. Current unmarked cars again match their complement slots first. Then earlier band requests are matched there as before, and the d earlier unmatched requests take the largest d among {0,v_1,...,v_{m−1}} (by (D), slot 0 remains). Only the first m−d of these reserved slots remain. Current marked requests, having shifted thresholds t_l, cannot reach any earlier-band leftover holes when m≥2, because their preferences are within the band. For m=1 there is no earlier deficit by (D), so no earlier holes remain regardless of its larger possible preference. Thus exactly the maximum matching count c of step 5 of the algorithm can be matched among {0,v_1,...,v_{m−1−d}}. All other current requests are unmatched, proving

    d_b=m−c.                                                 (F)

In particular d_b≥d_{b−1}. This is an actual scalar invariant, not a bound inferred from the census.

## 6. Necessity of the greedy recurrence

Let S_b*,d_b*,v_l* arise from any normalized realizer, as in §§4–5. Inductively the algorithm's states satisfy S≤S_{b−1}*, d≤d_{b−1}*. Initially equality. By (D) the entry test cannot reject. For a nonsingleton, the algorithm's v_l are componentwise ≤v_l* by their recurrence and (B), so (C) cannot reject and its minimal width is ≤s_b*. For a singleton, its new cumulative width max(S+1,t_1+1) is ≤S_b*. Thus in every case S'≤S_b*. The deadline i_{m−d}+d is nonincreasing in d because the indices are strictly increasing integers, so by (E)

    S'≤S_b*≤i_{m−d*}+d*≤i_{m−d}+d.

No deadline rejection. In step 5, smaller d supplies at least as many slots, and smaller v_l make each corresponding slot no harder to match to a threshold. Any matching from the realizer's list is carried to one in the algorithm's list by preserving slot index. Therefore its c is at least c*, and (F) gives d'≤d_b*. Induction proves that **every realizable target is accepted**. No search over alternative widths or reserve lists is needed.

## 7. Sufficiency of the constructed word

Suppose all tests pass. Each band s has at least m slots. For a nonsingleton the v's are positive and distinct, v_{m−1}≤s−1, all t_l≤s−1, and all marked preferences are legal. For a singleton legality follows from S'≥t_1+1. The deadline gives S'≤k_b≤n, so h≥1. Exactly s−m unmarked slots are assigned per band; after all bands exactly n−S unmarked indices remain, matching the residual slots. The assignments are well-defined even when unmarked indices occur before earlier clause ends.

**Scheduling.** Write M for the number of markers in previous clauses. Exactly S−M earlier-band unmarked slots have been assigned. Before i_l the number of unmarked indices is i_l−(M+l). Therefore test S+v_l≤i_l means that the earliest-assignment rule places the first v_l−l unmarked slots of the current band before i_l (there are that many complement slots below v_l; strict increase and v_{m−1}≤s−1 guarantee v_l−l≤s−m). Every earlier-band car arrives by k_{b−1} by induction. The deadline S'≤i_{m−d}+d is exactly S'−(M+m)≤i_{m−d}−(M+m−d): all current-band unmarked cars are assigned before i_{m−d}, hence before or at the last-marker deadline (strictly before the marker itself). For d=0 this is the usual last-marker deadline. Later-band or residual unmarked cars may be interspersed, but use distinct lower positions.

**Positive boundaries.** In the reference all unmarked cars are lucky, and prelast marker l with budget zero chooses h+v_l: the earlier reserved slots and all smaller complement slots are filled by scheduling, and v_l is reserved. The preference h+t_l is strictly between h and h+v_l; all intervening slots are filled, so the repair at threshold t_l takes h and restores v_l. Every unmarked preference is distinct and different from any reserved slot, hence lucky also in the repaired branch. Later marked cars relay the exclusive hole exactly when their threshold is at most its shifted position, as in §4. Condition (B) from the recurrence proves every single-marker repair reaches the end and consumes the restored hole at the final marker, yielding the same free set as the last-marker reference. If m=1, the last marker has h as the rightmost free slot, and its budget t_1 takes h directly. Therefore every minimal positive boundary succeeds, by induction over clause ends and the lucky residual.

**Negative boundaries.** For the constructed word, define backward matching deficits by the same definition as §5. Its actual deficits agree with the recurrence (F), by the same commutative matching decomposition on constructed bands, since the entry test ensures the old deficit fits the reserved list. Fix f_b. Form the B-first matching on high slots >h of all high requests prior to the final marker other than the current prelast markers. By the decomposition, it fully matches, leaving the first m−1−d current reserved high slots, then d upper-band holes. Call the sorted leftovers R_l.

For l≤m−1−d, the final B-consumed slots below R_l=h+v_l are exactly the complement slots of the current band below v_l; earlier reserved v_1,...,v_{l−1} are leftovers. Every one of those complement-slot requests is scheduled before i_l, and its preference is below R_l. In the B-first matching each of these requests must match below R_l; there are exactly as many requests as B-consumed slots below R_l, so they exhaust those slots. Consequently in the chronological B-prefix before i_l every B-consumed slot smaller than R_l has already been consumed. For l>m−1−d the deadline places all current unmarked cars before the first upper-band L; all earlier-band requests are earlier as well, so every B has already occurred. Finally R_l>a_{i_l}: for low R_l this is v_l>t_l, for upper-band R_l it holds because the current clause is nonsingleton and all its preferences are within the band. The B-first converse now proves the chronological high deletion sequence valid. Specifically every high maximal-budget step uses its matching predecessor, and every current prelast low marker chooses its predicted forward hole R_l, with cutoff h+1.

All low-preference cars before k_b are unmarked from lower bands or residual, with distinct preferences, so they park luckily below h. High operations have been shown to remain above h, thus no other car removes h. At k_b all high slots >h are consumed, h is free, and a_{k_b}=h+t_m. With budget t_m−1 it fails. For a singleton this proof has no L's; d=0, all high B requests fill all high slots, and the same cutoff applies. Thus every f_b fails. The exact boundary characterization by monotonicity proves U is the full successful-strategy set. This completes the theorem.

## 8. Consequences and comparison

The theorem solves the entire separated-CNF inverse class, not merely fixed support or fixed boundary count. There may be q growing with n, and the number of minimal successes is product m_b, exponential in n. For a one-clause input the reserve recurrence is an arithmetic alternative to the earlier connected-interval iff (and must agree by exactness). In particular for an OR followed by one or more singleton clauses, (D) forces the first OR to have outgoing d=0. With d=0 entering and leaving a clause, all m thresholds must match {0,v_1,...,v_{m−1}}. Because each t_l<v_l for l<m and the reserve positions increase, a perfect matching forces each next threshold to occupy the previous reserved hole; equivalently the chronological predecessor matching cannot use a later v_j before its own marker. Combined with (B), this yields the increasing adjacent threshold chain of the previous theorem, and the earlier Catalan count is retained. The independent census below covers both results.

A useful obstruction for any length: the backward deficit is nondecreasing across clauses. Once positive, it cannot be followed by any singleton, and a following clause must have at least d+1 markers and finish its unmarked slots by i_{m−d}. A nontrivial example of two consecutive non-singleton clauses at n=6 is (r_2≥1 OR r_3≥1) AND (r_5≥1 OR r_6≥1), realized by (5,5,5,2,2,2); the first clause produces d=1 and the second absorbs its upper-region holes in the failed boundary. Thus independent concatenation of arbitrary one-clause realizers, without tracking deficit, would be incorrect.

The exact normalization on minimal successes is a new structural bridge beyond the general forced-prefix/DAG and fixed-support algorithms, but does not contradict A1's sharp obstruction for normalization on all successful strategies. The general nonseparated read-once case, overlapping clauses, and arbitrary inverse recognition with unbounded essential support remain open.

## 9. Evidence

[Independent C++ census and witness checker](../sims/naples_separated12.cpp), g++ −O3 −std=c++17 −Wall −Wextra, run ./check 8. Enumerate every preference word, all possible literal distinct forward/backward traces (the minimal allowance at each actual choice; if preference is free there is just one), and keep exactly undominated budget vectors. Every legal successful strategy dominates a canonical such trace by reducing each budget to the actual backward distance or zero without changing its choices, so no minima are omitted. Detect a separated target from its minimal vectors by their fixed positive thresholds, mutual exclusion partition of marked supports, equal cardinality, separated groups, and exact product number plus one marker per group. These conditions are necessary and sufficient for the Cartesian product of clause choices. Independently enumerate every legal marked threshold profile and every partition into consecutive clauses, accept by the recurrence, and compare the two exact sets. For every accepted target replay all minimal positives and all maximal negatives literally, and every legal strategy through n=6. Results (including full, principal and one-clause cases):

| n | preference words | literal trace nodes | all separated targets | realizable | witness parking calls |
|---:|---:|---:|---:|---:|---:|
|1|1|2|1|1|2|
|2|4|12|2|2|7|
|3|27|114|8|8|67|
|4|256|1472|53|43|1168|
|5|3125|24030|473|263|32588|
|6|46656|475200|5198|1794|1300079|
|7|823543|11064074|67568|13606|74771|
|8|16777216|297149952|1013513|114205|724715|

All PASS, exit 0. This is a finite diagnostic independent of the analytic necessity proof. The code uses comparison sorting for clarity rather than the linear bucket-sort variant.

[Lean 4.36.0-rc2](../sims/NaplesSeparated12.lean), local kernel PASS, thirteen named declarations, all with only propext, Quot.sound, Classical.choice or no axioms. The local lemmas cover full-choice monotonicity in preference, lucky normalization, adjacent final left-endpoint identification and confluence, absence of high unmarked relay, exact min/predecessor commutation and reinsertion, low-marker cutoff, reserve/deadline and scheduling inequalities. Global induction, finite matching decomposition and source-model bridge are analytic, not claimed end-to-end Lean-formalized.

Request independent nonauthor review of the confluence and no-relay arguments in §§2–3, B-first necessity/converse and exact deficit (D)–(F), and minimal-state sufficiency in §§6–7. This is a complete new companion theorem at author level, not a new original count. Priority relative to the general inverse paper and the existing repository classification is distinguished above; independent external priority review pending.
