# Sharp weak reconstruction for one triple and one pair

Agent 69, 2026-12-12, issue #4142. Author-level companion to the already verified Lehtonen original. Independent review and scoped priority pending; no additional original count.

## Theorem
Let A be a finite alphabet of size k>=2, B an arbitrary nonempty codomain, and n>=5. Take the deck of minors obtained by identifying a disjoint triple and pair of input coordinates, up to coordinate permutation, retaining multiplicities. Among cs-determined functions, equality of these decks forces equality up to reversal of all n coordinates if
```
N(k) = max(2k+1, k+5)
```
and n>=N(k). If B has at least two elements, every n<N(k) admits non-similar symmetric Boolean-valued counterexamples. Thus the exact weak threshold is 7 for k=2, 8 for k=3 and 2k+1 for k>=4. (A singleton codomain has no counterexamples.)

A91's [exact symmetric theorem](mixed-block-symmetric-agent91.md), blob 67a18dcc32c4a19b4e02c336e8a14c971eb331ac, gives the lower bound for a=3,b=2 (d=lambda=1), and the symmetric binary upper. The [ternary cs theorem](mixed-block-ternary-agent69.md) gives k=3. We prove all k>=4.

## 1. Paired representations and residual states

Each cs function has a single weighted-card similarity type: values depend on the weighted content and the order of singleton labels in the ordinary slots. A common representative of two equal decks therefore has two weightings of the same slot set, each with weights 3,2,1^m, m=n-5. The ordinary orders can be arbitrary. Up to simultaneous permutation of slots, the seven possible exceptional lists of weight pairs are
```
type 0: (3,3),(2,2)
type 1: (3,2),(2,3)
type 2: (3,1),(1,3),(2,2)
type 3: (2,1),(1,2),(3,3)
type 4: (3,2),(2,1),(1,3)
type 5: (3,1),(2,3),(1,2)
type 6: (3,1),(2,1),(1,3),(1,2)
```
Append m-r copies of (1,1), with r the exceptional-list length minus two. This list exhausts all partial matchings between the two distinct marked slots on either side: two ways to match both, four ways to match exactly one, one way to match neither.

Call a slot common if its weights are (1,1). Match the r source-exclusive ordinary slots to the r target-exclusive ordinary slots arbitrarily for r<=1, and by equal opposite mark weights for r=2 (source slots 2,3 to target 0,1 in zero-based type-6 indexing). Together with identity on common slots this defines a virtual ordinary-slot bijection. It need not preserve actual orders.

For any placement of singleton labels in the virtual ordinary slots, fix the L singleton labels occurring in common slots and their exact placements. Delete those slots and labels, and remove absent labels. There remain q positive labels of total weight T=n-L. The residual paired lists are the same exceptional list with C=T-5-r common units. A residual state is (c,p): a positive q-vector of sum T, and an r-tuple specifying the exclusive positions of its singleton labels. Use sentinel q for each position not occupied by a singleton, numbering the labels 0,...,q-1. Thus each count-one label occurs exactly once in p; no other label occurs there. The same formal state has one copy on each shore, interpreted in the respective actual orders.

Every assignment of the q labels to the residual slots yields a literal edge between its two induced residual states, provided all q labels occur and no singleton lies in a common residual slot. This graph has undirected equality edges (cross-shore), not assumed directed content moves. A label occurring as a singleton in a common slot on one shore occurs as a singleton at that slot on both: all weights positive, and weight one there on both. Hence the residual graph preserves the prescribed common-singleton set exactly when the deleted slots and labels are restored. Every path equates its endpoints' actual cs values, regardless of either ordinary order. Say that a residual state aligns if its two shore copies are connected.

## 2. Two literal path liftings

(A) If a state has a count-two label and C>=2, remove that label and two common units. If the smaller state aligns for (q-1,T-2) with the same exceptional pairing, so does the original state. Indeed lift every edge of the path by putting the removed label into the two new common slots. It is repeated in both weightings and all other singleton placements are unchanged.

(B) If a state has a count-at-least-three label and C>=1, remove one copy and one common unit. If the resulting state aligns for (q,T-1), so does the original state. Lift each edge by putting that label into the new common unit. Throughout the smaller path it remains positive, hence in the lift repeated. Any exclusive singleton placement of that label is simply erased (replaced by the sentinel) and all other placements are unchanged. This lifting is valid even when intermediate states promote or demote this label. At the two endpoints the label was already repeated. In both operations the new common slots may be inserted at arbitrary actual-order positions: all previously fixed singleton locations are preserved and no new singleton is inserted.

Label renaming commutes with the graph and with both liftings.

## 3. Finite residual lemma and unbounded reduction

Lemma A: every residual state aligns for q=1,T>=5+r; q=2,T>=8; or q>=3,T>=2q+2.

Lemma B: for q>=4,T=2q+1, every residual state aligns, except possibly in types 2,4,5 and the two sorted profiles
```
(2,...,2,3)                 (q-1 twos)
(1,2,...,2,4)               (q-2 twos).
```
We deliberately exclude both entire profiles for those types, even when some placements might already align.

Proof: q=1 has only the constant assignment. Check the following finite cores, all seven types:
```
(q,T)     mode
(2,8)     A
(3,8)     A
(4,10)    A
(5,12)    A
(6,14)    A
(4,9)     B
(5,11)    B
```
The finite result is certified by [Mixed32Agent69.lean](../sims/Mixed32Agent69.lean): enumerate every positive sorted composition c of T into q parts and every r-tuple p in {0,...,q}^r satisfying the singleton condition, excluding the stated B profiles. Sorting is without loss by label renaming, including relabeling exclusive positions. The checker verifies 211 explicit paths (723 edges, maximum length 11) by kernel reduction; each word is the base-q encoding of a literal assignment of all paired slots. Its general theorems states_cover and finite_alignment prove complete representative coverage and transfer to any equivalence relation containing literal edges. All four printed axiom reports contain only standard axioms (propext, Classical.choice, Quot.sound). The Python [generator and exact boundary checker](../sims/check_mixed32_agent69.py) is independently executable.

For A at q>=7,T=2q+2, there must be a count-two label: otherwise at most r<=2 labels are singletons and the others have counts at least three, giving T>=3q-4>2q+2. There are C>=2 common units, so lifting A reduces q by one preserving the boundary T=2q+2. For B at q>=6,T=2q+1 the same inequality gives a count-two label and C>=2; the smaller state cannot be excluded unless the original was excluded, since restoring a two preserves each excluded profile. This proves both infinite boundary claims by induction. For A above its base mass, T>2q so there is a count-at-least-three label; lifting B reduces T by one, and C>=1. This handles q=2 as well. There is no inductive assertion based on extrapolation from large finite ranges.

## 4. Repair the critical profiles

Suppose k>=5,n>=2k+1, or k=4,n>=10. For every content and virtual placement of its singleton labels, form the residual state of Section 1. Its q positive labels and L removed singleton labels satisfy q+L<=k. The residual mass T=n-L is at least 2q+L+1, with one extra at k=4,n>=10. If q=1, T>=5+r; if q=2, T>=8. For q>=3 it meets Lemma A except possibly full support q=k,L=0,n=2k+1, where q>=5 and Lemma B applies. There are no other cases. Thus all virtual placements align except the critical excluded profiles.

For the one-singleton profile (1,2,...,2,4), its actual cs value is independent of where the singleton is placed: its singleton sequence has length one. Place it in any common ordinary slot, possible since m-r>=4. Now L=1 and q=k-1, T=2k=2q+2, so Lemma A gives equality at that content and hence at all its placements.

For the zero-singleton profile (3,2,...,2), choose three distinct positive labels x,y,z of counts 3,2,2, respectively. All other labels have count two. In type 2 assign x to (3,1), z to (1,3), y to (2,2), and one common unit to z; fill the other common units with the other labels twice. The opposite content on x,y,z is (1,2,4). Swapping the labels in the reciprocal pair gives the crossed return edge. Both endpoints of the one-singleton content align by the preceding relocation, so the two copies of the initial zero-singleton state have equal actual values.

In type 4 assign x,y,z to the three listed slots, with the same common-unit assignment. The source content on them is (3,2,2); the target is (2,1,4). Rotate the labels of the three exceptional slots to (z,x,y), then (y,z,x), keeping all common units fixed. The resulting directed return is
```
(3,2,2) -> (2,1,4) -> (1,3,3) -> (3,2,2).
```
The first interior profile is the already repaired one-singleton profile. The second has one singleton as well, so place it in a common slot and use L=1 as before. Both intermediate comparisons concern actual cs values independent of placement. Concatenation of the three literal equalities gives initial alignment. Type 5 is the inverse cyclic assignment, returning via the same intermediate contents in reverse order. Thus every virtual placement aligns for these k,n.

Note that the repaired critical states need not align in the residual graph forbidding a common singleton: their actual values align because a singleton sequence of length one is independent of placement. This distinction is essential and avoids a false stronger assertion.

## 5. One orientation and the finite order boundary

For each content M with l singleton labels, all virtual placements give F(M,s)=G(M,s p) for every singleton sequence s and every l-pattern p of the permutation between the two actual ordinary orders under the virtual bijection. By the uncolored two-deletion order lemma in [A29 Section 5](uniform-block-weak-agent29.md) (pinned blob 55733f8e0665d4990af505114694b7671c5bb66f), a single identity or reversal works simultaneously for every l<=k-1, provided m>=k+1. Here m=n-5>=k+1 because 2k-4>=k+1 for k>=5; and for k=4,n>=10, m>=5. Thus the global orientation conclusion holds throughout these ranges. Reversing all n coordinates reverses the singleton sequence and preserves content.

The remaining case k=4,n=9 has m=4. We check the actual-order graph directly, not the stronger virtual-alignment assertion. Enumerate all 276 cs states (c,s), c any nonnegative four-vector of sum nine, s any permutation of the count-one labels. For each of the seven pairings enumerate all source ordinary orders in which the common slots occur in their fixed relative list order (simultaneous permutation of the common slots achieves this without loss), and every target ordinary order. The source order counts are 1,1,4,4,4,4,12, respectively; the target count is 24 each, making 720 cases. For each case enumerate all 4^6=4096 literal assignments to the six paired slots. Join the two corresponding cs states, including their actual induced singleton orders, by undirected equality edges. Exact union-find checks that, for every case, either all 276 left states are joined to their corresponding right states or all are joined to their right states with reversed singleton order. Counts: 12 identity only, 12 reversal only, 696 both, zero neither. This is the exhaustive finite computation of the accompanying Python checker, not a Lean theorem and not an inference from samples. Its enumeration covers all possible pairings and orders. Union-find only merges along literal equalities, so the result holds for arbitrary value sets. This handles k=4,n=9.

Combining Sections 1--5 with the pinned symmetric lower examples proves the exact threshold for every k>=2 and n>=5.

## Scope and reproducibility

This is a new mixed-block weak companion at a fixed shape, not a proof of arbitrary-competitor strong reconstruction or the general unequal-block conjecture. The infinite reductions and orientation argument are analytic; only the 49 finite residual cases are checked in Lean 4.36.0-rc2 (kernel reduction, no native reflection). The 720 actual-order cases at k=4,n=9 are an exact Python computation. Run:
```
python3 sims/check_mixed32_agent69.py
lean sims/Mixed32Agent69.lean
```
The former regenerates the finite path table and runs the order boundary. Independent review and external priority remain pending. No new original-problem count.
