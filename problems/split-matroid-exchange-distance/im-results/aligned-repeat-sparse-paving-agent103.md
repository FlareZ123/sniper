# Sharp sparse-paving diameter with arbitrary aligned repeated labels

**A103, 2026-12-10, #4120.** Author-level theorem; independent review and external priority pending. Extends the [all-rank disjoint sparse-paving theorem](all-rank-disjoint-sparse-paving-agent103.md) (blob b50a34981e090c18ae7ac8734568d816e14e161d). It permits arbitrarily many repeated labels and arbitrary multiplicities, provided every repeated actual label occupies exactly the same set of row indices in the two endpoints. It does not assume disjoint fixed cores. Misaligned repeated labels remain outside the conclusion.

## Statement

Let M be a rank-r sparse paving matroid, X,Y compatible ordered k-tuples of bases. Assume every actual label having multiplicity >1 in the common multiset has the same source and target row-index set. Write W=sum_i |X_i \ Y_i|. Then
\[
d(X,Y)\le\min\{W,r(k-1)\}.
\]
The sharp universal bound r(k−1) is attained in the disjoint uniform subclass. The proof below treats r>=4; the W bound itself works for r>=2. For rank three the known [A32 two-repeat theorem](two-repeat-sharp-agent32.md) gives the sharp bound when W>3(k−1) (there are then at most two repeated memberships); the general W result closes the other cases. At rank two, if there is any repeated label, W<=2(k−1); otherwise use the general rank-two theorem or the disjoint case. Rank one is permutation sorting of the unique moving labels, with aligned repeated labels fixed.

As usual, two distinct forbidden r-sets of a sparse paving matroid intersect in at most r−2 elements. Call a label *unique* when its actual multiplicity in the active tuple is one. All wrong and missing labels are unique under the assumption. Temporary exchanges of fixed labels are permitted provided they return to their original memberships at the endpoint of the local operation.

## 1. Feasible cycle extraction

We first extend A32's aligned-repeat W argument at rank three to arbitrary rank with an elementary all-rank local proof. In a row with discrepancy d_i, the forbidden pairs (wrong x, missing y) in the insertion matrix form a matching: holding x or y fixed gives candidate forbidden sets sharing r−1. For d_i>=2, the complement of this matching admits a perfect matching (extend the partial matching to a permutation and use a cyclic shift); for d_i=1 the target replacement is legal. The chosen bijections give a balanced directed label graph on the unique wrong labels. In the full graph of all legal replacements x→y, choose a shortest directed cycle. Its distinct labels can be written a_0,...,a_(s−1), with row R_p replacing a_p by a_(p−1), indices modulo s. Adjacent slots cannot belong to the same physical row (the incoming label is missing there).

If a row occurred at least three times, a fixed outgoing slot would have two alternative incoming labels from its other slots. Both crossed arcs would have to be forbidden, since either closes a strictly shorter directed cycle. This contradicts the forbidden-matching property. If a row occurs twice, both crossed arcs are forbidden. Writing C for its retained r−2 core, a,b for its old labels, x,y for its assigned incoming labels respectively, the crossed nonbases are C+b+y and C+a+x. The double target C+x+y is legal since it shares r−1 with a distinct forbidden set. The two single changes are legal by the chosen cycle. Thus every subset of the row replacements is feasible, and every row has at most two slots.

The following routing lemma is stated for any subset-feasible cycle with globally unique moving labels, not just shortest cycles. This is necessary because splitting a cycle may give a nonshortest child.

## 2. A unique-label subset-feasible cycle of length s costs at most s swaps

The invariant is that all moving labels are distinct, each occurs just in its designated outgoing slot, and all subsets of the designated replacements in each row are legal. Fixed cores may share arbitrary actual labels, including other labels that will move in later cycles. The cases s=1 and s=2 cost zero and one, respectively.

If a doubled row has at least one legal crossed replacement, cross the assignments at its two slots. This splits the cyclic label permutation into two proper cycles without a physical exchange. Execute first the child using the legal crossed insertion; the second then makes that row its original double target. At other doubled rows either both slots stay in one child, or each child uses one original legal subset, so the subset invariant holds in both children in this order. The children have disjoint moving label sets and lengths summing to s. Induction gives total <=s.

Otherwise every doubled row has both crossed replacements forbidden. Say a slot safely accepts a moving label z if the row can have z in that slot both before and after the other slot's original change (if there is another slot). At a singleton row the fixed core rejects at most one moving label. At a doubled row, for the slot whose old label is a and desired label x, the other slot has old b and desired y; the crossed nonbasis C+b+y implies that both C+b+z and C+y+z are legal exactly when z is a moving label distinct from b,y. Indeed a different such z shares r−1 with that forbidden set, whereas b or y causes a duplicate in one state. No moving label belongs to the fixed core, by global uniqueness. Safe acceptance holds for the slot's own and its desired labels.

A pair cut at p,q is possible if each slot safely accepts the other's current label. It cannot be two slots of the same row, since each rejects the other's old label. Physically swap a_p,a_q; the remaining task splits into the intervals p+1,...,q and q+1,...,p (cyclic). The changed outgoing labels at q,p are now a_p,a_q respectively. Each child has the subset invariant even if the other child is executed first: at either changed outgoing slot the safe test checks both states of the other slot of its row, and after the slot gets its desired label the row is an original feasible subset state. Other rows retain the original invariant. The child moving labels remain globally unique and disjoint between the two intervals.

If an adjacent cut is possible, its residual lengths are 1 and s−1, so it costs at most 1+0+(s−1)=s by induction. Suppose no adjacent cut. Since slot p+1 safely accepts a_p as its desired label, slot p must reject a_(p+1). If it is doubled with q, its only rejected moving indices are q and q−1. The equality q=p+1 is excluded by adjacency, so q=p+2 mod s. Applying the same argument at q forces p=q+2 mod s. Thus s divides 4. For s>=5 there are no doubled rows; every singleton rejects exactly its next moving label. A distance-two cut p,p+2 is now possible in both directions. Its residual lengths are 2 and s−2, and the total cost is at most 1+1+(s−2)=s. For s=4 with all singleton rows the same distance-two cut works.

It remains to treat s=3 and s=4 with no adjacent cut (and no crossed split). Here explicit buffers handle all overlap of fixed cores.

### Three-cycle

All rows are singleton. Write their current sets C_0+a, C_1+b, C_2+c and targets C_0+c, C_1+a, C_2+b. The absence of adjacent cuts forces the forbidden sets C_0+b, C_1+c, C_2+a. The cores have size r−1; a,b,c occur in none of them. In particular C_0 != C_2, since otherwise C_2+a would equal a known basis.

Choose d in C_0 \ C_2 such that C_0-d+a+c is legal. If the difference has at least two elements, at most one is excluded by sparse stability (candidate sets share r−1). If the difference is a singleton d, then C_0-d=C_0∩C_2, and C_0-d+a+c shares r−1 with the distinct forbidden set C_2+a, so is legal. Thus such d always exists. Swap d in row0 for c in row2, then a in row0 for b in row1, then b in row0 for d in row2. Row2's intermediate C_2+d is legal by C_2+a; row0's second intermediate C_0-d+b+c is legal by C_0+b. The other sets are targets. All insertions are literal (d is absent from row2, all moving labels unique). This costs three and restores d exactly.

### Doubled four-cycle

Rotate the indices so the slots are R,S,R,T with outgoing labels a,y,b,x and prescribed moves R:a→x,b→y; S:y→a; T:x→b. S may equal T. R has fixed core I of size r−2, and its two forbidden crosses are I+b+y and I+a+x.

If S,T are distinct, S's safe rejection of the next label b forces the forbidden set C_S+b for its retained core C_S. We have I not contained in C_S: otherwise C_S+b and I+b+y would be distinct forbidden sets with intersection at least I+b, size r−1. Choose d in I \ C_S. If S=T, its fixed core J has size r−2 and both crosses are forbidden; in particular J+x+b is forbidden. I!=J by comparing I+b+y and J+x+b, so choose d in I\J. These arguments also show that a residual requiring an impossible choice of d (e.g. empty I) cannot occur.

Perform the exchanges
\[
(R:d,S:y),\quad (R:b,T:x),\quad (R:a,S:d).
\]
The two intermediate R sets I-d+a+b+y and I-d+a+x+y share r−1 with I+b+y and I+a+x respectively. If S,T differ, S's intermediate C_S+d is legal by C_S+b; T goes directly to its target. If S=T, its intermediate sets J+x+d and J+d+b are legal by J+x+b. All final sets are targets. Moving labels are unique, d is absent from S initially and absent from R until restored, so all exchanges are literal. The cost is three, even smaller than s.

This completes the induction. In every case fixed-core labels are restored at the child endpoints (including the explicit buffers). The proof does not assume disjoint fixed cores, or use a rank-three finite certificate.

## 3. Global W bound

Apply §1–2 successively to the current tuple and its fixed target. At each cycle endpoint its s unique moving memberships reach their correct rows, all other memberships unchanged. Thus W decreases exactly s, and repeated labels remain aligned. The total swap cost is at most the initial W. All steps are polynomial in k,r and the active ground-set size: row insertion tests and shortest directed cycles, checking crosses/pair cuts, and scanning buffers. There is no exhaustive global state search.

## 4. Closing the high-discrepancy regime

We prove the sharp diameter bound for r>=4 by induction on the number k of active rows. If W<=r(k−1), §3 finishes. Otherwise let A=rk−W be the number of already correct memberships, so A<r. Every repeated membership is correct by hypothesis. Thus the total R of memberships of nonunique labels is <=A<r. At most one row can have <=2 unique labels: two such rows contribute at least 2(r−2)>=r repeated memberships.

We can correct an appropriate partially correct row at cost <=r while leaving all repeated labels in their original memberships at the operation endpoint. The direct classification and the d+1 correction in the [disjoint theorem](all-rank-disjoint-sparse-paving-agent103.md) need only the following modifications for overlapping fixed cores:
* Every currently wrong/missing label is unique. The direct classification uses only variable-set conflicts within each physical row (the rank-seven coding deliberately discards cross-row constraints), and no unique moving token can duplicate a fixed label. The d>=3 greedy legal steps still exist and preserve all repeated memberships.
* For d=1 with receiving target legal but donor blocked, choose a third row P with >=3 unique labels. They need not be wrong: they are absent from both receiver and donor, so at most two choices are excluded by the two sparse-paving tests. The two-swap buffer argument goes through. It never moves a repeated label.
* For d=2, if a direct first swap exists, use the preceding one-slot argument as needed. If all four are blocked and the donors are distinct, the earlier three-swap construction uses only unique wrong/desired labels and is unchanged. For the common donor D construction choose e in D\{y1,y2} absent from the receiving row. Such an e exists: if not, D's retained r−2 core equals the receiver's retained core C, since the two wrong unique tokens of the receiver cannot be in D. But the forced receiving nonbasis C+x2+y1 and donor nonbasis D-y1+x2=C+x2+y2 would share r−1, contradiction. The same three swaps are literal and legal as before and restore e in D; if e is repeated it is only temporarily moved to a row not containing it.
The number of unique labels in each row is unchanged at the endpoints of these direct or buffer steps, even if a globally unique correct label is displaced from a third row. We need only preserve repeated alignments for induction.

For k>=4, any choice of distinguished row and one-slot donor leaves at least two candidate third rows, at least one with >=3 unique labels. Thus any noncorrect partially correct row of discrepancy d<r can be fixed in <=d+1<=r swaps by greedily reaching d=2 and using the preceding modifications. For k=3, if all rows have >=3 unique labels use the same argument. If there is a row with <=2 unique labels, choose that row as the distinguished one: it has discrepancy <=2 because all its nonunique labels are aligned, and both other rows have >=3 unique labels. If it is already correct remove it free. For k=2, the unique donor's final set is the other target. The d>=3 direct classification applies; d=1 is a direct legal exchange, d=2 either direct or the common-donor three-swap template above. These costs are <=r. One row is trivial.

Remove already correct rows freely. In the high-discrepancy regime, if no partially correct row exists then all active rows are fully wrong, and no repeated label exists within the active multiset. The all-rank disjoint theorem finishes. Otherwise fix a row as above at cost <=r and remove it. On the remaining active rows compatibility and the aligned-repeat hypothesis persist; if a previously nonunique label becomes unique after removal this only relaxes the hypothesis. By induction the residual cost is <=r(k−2). Hence the total is <=r(k−1). Together with §3 this proves the claimed minimum bound.

A useful gluing corollary: one can partition row indices into compatible subtuples, each of which has aligned repeated labels relative to its own multiset. Then the total is <=r(k−c), where c is the number of nonempty components, even if global repeated labels are misaligned across the full list (their occurrences in different compatible components do not interact). The uniform disjoint cyclic shift proves sharpness when c=1.

## 5. Formal and research scope

[Lean checks](../sims/AlignedSparsePaving103.lean) exact blob e249b3fde464ec37d8853f438e1b8f2034a4ca35: six named results, kernel PASS under Lean 4.36.0-rc2, only propext and Quot.sound. These verify the high-discrepancy/repeated-membership arithmetic, the at-most-one-low-unique-row deduction, residue obstruction for doubled cycles, and the three cost inequalities. The combinatorial extraction and buffer arguments above are analytic, not fully Lean formalized.

The W routing is an all-rank extension of the rank-three aligned theorem of A32 and uses a self-contained replacement for its rank-three small-cycle dependency. The new sharp high-discrepancy proof combines it with the A103 all-rank disjoint theorem, including its finite local certificates. No prior full all-rank aligned-repeat sharp claim is assumed. The literal original Bai–Zhang §6(i) is still open; arbitrary misaligned repeated labels, long hyperplanes, and the other split-matroid cases require further ideas. No original verified-count increment.
