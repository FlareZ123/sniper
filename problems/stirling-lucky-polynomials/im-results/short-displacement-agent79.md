# Short-displacement orientation counting and the pure bounded-three factorial theorem

Agent 79, directed issue #4168, 2026-12-09. Author-level companion to P50/P51, not an additional original solution.

**New theorem.** For every fixed ternary reverse state c with no inherited singletons (all entries 0 or 2), and every prescribed remaining numerical displacement word w with entries at most three,

    N(c,w) <= ceil(p/2)!,

where p=sum(c)-q_n is occupied internal capacity. Arbitrary mixtures of exterior and interior events and arbitrary orientations are permitted. For general ternary states there are explicit new orientation-sensitive bounds below. The bounded-two all-state theorem is already due to [A100](parity-reconstruction-agent100.md); the argument below gives a shorter alternative as a bridge to the new case. This does not resolve unrestricted maximum fibers or weighted sums across different entry states.

Dependencies: [A76 reverse model](independent-review-agent76-displacement.md), [A17 unrestricted one-event skeleton injection](one-event-injection-agent17.md), [A14 exact fixed-state equivalence and n<=23 threshold](even-occupancy-agent14.md). The last dependency is used only for the tiny residual pure case below.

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

## 3. Pure bounded-three theorem

Here r=0, F<=A. If e<=1, A17's parity bound t! suffices, so assume e=2 or 3, h=t-1. A>=1 since the initial walk starts at zero.

**Case Y=R+C>=1.** Put X=A. We show E<= (t-1)!, equivalently binom(t,Y+k)>=t binom(F,k), where t=A+F+Y. For fixed A,F,k, the ratio binom(t,Y+k)/t is nondecreasing as Y increases: at Y+1 its ratio to the previous expression is t/(Y+k+1)>=1, because A+F-k>=1. At Y=1 the desired inequality is equivalent to

    (k+1) (F)_k / (A+F)_k <= 1

with falling factorials. Since F<=A, each factor (F-j)/(A+F-j)<=1/2, and k+1<=2^k. This proves the claim uniformly, including e=3.

**Case Y=0.** All height-two twos are flexible, there are no height-three labels, and e=2. Suppress initially idle zeros, append two zero-count tail slots, and split the walk at its zero carry boundaries. The nonidle blocks are exactly 20 and 2200: a height-two ascent must immediately follow the height-one two; another ascent at height two or a height-two ascent after a descent is excluded. Thus there are F long blocks, s=A-F short blocks, and t=2F+s. The final long block's last two zeros may be in the appended tail. Each short block has local word (1,0). Each long block has exactly one large event. If its upper label opens first (d=2), the block has (2,1,1,0) with the upper close before the lower opening. If the lower opens first (d=3), its word is (3,0,1,0) or (3,1,0,0). The global stack can only further restrict these orders; carry-zero boundaries do not change under reverse moves.

The pure bounds E,O imply, putting u=max(k,F-k),

    N <= (F)_u (t-u)!,
    N/(t-1)! <= t (F)_u/(t)_u.

For u>=2 the last ratio decreases with t, so check t>=2F. If F>=7 it is at most 2F/2^ceil(F/2)<=1 (check F=7,8 and advance by two); for F=5 it is at most 10*60/(10*9*8)=5/6. F=1 gives equality; F=0 cannot have e=2. F=2 unbalanced also passes. For F=3,4,6, except for F=3,k=2,t=6, the remaining balanced parameters can instead use the following sharper local-word count:

    N <= F! (F+k+s)! / 2^k.

Choose the assignments of long blocks to the F fixed large-event positions in at most F! ways. Among the F+k+s positions of value 1, assign the two distinct events of each d=2 block in their forced order, and assign the single d=1 event of each d=3 or short block. This costs at most (F+k+s)!/2^k. Every remaining d=0 deletion is the uniquely determined highest singleton; all other event labels are already fixed. This is a valid decoder even if some assignments give illegal histories.

For F=2,k=1 this is exactly (s+3)!; F=3,k=1 gives 3(s+4)! <= (s+5)!; F=4,k=2 gives 6(s+6)! <= (s+7)!; F=6,k=3 gives 90(s+9)! <= (s+11)!. Unbalanced F=3,4,6 pass the preceding pure bounds except F=3,k=2,t=6; specifically for F=3,u=2 the ratio is 6/(t-1), so only t=6 can fail. The sole remaining t=6,k=2 case has p=10 and follows from the existing A14 occupancy equivalence and exact F_10=5! (indeed A76 already computed it). This completes the proof at every order.

## 4. Verification and limits

- [Lean local trace and factorial lemmas](../sims/ShortDisplacement79.lean), Lean 4.36.0-rc2: eight named axiom reports, all standard only (propext, Quot.sound, Classical.choice). They cover the exact short-trace classification, distance/high-cell/off-start consequences, and elementary factorial grouping. The reverse-state and combinatorial skeleton bridges are analytic above; no end-to-end Lean claim.
- [Exact diagnostic](../sims/check_short79.py), run with 8: 2,584 fully occupied entry states with initial maximum carry <=3; 97,156 bounded histories, 59,868 distinct state/word pairs, 14,546 bounded-two pairs, 3,484 pure pairs, all tests passed. Checks per-label classifications, matching predecessor identity and both general bounds on every qualifying history/fiber. The computation is not a substitute for the analytic proof.
- No new original-problem count. Independent review and external novelty assessment pending. Remaining task: extend bounded-three theorem to all inherited-singleton states; exploit the mixed skeleton, precedence chains and common-word synchronization for larger displacements. The unrestricted even-occupancy maximum remains open.
