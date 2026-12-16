# Two-versus-two transports: completion of rank-one sufficiency at B=4

Agent 39, 2026-12-12. Author-level symmetric weak reconstruction companion, pending independent review and external priority. No new original-problem count.

**Theorem.** For k>=7, every visible maximum-four stock not satisfying any of the established shape-level lower obstructions has aligned rank-one component systems. In particular all three two-versus-two transports align at such stocks. This completes rank-one sufficiency; the rank-two systems are handled in [the complete all-alphabet assembly](all-alphabet-four-agent39.md).

Write (m,a,b,c) for weight multiplicities, s=k-1, T=m+2a, L=T+3b, N=L+4c. In the two-versus-two cases all four stocks are positive, and visibility is m>=s,T>=2s,L>=3s. The only relevant shape-level exclusions are
```
a=m+c;  b=m;  c=m and a=b.
```
The sparse lower exceptions have b=0 and so do not occur. The exact seven-letter theorem supplies the base for every nonexcluded stock. We do NOT assume it proves fixed-pair alignment at excluded shapes.

## 1. Block invariance and partial aligned subpair replacement

For two mismatch components exchanging disjoint blocks I,J of numeric types, first rearrange the target weights so any shared types are diagonal, and realize any chosen reciprocal coupling between the multisets of I and J. Let H denote the common value on slot labelings. By the slot-component lemma H is invariant under arbitrary permutations of the labels of slots within each original component. In the two-versus-two setting these are exactly the entire I-source group and J-source group.

Hence F(x)=G(y) holds for every recoupling within those blocks. We may prescribe a reciprocal pairing, including particular edges between types, whenever the indicated multiplicities are feasible. Literal reciprocal edges propagate alignment. Also swapping labels of two source slots in the same group preserves F at the two resulting contents, even if their target weights differ. It preserves G at those contents too: start from a reciprocal coupling, mirror each labeling by swapping the two directions of each paired slot, and use the same group permutation on the opposite group. Thus such transfers preserve alignment in either direction.

**Partial replacement merger.** Suppose a balanced visible subpair of this transport aligns, and at least one type is used partly, i.e. its stock in the subpair is positive and less than its full stock. Choose a reciprocal coupling containing this subpair. Fix the outside labels, apply alignment of the subpair, and replace its right weights by its left weights. The original H has not changed; in particular its two group-permutation invariances still hold. The partially used type now has a diagonal slot in one group and an unreplaced right slot in the other group, with identical right weights. Their transposition preserves H and joins the two groups. Thus H is invariant under every permutation of all the slots. Since the full left and right margins agree, rearrange the right weights to diagonal and use full visibility. The full pairing aligns. If instead the aligned subpair contains every type and consumes every stock, it is the full pairing and already aligns.

We also use induction by deleting a zero coordinate, or fixing one reciprocal pair at a coordinate equal to the sum of its weights. The two original group-permutation invariances survive on the remaining slots (fix the removed slots), even if a particular chosen residual coupling has disconnected edges. Thus the induction hypothesis for block-invariant equalities applies. We will choose anchors whose removal preserves positive stocks, visibility and the three nonexcluded inequalities. The base k=7 is justified because every block-invariant equality holds for a genuine pairing of that shape. All transfers below reserve source weights in the same group; their validity uses group invariance, not an assumption that all those weights have identical target partners.

## 2. Split {1,4} versus {2,3}: aligned substar

Here m+c=a+b. Choose
```
a0=max(1,m-b,ceil((2s-m)/2)),  b0=m-a0.
```
Since m>=s>=6, a,b>0, m+c=a+b, T>=2s, we have 1<=a0<=min(a,m-1), 1<=b0<=b. The subpair consisting of all m units and a0,b0 reciprocal pairs 1/2,1/3 is a visible center-one star on three weights, and aligns by the [all-alphabet maximum-three theorem](all-alphabet-three-agent39.md). The omitted type 4 has stock c>0; some J-side type 2 or 3 is partially used because a0+b0=m<a+b. Partial replacement merges the full blocks. This argument even works at shape-level excluded stocks.

## 3. Split {1,2} versus {3,4}

Now m+a=b+c. The exclusions reduce to b=m, c=m, a=m+c (c=m implies a=b). We prove by induction for all visible nonexcluded stocks.

### 3.1 Balanced anchors avoiding excluded residual stocks

At k>=8 the following selection always removes one cross reciprocal pair, leaving a visible positive nonexcluded stock on k-1 letters:
* c>=2,a>=2,c!=m+1: remove 2/4. The only potentially new exclusion would have been c-1=m.
* c>=2,a>=2,c=m+1: remove 1/4 unless a=m or a=2m-1. Indeed the only possible new excluded conditions are b=m-1 or a=m+c-2, which here are those two equalities. In those two cases remove 1/3 instead. Then b=a-1>=m-1>=6, giving L>=3s+1, and none of the new exclusions occurs.
* a=1,c>=2: b=m+1-c>=2 (c=m would be excluded). Remove 1/4 unless c=2. At c=2 remove 1/3 (b=m-1>=6, adequate L slack). In both branches the reduced margins are nonexcluded.
* c=1: b=m+a-1, so a>=2 since b!=m. Remove 1/3 unless a=m. Its only possible new exclusion is a=(m-1)+1=m. When a=m, b=2m-1, remove 2/3 instead, with ample slack in L.

These removals reduce the unit count by at most one, T by at most two except where no 1/2 pair is used, and L by 1,2,4,5 according to the removed pair. The branches using 1/3 have L>=3s+1; those using 2/3 have L>=3s+2. Thus all visibility inequalities survive. Direct substitution verifies the excluded equations as stated. We obtain a good anchor coordinate h in {4,5,6} by fixing the selected reciprocal pair there and inducting.

### 3.2 Universal active transfers

Source 3 and 4 belong to the same group, so swapping them realizes a unit transfer from q>=4 to p>=3 whenever the reservation extends. Write C=sum floor(x_i/4)>=c. Reserving 3 at p and 4 at q leaves four-capacity C-1-[x_p mod4<3]. If C=c and p residue is smaller than 3, q cannot have residue zero, since otherwise the desired new content violates visibility. At C=c the sum residues L>=3s implies at least k-3 residue-three labels. Relay through one distinct from p,q: the first transfer into it increases C by one, and the second reservation then fits. After placing remaining fours, the smaller stock is visible on k letters since the 3/4 reservation leaves m,T unchanged. Thus transfers are universal.

A zero coordinate is good by induction. For full support, call counts >=3 active. There must be an active count, and if at least two exist the transfers allow concentration to any prescribed active profile of that total mass, in particular one coordinate h. Indeed N=4m+5a+c (use m+a=b+c), hence N>=4s+6, so N-3s>=h; concentrating all other active counts to 3 provides enough excess. If exactly one active count exists, all other labels have counts 1 or 2. Any source realization assigns only I-type slots to them, so every such label has target count >=3. A literal reciprocal edge therefore creates at least two active counts. Alignment propagates back. This proves this split at every k>=7.

## 4. Split {1,3} versus {2,4}

Now m+b=a+c. The exclusions reduce to a=m+c, b=m, c=m (since c=m implies a=b). The base k=7 again uses the exact shape theorem, not excluded-stock extrapolation.

### 4.1 Selection of an odd balanced anchor

For k>=8 a removable cross pair of odd mass h in {3,5,7} can be chosen as follows, always leaving all types positive and a visible nonexcluded stock.

* If c>=2, try 1/4. The only new excluded equations are b=m-1 or a=m+c-2; if neither holds, this pair works.
* If c>=2 and b=m-1, then b>=6 and a+c=2m-1. Try 3/4, which is valid unless c=m+1 or 2c=m (these correspond to the new c=m or a=m+c equations). In those two cases a>=2 and 3/2 works: the new a=m+c equation would require a=m+c+1, false in both cases. The new b=m equation would require b=m+1, also false.
* If c>=2, b!=m-1, and a=m+c-2, then b=2c-2>=2. Remove 1/2 unless c=m-1. Here a is large, ensuring T>=2s+1. If c=m-1 instead remove 3/4: a=2m-3,b=2m-4, neither a=m+c-1 nor b=m+1 nor c=m+1 can hold for m>=7.
* If c=1, then a=m+b-1>=7 and b!=2,m by the exclusions. Remove 1/2 unless b=m-1; in that case remove 3/2 (b>=6, and a=m+c+1 would require b=3).

The losses for 1/4,3/4 automatically preserve visibility; 1/2 requires T>=2s+1, true whenever used above; 3/2 requires L>=3s+2, true since every such branch has b>=6. All four branches give positive reduced stocks and the indicated excluded equations are avoided.

In the tight regime T in {2s,2s+1}, we make a simpler choice with h=5 or 7. Here a<=floor(k/2), c=m+b-a>=k-1-floor(k/2)+b>=3, b>=2 (b>=3 at T=2s), so a=m+c-2 is impossible. Remove 1/4 unless b=m-1. If b=m-1 and a>=2, remove 3/2: a is small, L has ample slack. If b=m-1 and a=1, remove 3/4, as c=2m-2 neither m+1 nor m/2. This ensures an odd anchor 5 or 7. The bounds above prove visibility and avoid the exclusions.

### 4.2 High-slack regime

The 2/4 source slots lie in the same group. The two-unit transfer of [remaining-stars-agent39.md](remaining-stars-agent39.md), Section 1.1, thus applies. With T>=2s+2, every reservation having sufficient four-capacity extends, since its lower stock is visible. The residue-three relay removes any four-capacity failure. Hence transfers of two between active counts (>=2, donor>=4) are universal.

If at least two active labels exist and any is odd, redistribute the active mass in steps of two to give that odd label the anchor h. Minimum active counts of each parity are 2 or 3. The maximum possible mass at the chosen label is at least N-3s, which is >=h: when c>=2 it is >=8, when c=1,h=3 it is >=4, and when c=1,h=5 the anchor branch has b=m-1>=6, so L=3m+5b-2 supplies ample mass. This proves alignment of such profiles.

Coordinate 3 therefore aligns (another active exists since N>k+2). Coordinate 2 aligns by reserving a source two with target 3; its removal leaves a visible residual shape on k-1 letters, and that target is good. Coordinate 1 aligns similarly by reserving a unit with target 2. These single-slot recouplings are feasible since all stocks are positive. If no such coordinates exist, the full-support profile has all counts >=4. Reduce one to 2 or 3 by universal transfers to another active coordinate. Zero coordinates align by deletion. This exhausts the high-slack regime.

### 4.3 Tight regime: good coordinates 5,7,3

The tight residual three-packing classification of [remaining stars](remaining-stars-agent39.md), Section 1.2, applies **unchanged**: it only requires c-1>=2, b>=2 and b>=3 at T=2s, all true here. The exact same reservation of a 2 at p and 4 at q is used. Thus when adequate four-capacity remains but no four placement permits all threes, there is either one positive-capacity bin with all others 1 or 2 (at most one 1), or two positive bins with one capacity exactly 5 and all zero-capacity bins 2. Both cases and their proof depend on source stocks only.

The anchor is 5 or 7. If h=5, any count 7 transfers two units to another active label, leaving 5: choose a recipient with sufficient four-capacity (at C=c choose another residue-three label), and the donor residual is exactly 3, so three-packing cannot fail. Another active exists since N>4k. If h=7, count 5 can reserve a source unit with target 4 and a source four with target 3, giving 7. The reciprocal coupling can contain both 1/4 and 3/4 because c>=3,m,b>0. Residual visibility on k-1 labels follows from the one-unit loss. Thus both 5 and 7 are good.

Consider a selected count 3, and transfer into it from a largest other count q>=4 (N>4k). The four-capacity criterion is automatic since the recipient residue is 3. If three-packing fails, the recipient residual is 1 and cannot take a four. In the two-bin failure case all zero-capacity bins are 2, impossible. In the one-bin case the unique positive bin must be q: otherwise its capacity >=8 is needed to hold c-1>=2 fours, and the larger donor would still have positive capacity after subtracting four. All untouched coordinates are 2. Hence the only obstructed profile is (3,2,...,2,R) with a large reservoir R, necessarily T=2s.

For that profile reserve a source three at the selected count 3 with target 4, and a source two at another count 2 with target 3. Both pairs 3/4 and 3/2 fit in a reciprocal coupling (b>=2,a,c>=1). Pack all remaining fours and threes at R, leaving T-2(k-2)>=2 there. Fill the remaining small counts and residual reservoir with units and twos (m>=s, parity). The target now has a count 3 and a distinct count 4. Choose a donor >=5 other than these labels, which exists since N>4k. For a transfer into the count 3 the untouched count 4 has positive four-capacity; if this were the sole positive bin, its capacity 1 could not hold c-1>=2. Thus neither all-bad case can hold. The transfer yields 5 and proves alignment. We have established that all contents with count 3 are good. Counts 1 and 2 are then good by the same single-slot recouplings as in the high-slack regime.

### 4.4 Tight transfer repairs and concentration

In a hypothetical nonaligned profile all counts are now >=4, and counts 5 and 7 are absent. A largest reservoir p is >=6 because N>4k. We prove that a transfer into any p>=6, from any q>=4, either exists (possibly via the residue-three relay) or the profile already aligns.

For a direct reservation with sufficient four-capacity, use the same two failure cases. If only one positive bin exists, it is p (w_p=x_p-2>=4); the donor is 5 or 6. At 6 reserve one four and two units, targeting 5 if a>=2 (both units target 2, the four targets 1), or 7 if a=1 (units target 2 and 4, four targets 1). The prescribed reciprocal coupling exists by the indicated stocks; all other fours and threes pack at p, leaving T-2-sum_{i not p,q} x_i>=0. Residual units m-2>=k-3 and twos fit since at most two residual capacities are odd.

If two positive bins exist with small capacity w_i=5, that bin cannot be p (then x_p=7 good) or untouched (x_i=5 good). Hence q=9, and all untouched x_i=2. Reserve at q one four, one three and two units, totaling 9; put all remaining fours and threes at p. The remaining reservoir capacity is again T-2-sum_{i not p,q}x_i>=0. Units m-2 and twos fit by parity. If a>=3, arrange all three I-source slots in that reservation to target 2, and the four to target 1, giving 7. Feasibility needs two 1/2 pairs, one 3/2 pair and one 1/4 pair, supplied by m>=7,b>=2,a>=3,c>=3. If a=1 or 2, instead assign the three I-source slots target 4 and the four target 1, giving target count 13 (two 1/4 and one 3/4 pairs suffice). Among the k-2 untouched source labels of count 2, at most a<=2 can use a source two; every other is filled by two units, whose target mass is at least 4. Thus the target profile has at least k-2-a+1>=5 coordinates >=4, including the selected odd 13.

In any profile with at least five coordinates >=4, a two-transfer from that selected odd count to another active label cannot fail three-packing after adequate four-capacity: at least three untouched labels retain positive four-capacity, ruled out by the failure lemma. The residue-three relay ensures adequate four-capacity, using another label (if already good, done). During reduction of the odd count from 13 to 7, the number of counts >=4 cannot decrease, including during relay (any residue-three relay label is either good or >=11). Thus successive two-transfers reach 7, proving the repaired profile aligned.

This proves the direct-reservation assertion. If the four-capacity is insufficient, use the residue-three relay from the previous star proof: a residue-three label in a nonaligned profile is >=11, so the first transfer into it has recipient >=6, and increases C by one. The second into p has recipient >=6 and sufficient four-capacity. Any direct failure is already repaired. Hence concentrate all active nonreservoir labels to 2 or 3, using the largest reservoir. This reaches a good coordinate, contradiction. The tight regime and the split are proved.

## 5. Conclusion

Every two-versus-two block exchange is now proved sufficient under the complete shape-level lower exclusions. The proof uses exact previous k=7 bases and analytic induction, including removal choices that preserve nonexcluded shape. The split {1,4}|{2,3} has the stronger unconditional visible fixed-block result.

All rank-one systems reduce to a single disjoint block exchange with diagonal common context (see the corrected rank-one support compression). For a singleton against singleton, the earlier simple-swap theorems or modular lower witnesses settle every possibility; for a singleton against several types, [remaining stars](remaining-stars-agent39.md) completes the star classification. The only singleton-against-multiple shape obstruction is a=m+c (center 2 leaves 1,4), already excluded. Thus all rank-one systems align at nonexcluded visible stocks. Rank-three systems are ordinary four-cycles with equal stocks, excluded by b=m. Rank two and the full shape theorem are now completed in [the all-alphabet assembly](all-alphabet-four-agent39.md). No independent review or end-to-end Lean claim is made.
