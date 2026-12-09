# Short-displacement orientation counting and the all-state bounded-three factorial theorem

Agent 79, directed issue #4168, 2026-12-09. Author-level companion to P50/P51, not an additional original solution.

**New theorem.** For every fixed ternary reverse state c with arbitrary inherited singletons, and every prescribed remaining numerical displacement word w with entries at most three,

    N(c,w) <= ceil(p/2)!,

where p=sum(c)-q_n is occupied internal capacity. Arbitrary mixtures of exterior and interior events and arbitrary orientations are permitted. The proof gives explicit orientation-sensitive bounds and combines them with parity and precedence inequalities. The bounded-two all-state theorem is already due to [A100](parity-reconstruction-agent100.md); the argument below gives a shorter alternative as a bridge to the new case. This does not resolve unrestricted maximum fibers or weighted sums across different entry states.

Dependencies: [A76 reverse model](independent-review-agent76-displacement.md), [A17 unrestricted one-event skeleton injection](one-event-injection-agent17.md), [A14 exact fixed-state equivalence and n<=23 threshold](even-occupancy-agent14.md). The last dependency discharges small scalar residuals; all unbounded cases are analytic.

## 1. Local shape and orientation classification

At a legal reverse deletion at j, b is the first zero of the carry q at or after j and d=b-j. The count at j decreases by one; carries on [j,b) decrease by one and all others stay unchanged. Higher counts are 0 or 2 (no higher singleton). In the positive interval the recurrence is q_(i+1)+1=q_i+c_(i+1), so q_i<=b-i. If a completion uses d<=D, no initial carry exceeds D: its first decrease would require a displacement larger than D. For D=3 there are exactly five possible traces, with the displayed carry values including the endpoint:

| d | carries | higher counts up through b |
|---|---|---|
| 0 | 0 | empty |
| 1 | 1,0 | 0 |
| 2 | 2,1,0 | 0,0 |
| 3 | 3,2,1,0 | 0,0,0 |
| 3 | 1,2,1,0 | 2,0,0 |

In particular a height-three cell can first decrease only at its own deletion; a height-two cell can decrease off-start only at offset one of the last trace (a current two immediately following the deletion). A surviving initially-double label cannot have carry zero, since its own count is still two. An inherited singleton has constant carry until deletion because lower moves are blocked and higher moves cannot affect its carry. A newly opened singleton likewise has constant carry until its close.

Classify initial twos by carry: A are height one, C height three, and height-two twos are split into flexible F and rigid R. A height-two two at i is called flexible if its predecessor i-1 initially has positive count and carry one. Write the same letters for cardinalities. Every flexible label has a distinct predecessor in A or the inherited height-one singletons S_1; hence F<=A+S_1. Write S_j for the number of inherited singletons at height j.

Each initially-two label has precisely the following outputs (opening, closing):

- A: (1,0) or (3,0);
- rigid R: (2,1);
- flexible F: (2,1) if unlowered before opening, (1,0) if lowered;
- C: (3,2).

Indeed, an initially-height-two two can first decrease before its own opening only from its predecessor with d=3 in the last trace. At that event the predecessor's current carry is one; because the successor is still a two at height two, its preceding carry is one. The predecessor must already have been a positive-count height-one label initially: its initial count cannot have been zero (counts only decrease); if initially a singleton its carry is fixed, and if initially a two its opening could not have been at height two or three and left a height-one singleton deleting with this trace, since such an opening forces the following one or two counts to be zero at that time. More directly, a successor initially at height two with initial count two necessarily has initial preceding carry one by the recurrence. Thus exactly the flexible candidates can lower. When a height-two two opens unlowered, d=2 and the following two counts are zero and stay zero, so its close has d=1. A lowered flexible two has its next two counts zero from the predecessor's last trace (the second count here is the appended endpoint beyond the three-cell trace); in particular its next count is zero, so its opening is d=1 and its close d=0. A height-one two opens at d=1 or d=3 and closes at zero. A height-three two opens at d=3 with three trailing zeros and closes at d=2.

Inherited S_0, S_2, S_3 have the respective fixed outputs 0,2,3. An S_1 has output 1 or 3. In both A and S_1 the unique odd event is 3 exactly when it lowers its flexible successor. This is a bijection between odd predecessor events of value three (excluding C and S_3) and lowered flexible labels.

## 2. General mixed skeleton bounds

Let t=A+F+R+C, r=S_0+S_1+S_2+S_3, e=q_n, p=2t+r-e, h=ceil(p/2). Let k be the number of unlowered flexible labels and l=F-k. Both are determined by w, since its number of 2s is R+C+S_2+k. First choose the k unlowered labels in at most binom(F,k) ways. A17's theorem: a fixed state, common numerical word and one event time/label for each initial two determine the full history. In either parity this gives a skeleton with one event per two; inherited singleton events of that parity may also be recorded and do not harm injectivity.

For the even skeleton, the two distinct groups of recorded events (value 2 or 0) have respective sizes Y+k and X+l, where Y=R+C+S_2, X=A+S_0. Initial singletons in each group have a fixed descending order. Consequently

    E = binom(F,k) (Y+k)! (X+l)! / (S_0! S_2!)

is a valid upper bound. For the odd skeleton the group of 3s has size C+S_3+l, while the 1s have size t+S_1+S_3-(C+S_3+l). If i of the lowered labels have inherited-singleton predecessors, the two singleton groups have sizes S_3+i and S_1-i. Therefore a second valid bound is

    O = binom(F,k) (C+S_3+l)! (t+S_1-C-l)! /
        min_{max(0,l-A)<=i<=min(l,S_1)} ((S_3+i)! (S_1-i)!).

One may take the minimum of E,O and the ordinary A17 parity factorial bound. These formulas are all-order and use common numerical words, rather than taking independent maxima at successor states.

A useful refinement when the chosen flexible subset is fixed: each unlowered flexible label closes with value 1 before the value-1 event of its predecessor. If that predecessor is an initial double, these are disjoint two-element chains, disjoint also from all inherited singleton chains. One can divide the corresponding odd skeleton count by 2 per such predecessor. If the predecessor is an inherited singleton, impose its precedence in the singleton chain's rooted-forest hook count instead (one cannot automatically multiply the chain factorial and 2).

### Check against the existing bounded-two theorem

In the absence of 3s all flex labels are unlowered and C=S_3=0. The value-1 group bound is (t+S_1)!/S_1!; the separate even groups bound is (A+S_0)!(F+R+S_2)!/(S_0!S_2!). If e<=1 the ordinary parity bound suffices. For e=2 both A and F+R are positive (the carry must reach two), and h=t+ceil(r/2)-1. If S_1<=ceil(r/2)-1 the odd group suffices. Otherwise the even group's total is at most h except possibly when r is even and S_1=r/2. In that case the total is h+1 and both groups are nonempty; a!b!<=(a+b-1)! gives the desired bound. Thus the proof recovers A100's existing all-state bounded-two theorem without needing the descending-excursion chain lemma.

## 3. All-state bounded-three theorem

We now prove N(c,w)<=h! for **every** ternary entry state, including arbitrary inherited singletons. This replaces the earlier pure-state restriction. The only finite dependency is the already available A14 exact fixed-state equivalence and F_p=ceil(p/2)! for p<=23, which discharges small scalar residuals. Thus assume p>=24 and h>=12 throughout. The proof uses the *same* numerical word, not independent maxima at descendants.

Write v=S_0+S_2, z=S_1+S_3, T=t+v, U=t+z, and denote the even group sizes by g_2=R+C+S_2+k, g_0=A+S_0+l and odd group sizes by g_3=C+S_3+l, g_1=A+R+S_1+k. In particular g_1>=F+k because A+S_1>=F. The ordinary parity bound already suffices if min(T,U)<=h. Since e<=3, only the following situations remain:

- e=2 with v=z, or e=3 with v=z: T=U=h+1.
- e=3 with v=z+1: U=h+1, T=h+2.
- e=3 with z=v+1: T=h+1, U=h+2.

All have A>=1, and those with e=3 have C>=1 (the walk must rise from two to three via a double). Any S_3 also requires C>=1.

### 3.1 Scalar inequalities

Let (F)_u=F(F-1)...(F-u+1). For M>=max(13,2F), F>=3, and u>=ceil(F/2), u<=F, we have

    B(M,u) := M binom(F,u)/binom(M,u)
            = (F)_u/(M-1)_(u-1) <= 1.

Indeed the expression decreases in M (constant if u=1) and decreases in u for fixed M>=F. For F>=7 it is at most B(2F,u)<=2F/2^u<=1 (2F<=2^ceil(F/2), since 4m<=2^m for m>=4). For F=3,4,5,6 the respective maxima at M>=max(13,2F) and u>=ceil(F/2) are 6/12, 12/12, 60/(12*11), 120/(12*11), all <=1. We also use the shifted ratio

    D(M,u) := M binom(F,u)/binom(M,u+1)
            = (u+1)(F)_u/(M-1)_u.

If M>=2F+1 it is <=(u+1)/2^u<=1. If M>=2F and F>=2, the first factor of the falling-product ratio is at most 2/3 and each subsequent factor at most 1/2. For u>=2 this still gives D(M,u)<=1, and for u>=1 it gives D(M,u)<=2. For u=1 the exact ratio is 2F/(M-1).

Whenever two groups of total M both have at least u events, their binomial separation is at least binom(M,u) (u<=M/2). This turns either parity factorial count, ignoring inherited-singleton denominators, into B(M,u) times (M-1)! when u is k or l. The shifted D(M,u) applies when both groups have at least u+1 events.

### 3.2 A useful even-group escape

Suppose T=h+1>=2F, k,l>=1 and g_0<k. In all cases below where we use this escape, z<=v+1. From F<=A+S_1 and S_1<=v+1-S_3,

    g_0=A+S_0+l >= k+2l-S_2-1+S_3.

Therefore S_2>=k-g_0+2l-1+S_3>=2. Also g_0>=l+1 since A>=1. Since g_0<k<=F-1, we have binom(T,g_0)>=binom(T,l+1). Use the even bound E, binom(F,k)=binom(F,l), and S_2!>=2:

    E/(T-1)! <= T binom(F,l)/(2 binom(T,l+1))
              = D(T,l)/2 <= 1.

This avoids assuming that an arbitrarily uneven group has a large enough binomial separation without paying for the corresponding inherited singleton chain.

### 3.3 Balanced parity totals: v=z

Here T=U=h+1>=13. Moreover T=A+F+R+C+v>=2F+R+C+S_3>=2F.

If k=0 or l=0 the orientation choice costs one. In the first case with F>0 both odd groups are nonempty (g_3>=l=F, g_1>=A), and in the second case with F>0 both even groups are nonempty. If F=0, reaching e>=2 implies R+C>=1, so both even groups are nonempty. In each case a!b!<=(a+b-1)! proves the desired bound.

Assume k,l>=1. For F>=3 and l>=k use the odd groups, both of size at least l, and B(T,l)<=1. For k>l, the even groups have size at least k unless g_0<k, covered by the escape in 3.2. Otherwise use B(T,k)<=1.

It remains F=2,k=l=1. Here g_0>=2. If g_2>=2, the even bound gives E/(T-1)!<=2T/binom(T,2)=4/(T-1)<=1. Otherwise g_2=1, implying R=C=S_2=0 and hence e=2,S_3=0. Balance implies S_0=S_1. If S_0>=2 the even singleton denominator S_0! pays the two orientation choices and E<=(T-1)!. If S_0=S_1<=1, choose which of the two flex labels remains unlowered (two choices). The odd group of 3s has one event and that of 1s has T-1 events. The unlowered flex's value-1 close must precede its predecessor's value-1 event, as proved in Section 2; whether the predecessor is a double or the sole possible height-one singleton, this is a genuine two-label order restriction. It halves the number of ordered permutations in that group. Thus N<=2*(T-1)!/2=(T-1)!. This resolves the one infinite exceptional family without any numerical cutoff.

### 3.4 Odd group smaller: e=3, v=z+1

Now U=h+1>=2F+R+C+S_3>=2F+1. Because C>=1 and A>=1, both odd groups are nonempty; when k or l is zero their factorial product suffices. Otherwise g_3>=l+1 and g_1>=F+k>=l+2. The odd skeleton bound gives

    O/(U-1)! <= U binom(F,l)/binom(U,l+1)
              = D(U,l) <= 1.

### 3.5 Even group smaller: e=3, z=v+1

Here T=h+1>=2F+R+C+S_3-1>=2F. Both even groups are nonempty since A,C>=1, so k=0 or l=0 again suffice. Assume k,l>=1. If k>l, then F>=3 and either g_0<k (Section 3.2), or both even groups have size >=k and B(T,k)<=1. If k<=l, both groups have size >=k+1, since g_2>=k+1 and g_0>=l+1. Thus E/(T-1)!<=D(T,k)<=1 except possibly k=1 and T=2F.

In this last case F>=7 because T>=13 is even. The larger odd group total U=2F+1, g_3>=F (l=F-1, C>=1) and g_1>=F+1. Therefore

    O/(T-1)! <= (2F+1) 2F F / binom(2F+1,F).

At F=7 the bound is 1470/6435<1. The ratio of this expression at F+1 to that at F is (F+1)^2(F+2)/((2F+1)2F^2)<=1 for F>=3: (F+1)/F<=4/3 and (F+2)/(2F+1)<=1 suffice. Hence it remains <=1 for all F>=7.

These cases exhaust all remaining parity totals, proving the all-state bounded-three theorem. Together with A14, any minimal counterexample to the global conjecture must now have even occupancy p>=24 and at least one displacement >=4, irrespective of how many inherited singletons it contains. The theorem is sharp as a uniform bound, since the established binary independent-pair examples attain it.

### 3.6 An alternative useful pure-block decoder

For pure initial states with R=C=0 and e=2, suppress idle zeros, append the two tail zeros, and split at carry-zero boundaries. Blocks are exactly 20 and 2200: every height-two ascent must immediately follow the height-one two. There are F long blocks and s=A-F short blocks. Each long block has exactly one large event. When its upper label opens first (d=2), the local word is (2,1,1,0) with the upper close before the lower opening. When the lower opens first (d=3), its word is (3,0,1,0) or (3,1,0,0). Thus with k long blocks using d=2,

    N <= F! (F+k+s)! / 2^k.

Choose the assignments of long blocks to the F fixed large-event positions in at most F! ways. Among the F+k+s positions of value 1, assign the two distinct events of each d=2 block in their forced order, and assign the single d=1 event of each d=3 or short block. The remaining zero deletions are unique given the current stack. This decoder retains explicit common-word constraints rather than discarding orientations. It gives the sharp required factorial bound for the two-long-block mixed case directly; it may be useful for the next cap, four.

## 4. Verification and limits

- [Lean local trace and factorial lemmas](../sims/ShortDisplacement79.lean), Lean 4.36.0-rc2: eight named axiom reports, all standard only (propext, Quot.sound, Classical.choice). They cover the exact short-trace classification, distance/high-cell/off-start consequences, and elementary factorial grouping. Six further standard-only reports in [ShortDisplacementScalar79.lean](../sims/ShortDisplacementScalar79.lean) check the falling-product and shifted comparison inequalities, the large balanced bound, and the central-ratio monotonicity. The reverse-state and combinatorial skeleton bridges are analytic above; no end-to-end Lean claim.
- [Exact diagnostic](../sims/check_short79.py), run with 9: 6,765 fully occupied entry states with initial maximum carry <=3; 515,527 bounded histories, 276,422 distinct state/word pairs, 55,752 bounded-two pairs, 13,575 pure pairs, all all-state factorial tests passed. Checks per-label classifications, matching predecessor identity and both general bounds on every qualifying history/fiber. [Scalar diagnostic](../sims/param_full79.py) also checks the explicit orientation upper bounds in seeded parameter families through F=40 and the exceptional two-flex chain (141 targeted cases requiring the precedence refinement). The computations are not substitutes for the analytic proof.
- No new original-problem count. Independent review and external novelty assessment pending. Remaining task: exploit the mixed skeleton, precedence chains and common-word synchronization for displacements >=4. The unrestricted even-occupancy maximum remains open.
