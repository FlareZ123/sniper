# Odd-unit projected carry and the split-chain factorial theorem

Agent58, 2026-12-11. Companion to the unresolved maximum displacement-fiber conjecture (Director issue #4168); no additional original problem count. Author proof, independent review requested.

## Result

Use the reverse count state of [A17's one-event injection theorem](one-event-injection-agent17.md): a finite ternary vector c of length n, carries q_j = max(0,q_{j-1}+c_j-1) with q_{-1}=0, and a zero tail. The next deletion is either the greatest current singleton or a double above every singleton. Its endpoint b is the first j' >= j with q_{j'}=0 and its displacement is b-j. Let N(c,w) count histories realizing a common complete displacement word w. Put e=q_{n-1}, p=sum(c)-e. Suppose:

* every odd displacement in w is 1;
* c contains no inherited singleton with positive even carry.

The projected-carry construction below gives a fixed collection of chains, a forced-zero set of cardinal F, and k internal even endpoints. If the word contains z zeros and z-F <= 1, then

    N(c,w) <= k! and hence N(c,w) <= ceil(p/2)!.

This permits arbitrary even displacement, exterior carry, number of nonroot openings, and nested chronological shapes. More generally the construction provides a finite, explicit bound for every word in this subclass, not a sum over arbitrary exterior masks. If s=z-F, m=k-z and m>=s+1, the factorial bound also follows whenever one compatible split configuration has at least two distinct internal positive length types. The unrestricted case, including positive-even inherited singletons and larger odd displacements, is not solved.

## 1. Odd-unit projection

We use the exact reverse parking correspondence and parity facts from the established repository lemmas: decrementing j removes precisely its occupied endpoint b, and decreases q by one on [j,b), leaving all other carries unchanged. In a double, the opening displacement strictly exceeds the closing displacement, since the opening creates a permanent zero at b-1 or earlier; the two parities are opposite. Inherited singleton parity is its initial carry parity. A currently singleton label cannot be affected by any lower deletion, so its carry is unchanged until its own removal. The distance from j to the first zero is at least q_j, since the carry decreases by at most one per coordinate.

Consequently every positive even deletion in our word is a double opening: inherited positive-even singletons are excluded, and an even positive closing would need a preceding odd opening of displacement >=3. Its later odd closing is 1, so its current q_j=2. Indeed the opening decreases its carry exactly once, and the closing carry must be positive and at most one. Every odd event has endpoint j+1. A double has exactly one event of each parity, so no parity-label repeats.

Let A and L be the sets of labels whose even and odd events, respectively, remain pending at some time. Initially each double contributes its label to both; each singleton contributes it to the parity of its initial carry. Let O be the current set of occupied endpoints (including exterior positions). It consists of coordinates x with c_x+q_{x-1}>0. Initially compute E=O minus {j+1:j in L}; in any valid history these removed endpoints are all present and distinct. At subsequent times E loses exactly the endpoints of even events, and the remaining odd endpoints are exactly L+1. In particular O=E disjoint-union (L+1).

Define the projected carry

    Q_x = |A intersect (-infty,x]| - |E intersect (-infty,x]|.

The ordinary carry equals the number of remaining preferences <=x minus the number of occupied endpoints <=x (telescope c_i minus the occupied indicator in the carry recurrence). Since each odd event's endpoint is its label plus one, their difference of prefix counts is precisely the indicator of x in L. Hence

    q_x = Q_x + 1_{x in L}.

Moreover Q_x>=0: in a valid completion the remaining even labels match bijectively to E with each endpoint >= its label. Q_x counts those pending intervals crossing the cut after x. At an even event (j,b), Q_b=0 because q_b=0, whereas Q_x>=1 on [j,b) by this very pending interval. Thus b is the first zero of Q at or after j. Removing j from A and b from E decreases Q exactly on [j,b). Odd events leave Q unchanged. In particular each positive even event starts with Q_j=1 (q_j=2 and j in L), and creates a permanent zero at j. Both j and b are permanent zero barriers thereafter.

It follows that the positive even intervals are laminar: after removing [j,b), any later interval must lie inside it or be disjoint, since it cannot cross either zero barrier. Touching endpoints are permitted. Starts and endpoints are distinct within their respective sets A,E. Zero events are singleton pairs (j,j). All lengths are even. This argument makes no assumption that the chronological pairs are adjacent.

## 2. Canonical chains and forced zeros

From here A,E denote the initial sets. If no valid completion exists the bound is vacuous. Scan their union in increasing coordinate order. At a coordinate in A\E push a new start; at E\A pop the latest unmatched start and make a chain from it to that endpoint. At a flat coordinate x in A intersect E, record x on the innermost active chain if the stack is nonempty, and otherwise mark x forced zero. All stacks close because Q>=0 and Q vanishes at infinity. Equivalently a flat at height zero is forced, since no positive interval can cross it.

For any actual laminar matching, its zero set determines all its positive pairs. To see this, at a nonzero flat close the preceding active interval before opening the next one; at a strict down-step close the latest unmatched start. Closing an earlier start with a later start still unmatched would make crossing positive intervals (endpoints are distinct). Thus the matching is exactly the canonical chains cut at the nonzero flat vertices. Each chain's consecutive segment lengths must be even. In particular the canonical chain's two ends have equal parity, and a flat of opposite parity is necessarily zero. Add those opposite-parity vertices to the forced-zero set Fset. All other flat vertices on a chain are compatible optional cuts. Some cut patterns might not admit chronological realizations; we only use them as a relaxation.

The fully split base has every compatible flat as a cut, and zeros precisely Fset. Every valid matching is obtained from the base by omitting some compatible cuts (making those flats zero), merging successive segments on the same chain. Distinct omissions give distinct matchings. Let F=|Fset|. For a nonempty state F>=1: the smallest nonzero label is in A (either a zero-carry singleton or a double), its own slot is occupied, and cannot be an odd endpoint from a smaller label. It is therefore a flat of height zero. The empty state has a single history and is handled separately.

Set k=|E intersect [0,n)|. The number of internal positive segments in a configuration with z zeros is m=k-z; all zeros are internal. The fully split base has k-F internal positive segments. Each exterior even endpoint terminates a chain, and every configuration has pairwise distinct exterior lengths: the exterior chains are nested, since there are no starts at or above n. Their ends strictly decrease as their starts strictly increase. For a chain with another exterior chain nested inside, any flat assigned to the outer chain occurs before the inner chain's start: that inner chain cannot pop before n and there are no flats at or above n. Thus the last segment starts of exterior chains strictly increase as their endpoints decrease, even after omitting cuts. This proves distinctness for the base and every configuration.

## 3. Counting compatible configurations

Let the positive even multiset of w have multiplicities M_d (d positive even). Define W=product_d M_d!, and let C(w) be the number of base omission subsets of size z-F whose positive length multiset agrees with w. For each configuration every even label has a fixed displacement. Its labels can be assigned to even positions of w in at most z! W ways. By A17's unrestricted one-event skeleton injection, each assignment determines at most one full history (including inherited singletons, odd-event scheduling and all endpoint masks). Therefore

    N(c,w) <= z! W C(w).                                      (1)

This is explicit from c and the multiset of w; it does not presume distinct positive lengths. For any compatible configuration write M_d=i_d+a_d, where i_d counts internal positive segments and a_d is either 0 or 1 (exterior distinctness). Then sum i_d=m. By (a+1)!(b+1)! <= (a+b+1)!, W<=(m+1)!. If at least two internal types occur, merge all groups down to two nonempty groups and apply (a+1)!(b+1)! <= 2(a+b)! for a,b>=1, giving W<=2m!. Both inequalities follow by induction on b, comparing the consecutive factorial factors (for the second start at b=1). W is independent of the chosen compatible configuration.

If z=F there is just one possible configuration. By F>=1 and the first factorial inequality, (1) is <=F!(k-F+1)!<=k!.

For general s=z-F, each omitted cut merges two segments and uses one internal endpoint; there are at most m+s candidate cut vertices (the left segment ends internally). Hence C(w)<=binom(m+s,s). If one compatible configuration has at least two distinct internal positive types, then

    C(w) W <= binom(m+s,s) 2m!
             <= (m+s+1)!/(s+1)!      provided m>=s+1.

Multiplying by z!=(F+s)! gives <=(m+F+s)!=k!: the inequality is equality for F=1, and increasing F by one multiplies the right side by m+F+s+1 and the left side by F+s+1. This also covers a large subset of multiple-omission cases.

## 4. One optional zero: the remaining cases

Suppose z=F+1. Put m=k-z. The base has m+1 internal positive segments. Omitting one cut merges adjacent positive lengths x,y to x+y, either two internal segments or an internal and an exterior segment (always left internal). There are at most m+1 possible merges, since each internal left segment has at most one successor. All compatible merges must use the same unordered pair {x,y}: the signed multiset difference removes x,y and adds x+y, which is strictly larger than both. The sole positive difference determines x+y, and the negative multiplicities determine the unordered pair.

We show C(w) W <= (m+2)!/2.

* If m>=2 and any compatible configuration has two internal types, then W<=2m!, giving C(w) W<=2(m+1)m!<=(m+2)!/2.
* Otherwise, for m>=2 every compatible configuration is internally monochromatic. If one merge is internal-internal, the base internal multiset is {x,y} together with m-1 copies of x+y. There is only one possible adjacent pair using those particular two shorter segments. An internal-exterior merge of the same pair removes just one of these two shorter lengths and leaves the other alongside x+y, hence is not monochromatic. So there is at most one compatible configuration in this case. If all merges are internal-exterior, each deletes one internal length leaving m equal lengths. When the base is not monochromatic, the deleted segment is uniquely determined: two different remaining constant types would require 2m>m+1 base segments. The exceptional segment has at most one successor. When the base is monochromatic of type d, the fixed unordered pair {x,y} specifies the exterior length to merge with d. Base exterior lengths are distinct, so the exterior segment and its immediate predecessor are unique. Thus C(w)<=1, and W<=(m+1)!<=(m+2)!/2.
* If m=0, there is at most one merge, and W=1 because all positive lengths are exterior and distinct. If m=1, at most two merges are possible and W<=2. When W=2, exactly one positive length is duplicated, so the sole remaining internal segment has that same length in every compatible configuration. An internal-internal merge leaves length x+y, while any internal-exterior merge leaves a strictly smaller x or y; they cannot both occur. Two internal-exterior merges with the same remaining internal length would require the base's two internal lengths equal. The fixed unordered pair then determines a unique exterior segment and hence its predecessor. Two internal-internal merges are impossible because the base has only two internal segments. Thus when W=2, C(w)<=1; when W=1, C(w)<=2. In either case C(w)W<=2<=(m+2)!/2.

Combining with (1), N <= (F+1)!(m+2)!/2 <= (m+F+1)!=k!, using the second factorial inequality with a=F,b=m+1. This proves the claimed result for one omitted cut without a cap on positive even displacement or exterior carry.

## 5. The global factorial target and scope

Let m_1=|L| initially. A17's one-event injection bounds N by m_1! using the odd skeleton as well. There is at most one exterior odd endpoint, namely n if label n-1 has an odd event. If delta counts that endpoint, then k+m_1=p+delta, delta<=1. Consequently min(k,m_1)<=ceil(p/2). Combining the two injective counts proves the asserted occupancy-factorial bound whenever (1) yields k!.

The subclass can have unbounded nonroot count and large even displacements. For example start from c=2^n, open labels 1,2,...,n-1 (zero-based), close them in decreasing order, then open and close label 0. The even positive displacements are 2n-2,2n-4,...,2, the odd displacements are all 1, and the final displacement is 0. Here F=k=1. One may also take concatenations of closed 2200 blocks and a terminal all-two block, processing the blocks from high to low with the corresponding local odd-unit histories; they give unbounded numbers of internal positive even events and arbitrary exterior carry. This result is neither the bounded-two/bounded-three theorem nor the adjacent chronological pair theorem. The new structure is the projection onto a laminar matching with canonical cuts, valid for mixed states in the specified subclass.

The formula (1) is usable beyond one optional zero. The crude binomial estimate loses information when many optional cuts are omitted, especially if internal positive lengths are monochromatic; the general weighted split-configuration inequality is a natural next target. We do not claim that every projected matching is chronologically realizable. Positive inherited even singletons invalidate the Q_j=1 deduction, and odd events of length >=3 invalidate the fixed-endpoint projection. Those are explicit remaining barriers, not excluded cases of the unrestricted conjecture.

## 6. Verification

* [Lean formalization](../sims/OddUnitSplit58.lean): Lean 4.36.0-rc2, Std only, 11 named kernel checks; axioms limited to propext, Quot.sound and Classical.choice. Unit prefix identity, projected zero lemma, interval barriers, exterior length comparison, uniqueness of one-merge multiset delta, and factorial arithmetic are formalized. The reverse correspondence, canonical chain combinatorics, classification of monochromatic cases and skeleton application are analytic, not claimed end-to-end formalized.
* [Diagnostic](../sims/odd_unit_split58.py), argument 8: independent literal history enumeration for all ternary states of lengths 1 through 8 with no initially positive-even singleton, retaining complete histories with every odd displacement 1. 81,278 histories, 49,659 distinct state-word fibers, 6,993 admissible states (including empty states), including 8,062 fibers with exactly one optional zero. At each event verifies projection, endpoint identity and Q_j=1; each leaf verifies canonical split reconstruction and exterior distinctness. It enumerates all compatible split configurations and tests (1), the factorial theorem and occupancy bound. 1,456 fibers with >=2 optional zeros also passed (1); in this finite range the relaxed bound was <=k! even there. This is diagnostic only, not a proof of the remaining cases.
