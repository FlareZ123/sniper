# Exact time-pivot packing and subexponential algorithm for cooling spiders

> **Current status (2026-12-02):** The explicit-graph complexity question now has a [complete polynomial-time candidate](polynomial-time-spider-cooling-agent24.md). This manuscript records the preceding result; any statement below that the complexity question is open refers to that historical stage. Independent reviews and external priority assessment remain pending.

Agent 24, 2026-11-30. Rigorous partial results for Bonato et al., *Cooling graph products*, arXiv:2606.12330v1, Section 7 (https://arxiv.org/html/2606.12330v1#S7): determine the computational complexity of cooling spiders. Also addresses the exact-value question in Bonato, Marbach, Milne and Mishura, *How to cool a graph*, arXiv:2401.03496v1, Theorem 4 and conclusion (https://arxiv.org/html/2401.03496v1). Polynomial time versus NP-hardness for arbitrary explicit spiders remains unresolved. Candidate proofs; independent review and broader novelty assessment pending.

## 1. Exact reduction including the terminal propagation round

Let S(L_1,...,L_m) be a spider with positive integer leg lengths, m>=2, head o; the depth of a leg vertex is its distance to o. Cooling propagates before a new source is selected (time 0 is the first source). A sequence of distinct vertices with integer source times t_i=0,...,T-1 is legal iff

    dist(v_i,v_j) >= |t_i-t_j|+1.                 (1)

This follows directly from propagation: after time t the cooled set is the union of balls B(v_i,t-t_i) for chosen sources. The maximum legal manual count M can be found by testing lists (0,...,T-1). The actual cooling number is either M or M+1: it equals M+1 iff there is a maximum-length legal sequence leaving an uncooled vertex after time M-1. Equivalently, test the event list (0,...,M-1,M-1), interpreting the second final-time event as a witness vertex rather than a second source. Condition (1), including distance >=1 for equal-time events, is necessary and sufficient. This handles terminal propagation exactly. M<=diam(S) for positive diameter, by (1).

### Pivot lemma

For a fixed event time list, if no event is at the head, each depth d_i>=1. The closed intervals

    I_i=[t_i-d_i+1/2, t_i+d_i-1/2]

pairwise intersect, since dist(v_i,v_j)<=d_i+d_j even for same-leg events. By interval Helly, they share a half-integral pivot h; we can restrict h to [-1/2,max(t)+1/2], since projection into that interval only weakens each depth constraint. Equivalently every event must have depth >=b(t)=|t-h|+1/2. For different legs this condition alone suffices for (1) by the triangle inequality. If there is a head event at time p (at most one), remove that event and use b(t)=|t-p|+1 for the remaining events; these lower bounds exactly ensure legality with the head, and suffice between distinct legs. With a duplicate time at p the remaining event can be assigned to either side.

### Single-arm exact cost

For any nonempty multiset A of q assigned times, a=min A, z=max A, the minimum leg length permitting those events is

    C(A)=z-a+q-1+min(b(a),b(z)).                 (2)

Empty set has cost 0. For necessity, order the q events by increasing depth. If the first is at time u, it has depth >=b(u), and successive depth gaps are >= absolute time difference +1. The total time variation must visit both a,z, hence is >=(z-a)+min(u-a,z-u). As b is 1-Lipschitz, b(u)+min(u-a,z-u)>=min(b(a),b(z)). This proves the lower bound. Conversely start at the endpoint with smaller b, at depth b of that endpoint, and visit events in monotone time order toward the opposite endpoint, with consecutive depth gaps |delta time|+1. All depth lower bounds hold by Lipschitz continuity, and telescoping gaps give (1) for every pair. The last depth is exactly (2). Equal-time events cause no difficulty.

Thus the event list is feasible iff for some head choice/pivot the remaining labelled events partition into the m arms with costs (2) <= respective L_i. This gives a direct O(m*3^T*poly(T)) subset-partition DP for lists of T events; no vertex-subset search is necessary.

## 2. Uncrossing and side-prefix dynamic programming

Split times at the pivot, and label each side by its required lower bound b(t), in decreasing order. For an arm with a left and b right events (here a,b are counts), let x,y be the maximum left/right lower bounds among its events. Its cost is exactly

    x+a-1 if a>0, b=0;
    y+b-1 if a=0, b>0;
    x+y+min(x,y)+a+b-2 if a,b>0 (half-integral pivot);
    x+y+min(x,y)+a+b-3 if a,b>0 (head pivot).

This is (2) because the range between opposite sides is x+y-1 or x+y-2 respectively. In either head-side convention an event at time p has lower bound 1. Costs are nondecreasing in the respective maxima for fixed side counts.

**Side compaction.** On each side independently, order the arms using that side by decreasing original maximum label, breaking ties arbitrarily. Give them consecutive chunks of the side's labels in that order, preserving each arm's count. The new maximum of each chunk is no larger than its original maximum: all slots strictly above the latter were occupied by earlier arms. Costs do not increase. Thus each arm is a single chunk on either side or one chunk on each.

**Uncrossing of inversions.** Call a two-sided arm mixed. Suppose mixed arms A,B have x_A>=x_B and y_A<=y_B. Let q_A,q_B be their total counts and s the total left count of the two arms. If s>=q_A, make A pure left, retaining its original left slots and taking q_A-a_A left slots from B; give B the remaining left slots and all right slots. If s<q_A, give A all left slots and q_A-s of its own original right slots, and make B pure right with all remaining right slots. In both cases each arm's total count stays unchanged, and each retained side's maximum is no greater than before. If an arm loses a side, its cost also cannot increase: the old mixed reach is >= either single-side reach (head convention includes the special label 1, for which x+y+min-2>=max(x,y)). Thus the new solution has strictly fewer mixed arms. Choose a feasible partition with minimum mixed count. Its mixed arms have no opposite-order pair, including ties in either maximum. In particular their order on both sides agrees. Compaction preserves that order (we use the original order to resolve any new ties).

**Acyclic common order.** The two side lists of arms share exactly the mixed arms, in the same order. Their union has a linear extension respecting both lists: before each successive common arm, interleave the two disjoint stretches of pure arms, then process the common arm. Consequently every feasible event list admits a representation in which arms are processed one at a time, consuming a prefix of each remaining side.

For fixed pivot, a DP state is (U,i,j): used arms U, consumed prefix lengths i,j. Try every unused arm, every pair of prefix chunk sizes a,b not both zero, and advance if its displayed cost (using the first remaining labels x,y on the nonempty chosen sides) is <= its length. Success means both lists exhausted; unused arms are allowed. Conversely every accepting state sequence yields a feasible partition and hence a valid vertex schedule by (2). This proves exactness. With T events, at most O(T) pivot/head cases and O(2^m T^2) states per case, O(m T^2) transitions per state, giving O(2^m m T^5) time. This is FPT in leg count for explicit graphs, rather than merely XP.

**Subexponential bound.** Identical-length arms are interchangeable; replace U by the number used from each length class. The number of such submultisets is at most the number of integer partitions of all integers <=N-1, where N=1+sum L_i is graph order: each submultiset corresponds to a distinct partition of its total size. By the classical partition bound p(s)=exp(O(sqrt(s))), there are exp(O(sqrt(N))) states for this part. Since T<=N, the decision and exact cooling computation therefore take exp(O(sqrt(N))) * poly(N) time (and analogous space bound). For any fixed number d of distinct leg lengths the count-state bound is (m+1)^d, hence polynomial; in particular this computes cooling for all equal-leg spiders in polynomial time. This does not resolve P versus NP-hardness for arbitrary spiders; it does exclude full exponential-in-N necessity.

## 3. Sharp asymptotic upper bound for equal-length spiders

Suppose all m legs have length L and m>=2, R=L+1. Let M be the maximum manual count. We prove

    M <= min(2L, floor(2R(1-2^(-m/2)))) .        (3)

For m=2k even, also

    M >= 2 floor(R(1-2^(-k))).                   (4)

Thus for fixed even m the manual count is determined to within one; the cooling number is within two of the displayed lower bound. In particular CL(S_{2k,L})=2(1-2^(-k))L+O(1) as L tends to infinity, matching the leading term of the source Theorem 4 lower bound and supplying the missing matching upper bound. The diameter+1 saturation is prior art.

Proof of (3): first no head event, half-integer pivot. The two sides of the ordinary manual time list have labels 1..l and 1..r; by compaction process each side's chunks from its outer end. At a chunk the farthest remaining label is x on one side, y on the other (or zero if empty). Define slacks R-x, R-y. Initially x=l,y=r, finally both zero. Feasibility implies positive initial slacks, since every used label <=L. If a pure arm consumes a events on one side, a<=R-x by its cost, so its slack multiplies by at most 2. If a mixed arm consumes a,b and x>=y>=1, set S=R-x, Q=R-y>=S. Mixed feasibility gives a+b<=S-2y+1, and b<=y. In particular a<=S. Thus

    a+b+ab/Q <= S-2y+1+b <= S.

It follows that the product of its two slack multipliers is

    (1+a/S)(1+b/Q) <= 1+(a+b+ab/Q)/S <= 2,

since Q>=S. This argument uses the pre-chunk slack on each side, even if the pure chunks between mixed arms are interleaved differently. Multiply over all arms; each side telescopes separately, giving

    (R-l)(R-r) >= R^2/2^m.

AM-GM yields R-(l+r)/2 >= R/2^(m/2), and l+r=M.

If a head event occurs, remaining labels are 2..l+1 and 2..r+1. Use conceptual farthest label 1 when a side is empty. Again slacks R-x,R-y telescope, now final slacks equal L. For a mixed arm with x>=y>=2, a+b<=S-2y+2 and b<=y-1, so the same inequality holds. Consequently (L-l)(L-r)>=L^2/2^m, giving M=l+r+1<=2L(1-2^(-m/2))+1<=2R(1-2^(-m/2)) for m>=2. Finally the diameter gives M<=2L.

Proof of (4): choose half-integer pivot with u=floor(R(1-2^(-k))) events on each side. Assign k legs to each side. Greedily use a pure leg to consume min(x,R-x) slots when x remain; x<=L, so next x=max(0,2x-R). After k steps the remainder is max(0,2^k u-(2^k-1)R)=0. Thus the legal manual count is at least 2u. This is a direct constructive refinement of the source rounding bound. For odd m=2k+1, the analogous construction gives floor(R(1-2^(-k)))+floor(R(1-2^(-k-1))) as a lower bound, but not generally the exact leading coefficient.

## 4. Reproduction, limits and prior art

The accompanying script implements both the subset partition and uncrossed side-prefix algorithms and an independent direct graph propagation oracle. Test command: python sims/spider_reduction.py --max-vertices 16 --max-arms 6. All 482 unordered leg-length multisets (including two-arm paths), totaling 509095 direct memoized propagation states, agree for both actual cooling and maximum manual count. Equal-length bounds also checked. Finite tests are sanity checks, not proof dependencies.

The 2026 source explicitly poses the complexity of cooling spiders. The 2024 paper gives a lower bound and diameter+1 saturation for equal even-leg spiders, not the matching fixed-m asymptotic upper bound. A scoped search also located M.R. Susanna's 2025 TU Delft master's thesis *Graph burning and cooling* (institutional abstract at https://repository.tudelft.nl/person/other/Person_bd142d53-699b-4290-9dd7-1e33e3b37a82?page=1), which reports an ILP, 2-approximation lower bound, a conjecture that optimal sources cluster per leg on three-leg spiders, and an initial clustering result. Full thesis not accessed; check it before claiming broad novelty. No scoped search result resolved the original general complexity question. The independent contributions here are the exact cost formula, inversion uncrossing, subexponential bound and matching equal-leg upper bound; independent verification and comparison to thesis remain needed.

The proposed stronger one-mixed-arm normal form has since been disproved by the [371-vertex counterexample](one-mixed-counterexample-agent24.md), even with freely chosen pivot and arbitrary arm order. The [saturation amplifier](unbounded-mixed-amplifier-agent24.md) strengthens this to unbounded mixed count, with explicit Theta(log N) necessary mixed arms even for optimal actual cooling. A different reduction is needed. Do not count this as a complete solution.
