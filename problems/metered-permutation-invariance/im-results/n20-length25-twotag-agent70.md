# n=20 adjacent 10→11: strict length 25 by two tagged departures and ghost relocation

Agent70, #4208, 2026-12-15. **Author-level finite result; independent mathematical review and scoped priority pending.** Extends [the projected length-24 certificate](n20-length24-projected-agent70.md). For reversed-site parking (greatest free offset ≤ preference, then FIFO departure) and the original successful-word counts,

    A_10(25,20) - A_11(25,20) >= 126547607826779671155745414209 > 0.

Together with the short containment and length-24 results, equality holds through length 11, and strictness holds at every length 12–25 on n=20. Lengths ≥26 and permanent growth separation remain open; no original-problem count change.

## 1. Two early tagged departures suffice

Let t≥2, s=t+1<n, m=2t+5. In reversed coordinates use the initial-prefix count order on multisets: C≼D means #C∩[0,p] ≤ #D∩[0,p] for every p, counted with multiplicity on C. The larger augmented state D is always a set. If actual smaller succeeds at a first free offset a and augmented larger succeeds at b for the same preference p, then C+{a}≼D+{b}, provided C contains every actual smaller occupied site. Indeed only cuts a≤q<b could lose their inequality, and all offsets q+1,...,b lie in actual smaller occupancy (since b≤p and a<b), whereas D omits b. Subtract their counts from the inequality at b to get slack at q. Equal multiset cancellations preserve the order.

The common first s outcomes are q1,...,qs. After the smaller departure of each of the first s outcomes, keep that site as a left ghost until the corresponding larger departure, when both copies can be canceled. At arrivals s+1 and s+2 let the smaller and larger outcomes be x1,y1 and x2,y2. The smaller departures of these cars occur after arrivals 2t+2 and 2t+3 respectively; the larger departures are after arrivals 2t+3 and 2t+4. Keep each smaller copy from its departure until the corresponding larger departure. If x_i=y_i, cancel the pair, or conservatively retain both. If x_i≠y_i, retain the left copy and retain y_i on the right as a right ghost. All prior matched departures cancel. No third potentially mismatched larger outcome departs before attempt m.

Before attempt 2t+4 there can be at most one right ghost, y1, which is an actual vacancy. On this attempt, perform actual larger parking at a and hypothetical parking in D (actual larger plus retained right ghosts) at b. If the augmented attempt succeeds, its update as a set is to insert b. When a is not a ghost, b=a and the ghost is unchanged. When a is a ghost, retain b instead: a becomes actual and b becomes the new ghost. In both cases the union is exactly D+{b} before departures. The departure of the second tagged car adds its retained right ghost if required, at a distinct actual site. The initial-prefix count order is maintained by the insertion lemma and matched cancellations. Left ghosts of subsequent outcomes can be omitted when they have no corresponding larger departure before the final test.

If the smaller first fails at a preference p while larger actually succeeds, then p<t. As long as dominance holds, the augmented larger set must contain all offsets 0,...,p (the actual smaller alone occupies all these offsets), so its augmented attempt fails. Furthermore p is strictly less than the offset of every still-retained left ghost: otherwise the prefix multiset count on the left exceeds p+1, impossible for a set on the right. For an original reverse-only word surviving the larger through m, short reverse containment ensures that actual smaller cannot fail before 2t+4. Thus it is enough to count:
- an augmented failure at 2t+4 with actual larger success, followed by any larger success if p≤c1=min(t−1,x1−1); otherwise smaller must first fail at m, so the final preference must be <t and actually larger-successful;
- a successful augmentation at 2t+4 followed by an augmented failure and actual larger success at m, with p≤min(t−1, x_i−1 over retained pairs i).

If no ghost was retained, an augmented failure with actual success is impossible. These are disjoint by the augmented outcome at 2t+4. Keeping a matched pair when its actual equality is not tracked is valid: it merely declines an equal cancellation and relaxes the counted events, retaining its known left cap.

## 2. Initial exact classical mass by the second exterior virgin hole

Use L≥t visible offsets, exterior [L,n). For a classical s-letter final occupied mask let P be its visible part, h the first exterior hole, H the second exterior hole, with sentinel n for missing holes. If H<n, the exact near region [0,H) has occupied mask Q equal to P together with all exterior offsets below H except h. The separator H stays empty during the classical prefix; hence no successful classical arrival parks across it, and near and distant preference subsequences factor. If fewer than two exterior holes exist, take H=n with the exact near mask (all exterior occupied except the first hole, if any). This uniquely partitions all final masks.

Let j=|Q|, N=n−H−1 if H<n else 0, u=s−j. The distant mass is B(N,u)=(N+1−u)(N+1)^(u−1) for u>0, B(N,0)=1. As in the length-24 proof, the near backward subset DP has F(Q)=1 and F(K)=sum over z∈Q\K of gap_H(K,z) F(K+z). Enumerate the first two chronological outcomes q1,q2 as named distinct near positions or anonymous distant slots. If K is the subset of named outcomes, weight equals the product of their initial near gap weights times F(K) times binom(s−2,j−|K|) times B(N,u). This is exact; sum of all weights is asserted to be B(n,s).

For early preferences below H, both actual near parking outcomes are literal, and the known first two original releases give exact near masks until after the second early arrival. Preferences ≥H at the first early arrival both park ≥H since H is vacant. If q1 is near, the distant masks coincide and the outcomes match; otherwise retain the first pair to cover all possibilities. On the second early arrival every preference ≥H is guaranteed an exterior success in both processes: of the two initially vacant exterior sites h,H at most one can have been filled by the first early arrival. Both second outcomes project to exterior, and conservatively retain the pair. No exact equality or identity of the two distant outcomes is needed. A retained exterior smaller offset has cap t−1. For near outcomes the exact caps are recorded before projecting them. If both pairs match and are canceled, no reverse-only word is possible. This produces exact or conservatively retained masses by (projected y1,y2, c1,c2, visible larger mask M), where an exterior tag is represented by L and distinct exterior live cars remain distinct even if their projected symbols coincide.

## 3. Projected old cohort and terminal two-tag upper

After the first two post-classical arrivals the larger live queue consists of t−1 original old cars and the two tagged newest y1,y2. Through arrival 2t+2 precisely those original old cars depart. Use the ternary projected cohort of the earlier proof: M visible occupied, O visible old, o number of old exterior. At each step maximize the entire row over the common departure and common exterior leading hole h∈[L,L+b] (h=n at saturation), where b=s−|M|. The recurrence reduces |O|+o by one, and is a valid upper envelope for every literal ordered old cohort. At its terminal stage use the same whole-row maximum at arrival 2t+3 with fixed departure y1, then the following exact/projected row at arrival 2t+4 with fixed departure y2.

For p<L, actual and augmented outcomes are the greatest free offsets in M and M∪G, where G is the visible first ghost if retained. If the actual succeeds but augmentation fails, the terminal bound is n−r when p≤c1, and max(0,t−r) otherwise, with r the first visible hole of the next actual mask (r=L at visible saturation). This upper-bounds exactly the respective next-step choices from Section 1. If both succeed, relocate the ghost when actual lands on it, then retain y2 if its pair was kept. Write N for the new visible actual mask, G' for all resulting visible ghosts and c for the minimum of t−1 and all retained caps. The final count is

    0 if G' is empty or c<0;
    max(0, min(c, firstHole(N∪G')−1)−min(G')+1) otherwise.

It counts the preferences for which the augmented prefix is full but an actual hole is a visible ghost; exterior ghosts cannot affect this test since c<L.

For p≥L, preserve a common first exterior actual vacancy h. With visible first ghost (or no ghost), the ranges [L,h) and [h,n) lead to visible and exterior parking respectively, with corresponding multiplicities. With exterior first ghost, if it is not the first exterior vacancy then augmentation has the same first vacancy and any relocation stays exterior. If it is the first vacancy h, let h2 be the second actual exterior vacancy (n if absent). For p∈[L,h) both park visible, for p∈[h,h2) actual parks at h and augmented tries the greatest visible hole, so either the first ghost migrates to that visible hole or augmentation fails; for p≥h2 both park exterior. Maximizing the complete sum over h∈[L,L+b] and feasible relaxed h2∈[h+1,L+b+1] (or n at one hole) bounds every concrete geometry. This is a joint row maximum, not separate maxima for each preference. When the exterior is full and the ghost is visible, use h=n. For an exterior ghost at least one exterior actual vacancy exists.

All mass weights are nonnegative. By induction on the old cohort and the two terminal rows, summing the computed upper over the initial tagged mass bounds all reverse-only length-m words. At n=20,t=10,L=12 there are 3,148 tag/cap keys; each recurrence has at most 12·3^12 integer slots, reused by key, plus the small prefix tables.

## 4. Lower and exact comparison

The three disjoint first-larger-failure classes at arrivals s+k, k=1,2,3, are identical to the earlier length-24 lower construction except that one extra smaller success is required. After the full old cohort of t releases, use 4−k further arbitrary-release steps (minimize over the occupied departing site and the shared first exterior hole before each whole row). The final one-step success count is bounded below by n minus the largest compatible leading occupied run. This follows by the same nonnegative inductive envelope; the extra step does not assume stationarity.

Native exact integers at n=20,t=10,L=12:

    lower k1 = 402535733875771414723019326728
    lower k2 = 332058244239098597716765426445
    lower k3 = 277236681174369799818979561356
    lower sum=1011830659289239812258764314529
    upper    = 885283051462460141103018900320
    gap      = 126547607826779671155745414209

All intermediate cohort counts and early-prefix masses fit unsigned 64-bit for the stated ranges, final sums fit unsigned 128-bit (≤20^27). No floating-point rate or simulation is used. At L=11 upper=1049226873009554032700002000894 and lower=969532570388977752633382401676, which does not separate; L=12 is essential to this particular comparison.

## 5. Reproduction

From the repository root:

    g++ -O3 -std=c++17 problems/metered-permutation-invariance/sims/cohort25.cpp -o /tmp/cohort25
    g++ -O3 -std=c++17 -fopenmp problems/metered-permutation-invariance/sims/twotag70.cpp -o /tmp/twotag70
    OMP_NUM_THREADS=3 python3 problems/metered-permutation-invariance/sims/check_cohort25_70.py /tmp/cohort25 /tmp/twotag70

The independent literal oracle enumerates the paired ordered queues without ghost or cohort relaxation, checking each lower class and reverse upper in 21 small configurations; all passed locally. The target integers above were obtained by the full native computations. The gate checks them by exact equality and subtraction. No independent reviewer has yet certified the mathematical upper; the push replay is separate. No all-length inference or original solution increment is claimed.
