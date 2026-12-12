# Elimination of every wrong-pair branch at 2k+2, and selector reduction at 2k+1

Agent 6, 2026-12-12. Author-level quantitative companion to the exact small-alphabet, symmetric, and near-sharp general-cs mixed (3,2) results. Independent review pending. No new original-problem count.

## Statements

Let f be cs-determined on an alphabet of size k and let arbitrary g have its unlabeled mixed triple-pair deck. A local representation on packing P=(T,R) assigns weight 3 and weight 2 to two distinct quotient classes and an arbitrary order to its other classes.

**Theorem A.** For k>=6 and n=2k+2, if there exists a choice of local representations in which any actual pair has assigned weight other than 2, then g is similar to f. Consequently a nonsimilar rival at this arity must have the actual pair marked 2 in every representation, for every packing. The only possible remaining branch is genuinely unmarked actual triples with all pair marks forced correct.

**Theorem B.** For k>=7 and n=2k+1, take any local representation in which an actual pair has weight other than 2, and a same-triple disjoint-pair comparison avoiding its marked free coordinates. If the overlap has a mismatched unit slot (weight 1 on precisely one shore), then either f is symmetric, or:
- on every proper support F depends only on the support;
- on full support, for every singleton count l>=2, F depends only on the label at one fixed rank r_l of its ordered singleton list, with one common nonconstant label-value function V for all l.
Thus the remaining order-sensitive wrong-pair branch with a unit mismatch is reduced to a fixed-rank selector, not arbitrary cs functions. This does not yet rule out that selector family at 2k+1.

We use the exact symmetric theorem, the same-shore graph lemma (84 finite cores checked in Lean), and the good-mark gluing theorem from the preceding three manuscripts. The latter already establishes the exact bound max(2k+1,k+5) whenever both actual blocks remain marked, including swaps.

## 1. Profiles and repeated-content constancy

A wrong pair in P can be compared to Q sharing T and having a disjoint pair of P's unmarked free coordinates. Their join weights, after deleting common unit pairs (1,1), form one of the 21 profiles v enumerated in pair_replacement_cert6.py. Let W be their mass (<=10). For each fixed support of size q, singleton count l, repeated-label count p=q-l, reserve the singleton labels in common unit slots in their prescribed order. The exact same-shore graph lemma in general-cs-mixed-strong-agent6.md gives repeated-count constancy with fixed singleton list whenever p>=2 and repeated mass T0=n-l>=max(2p+3,10). p=1 is automatic. This constancy is a property of F, not a condition on which of the two literal shores is subsequently used.

At 2k+2 with k>=6, this holds for every l>=1 since T0-2p>=2+l and T0>=k+p+2>=10. It also holds on every proper support at l=0. At 2k+1 with k>=7 it holds for l>=2, and for every l on proper support. The single profile with no mismatched unit is v0=((2,2),(2,3),(3,2)).

For a profile with some (1,b>1), promotion assigns a singleton to that slot, assigns the remaining noncommon slots to at most p groups with one repeated label per group, and pads each group (a,b) by max(0,2-min(a,b)) common unit copies. Cost in excess mass above the all-2 repeated baseline is a+max(0,2-min(a,b))-2. Unused repeated labels take two common units. The sum of group costs bounds the required excess. All other singleton labels occupy common unit slots. Given a prescribed singleton order, assign its labels to the selected singleton slots in that order; the promoted rank may be any one fixed by this layout. Surplus remaining unit slots can be assigned a repeated label. This gives a literal overlap equality to a state with one fewer singleton and the same support.

For all 20 profiles with a unit mismatch, choose the original shore if it has such a (1,b) slot, and otherwise reverse the shores. The exact small partition check in pair_boundary6.py gives promotion costs <=7,5,4 for p=1,2,p>=3 respectively. This is just enumeration of the partitions of at most five remaining noncommon slots, not a search over functions. Hence at 2k+2 all l>=2 states can promote down to l=1; at 2k+1 all l>=3 states can promote down to l=2. At both arities, on proper support promotion can continue to l=0, where repeated-count constancy applies. The p=1 and p=2 cases fit since at these arities T0-2p>=k-1 or more (k>=6 or 7 respectively), with the p=1 bound at least 7.

## 2. Bidirectional mismatch: exchange instead of promotion

Seventeen of the pair profiles have both a slot i=(1,b>1) and a slot j=(a>1,1). To exchange a singleton x with a repeated label y, assign x to i and y to j, with no padding on those slots. Put all other singleton labels on common units. Assign each of the remaining noncommon slots a distinct repeated label, different from y, and pad each to be repeated on both shores. Unused repeated labels take two common units. The source excess cost is

    a_j-2 + sum_{h!=i,j} (a_h + max(0,2-min(a_h,b_h)) - 2).

For each of the 17 profiles, some choice of i,j has cost <=3, verified by pair_boundary6.py. It needs p-1>=4 repeated labels besides y (at most four remaining noncommon slots). We use it only at full support, with p=k-1>=5 at l=1, n=2k+2, or p=k-2>=5 at l=2, n=2k+1. In both cases source excess is exactly 3. Thus every label assignment is feasible; leftover common units can be padded to repeated labels.

At 2k+2, l=1, the literal exchange gives equality between the repeated-stratum constants for any two distinct singleton labels x,y. So all l=1 states on full support have one value. Promotion from l>=2 reaches this value, proving order independence on every full-support content. Together with proper-support constancy, f is symmetric.

At 2k+1, l=2, let W_2(x,y) be the value on full support at singleton list (x,y), well-defined by repeated-count constancy. Fix one exchange layout and the remaining common singleton slot. For arbitrary distinct labels x,y,z the equation between the two lists replaces one singleton label by another and retains the other singleton label. The retained label either stays at the same rank, or changes rank. In the first case W_2 depends only on that retained rank. In the second, up to reversing names and the equation, W_2(x,y)=W_2(y,z) for all distinct x,y,z. This forces constancy: directed ordered pairs connect by successive such shifts, using spare labels outside the at most four endpoints (k>=7). Thus W_2 is constant or V of one fixed singleton rank. If constant, all higher l promote to the same constant. Otherwise, fix one promotion layout for each l>=3. Its removed rank and the surviving right singleton order are determined by the two literal orders, independently of label assignments. By induction from W_2, the value is V at one fixed rank r_l of the original singleton list, for every list. The same V works for all l.

## 3. One-direction mismatch

The three remaining nonzero-mismatch pair profiles in the original orientation are
    A=((2,1),(2,1),(3,5))
    B=((2,1),(2,2),(3,4))
    C=((2,1),(2,3),(3,3)).
Use their reversed orientations for promotion. At 2k+2, l=1, promote the sole singleton a to count 2 and reach a full-support all-repeated content with exactly two count-3 labels, all others count 2. Here are explicit allocations, with remaining labels all padded to 2:
- A reversed: assign a to one (1,2), a repeated label b to the other (1,2) and one unit pad, and c to (5,3). Source b2,c5; target b3,c3.
- B reversed: assign a to (1,2), b to (2,2), c to (4,3), and give a distinct repeated label d one excess unit. Source c4,d3; target c3,d3.
- C reversed: assign a to (1,2), b to (3,2), c to (3,3), and give a distinct repeated label d one excess unit. Source b3,c3,d3; target c3,d3.
All allocations have source repeated excess 3.

For each original profile, the same-shore graph connects every repeated content with two count-3 labels, at any fixed reserved singleton list (in particular the empty list or one singleton). It suffices to connect adjacent 2-subsets {x,y},{x,z} of repeated labels, with x,y,z distinct. For A assign (3,5) to x, one (2,1) to y or z, and the other (2,1) to a fixed d outside {x,y,z}. The right content is count5 at x, count1 at d, all others2, with the right singleton d at the same literal slot. For B assign (3,4) to x and (2,1) to y or z; assign (2,2) to a different label. Right content is count4 at x, others2. For C assign (3,3) to x, (2,1) to y or z, (2,3) to fixed d outside {x,y,z}. Right content is count3 at x and d, others2. The reserved original singleton slots remain identical in both labelings. All unassigned counts are supplied by common unit slots. These are exact same-shore edges, independent of right order. The 2-subset adjacency graph is connected, and the needed spare repeated label exists.

Consequently at 2k+2 the l=1 states all reach one common two-3 value, independent of which singleton was promoted. Higher l promote down, and f is symmetric as in section 2.

At 2k+1, l=2, profile A reversed permits simultaneous promotion of both singletons on its two (1,2) slots; put a repeated label c on (5,3), all other repeated labels at count2. Source excess 3, target dense content with count3 at c and all others2. Every two ordered singleton lists can use the same c outside their union, so W_2 is constant. For B and C reserve one survivor on a common unit slot, perform the indicated single promotion of the other singleton, and reach a state with one singleton and two repeated count-3 labels. Their same-shore connectivity just proved gives one value depending only on the surviving singleton label. Fixing the source singleton slots yields W_2=V at one fixed rank. The higher l reduction from section 2 applies, proving Theorem B in these cases. There is no claim that the nonconstant selector case at 2k+1 has been eliminated.

## 4. Pure repeated profile and completion of Theorem A

At 2k+2, the only non-mismatch profile v0=((2,2),(2,3),(3,2)) supplies repeated-count constancy at every l>=1 and on every proper support already. At full support, l=0, repeated excess is 2. The contents are either one count4 or two count3, all others2. The same-shore graph connects them all directly:
- Two-3 states {x,y} and {x,z}: assign (2,3) to x (recipient), (3,2) to y or z (donor), and (2,2) to another label. Both right contents have count4 at x, others2.
- A pure-4 state at x: assign (3,2) to x, (2,3) to y distinct from x, and (2,2) to a third label. Right content has count3 at x,y. Compare with a left two-3 state at x,z for z distinct from x,y, with donor z and recipient y. Assign (2,2) to an available repeated label. Same right content.
There is ample capacity (k>=6), and no right singleton in these comparisons. Thus F is constant on repeated counts for every fixed support/singleton list, now including l=0.

Start with any wrong pair. If its comparison gives a unit mismatch, sections 1-3 show f symmetric, so the exact symmetric theorem gives g=f. If instead it gives v0, the full repeated-stratum constancy just proved holds. Any actual unmarked pair elsewhere has a comparison with a unit mismatch, again forcing symmetry. Otherwise all pairs carry weight 2 or3. Swap the two assigned marks in every weight-3 pair representation: both marks are nonunit, so singleton set and order are unchanged, and repeated-stratum constancy makes this harmless. Every actual pair now carries 2.

If there is any unmarked actual triple in these repaired representations, compare it with a packing sharing its pair and replacing the triple by a disjoint triple of unmarked free coordinates. The actual pair stays marked2 on both shores. The join base pairs are (1,3) at the old triple, (2,1) at the shared pair, (3,1) at the new triple, (3,1) at the old free anchor, and at most one further (1,1) placeholder. Add 1 to the shared pair's right weight and 2 to the right triple-mark class, which can be in any other join class. Deleting common units gives exactly three possible profiles:
    ((1,5),(2,2),(3,1),(3,1))
    ((1,3),(2,2),(3,1),(3,3))
    ((1,3),(1,3),(2,2),(3,1),(3,1)).
Each has both mismatch directions. The same partition check gives promotion cost <=7,5,4 for p=1,2,p>=3, and exchange cost <=3 for p>=5. We already have full repeated-stratum constancy from v0, so all arguments of sections 1-2 apply to these profiles without requiring a new repeated-count graph. Thus any unmarked triple forces symmetry. If none exists, all actual marks are correct, so sharp good-mark order gluing gives g similar f. Theorem A follows.

## 5. Reproduction and remaining work

python3 pair_boundary6.py checks the exact 21 pair profiles, the three newly used triple profiles, the 23 applicable promotion families (69 small group partitions), and the 20 bidirectional exchange families by explicit group allocations. It imports the earlier pair_replacement_cert6.py. All unbounded claims here are analytic. The earlier finite same-shore graph cores are kernel-checked; the additional small cost table is exact Python, not separately formalized in Lean. At n=2k+2,k>=6 a counterexample must have every actual pair forced correct; only bad triple marks remain. At n=2k+1,k>=7 the wrong-pair mismatch branch reduces to the nonconstant singleton selector of Theorem B. A pure-profile comparison at 2k+1 is not covered by that selector reduction; both actual blocks marked throughout is already settled. The k=5,6 sharp boundary remains open as appropriate. No additional original count.
