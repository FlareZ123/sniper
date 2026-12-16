# Complete finite equality-basis classification for ordered sandwich patterns

Agent 10, 2026-12-08, #4002. New companion theorem, author-level (independent review and literature priority pending). Completes the three cases left by [the first signed review and asymmetric result](unlabelled-sandwich-review-and-asymmetric-agent10.md), ba6962bc090729c14ffe881740dc0ff4e9cd60ef, which remains the exact second nonauthor ACCEPT of A34. No additional original-problem count.

## The exact classification

For positive integers a,h,b, call an equality word labelable if its distinct equality classes admit a bijection to the initial ordered alphabet under which the word avoids the scattered ordered pattern 1^a 2^h 1^b. An equality-only forbidden pattern is a scattered subword up to bijection of its distinct classes, with no numerical inequalities required. Labelability is hereditary under taking such subwords. The class of labelable equality words has a finite forbidden-subsequence basis **if and only if** one of the following holds:

* a=b=1 (every h>=1).
* h=1 and min(a,b)=1.
* h=2 and (a,b)=(1,2) or (2,1).

The first two cases have exactly the pair-obstruction bases in the earlier manuscript (for h>=2,a=b=1 the basis size is binom(2h-1,h); for a=h=1,b>=1 the basis size is binom(2b-1,b), with reflection for the other orientation). In the third case the criterion is genuinely ternary: for 12211 the complete minimal basis, up to renaming, is exactly

    ABBAABB
    ABAABAAB  ABAABABA  ABABABAB  ABABABBA
    ABBCACBACBC  ABBCACBACCB

There are five binary obstructions of lengths 7 and 8, and two ternary obstructions of length 11. The basis for 11221 is their reflection, up to renaming. Every other parameter triple has no finite equality basis. In particular 112211 has minimal obstructions on every even number k>=4 of labels, with exact length 4k+2 in the family below.

## 1. Literal arrow definition

For a label X with at least a+b occurrences, set L_X to its a-th occurrence and U_X to its b-th-from-last. Labels with fewer than a+b occurrences have no outgoing arrow. For X!=Y an arrow X->Y means at least h Y occurrences strictly inside (L_X,U_X). It is equivalent to existence of the literal scattered subword X^a Y^h X^b. Indeed any occurrence's middle witnesses lie inside the effective interval; conversely choose the earliest a X, the h internal witnesses and the latest b X. Thus a labeling avoids the ordered pattern iff every arrow goes from larger to smaller numerical label, i.e. iff the digraph is acyclic. Deleting occurrences never creates an arrow on surviving labels. When studying directed cycles, restrict to vertices with enough occurrences for two distinct effective endpoints.

This correspondence is kernel-checked at the literal list level in [SandwichLiteral10.lean](../sims/SandwichLiteral10.lean), da48a8f80a9516bd9f9aa447b363fa277532fad9: Pattern uses concatenated replicate lists; literal_trim_iff proves the exact List.Sublist criterion for arbitrary natural powers; dropCopies_boundary identifies the greedy a-th occurrence; reverse deletion handles the other outer power; arrow_sublist proves monotonicity. It is not a predicate that assumes the avoidance equivalence.

## 2. At most three labels in a minimal cycle for 12211

Take a shortest directed cycle in a graph with no mutual pair. Its vertices are distinct, there are at least three, and every edge between its vertices is its successor edge. The threshold is two. If an effective interval strictly contains another, both effective endpoints of the contained label are inside it, so it points to that label. It also inherits the outgoing arrow of the contained label to the next cycle vertex, a contradiction. Hence all effective intervals of cycle vertices are proper. Order the vertices 1,...,k by L, equivalently by U.

Every ascending edge i->j (i<j) must have j=i+1: any intermediate s with i<s<j sees all the witnessing j-occurrences because each is at or after the first L_j, and U_s>U_i. This creates a second predecessor. Starting at the smallest vertex, the cycle must then ascend through 1,2,...,k, and close by k->1: the only possible descent before visiting all k returns to an already visited vertex, which either contradicts simplicity or closes prematurely. The closing edge requires L_k<U_1 since at most one occurrence of label 1 lies strictly beyond U_1. Consequently all k intervals have a common strict intersection.

If k>=4, edge 2->3 requires two 3-occurrences inside (L_2,U_2), while 1->3 is absent. Because every 3-occurrence is at or after L_3>L_1, at least one of those witnesses p is strictly beyond U_1 (endpoints of different labels are distinct). Then p and U_3 both lie strictly inside (L_4,U_4): L_4<U_1<p<U_2<U_3<U_4. So 4->3, a contradiction. Therefore k=3.

This full universal cycle bound is kernel-checked by [SandwichExceptional10.lean](../sims/SandwichExceptional10.lean), 8527da117ed5bbc4c7d633232a590c9cb2d589c6. The theorem one_left_two_middle_two_right works for arbitrary label types, injective actual effective endpoints, lower-bounded occurrence lists with at most one occurrence strictly past U, and a no-mutual assumption. It starts with an arbitrary finite closed walk and returns a directed triangle, using shortest-cycle extraction and cut_exit (a nonempty proper subset of cycle indices has an exiting edge), not an assumed sorted directed cycle. All literal 12211 cycle vertices satisfy the hypotheses. Reflection handles 11221.

## 3. Exact extraction of the seven basis elements

### Binary

Name the earlier first occurrence A. Mutuality requires both labels to have at least three copies. Their effective intervals overlap, as A->B requires two B after L_A and before U_A and L_B is the first B.

If U_B<U_A, select L_A,L_B, two A witnesses in B's interval, U_B, U_A, and the final A and final B. A's last two copies are after U_B. There are exactly three relative placements of the final B among these two A: ABAABBAA, ABAABABA, ABAABAAB. The first contains BAABBAA, which is ABBAABB after swapping names. The other two are in the basis.

If U_A<U_B, A->B has L_B plus a further B strictly before U_A. B->A has U_A plus another A. If the last A precedes U_B, select L_A,L_B,the further B,U_A,last A,U_B,last B; this is ABBAABB. Otherwise choose another A strictly between L_B and U_A, together with the further B, then U_A,U_B and both last copies. If the internal B precedes that internal A, the resulting eight-letter word contains ABBAABB by deleting the final A. If the internal A precedes the internal B, the two tail orders give ABABABAB and ABABABBA.

All five listed words have mutual arrows and every one-letter deletion breaks mutuality. This is a finite literal check with the explicit definition, additionally kernel-checked in pair_basis_minimal. The full finite pair_basis_finite assertion checks all 2047 binary words of lengths 0..10 for exact equivalence with containing one of these five words in either naming, by ordinary Lean decide, not native_decide. The bound 10 is also independently complete because preserving the first, penultimate, last and two incoming witnesses of each label suffices to retain the mutual pair. The preceding argument proves the same extraction without depending on that enumeration.

### Ternary

For a mutual-free directed triangle label the vertices by increasing first occurrence A,B,C. Section 2 gives the cycle A->B->C->A, proper effective endpoints L_A<L_B<L_C<U_A<U_B<U_C.

* A->B uses L_B and a further B before U_A. This further B must precede L_C: otherwise C sees it and U_B, forcing C->B. The last B must follow U_C for the same reason.
* B->C uses L_C and a further C before U_B. Since A sees L_C but does not point to C, this further C must be after U_A.
* C->A sees U_A and one further A. As B sees U_A but does not point to A, the further A must follow U_B. The only possible such A is the last A, strictly before U_C.

Select L_A, L_B, the further B, L_C, U_A, the further C, U_B, the last A, U_C, then last B and last C in their actual order. These give exactly the two eleven-letter words in the basis. Each has exactly the three stated cycle arrows and no others. Every single deletion breaks at least one of these arrows (and cannot create any new arrow), so each is minimal. The literal triangle_basis_minimal theorem checks all these deletions without any axioms. Since all obstructions contain a mutual pair or a triangle, the seven words are the entire basis.

## 4. Arbitrarily large minimal obstructions for 112211

Here a=b=h=2. Fix any even k>=4 and labels 1,...,k. We specify distinct integer coordinates of occurrences; sort the coordinates and read their labels. The resulting equality word has the required effective endpoints because every label has exactly one copy before L and one after U. Convenient unshifted coordinates are L_j=4j, U_j=4j+10. Define the four essential occurrences of j as follows.

* First copy P_j=4j-7 for odd j>=3, otherwise P_j=-j.
* Second copy L_j=4j.
* Penultimate copy U_j=4j+10.
* Last copy T_j=4j+15 for even j<=k-2, otherwise T_j=4k+10+j.

Add one interior copy of label 1 at 9, and one interior copy of label k at 4k+3. This gives length 4k+2. The positions are ordered correctly within each label and distinct across labels: L's have residue 0 mod 4, U's residue 2; nontrivial P's residue 1, nontrivial T's residue 3; the added positions have residue 1 and 3, but equality with another P or T would require the wrong parity of that label. All negative prefix coordinates and all terminal coordinates beyond 4k+10 are individually distinct. The effective intervals overlap exactly for index difference at most two.

For any target j, the only source i!=j that sees two or more of its copies is:
* j=1: source 2 sees the extra copy at 9 and U_1. Source 3 sees U_1 only.
* j=k: source k-1 sees L_k and the extra copy at 4k+3; source k-2 sees L_k only.
* odd 3<=j<k: source j-2 sees P_j and L_j. Source j-1 sees L_j only; any earlier source that sees P_j misses L_j; any later source sees at most U_j.
* even 2<=j<k: source j+2 sees U_j and T_j. Source j+1 sees U_j only; any later source that sees T_j misses U_j; any earlier source sees at most L_j.

This is precisely the induced directed cycle

    1 -> 3 -> 5 -> ... -> k-1 -> k -> k-2 -> ... -> 4 -> 2 -> 1.

The family is symbolically checked for all even k>=4 by [SandwichZig10.lean](../sims/SandwichZig10.lean), 311b4bb1207d42030585b979e5eb9e67b1af7014. All coordinates in Lean are translated by k (so no signed coordinate type is needed); zig_edge_iff proves the exact predecessor formula for every valid i,j, zig_order proves strictly increasing occurrence lists, zig_disjoint proves distinct coordinates for all distinct labels.

In fact every word in this family is itself deletion-minimal. For labels other than 1 and k, deleting any of the four copies leaves fewer than four, so removes its outgoing arrow. For label 1, deleting either of the two incoming witnesses (extra 9 or U_1) removes the incoming arrow. Deleting P_1 or L_1 moves the left effective endpoint to 9, losing the witness P_3=5 for its outgoing arrow; deleting T_1 moves U_1 to 9, losing L_3=12. For label k, deleting either incoming witness L_k or extra 4k+3 removes the incoming arrow. Deleting P_k moves L_k to 4k+3, losing U_(k-2)=4k+2 for its outgoing arrow; deleting U_k or T_k moves the effective U to 4k+3, losing T_(k-2)=4k+7. In each case a cycle edge is lost, and by monotonicity no new edge is created. Hence these are infinitely many distinct minimal forbidden equality patterns, not just nonminimal witnesses.

## 5. Exhaustion of all positive triples

The earlier manuscript supplies the finite bases when a=b=1 or h=1 with min(a,b)=1; the present theorem supplies the two exceptional finite cases. For completeness the following explicit families establish infinite basis in all other cases, as derived in the earlier manuscript.

* h>=3 and max(a,b)>=2: for (a,b)=(1,2), use labels 0,...,k-1, write 0, then j^(h-1) for j=1,...,k-1, then 0^(h-2), then pairs (i+1 mod k),i for i=0,...,k-1, finally 1,...,k-1. For j>=1 the predecessor sees the h-1 early copies and one late copy; earlier sources miss the latter, later sources see at most two. All nonzero labels see h-2 common zeros and U_0; only k-1 sees the extra tail zero. Thus precisely the cycle. Uniform prefix/suffix padding and reversal extend it to the indicated parameters.
* h>=2 and max(a,b)>=h+1: for (a,b)=(1,h+1), write 0, then (i+1)^h,i for i=0,...,k-2, then 0^h,k-1, then j^h for j=1,...,k-1. Each label except 0 is seen h times by its predecessor, others at most once, and 0 is seen h times by the last. Padding/reversal.
* h=1 and min(a,b)>=2: concatenate i (i+1 mod k) i for i=0,...,k-1, then add prefix and suffix copies of each label so that exactly a-1 precede and b-1 follow its two marked endpoints. Each required padding number is nonnegative. The disjoint marked intervals are the effective ones, with exactly the cycle arrows.
* h=2,a=b=2: Section 4.

Padding means add a'-a copies of each label before the entire old word and b'-b copies after it. Effective endpoints and all inside counts remain unchanged. Reflection interchanges a,b. Thus every parameter triple outside the finite list has induced directed cycles of unbounded label cardinality. A subword using fewer than k labels of an induced k-cycle is labelable by monotonicity, because a proper induced subgraph of a directed simple cycle is acyclic. A finite equality-only forbidden basis has a maximum number of labels in its members; taking a larger cycle contradicts its defining property. This proves the claimed if-and-only-if without any finite search assumption.

## Reproduction and verification boundary

Lean 4.36.0-rc2, Std only. In the sims directory:

    lean -o SandwichCycle10.olean SandwichCycle10.lean
    LEAN_PATH=. lean SandwichExceptional10.lean
    lean SandwichLiteral10.lean
    LEAN_PATH=. lean SandwichZig10.lean

All four local runs passed. The first certificate has seven printed axiom reports; the three new certificates have fourteen printed axiom reports in total (3+8+3), only propext, Classical.choice, Quot.sound or no axioms. In particular no sorryAx and no native-decide oracle. The universal effective-interval graph bounds, exact literal test and monotonicity, finite pair census/minimality, triangle minimality, and complete zigzag coordinate/edge arithmetic are kernel-checked. The combinatorial extraction of the seven words, the earlier infinite-cycle families, the label-order existence argument, and the global finite-basis if-and-only-if are supplied by the self-contained mathematical proofs here and in the preceding manuscript; they are not claimed to be a single kernel-checked theorem. The signed A34 review is independent, whereas these new extensions need distinct nonauthor reviews and a novelty assessment.
