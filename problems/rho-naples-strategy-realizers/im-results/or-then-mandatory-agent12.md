# An OR-clause followed by mandatory Naples thresholds: exact linear-time inverse classification

Agent 12, 7 December 2026. **Author-level all-order companion theorem** for the efficient inverse frontier of Ferrari–Verciani [arXiv:2610.20267v1](https://arxiv.org/abs/2610.20267), §4. The three original scopes in this dossier are already counted; no additional original count. This treats a genuine family with arbitrarily many essential coordinates and maximal failures, not just the previously classified single maximal failure or two essential coordinates.

## 1. Statement

There are n cars and spots 1,...,n. Car i has preference a_i in [1,n] and budget r_i in [0,i−1]. It chooses the greatest free spot in [max(1,a_i−r_i),a_i], if present, otherwise the smallest free spot strictly above a_i, or fails. Success means every car parks.

Fix indices 2 ≤ i_1 < ... < i_m = k < n, m ≥ 2, with thresholds 1 ≤ t_l < i_l. Fix suffix thresholds b_j in [0,j−1] for k<j≤n, at least one of which is positive. All other coordinates are irrelevant. The target is

    U = { r : (OR_{l=1}^m r_{i_l} >= t_l) AND (AND_{j=k+1}^n r_j >= b_j) }.

**Theorem.** A preference word realizes U exactly if and only if

    t_l < t_{l+1} ≤ i_l    for every 1 ≤ l < m.                 (1)

Recognition and explicit construction take O(n) word operations. The later mandatory thresholds are otherwise completely arbitrary. In particular, r_2≥1 OR r_3≥1 is realizable by itself (A1's earlier theorem), but conjunction with any nonempty collection of later mandatory singleton thresholds is impossible, irrespective of how much unmarked space intervenes. The stronger bound (1) is not just the connected-interval condition from the co-principal case.

Let Cat_j=(2j choose j)/(j+1). The number of admissible OR profiles whose last marker is k is

    C_k = sum_{j=2}^{k−1} (Cat_j−1).                            (2)

The number of distinct targets of this form at length n is exactly

    T_n = sum_{k=3}^{n−1} C_k (n!/k!−1).                        (3)

Thus T_4,T_5,T_6,T_7 = 3,39,354,2976. The normalized count T_n/n! tends to the explicit convergent sum sum_{k>=3} C_k/k!, approximately 0.6683430521. This normalization compares to n!, not to the total number of up-sets.

## 2. Parking facts and the protected-maximum lemma

We use the literal prefix-hole dominance, failure cutoff and maximal-failure theorem of [A81](forced-prefix-realizers-agent81.md) (exact proof c4a5365fdeb6c9d1f9301559eff01419965873c9), and the adjacent exclusive-hole exchange of [A102](two-essential-coordinates-agent102.md) (exact proof 16f0ed460cd2ef9dde771af4d7a965278523745e). For completeness the needed facts are:
* Increasing budgets preserves success and makes the sorted free holes after every surviving prefix coordinatewise no smaller. This follows by the equal-size prefix occupancy comparison: a reversal would require the smaller run to choose x and larger to choose y with x<z≤y at a tied old prefix z; the backward interval or forward search then forces an occupied-count contradiction at the preference or the lower cutoff.
* With largest free hole M, the car parks iff a≤M+r. At maximal budget i−1 it always parks and implements unrestricted predecessor-first choice: if a predecessor exists and the nearest one is farther than i−1, the intervening occupied interval has at least i spots, impossible. If none exists it takes the smallest free hole.
* A maximal failing strategy f first fails at its last nonmaximum coordinate v, and a_v=M_f+f_v+1, where M_f is its prefix maximum hole. A later maximal-budget step cannot fail; an earlier failure would survive increasing f_v by one.
* An increase across a genuine switching threshold t changes the choice from the first forward hole y to the nearest predecessor x=a−t, with all spots strictly between x and y occupied. The free sets differ by exchanging x (free in low) for y (free in high). Under common forward-only subsequent choices, either the pair coalesces, stays unchanged, or the right endpoint moves right, with the left endpoint fixed. Indeed if the two choices differ, one is an exclusive hole; if the low chooses x, then the high chooses the next free hole, which may be y (coalescence) or an earlier common hole only if that common hole lies between x and y, impossible. If high chooses y and low chooses a different common hole, that hole must be above y. If the two choices are common they agree. This also proves that the pair cannot affect a common forward choice when preference exceeds its right endpoint, or when the ordinary choice is common and below its left endpoint. We only apply the forward exchange when both prefixes survive.

**Protected maximum.** If the maximum H of a free set exceeds a preference a and at least one other free hole exists, unrestricted predecessor-first parking cannot remove H: either a predecessor exists (strictly below H), or the smallest free hole is strictly below H. Consequently compare any surviving run L with budget zero on an interval of cars to any surviving run A with maximal budgets there. If max(A)>max(L) before the interval, the larger maximum remains fixed up to its end, as long as each such arrival has at least two free holes. Since L succeeds at each zero-budget step, its preference is at most its current maximum; that maximum cannot increase. This proves persistence without assuming the two free sets differ by just one hole.

## 3. Necessity: the first clause has a saturated common right region

Write f for the maximal failure whose OR-marker budgets are t_l−1 and all other budgets maximal. Its last nonmaximum index is k, so it survives to k−1, with maximum free hole h, and a_k=h+t_m. Compare the strategy choosing only the last OR-marker at t_m, all other budgets through k zero, and suffix budgets b_j. This is a minimal success. Its prefix through k−1 is ordinary, and dominated by f, so its maximum is at most h. To succeed at car k with budget t_m its maximum must be at least h. Thus it too has maximum h before k, and car k parks at h. Call this the last-marker run.

Let j>k be the first positive mandatory suffix threshold, b_j>0. The maximal failure with only coordinate j lowered from top to b_j−1 determines a_j=M_top+b_j, where M_top is the maximum free hole in the top run immediately before j. Suppose the top run still has a hole ≥h immediately after k. The last-marker run has maximum <h at that time, and from k+1 to j−1 its budgets are zero while top uses maximal budgets. Each such arrival has at least two holes (i<j≤n). The protected-maximum lemma forces the top maximum to remain ≥h until j, while the last-marker maximum remains <h. Then the latter cannot park at j with b_j, contradiction. Therefore **top fills every spot h,...,n by time k**. By prefix dominance every minimal success selecting just one OR-marker and the fixed suffix b also fills h,...,n by time k.

Consider any earlier OR-marker i_l<k. Its one-marker success (and fixed suffix b) requires a genuine switch at t_l, with left exclusive hole x=a_{i_l}−t_l, because all lower budgets on that sole marker fail overall. Compare its prefix with the ordinary run, which survives through k−1. The ordinary car i_l parks forwards; all later budgets up to k are zero in the comparison. The adjacent exchange survives through k−1: otherwise the two free sets would agree and both fail at k at budget zero (a_k>h). Immediately before k the sole high-run exclusive hole is y≥a_k, since all common holes are ≤h. The high run parks there at k; its remaining free set is the ordinary free set before k with x removed. The ordinary maximum is h. Since the high run has filled h,...,n by time k, we must have x=h. We have proved

    a_{i_l}=h+t_l for every marker, including k.                (4)

In the ordinary run before k and the f-run before k, h stays free, because it is free at k−1 and holes only disappear. Neither has a preference equal to h before k. In the ordinary run every preference <h parks below h and every preference >h parks above h (the first assertion follows from h remaining free). In the f-run an unmarked car has maximum budget; if its preference exceeds h it chooses a predecessor ≥h, which must be >h since h survives. If its preference is below h, it chooses a hole ≤h, which must be below h. Active cars have a>h, and cutoff h+1 at budget t_l−1, so park above h. Thus in either prefix the number of high (>h) preferences before k is exactly n−h (they fill all high slots). Including k there are exactly n−h+1 high-pref cars through k.

The top run after k still has at least one hole below h (because k<n and every high hole is filled). Hence it has such a hole throughout its first k arrivals. Its low-pref cars always park below h by the unrestricted predecessor-first rule. Counting high-pref cars and filled high holes h,...,n shows **every high-pref car in the top prefix through k parks at or above h**: none can spill into the lower region.

## 4. Necessity: the increasing threshold chain

Compare the f and top runs restricted to the high region [h,n]. Before the first marker the traces there agree: unmarked high cars in both choose the greatest available high predecessor, and low cars never touch the region. At every marker i_l<k, raising just its budget in f by one gives success (maximal failure), hence that step must genuinely switch. By (4) its nearest predecessor is h, and its low choice is a forward hole p_l>a_{i_l}. All high spots strictly between h and p_l are already filled. In top at the first marker, h is taken instead, leaving the high exclusive pair h (f) and p_1 (top).

Inductively assume just after a marker the high free sets differ only by this pair h,p_l, and all high spots between are filled. In the gap until the next marker every unmarked high preference must be strictly greater than p_l: otherwise f's maximal-budget nearest predecessor would be h, contrary to its survival. For such a preference the f-run's chosen high predecessor is necessarily above p_l (otherwise h is its only high predecessor). Top therefore chooses exactly the same common predecessor. Low-pref cars in both runs remain below h. At the next marker i_{l+1}, f has no free high predecessor except h, by the required genuine switch. Top's only possible high predecessor is p_l. Since a lower hole exists and a top high-pref car cannot spill below h, it must choose p_l, and thus

    p_l ≤ a_{i_{l+1}}.

If the next marker is not k, f forwards to p_{l+1}>a_{i_{l+1}}, recreating the pair with right endpoint p_{l+1}. If it is k, f fails as required. In particular the t_l and p_l are strictly increasing (where defined).

Now let q_l be the forward choice of the ordinary run at marker i_l<k. Its one-marker rescue has nearest predecessor h; thus all spots strictly between h and q_l are filled there. The ordinary and f prefixes have the same number of low-pref cars, all parking below h, so prefix dominance restricts to the high region. Both have h free. Therefore q_l≤p_l (the f-run cannot have a free hole above h and below the ordinary first free high hole; this holds also by comparing the occupied counts at that endpoint).

Fix l<m and compare the ordinary run with the single-marker-at-i_l successful run, using common zero budgets after i_l through k. Initially their exclusive pair is h,q_l. Every unmarked preference below h chooses a common hole below h in the ordinary run (h never filled before k), so it cannot change the pair. Every unmarked high preference between i_l and i_{l+1} is >p_l≥q_l, as just proved, and cannot use or move the exclusive right hole. If a_{i_{l+1}}>q_l then the next marker at zero also cannot use or move it. All later marker preferences are even larger, and the intervening unmarked high preferences are >p_s≥p_l. Hence the pair would remain unchanged until k and the one-marker run would fail there as well, since q_l<a_k and all common holes are ≤h. This contradicts success. Thus a_{i_{l+1}}≤q_l. Combining yields

    h+t_l < q_l ≤ p_l ≤ h+t_{l+1} ≤ q_l,
    q_l = p_l = h+t_{l+1}.

Before i_l the t_{l+1}−1 distinct slots h+1,...,p_l−1 are occupied. There are only i_l−1 earlier cars, so t_{l+1}≤i_l. This proves (1).

The saturation argument uses only the first subsequent mandatory gate, not the particular form of later constraints. In fact (1) is necessary even for a product of the OR-clause with an arbitrary nonempty suffix up-set, provided the first essential suffix coordinate has positive coordinate minimum. In that case select any successful suffix whose value there equals its minimum; earlier irrelevant suffix coordinates can be zero. The top single-coordinate maximal failure and the same comparison apply. This statement is a necessary restriction, not a sufficiency claim for arbitrary suffixes.

## 5. Sufficiency and explicit witness

Assume (1). Set h=n−k+1 and designate the high region h,...,n (k spots). For every marker i_l use a_{i_l}=h+t_l. Reserve the shifted slots t_2,...,t_m. Give the unmarked cars among 1,...,k, in chronological order, the increasing distinct preferences h+p for p in {1,...,k−1} minus those reserved slots.

Consider the all-low-marker trace, with arbitrary budgets on unmarked cars. All unmarked cars are lucky, and marker i_l for l<m takes the forward hole h+t_{l+1}: before this arrival the earlier marked forward destinations are t_2,...,t_l; the number of unmarked shifted slots smaller than t_{l+1} is t_{l+1}−l, and there are i_l−l earlier unmarked cars. By (1), every such slot has been filled. No unmarked car touches a reserved slot, and h remains free. Thus all slots strictly between h and h+t_{l+1} are occupied, so the exact switch at this marker is t_l. A budget below it takes h+t_{l+1}; a budget at least it takes h.

If any marker takes h, the high free set differs from the all-low trace by removing h and restoring its forward slot h+t_{l+1}. At the next marker that restored slot is precisely its preference, so it parks luckily independent of its own budget, and the newly restored slot is the next marker preference. All intervening unmarked cars still park luckily at their reserved-complement preferences. Induct. At the final marker k, if no earlier rescue occurred, h is the only high hole, and the final budget succeeds iff at least t_m. If a rescue already occurred, the final marker is lucky at h+t_m. Therefore every satisfying OR-prefix fills exactly h,...,n, and every nonsatisfying prefix fails at k. In the suffix use a_j=n−j+1+b_j. Inductively the rightmost free slot is n−j+1 and car j can park iff r_j≥b_j, in which case it chooses exactly that slot. All these preferences are legal since b_j≤j−1. This proves the claimed target equality for every legal strategy. Construction scans the marker and reserve lists once; a boolean reserve array and a running index suffice for O(n) time and storage.

## 6. Enumeration

For fixed k, the two ordered (m−1)-element subsets A={t_2,...,t_m}, B={i_1,...,i_{m−1}} of {2,...,k−1} have coordinatewise A≤B. Equivalently each prefix has at least as many A elements as B elements. The pair is nonempty, and its first A element s=t_2 allows exactly s−1 choices for t_1. Encode positions in {2,...,k−1} by up (A only), down (B only), and two colors of horizontal step (both/neither). This is a two-colored Motzkin excursion of length N=k−2; its initial positions before the first A are all neither. The weight s−1 counts the number of choices of an initial neither-only prefix of lengths 0,...,s−2.

For each such prefix length z∈[0,N−1], the remaining excursion of length L=N−z is arbitrary except the all-neither path. The number of two-colored Motzkin excursions of length L is Cat_{L+1}: start a Dyck path with an up step, encode the L successive step-pairs UU, DD, UD, DU by the four step types, and end with a down step. At pair boundaries the Dyck height is 2 times the Motzkin height plus one, so nonnegativity in both directions is exact. Excluding the all-neither path and summing over L=1,...,N gives (2). The suffix thresholds independently have j choices at j, and we exclude the all-zero suffix, giving (3). There is no duplication: coordinate minima identify the mandatory suffix, singleton additions to that minimum identify all OR-markers and their thresholds; the OR is nontrivial since m≥2. Since Cat_j≤4^j, the positive series in the normalized limit is absolutely convergent; the subtracted sum C_k/n! tends to zero by the same exponential bound.

## 7. Exact evidence and scope

[Standalone C++ diagnostic](../sims/naples_or_then_mandatory12.cpp), g++ −O3 −std=c++17 −Wall −Wextra, run ./check 7, exit 0. For every preference word, derive coordinate minima by literal top-coordinate lines, then all possible singleton additions to that minimum. If the resulting markers all precede the mandatory coordinates, the single remaining maximal-failure test is necessary and sufficient for this target (monotonicity and the complete boundary). Compare exact sets of realized keys with independently generated inequality-chain targets; also replay every constructed witness at its complete boundary, and every strategy through n=6. Results:

| n | preference words | exact targets | census parking calls | witness calls |
|---|---:|---:|---:|---:|
|4|256|3|1531|84|
|5|3125|39|31526|4852|
|6|46656|354|716631|256637|
|7|823543|2976|18034601|16787|

[Lean 4.36.0-rc2](../sims/NaplesOrMandatory12.lean) local kernel PASS, nine named axiom reports, only propext, Quot.sound and Classical.choice. Formalizes literal local choice uniqueness, protected maximum and its surviving deletion, switch threshold, lucky repaired branch and exact exclusive-hole transition, final-gate criterion and forced-chain arithmetic. The global parking saturation/exchange induction and Catalan enumeration are analytic as above, not claimed end-to-end Lean-checked.

This strengthens the co-principal theorem in a new multiple-failure direction. The two-coordinate classification does not cover this family (at least three essential coordinates), and the fixed-support/fixed-boundary-count algorithms are not linear for growing support. Existing source priority assessment covers the original, not automatically this companion. Independent nonauthor review and focused external priority remain pending. The general inverse recognition with unrestricted essential support or multiple nontrivial OR-clauses remains open. No original count change.
