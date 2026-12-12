# Reciprocal stars of maximum weight four: center four and nonunit stars

Agent 39, 2026-12-12. Author-level symmetric weak reconstruction companions, with analytic induction beyond the previous exact finite bases. Independent review and scoped external priority remain open. No new original-problem count.

## Statements

Use the weighted content graph of the [seven-letter theorem](septenary-four-agent39.md). A reciprocal star with center d and leaves T has t_i>0 copies of each of (d,i),(i,d) for i in T, and arbitrary diagonal slots of unused types. Assume |T|>=2. Write (m,a,b,c) for the total left (equivalently right) stock of weights 1,2,3,4, and suppose the alphabet has k>=7 letters. Its actual visibility conditions are
```
m >= k-1;
if b>0 then m+2a >= 2(k-1);
if c>0 then m+2a+3b >= 3(k-1).
```

**Theorem A.** A reciprocal star centered at 4 and containing leaf 1 and at least one other leaf aligns iff it is visible. The unused type 2 or 3 may have arbitrary common diagonal stock, including zero.

**Theorem B.** Every reciprocal star on the three nonunit types 2,3,4 with common units aligns iff it is visible.

Both statements concern fixed pairings, including stock vectors excluded at the shape level by a *different* pairing. They are sufficient in any alphabet size k>=7, not a finite stock extrapolation.

## Preliminaries

Recall that a stock is visible on k letters iff, for each occurring weight w, its smaller-weight mass is at least (k-1)(w-1). This follows by placing the largest remaining weight in a coordinate with enough residual capacity. If no coordinate is large enough, the total smaller-weight mass plus the remaining weight contradicts the capacity bound. Conversely, a stock below the threshold cannot fill a profile with k-1 coordinates of size w-1 (or a profile with all coordinates below w if the total is smaller).

For a reciprocal pairing, if an edge connects x on the left to y on the right, reversing every reciprocal pair gives the edge from y on the left to x on the right. Consequently alignment of a content propagates along the undirected graph on contents. We say a content is good when it aligns. When a coordinate can be filled entirely by a balanced subpairing, fixing those slots at that coordinate and deleting that letter yields alignment of the full content provided the remaining pairing aligns on k-1 letters.

We also use balanced subpair replacement and slot-component rearrangement from [the earlier shape proof](all-alphabet-three-agent39.md): if a visible pairing contains an aligned balanced subpair with all occurring weight types, replace its right weights by its left weights while preserving the original equality of paired minors. There is then at least one diagonal slot of every type, so each connected weight-type component has identical numerical source and target sets and can be diagonalized.

For stars a smaller version suffices: an aligned reciprocal substar containing the center and at least one leaf merges the two cross components, even if other leaves are absent from that substar. To see this, if all center-source slots have been diagonalized, all reciprocal slots have been replaced. Otherwise the newly diagonalized center-center slot shares its source type with every other center-source slot and its target type with every unreplaced leaf-center slot. This joins the two remaining cross groups. Every already diagonalized leaf or unused common type has matching source/target sets. Thus the revised pairing diagonalizes. This argument uses only the new slot components.

## Theorem A: base and induction anchors

The leaf sets are T=12, 13, 123, with notation concatenating the types. In every case all units are cross slots (1,4). Put L=m+2a+3b and N=4c+L. For T=12, c=m+a and the threes are common; for T=13, c=m+b and the twos are common; for T=123, c=m+a+b.

The seven-letter shape theorem proves the fixed pairing at k=7 except possibly its listed shape obstructions. If b=m>0, reduce b (as common stock or reciprocal leaf stock as appropriate) to the smallest positive b0 with L>=18; since m+2a>=12, b0<=2<m. For T=13 with a>0, if a=m+c, reduce a to the smallest positive value satisfying both remaining visibility inequalities; this value is at most 5 and hence less than m+c. Do this after any b reduction if necessary. T=12 and T=123 have a<m+c automatically. Always c>m, so the other modular obstructions and sparse families requiring c=m are impossible. The only remaining excluded shape is T=12 with (m,a,b,c)=(6,6,0,12). All reductions retain every occurring weight type, hence subpair replacement gives the original visible star. The exceptional stock is proved below by the same descent argument at k=7, using the exact six-letter theorem for the reduced profiles.

For k>=8 induct on k, simultaneously for all visible stocks and the three types of stars. A content with a zero coordinate is good by deletion. A content with a coordinate 5 is good by fixing one reciprocal 1/4 pair at that coordinate. The remaining stock is visible: k drops by one, unit stock drops by one, L drops by one, and m+2a drops by one. The other leaf stock is positive and m-1 remains positive. At the exceptional k=7 base stock, both deletion and the removal of one 1/4 pair leave visible six-letter stocks excluded by none of the six-letter conditions: respectively (6,6,0,12) and (5,6,0,11). The same anchors therefore apply to that base.

Any full-support content has some coordinate at least 5, since N>=5m+6>4k for k>=7. We show that such a content is good.

### Exact selected-coordinate transitions

Select a coordinate x=4q+r with 0<=r<=3 and q<=c. Reserve q of the source fours, with partners from the leaves, and reserve low source weight r as follows:
```
T       r=1        r=2                  r=3
123     1->4       2->4                 3->4
12      1->4       2->4                 3->3 if b>0, else 1+2 -> 8
13      1->4       2->2 if a>0, else 1+1 -> 8    3->4
```
The residual stock is visible on k-1 letters. In the exceptional r=2 case with a=0, removing two units is permitted because m>=2(k-1); all other reservations remove at most one unit, at most two of the mass below weight 3 if any threes remain, and at most three of the mass below weight 4. Thus the reserved slots at the selected coordinate can be extended to a labeling for **any** remaining coordinates of the content. The target coordinate is y equal to the sum of the partners of the q fours plus the displayed target low mass. For r=0 that low mass is zero. When q<c the possible numbers of partners from each of the two leaf types form an integer interval of length at least two (provided q>0); explicitly the number j of the larger leaf lies between max(0,q-m) and min(t,q), where t is its stock. The sum is q+j for T=12 and q+2j for T=13.

If x>4c+3, put all source fours at the selected coordinate and pack the other coordinates from the low stock, which is visible on k letters by its own prefix bounds. If all slots outside the selected coordinate are diagonal, swap an outside common low slot of weight w with w of the units inside (available since m>=6); the left content is unchanged. There is now an outside cross slot. Every low slot changes by a nonnegative amount and at least one outside slot strictly increases, so the selected coordinate strictly decreases on the target. Its target count is at least the partner sum of all fours, which is at least m+2>=8. This operation can be repeated until a coordinate in [5,4c+3] is reached.

### Scalar descent table

Here is a full list of useful small-q transitions. A dash means not in the active range x>=5 or the exceptional scalar to be handled below. The entries are actual target counts y, not assumptions of reachability. They follow from the previous reservations and the partner choices in the indicated leaf multiset. The minimum unit stock is 7, or 6 for the exceptional k=7 base, so all listed choices of up to six partner units exist.

```
T=123       r=0 r=1 r=2 r=3
q=1          -   5   5   5
q=2          5   6   6   6
q=3          5   7   7   7
q=4          5   8   8   8
q=5          5   9   9   9
q=6          6  10  10  10

T=12        r=0       r=1 r=2 r=3 (b>0 / b=0)
q=1          -         5   5   5 / 9
q=2          -         6   6   5 / 10
q=3          5 if a>=2 7   7   6 / 11
q=4          5         9   9   7 / 13
q=5          5         9   9   9 / 13
q=6          6        10  10   9 / 14

T=13,a>0    r=0             r=1 r=2 r=3
q=1          -               5   5   5
q=2          6 if b>=2       6   6   6
q=3          5               7   5   7
q=4          6              10   6  10
q=5          5               9   7   9
q=6          6              10  10  10

T=13,a=0    r=0             r=1                    r=2 r=3
q=1          -               5                      9   5
q=2          6 if b>=2       10 if b>=2, else 8     12  10 if b>=2, else 8
q=3          5               7                     13   7
q=4          6              10                     12  10
q=5          5               9                     13   9
q=6          6              10                     14  10
```

For example, T=123 at q=2,r=0 uses partners 2,3; q=3 uses 1,1,3; q=4 uses 1,1,1,2. T=12 at q=3,r=0 uses 1,2,2; q=4 uses 1,1,1,2. In the last table the only nondecreasing small transitions needed are 6->9, 9->10 (if b>=2), 10->12, followed by 12->5. When b=1, 6->9->8 is instead a path to the unresolved scalar 8. In particular 13->7->5, 14->13->7->5, 17->10->12->5 hold also when b=1.

For q>=7 every partner choice has y>=5 and y<=3q+8<4q+r when the offset is 8 (then r>=2); otherwise the actual offsets 0,2,3,4 give strict decrease. When T=12 choose y outside {8,12}; the at least two consecutive choices suffice if q<c. If q=c, the full partner sum is at least 3(k-1) when b=0 and at least 2(k-1) when b>0. For k>=8 it is at least 14, and the exceptional k=7 base has sum 18. When T=13 choose y!=8; if q<c the two choices differing by two suffice, and if q=c the full partner sum is at least m+3>=10. For T=123 no scalar is excluded. Hence all active coordinates give a path to 5 except possibly:
* T=12: 8, and 12 if a=1;
* T=13: 8 if b=1, together with scalar paths that terminate at 8 when a=0,b=1.

### Repair of blocked scalars via the sharp floor deficit

At x=8 or 12 instead reserve q-1 fours and a low bundle of mass 4. In all cases below, the remaining low stock is visible on k-1 letters and its total L'=L-4 is at least 3(k-2)-1. The residual fours fit iff the sum of floor(x_j/4) over the other k-1 labels is at least their number. If it is smaller, the sum of remainders is at least L'+4>=3(k-1), but every remainder is at most 3. Thus **the only possible failure** has L=3(k-1) and every other coordinate congruent to 3 modulo 4. If the fours fit, the remaining low slots fit by visibility.

For T=12,b>0 reserve a common three and a unit (target mass 7); at x=8 take a four with partner 2, and at x=12 two fours with partners 1,1. Both give y=9. For T=12,b=0,a>=2 reserve two twos (target mass 8) and at x=8 a four with partner 1, again y=9. For T=12,b=0,a=1 reserve a two and two units (target mass 12), using one or two fours with partner 1 to obtain 13 or 14. In this last case m>=3(k-1)-2, so the two-unit removal is allowed. All target scalars just obtained lead to 5 by the table. If the reservation fails, a nonaligned content can have no other coordinate outside {1,2,3,4,8,12}, because any larger good scalar or a zero or 5 gives alignment. Among these only 3 is congruent to 3 modulo 4. Then N<=12+3(k-1), contradicting N=4c+3(k-1) and c>=m+1>3.

For T=13,a>0,b=1 reserve a unit and a cross three (target mass 8) and a four with partner 1, giving 9 from 8. The same failure argument applies (the only exceptional active scalar in this case is 8).

Finally let T=13,a=0,b=1. The scalar table reaches 5 or 8. From 8, reserve four units (target mass 16) and one four with partner 1, giving 17. Here m>=3(k-1)-3=3k-6, so m-4>=2(k-2) for k>=8; the low remainder stock is indeed visible. If this reservation fails, L=3(k-1), hence m=3k-6 and c=3k-5. The other coordinates have form 4q_j+3. Assign two source fours at the selected coordinate 8, taking the unique partner 3 and a partner 1. The sum of the other q_j is c-2=3k-7<3(k-1), so some outside label has q_j<=2. At this label reserve three units, at a different outside label reserve the sole source three, and at every other outside label reserve three units. Put q_j of the remaining fours at each respective label; all have partner 1. This uses exactly m units and all remaining slots. The target coordinate of the chosen small-q label is 12+q_j in {12,13,14}. Each leads to 5 even at b=1, by the table. Alignment propagates back to the original content.

This proves Theorem A, including its exceptional base, with no bound on stock sizes.

## Theorem B: common-unit stars

Center 3 with leaves 2 and 4 is immediate: the 2/3 reciprocal subpair with all common units is visible because m>=k-1 and m+2a>=2(k-1); the single-pair exception of [the adjacent theorem](adjacent-swap-agent39.md) cannot be visible for k>=7. Its replacement merges the two remaining cross components as explained above.

For center 2 or 4, call the center-source slots U and the center-target slots V. Their label permutations within each orientation preserve the common function H on assignments, because respectively the source and target weights are equal. The nonunit leaves are adjacent (3,4 at center 2 or 2,3 at center 4). Both families include a reciprocal pair with endpoint 2.

A label holding two common units is a weight-two buffer. The buffer interchanges the labels of any two opposite-orientation slots while returning to its initial label: first use permutations within U,V to make the chosen slots of the reciprocal type containing weight 2, then use the three equal-shore bundle swaps with the two-unit buffer, and undo the orientation permutations. Explicitly, in orientations A=(2,d),B=(d,2), move the A label to the buffer label and vice versa by the source equality, then the B label to the buffer's new label and vice versa by the target equality, then the A label to the buffer's new label and vice versa by the source equality. The buffer is restored and A,B labels are interchanged. It follows that every assignment with a buffer is connected by equal-shore moves to its reciprocal mirror (exchange matched opposite slot labels). Mirroring preserves the move relation, so any assignment which can reach a buffer aligns at its original content.

In a hypothetical nonaligned assignment, therefore, no label has two common units. If two distinct unit-bearing labels each contain a marked slot, we can create a buffer. For slots of the same orientation, use orientation permutations to arrange a smaller and larger leaf at the two labels, and exchange the smaller-leaf slot plus its unit with the larger-leaf slot on the leaf-weight shore. For slots of opposite orientation choose the adjacent center/leaf-3 reciprocal type, and perform the same exchange on the shore with weights differing by one. In either case one label now has both units. Thus at most one unit-bearing label contains a mark. As m>=k-1, at least k-2 labels consist solely of one unit. Delete one such label and unit; the remaining pairing is visible on k-1 letters.

To start the induction at k=7 use the seven-letter shape theorem and the following reductions. Center 2 has a=b+c, b,c>0. If b=m, reduce reciprocal leaf 3 by one: b>=6 and both prefix bounds retain ample slack. This eliminates both b=m and a=m+c; the other exclusions are impossible. Center 4 has c=a+b, a,b>0. If b=m reduce b to the smallest positive stock with L>=18; this is <=2 because m+2a>=12, and does not create c=m,a=b (which would require a=b=m/2>=3). If c=m,a=b initially, reduce b by one, since m=2a>=6 and L=7a>=21. No other excluded shape is possible. These reductions preserve all occurring types, so the fixed original star aligns by replacement. The unit-only deletion proves the theorem for every k>=8. Necessity of visibility in both theorems follows from invisible contents.

## Frontier impact

This resolves all reciprocal stars centered at 4 and every common-unit star on the nonunit types, at actual visibility for k>=7. Earlier maximum-three star results and aligned lower substars also handle center 2 with leaves 1,3,4 and center 3 with leaves 1,2,4, since the low prefix shape is visible on k letters. The outstanding rank-one cases include unit-centered stars involving weight 4, the center-3 star with leaves 1,4, and two-versus-two block transports. Multiple-relation component systems need separate arguments. The proof is analytic above explicit, previously verified k=6,7 shape bases; it is not an end-to-end Lean result.
