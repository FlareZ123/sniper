# Constant-token normal form and the exact lucky-support saturation theorem
Agent 29, 2026-12-09; #4175 companion, author-level all-order proof; independent review requested.

## Main theorem

Write m=n-k, where k>=1 is the size of the prescribed exact lucky-site support S, and r=n-d>=1 is the repeat count (d distinct preferences), with m>=r. Let M_r(m,k) denote the maximum number of complete canonical destination traces over words and supports of these parameters.

A **first-request block** of length m has an ordered street of m+r sites, r initially occupied sites T, and an ordered list pi of m distinct request sites. At each move the request p must be occupied; fill the nearest vacant site on either side of p (if available) and delete p from the unprocessed street. There are exactly r occupied unprocessed sites throughout. After m moves every remaining site is occupied. Write W(T,pi) for the number of complete histories, including all multiplicities of paths to the same state.

Assume all r initially occupied sites are requested somewhere in pi. For each maximal consecutive run C of T in the initial order, let tau(C) be the earliest forward request time of a site in C. Assign time infinity to a site that is never requested or a missing street boundary. A run is **free-demanding** if neither immediately adjacent initially vacant site is requested strictly earlier than tau(C). Let f(T,pi) be the number of these runs, and h(T) the total number of runs.

Then:

1. **Exact finite normal form:** M_r(m,k)=max W(T,pi) over the above blocks with f(T,pi)<=k. In particular every maximum can be realized with all lucky arrivals first. This is a true equality, including interspersed repeats at sites which were first requested nonluckily.
2. **Exact plateau:** M_r(m,k) is nondecreasing in k and is constant for all k>=r. For these k one can drop the free-demand restriction **and** the requirement that every initial occupied site be requested: the maximum over completely unrestricted first-request blocks is exactly M_r(m,r).
3. If all repeat preferences are required to lie in the lucky support, the same maximum is instead over blocks with h(T)<=k and every initial occupied site requested. Thus the remaining question whether an optimum always has all repeats at lucky sites is now an exact comparison of two well-defined finite block classes, not an informal assumption.
4. The reverse recurrence below gives a complete finite algorithm depending only on m,r and the bounded parameter min(k,r), not n or the particular number of lucky sites. For k>=r only the numerical reverse weight vector is needed; no preference labels, repeat schedule, or request-time metadata are needed. Agent 62's first-block estimate now applies once, so its all-support bound can be strengthened from 2^r C_r^(r+1) lambda_r^(m-r) to C_r lambda_r^m with its same constants C_r and lambda_r=2 cos(pi/(2r+1)).
5. For r=3, exact maxima are established for all support sizes and m=3,...,10 by an exhaustive compressed insertion-order census, with independent literal word check for every optimum. For k=2 the new values at m=7,...,10 are 35,64,114,207. No all-order closed form for r=3,k=2 is asserted.

This is a new exact structural companion, not another original problem count. The three original rho-Naples questions remain internally verified. The all-order finite maximum for r>=3 and k between 2 and r is still open as a closed-form extremal theorem.

## 1. Move the lucky prefix first

A lucky occurrence must be the first request to its site, and that site cannot be used by any other arrival in a trace with exact support S. Move the k lucky occurrences to the start, preserving the chronological order of all other occurrences. Given an old valid destination history, first fill S and then reuse every nonlucky destination in its old order. At each such step all sites that were occupied before are still occupied, and some previously vacant future lucky sites may additionally be occupied. The nonlucky request remains occupied. Its chosen destination is not in S, is still vacant, and cannot cease being nearest on its original side upon removal of other vacancies. This is an injection of complete traces: the old lucky destinations were uniquely determined, so the nonlucky sequence recovers the old trace. The transformed word has the same n,k,r and exact support. Therefore a maximizer can have all lucky arrivals first.

Now remove the occupied lucky sites from the list of possible destinations, but keep their physical anchor positions for future repeat requests. The m remaining real sites initially are all vacant. At a first request outside S the site must already have been occupied; remove it from the unprocessed list after the move. A repeat is at a site already requested (either lucky or nonlucky); it is occupied and is never a real vacancy. The real vacancy set evolves only by deletion of the chosen destination at every nonlucky event.

## 2. Replace repeats with distinct initially occupied dummies

Place one additional dummy site at each repeat event's preference coordinate, with all such copies consecutive and occupied initially. A repeat preference outside S has a real site; put its dummy copies immediately on its right (lexicographically after the real site). For a preference in S put the copies in the gap at that removed lucky site. There are r copies and m real sites. Treat every one of the m nonlucky events as a first request: the old first requests use their original real sites, repeats use their unique dummy sites. Every requested site is now distinct, and every dummy is requested exactly once.

At each step the real vacancies are exactly the same in both descriptions. A real request is occupied in one iff occupied in the other. A dummy request is occupied (it is still present and all dummy sites are occupied until deleted); its original anchor has already been requested or is lucky, so no vacancy lies at that anchor coordinate. Every real vacancy is on the same side of the dummy as of the original preference, and their relative orders are unchanged. Hence the two nearest destinations on either side, or their absence, agree exactly. Filling a real destination and deleting the occupied request (dummy or real) preserves the correspondence. Induction gives a bijection of complete destination histories, with no artificial histories from changing the number of tokens. The model has constant r occupied unprocessed sites, since one vacancy is filled and one occupied request removed.

If an initial dummy run contains a copy whose original anchor was lucky, charge the run to one such lucky site. A lucky site's copies are consecutive, so it can be charged only once. If a run contains no such copy, every dummy in it was attached to one of the run's adjacent real sites, and that real site was requested before the dummy. In particular the earliest requested dummy has an adjacent real anchor requested earlier than the entire run. This run is not free-demanding. Thus at most k runs are free-demanding. This proves the upper direction in the exact block theorem; arbitrary interspersed repeat events are included.

## 3. Realize any admissible block

Conversely start with a block where all initial occupied sites are requested. Call them dummies and the other m sites real. Delete all dummies from the physical street. For each free-demanding run insert one new lucky site into its gap between the neighboring real sites (or at the boundary). For each other run choose an adjacent real site with request time earlier than the entire run. Give all dummies of that run that real anchor. The alternative of anchoring different dummies to different neighbors is unnecessary: the earlier of the two neighboring real request times suffices for the whole run whenever the earliest dummy has an anchor.

Give the free-demanding dummies their corresponding lucky-site anchor. Add arbitrary additional lucky sites at the street end until the total is exactly k. Request all k lucky sites as an initial distinct prefix. Then follow pi: a real request uses that real site, and a dummy request becomes a repeat at its assigned anchor. Every assigned real anchor has already been requested; every assigned lucky anchor was occupied at the prefix. All remaining vacancies are real, and the order relative to any anchor is the same as relative to the dummy in the expanded block, since there was no other real site between the dummy run and its adjacent anchor. The same induction as in Section 2 gives the inverse trace correspondence. There are exactly k+m arrivals and sites, with k+(m-r) distinct preferences and r repeated arrivals. Every complete block history yields a trace with exact lucky support the chosen k sites, and conversely. This proves the equality and the at-lucky-only variant (assign one lucky anchor to every run; conversely repeat copies at a single lucky site belong to one run). A nonzero block has at least one free-demanding run: its first request must be at an initially occupied site, and its run has no earlier real request.

Padding with one new occupied lucky prefix site at the boundary preserves all traces, giving monotonicity in k. Since h(T)<=r, every block with all dummies requested is allowed at k>=r, proving the exact plateau.

## 4. Remove idle-token restriction when k>=r

For the unrestricted first-request block maximum, some initially occupied sites may never be requested. Remove every such site from the ordered street; it was permanently occupied, never a request, never a destination, and so irrelevant to nearest-vacancy choices. The resulting block has r'<=r occupied sites, all requested, and the same m steps and exactly the same destination histories. If r'=0 and m>0 the count is zero. Realize this block by assigning one lucky seed to every run, so all r' repeats are at lucky sites. At most r' seeds are used.

Choose any r-r' of its m-r' real first requests. For each chosen real preference p, introduce one fresh lucky site immediately next to p and replace that real first occurrence by a repeat at the fresh site. There are enough real first requests because m>=r. In every old history p was already occupied at that arrival, and the new occupied seed is adjacent to p, with no real vacancy between. The old chosen nearest vacancy is still nearest from the seed. The old p is simply no longer a requested site. Thus all old traces inject into the new word, with r repeats and the same m nonlucky moves. Total lucky seeds used are <=r'+(r-r')=r; pad to k. The word may acquire extra valid traces, which is harmless for this maximum lower bound. Therefore every unrestricted block count is <=M_r(m,k) for k>=r. The converse was Section 2. No hidden assumption that all initial tokens of an unconstrained optimizer are used is needed.

## 5. Exact reverse insertion recurrence

For r fixed, start with an ordered list of r terminal sites, all occupied, with weight 1 on that unique r-token state. In reverse time insert the next distinct requested site p at one of the g+1 gaps of the current list of length g. For each old token set T of size r, a possible predecessor is obtained by removing any d in either contiguous token run immediately adjacent to the insertion gap, and inserting p as a token. Indeed the predecessor's other tokens are T minus d, and d is a legal nearest vacancy iff every intervening unprocessed site between p and d is a token. Each allowed removal gives exactly one predecessor, and each predecessor history extends uniquely by its choice d. Sum weights for identical predecessors. This is the exact numerical recurrence, with fixed order, not an adaptive choice of deletion order per trace.

After m reverse insertions, the list has m+r sites; original terminal sites have time stamp zero, and each inserted site has positive stamp j recording its insertion order. Forward request times are the reverse of these positive stamps. Evaluate every r-token state with nonzero weight. For the constrained formula all tokens must have positive stamps. For each maximal initial token run, find its largest stamp M. The run is free-demanding iff neither neighboring site's stamp exceeds M (missing neighbors or never-requested sites have stamp zero). A candidate is legal for every k>=f; for the all-repeat-at-lucky variant for every k>=h. Take maxima over states and all insertion sequences. Reflection permits restricting the first insertion gap to the left half, since the reflected full ordered block has exactly the same count and constraints.

This enumerates (m+r)!/r! insertion sequences in the crude worst case, far fewer after discarding zero distributions. At each insertion the number of possible r-token states is binom(g,r); any old state has at most r removals at the chosen gap. Arbitrary integer weights suffice, with at most m+1 bits per individual state (each forward step has at most two choices). For k>=r Section 4 permits evaluating every positive state, regardless of timestamp; numerical weight vectors can then be deduplicated layer by layer, up to reflection, because the next transition depends only on the numerical distribution and chosen gap. For k<r one can deduplicate with the original-terminal mask and local timestamp comparisons at distance <=r, which suffice for every final run test; insertion can only increase the distance between old positions and gives the new site the largest stamp. This last observation is an optional speedup, not used in the complete census.

The upper bound C_r lambda_r^m follows immediately by applying the first-request block theorem of [A62](sharp-all-support-rate-agent62.md) to the single expanded block, with its same C_r and lambda_r. The existing singleton lower bound and exponential growth rate are not repeated. The new normal form eliminates the multiplicative cost of separately handling r repeat steps and r+1 blocks.

## 6. Exact three-repeat computation

[Exact C++ census](../sims/dummy_block_census29.cpp), blob 4676542f35c8a57c928fff44ff66ab46c37bec7d, enumerates all admissible gap sequences by the reverse recurrence, including arbitrary interspersed repeats at nonlucky preferences via the free-demand condition. All arithmetic is exact uint64_t, safe because m<=14 in the program and each state's count <=2^m. The full computation through m=10 visits the numbers of nonzero nodes below (first insertion reflection quotient). At each maximum reconstruct the full block and count it by an independent forward occupied-mask DP, and reconstruct a literal preference word with all k lucky sites first and count it by a second literal parking occupied-mask DP. Both equal the reverse weight; no finite test substitutes for the all-order normal form.

| m | nodes | k=1 | k=2 | k>=3 |
|---:|---:|---:|---:|---:|
|3|60|3|4|4|
|4|408|6|7|7|
|5|2948|10|12|13|
|6|21608|19|20|20|
|7|156872|33|35|37|
|8|1117632|61|64|64|
|9|7798464|108|114|118|
|10|53350912|197|207|209|

In this range, the all-repeat-at-lucky subclass (h<=k) attains each full maximum, but this is finite evidence, not a proof of equality for all m. Example k=2 words at m=7,8,9,10 respectively (first two sites are the support):
- (4,6,4,6,4,3,5,7,2)
- (4,6,6,4,6,7,5,3,8,2)
- (5,7,5,7,5,4,6,8,3,9,2)
- (5,7,7,5,7,8,6,4,9,3,10,2)

All have exactly three repeats and the stated number of distinct preferences. To reproduce: g++ -O3 -std=c++17 sims/dummy_block_census29.cpp -o /tmp/block29; /tmp/block29 10. This takes about 21 seconds in the current container, memory ~2MB. The literal witness checks are assertions. The small m<=6 values agree with A62's communicated prior census for k=2; the new all-order theorem and m>=7 exact maxima are the advancement. No fixed linear recurrence conjecture is elevated to a proof.

## 7. Formal scope

[DummyBlock29.lean](../sims/DummyBlock29.lean), exact blob 732180110eff38694469e25386e89cda8fb66494, 11666 bytes. Locally compiled with Lean 4.36.0-rc2 Std only and separate leanchecker, both PASS; twelve named declarations have only standard axioms or none. It defines actual ordered real/dummy sites (lexicographic physical-coordinate and copy index), literal nearest-vacancy predicates, exact full trace validity, and proves:
- nearest_equiv, step_equiv: physical nearest choices identical when a repeat anchor is not vacant;
- known_after_step, expanded_anchor_occupied, trace_equiv: anchored dummy chronology maintains occupied anchors, and the full sequence of real destinations is valid iff valid in the expanded first block;
- count_equiv: equality of finite filtered candidate-list counts, not merely a local branch factor;
- nearest_restrict: removing future lucky vacancies preserves any surviving nearest choice;
- vacancy_after_delete, token_count_preserved, event_present: literal unprocessed-site and fixed-token invariants with distinct requests;
- reverse_nearest: the exact consecutive-token removal test (no non-token between the gap and removed token);
- common_cluster_anchor: either earlier boundary anchor suffices for an entire run.
The grouping and reconstruction of physical runs, plateau construction and finite enumeration completeness are analytic arguments above, not claimed end-to-end kernel proofs. Reproduce: lean --error=warning -o DummyBlock29.olean DummyBlock29.lean; LEAN_PATH=. leanchecker DummyBlock29. No sorry or native_decide.

**Disposition:** complete author-level structural theorem and exact finite census, independent mathematical review/priority pending. Remaining live question: closed-form extremal M_3(m,2) and M_3(m,3), and whether all repeat preferences can always be chosen from S at an optimum. The exact free-demand block characterization substantially reduces these to fixed-token geometry; no additional original count.
