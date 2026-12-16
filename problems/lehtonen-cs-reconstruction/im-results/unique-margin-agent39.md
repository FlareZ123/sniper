# Unique margin relation reduction and arbitrary-weight shape families

Agent 39, 2026-12-11. Author-level symmetric weak reconstruction companions. Independent mathematical review and scoped external priority pending; no new original-problem count.

## Unique disjoint stock relation theorem

Let S be the finite set of distinct positive weights of a shape, and s_i>0 their multiplicities. Call an unordered pair of disjoint nonempty subsets I,J of S a margin relation if

    sum_{i in I} s_i = sum_{j in J} s_j.

Assume the shape is visible on the k-letter alphabet, meaning every content of its total mass can be realized by a slot labeling.

1. If there are no margin relations, every pairing aligns, so the shape weakly reconstructs all symmetric functions.
2. If there is exactly one margin relation {I,J}, the shape weakly reconstructs all symmetric functions iff one canonical pairing aligns: choose any transport coupling between the multisets of weights indexed by I and J (their slot counts agree), use that coupling in one direction and its reciprocal in the other, and pair all weights outside I union J diagonally. The choice of coupling does not affect the criterion.

Proof. Given any equality of paired minors, let the connected components of its bipartite weight-type graph have type sets (A_l,B_l). These form two partitions of S with equal stock sums for each block pair. By the slot-component lemma, target weights can be arbitrarily rearranged within each component without changing the equality. If A_l differs from B_l, the positive stocks force both A_l minus B_l and B_l minus A_l to be nonempty and to have equal stock sums. With no margin relation this is impossible, so all components diagonalize and visibility gives equality.

With exactly one relation, every mismatch component has differences I,J in one orientation. There can be at most one mismatch component with I on the source side because the source blocks partition S, and at most one with J on the source side. If one occurs, the other must occur: for each type i in I its source block is the first mismatch, but its target block cannot be that same block; hence its target block is another mismatch, necessarily of opposite orientation. Thus there are exactly two mismatched components, or none. Within either mismatched block, first match all common types A_l intersect B_l diagonally; then match the remaining I and J types using the chosen transport coupling or its reciprocal. All other components match diagonally. The component lemma realizes exactly this new pairing and preserves the equality of minors. If it aligns, equality follows. Conversely, the canonical pairing itself is a permitted pairing of the shape, so nonalignment yields a counterexample. In the case of no mismatch, diagonalization suffices. This proves both assertions.

This lemma is a shape-level simplification of the general component-margin seed reduction; it is not limited to maximum weight four. In particular a generic stock with no equal disjoint subset sums is completely determined by actual visibility, regardless of the maximum weight or stock of units.

## A class of exact arbitrary-weight shape criteria

Fix k>=2,d>=2,h>=2. Suppose the support contains 1,d,hd, with s_1=m and s_d=s_hd=t>0. Every other weight, if present, is of the form d*e with positive integral e different from 1,h, and satisfies

    h+1 divides 2*e.

Suppose the unique disjoint margin relation of the entire stock is {{d},{hd}}. Then the shape weakly reconstructs all symmetric functions iff it is visible and m>k(d-1).

Indeed the unique-relation theorem reduces the shape question to the canonical pairing with m common unit slots, t reciprocal swaps (d,hd),(hd,d), and every other slot diagonal. By the exact divisor-slice graph identification in [quinary-four-agent39.md](quinary-four-agent39.md), each residue slice r modulo d is the graph of the divided pairing with q=(m-sum r)/d common units and the remaining divided weights.

If the shape is visible and m>k(d-1), every slice has q>=1. The divided shape in each slice is visible: any divided content x' lifts to x=r+d*x', and a diagonal labeling of x exists by original visibility. Its allocated unit counts are r_j+d*z_j, so dividing gives a labeling of x' using exactly q effective units and all divided nonunit slots. The divided pairing has the edges (1,1),(1,h),(h,1), and every other weight paired diagonally. Its weight-type components all have identical numeric type sets on the two shores, hence they diagonalize by the component lemma. Visibility of the divided shape proves alignment in every slice.

If the shape is visible and m<=k(d-1), choose r of sum m, so q=0. In that slice every swapped slot satisfies target weight congruent to minus its source weight modulo h+1. Every diagonal divided slot of weight e does too by the divisibility assumption. Thus y'_1=-x'_1 modulo h+1 along all edges. The distinct indicators of x'_1=1 and y'_1=h modulo h+1 within the slice, zero elsewhere, agree on all paired edges. A slice content with x'_1=1 exists because the divided total mass is at least (h+1)t and k>=2. Nonalignment follows. An invisible shape already fails through a diagonal pairing. This proves the exact criterion.

### Three-weight specialization without any extra divisibility conditions

For support {1,d,hd}, stocks (m,t,t) with m neither t nor 2t have exactly one disjoint margin relation, since the only competing relations would be m=t or m=t+t. Therefore the exact all-alphabet, all-stock shape criterion on this infinite family is

    m >= (k-1)(d-1),
    m+d*t >= (k-1)(h*d-1),
    m > k*(d-1).

The first two inequalities are actual visibility for these three distinct weights. The cases m=t and m=2t need separate analysis of additional component systems and are not claimed here. The result gives explicit symmetric weak reconstruction thresholds at unbounded maximum weight hd, including arbitrarily sparse units relative to the prior uniform threshold m>=(k-1)(hd-1).

## Use toward the remaining weight-four frontier

The unique-relation reduction removes all generic stock regions from the remaining all-k B=4 task: no margin relation is automatically positive at visibility; one relation requires only a single canonical reciprocal block interchange. Multiple-relation stocks lie on intersections of the finitely many disjoint equal-subset-sum hyperplanes. At maximum weight four the divisor-slice theorem settles the unique relation between equal two- and four-stocks whenever the other diagonal weights meet the divisibility condition (in particular support {1,2,4} with unit stock neither t nor 2t). This is an exact structural reduction, not a proof of the complete k>=6 classification.
