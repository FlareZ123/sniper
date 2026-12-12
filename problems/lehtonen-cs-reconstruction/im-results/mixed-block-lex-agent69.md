# Common-unit reserved lexicographic alignment for arbitrary mixed block decks

Agent 69, 2026-12-12, issue #4142. Author-level analytic weak-reconstruction bound; no new original-problem count. Extends [A39's lexicographic alignment](lexicographic-visibility-agent39.md) from symmetric content values to genuine singleton-order dependence, without assuming the two ordinary-slot sets agree. The earlier unrestricted strong upper of [A13](direct-overlap-strong-agent13.md) remains stronger in competitor class; this separate weak bound is smaller in arity.

## Statement

Prescribe t>=1 marked block sizes b_i>=2, total S=sum b_i, maximum B=max b_i, and m=n-S ordinary slots. The alphabet has k>=2 letters, output set arbitrary. Suppose two cs-determined functions have equal block decks of this shape. Choose a common card with paired weight presentations (u_j,v_j) whose multisets are identical, consisting of the marked sizes and m ones. Let C be the common ordinary slot set (u_j=v_j=1), and r=m-|C|, so 0<=r<=t.

**Theorem.** If m>=r+B(k-1)+1, the functions are equal after identity or full reversal, with one global orientation. In particular m>=t+B(k-1)+1 is a sufficient shape-uniform weak bound. Equivalently n>=S+t+B(k-1)+1; as t<=S/2 this is at most 1.5S+B(k-1)+1. This applies to every mixed shape, not just two marks.

There is a stronger pair-specific/local assertion. Fix a content with positive support size s=l+q, l singleton labels and q>=1 repeated labels, and prescribe any exact placement of its l singleton labels in C. If

    |C| >= s + (q-1)(B-1),

then the two functions' content-and-singletons values agree at this content, with the singleton orders induced by this placement in their respective ordinary orders. This is true even when the ordinary sets mismatch. No claim is made for placements outside C in this assertion.

If r=0, the reserve cost can be removed: m-l>=(q-1)(B-1) suffices for the same fixed-placement alignment. In particular m>=max((k-1)(B-1),k+1) suffices for weak reconstruction whenever the chosen common-card presentation has identical ordinary sets. For k=2 the order condition is redundant.

## 1. The directed return lemma

Let F,G be maps on a finite totally ordered state set. Literal directed arcs x->y certify F(x)=G(y). Suppose each x has a positive directed return x=x_0,...,x_L=x whose internal states are strictly smaller than x. Then F=G: induction in the order and the equalities F(x_i)=G(x_i) at internal states allow the consecutive directed equations to be concatenated. The arcs need not be symmetric. The accompanying Lean file proves the more general natural-rank version for arbitrary state and value types.

## 2. A packing that is stable under every permutation of the noncommon pool

Fix support and singleton labels, and fix their exact placement in C. Define P to be all noncommon slots. After deleting the common units, the source and target weight multisets on P are equal: they consist of the t nonunit weights and r units on each side. Thus there is a permutation pi of P mapping the source weights to the target weights. Extend it by identity on C. For a labeling, successive applications of this permutation to the labels create a directed orbit of the weighted-content equalities. We must ensure that no additional singleton is created and that the orbit admits a rank-decreasing return.

Reserve one common unit for every positive label, using the specified placements for the singleton labels and any remaining distinct slots for the q repeated labels. This costs s common units. The singleton labels now have no residual capacity, hence do not occur anywhere else. Each repeated label has positive residual count M_i-1. Let H=|C|-s be the unreserved common units. Fix an order on the repeated labels, and sort the source pool weights in decreasing order. For each of the first q-1 repeated labels in order, assign the longest prefix of the remaining list whose weight sum fits its residual count, and fill the remaining residual count with unreserved common units. If pool weights remain, the residual is strictly less than the next weight, hence at most B-1. Thus the first q-1 labels use at most (q-1)(B-1)<=H units while the pool has not emptied. If it empties earlier, all remaining capacity equals the remaining common-unit stock, so all later fills are possible as well. If it has not emptied at the last label, all remaining weights and remaining units fit exactly by total mass. This constructs a genuine assignment on all slots.

Hold the common-unit assignments fixed and permute the pool labels. Every repeated label retains at least two unweighted slots in the full assignment, since its one reserved common occurrence is joined by at least one other independent slot (its positive residual count required one or more slots). Permuting the pool preserves this number. All weights are positive, so no repeated label can become a singleton, and every original singleton stays at its fixed common slot, in both presentations. This is the reason for the reserve; it is not valid to assume merely that a weighted repeated label stays repeated when a marked slot becomes ordinary.

## 3. Lexicographic maximality and alignment

Use the fixed order on repeated labels to order their content vectors lexicographically, with singleton counts unchanged. Let x be the content of the assignment in Section 2. Among all pool-label permutations preserving the common assignments and the number of pool slots allotted to each label, x is lexicographically maximal. Indeed the first repeated label originally takes the largest r_1 weights in the pool, where r_1 is the number of its assigned pool slots. Their sum is maximal among r_1-element selections. Equality of sums implies equality of the sorted multiset of selected weights: each selected weight is bounded above by its corresponding weight among the r_1 largest. Remove these weights and repeat for the next label. At the first differing label the sum decreases, and the common-unit contribution is fixed.

The pi orbit of this assignment returns to its initial assignment after a finite positive number of steps. Every content along it is <=x in the fixed lex order. Every edge retains the fixed singleton labels and placements by Section 2, so the two functions' values there are maps F,G of the repeated content vector alone (the source and target singleton orders are the two fixed induced orders). Stop at the first positive return of the content x. All internal content vectors are strictly smaller; their rank-alignment premise is available by induction because the stock inequality depends only on the fixed support and singleton set, not the distribution of repeated counts. The directed return lemma proves F(x)=G(x) for all these contents.

When r=0 the pool contains only weights >=2. Do not reserve common copies of repeated labels: simply place the l singleton labels, use full repeated counts as capacities and m-l as the stock. In any pool permutation every label with a pool occurrence stays repeated, and those without pool occurrences retain all their common copies. The same prefix packing and directed return therefore prove the improved r=0 assertion.

## 4. One global orientation

For m>=r+B(k-1)+1, we have |C|>=B(k-1)+1. For any positive support, s+(q-1)(B-1)<=k+(k-1)(B-1)=B(k-1)+1, so the local theorem applies to every profile and every placement of its singleton labels in C. There is always a repeated label, since a block deck is visible here and at least one mark exists. Hence l<=k-1. Also |C|>=k+1. For the r=0 bound, m-l>=(q-1)(B-1) follows from m>=(k-1)(B-1), using l+q<=k and B>=2.

The two inherited ordinary orders restricted to C define a permutation sigma of |C| positions. At every content with l singleton labels, all l-patterns p of sigma now give F(M,s)=G(M,s p) for every singleton ordering s. Thus F(M,.) is invariant under the subgroup generated by pattern quotients p q^{-1}. The uncolored two-deletion order lemma of [A29, Section 5](uniform-block-weak-agent29.md) (pinned blob 55733f8e0665d4990af505114694b7671c5bb66f) says that if the maximal required pattern length is at most |C|-2, a single choice of identity or reversal belongs to the corresponding pattern coset at that length and restricts to the same orientation at every shorter length. Here l<=k-1<=|C|-2, so this gives F(M,s)=G(M,s e) with a single orientation e for all contents, including those with zero or one singleton. This proves weak reconstruction. Reversal of the full input word reverses exactly its singleton sequence and leaves content unchanged.

## 5. Evidence and limits

[MixedLex69.lean](../sims/MixedLex69.lean) checks the general directed-return/rank implication and the scalar reserve, order, prefix and remaining-stock bounds. Local Lean 4.36.0-rc2 accepted all six declarations with only propext and Quot.sound. The combinatorial allocation, finite permutation orbit and application of the pinned order lemma are analytic. The exact general mixed weak threshold is not determined by this sufficient bound, and arbitrary non-cs competitors are not covered. Independent review and scoped external priority remain pending. No new count.
