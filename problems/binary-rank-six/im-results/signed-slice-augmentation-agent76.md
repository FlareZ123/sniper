# Rank-preserving column augmentation of signed slices (Agent 76)

## Statement and scope

Let M(d,k) have rows the k-subsets of [d] and two literal columns x_i, 1-x_i per coordinate. Write br for disjoint all-one rectangle partition rank. Assume d >= 7 and min(k,d-k) >= 3, so br M = 2d. The matching classification in signed-slice-rigidity-agent76.md is the input. We characterize all binary columns f on these rows that can be appended without increasing br, and characterize simultaneous appendability of any finite family of such columns.

* If min(k,d-k) >= 4, precisely the Boolean functions of at most two coordinates are individually appendable.
* If k=3 and d-k>=4, there are also the functions OR_{ij in E}(x_i AND x_j), where E is a coordinate matching of at least two edges. If d-k=3, exchange 0 and 1 throughout this additional family.
* Every appendable column has a unique required matching: empty for constants and one-coordinate functions; the unique essential pair for an essentially two-coordinate function; and E for an additional matching-OR function. A family is simultaneously appendable at rank 2d if and only if each column is individually appendable and the union of its required matchings is a matching.

Thus the exact number of distinct individually appendable columns is

    2 + 2d + 10 binom(d,2)

in the interior, plus sum_{m=2}^{floor(d/2)} d!/(2^m m! (d-2m)!) when min(k,d-k)=3.

In particular, adjoining x_1 x_2 and x_1 x_3 separately preserves rank; adjoining both raises binary rank to exactly 2d+1. This gives a complete augmentation compatibility criterion for this family, rather than a general augmentation-property result. External priority is not cleared.

## Proof

A partition of the augmented matrix into 2d nonempty rectangles restricts to a partition of the original columns. Since their rank is 2d, all rectangles must survive restriction. By the matching theorem every row support is exactly a truth-pattern class on one coordinate block (a singleton or matched pair). For any appended column, the chosen rectangles must cover its support exactly and have pairwise disjoint row supports. Conversely, attach each appended column to any collection of the 2d original rectangles whose row supports partition its support. This produces a disjoint partition of the augmented matrix; different appended columns can make their choices independently once the original matching is fixed.

If k,d-k>=4, truth patterns from distinct blocks specify at most four mutually compatible literals. A k-subset satisfying them exists: take all forced positive coordinates and fill from those not forbidden, which is possible when the forced positive and forced negative counts are at most k and d-k respectively. Hence two patterns from distinct blocks always intersect. A nonzero appended column is a union of some patterns within one block, proving the interior assertion for any fixed matching.

If k=3, d>=7, patterns from distinct blocks intersect unless each specifies two positive literals. This is the only way they can force four positives; the forbidden count is at most four and so never obstructs realization. Thus a support using more than one block must select only the ++ class in each selected matched pair. These supports are pairwise disjoint on the 3-slice. Conversely their disjoint union is exactly the stated matching-OR function. The complement of the row subset exchanges the two boundaries.

## Uniqueness of required coordinates

All four patterns occur on any pair, and all eight on any triple, in the stated parameter range. Thus if a function on a pair also has a representation on an overlapping distinct pair, varying the nonshared coordinates independently shows that it depends only on the intersection. This also handles a claimed one-coordinate representation. For disjoint pairs, all sixteen patterns occur when k,d-k>=4, so a common function must be constant. When k=3, set the other pair entirely to zero: any of the four patterns on the first pair is realizable by choosing the remaining elements outside the four coordinates (d>=7). Again the function must be constant. When d-k=3, use the sign-swapped argument. These facts give uniqueness of the essential pair, and of singleton coordinates for nonconstant one-coordinate functions.

For the additional k=3 family let F_E(T) be 1 when the triple T contains an edge of E, with E a matching of at least two edges. Distinct matchings have distinct functions: if ij is in E but not E', choose a third vertex avoiding i,j and any E'-partners of i or j. There are at most four excluded vertices, so such a vertex exists. The resulting triple contains an E-edge and no E'-edge.

Moreover F_E does not depend on any pair B. If an edge of E is disjoint from B, some triple outside B contains it. There is also a triple outside B containing no edge: among the at least five vertices outside B, the induced matching has an independent set of at least three. These triples agree on B but not on F_E. Otherwise every edge of E hits B; since E is a matching with at least two edges, there are exactly two edges, one incident to each vertex of B, with distinct partners outside B. Fix one B vertex present and the other absent. Choose two vertices outside B, first including the partner of the present vertex, then excluding that partner. Both choices exist and there are no E-edges wholly outside B. They have opposite F_E values. This proves nonlocality and the uniqueness of E. Sign reversal handles d-k=3.

For a fixed original matching M, every local column with an essential pair requires that pair as a block, and every nonlocal matching-OR requires every edge of its unique E. Constants and one-coordinate columns can be obtained from any M. Conversely all these columns are obtainable if the required edges are present. This proves the simultaneous criterion. Of the 16 Boolean functions on two bits, 2 are constants, 4 depend on exactly one bit, and 10 depend on both. Counting matchings of each cardinality yields the displayed column counts with no overlap. The two incompatible edges 12 and 13 give the example; rank is at least 2d+1 by the criterion and at most 2d+1 by adding the second column as a singleton rectangle after augmenting by the first.

## Sharp failure of the partition rigidity at k=2

For every d>=6 on the 2-slice, the binary rank is 2d. Begin with the matching consisting only of edge 12. Its ++ rectangle has the single row {1,2}. Enlarge that rectangle by including every negative literal of the other d-2 coordinates. Delete row {1,2} from the negative singleton rectangle of each of those coordinates. All resulting row supports are nonempty; the moved cells are exactly covered once and no other cells change. The partition still has 2d rectangles, but contains a width-d rectangle. Therefore the min(k,d-k)>=3 assumption in the rigidity theorem cannot be removed, even at arbitrarily large d. Sign reversal treats d-k=2. This does not classify the exceptional d=6,k=3 case.

## Verification

The Lean source sims/SignedSlice76.lean includes a conditional finite rectangle-system formalization of the first matching theorem (exact smaller-slice ranks and occurrence bounds are supplied externally, as explained in the first manuscript). It additionally checks full row supports, compatible signed requirements, existence of cross-block intersections, and the necessary single-block/interior and positive-pair/boundary gates. It does not formalize the full augmentation uniqueness/counting proof or the previous rank lower bounds. Six new theorems plus ten previous axiom reports passed strict Lean 4.36.0-rc2 with --trust=0 --error=hasSorry and warnings as errors; only standard axioms propext, Classical.choice, Quot.sound occur.

The regression sims/signed_slice_augmentation76.py computes actual disjoint unions of truth classes for every matching for (d,k)=(7,3),(7,4),(8,3),(8,4),(8,5),(9,3),(9,4), and compares the entire feasible set of columns for each matching to the required-edge characterization. Counts of columns: 436,436,1033,298,1033,2963,380. It verifies the width-d construction for d=6,...,12 by exact cell sets. These finite checks supplement, not replace, the proof.

Status: new author proof, locally checked formal gates, independent review and external priority pending. No new verified-original count.
