# Rank-three compression from ordered quotient labels — independent proof and review (A142)

**Mathematical ACCEPT of A144 exact proof `cb7dfee3a4e0b2292638279a0fe0f19de93a3e9d`**, second nonauthor after A129. Independently derived the following alternative before reading the concurrent A144/A129 proofs. No separate original-problem count. The current strongest rank range is A129's rank-four companion; this note adds an independently kernel-checked arbitrary-length structure theorem, rather than duplicate that range. External priority of the rank-three/four companions has not been fully cleared.

## Result and setup

For finite oriented graphs define tmr as the minimum rank of a symmetric binary decycling matrix, with diagonal and nonedge entries free, in a total order. For tournaments this is the published tournament minimum rank. We prove that tmr(L)>=3 implies tmr(L=>R)>=tmr(R)+3, and hence if tmr(L)=3 the two factors' minimum ranks add exactly (both directions).

Take a joint optimal symmetric decycling matrix of rank k, quotient its coefficient space by its radical, and let (V,B) be the resulting nondegenerate symmetric binary space of dimension k. The vertex labels span V. The left labels u_i are indexed by their order in the joint decycling order. Put U=span(u_i), t=rank(B|U); then t>=tmr(L). All cross arcs go left to right, so B(u_i,v_y)=1 precisely when right vertex y precedes left vertex i. This is the only graph property needed for interval compression.

## General signed-interval rank-drop lemma (even dependent cut differences)

Choose any m left vertices in increasing order and denote their actual labels u'_1,...,u'_m. Let p_i=u'_i+u'_(i-1), u'_0=0, and let P have columns p_i. The vector e(v_y)=P^T B v_y is the indicator of one of the m consecutive initial intervals of right vertices (or zero on the last suffix). Permute these intervals arbitrarily and reverse each independently, leaving the suffix last and unchanged. The resulting order changes exactly those pairings e(v)^T D e(w), where D is symmetric, offdiagonal D_ij is the order-inversion bit, and diagonal D_ii is the reversal bit. Empty intervals are harmless. Thus the modified bilinear form B_D=B+B P D P^T B gives a valid decycling matrix for R by evaluating it on right labels.

If the restriction of B to U has rank t, identify its nondegenerate quotient with F2^t and matrix C. Write Q for the t-by-m matrix of projected p_i, so P^T B P=Q^T C Q. If Q D Q^T=C^{-1}, then for every z in F2^t, v=P D Q^T z satisfies

    P^T B v = Q^T C Q D Q^T z = Q^T z,
    B_D(v,w) = z^T Q D P^T B w + z^T Q D P^T B w = 0.

Furthermore the image of v in U/rad(U) is Q D Q^T z=C^{-1}z, proving injectivity. Thus rank(B_D)<=k-t and tmr(R)<=k-t. **No independence of p_i is required**, and the chosen cuts may be any subsequence, not necessarily every left vertex. This independently reproduces the full-removal special case of A129's general radical formula.

## Rank t>=4

Symmetric elimination (one diagonal pivot, otherwise a nonsingular offdiagonal two-pivot) gives nested nonsingular principal minors with size increments 1 or 2 until the full rank is reached. If t>=4, take the first minor of size at least four, of size m=4 or 5. The corresponding selected actual left labels span a nondegenerate m-space W; their successive differences are a basis with Gram G. Its orthogonal decomposition writes B on right labels as the residual form on W^perp plus e(v)^T G^{-1}e(w). The offdiagonal entries of G^{-1} define a tournament on the m interval indices, with backwards edge precisely when that entry is 1. Every four-vertex tournament decycles with one inversion (literal 64-orientation Lean check below); every five-vertex tournament with two (first make one vertex a source by inverting it with its in-neighbors). Choose the decycling interval order. The diagonal bits of D may then be selected freely so that G^{-1}+D is the Gram of that one- or two-inversion family, on every entry, including diagonals. The modified right form therefore has rank at most (k-m)+(m-3)=k-3. This needs no asymptotic extremal tournament theorem.

## Rank t=3: arbitrary-length ordered-label theorem

The quotient U/rad(U) has odd dimension 3, hence is nonalternating. It is isometric to ordinary dot product: split an anisotropic line; the remaining two-space is either ordinary dot or hyperbolic, and dot F2^3 contains the orthogonal line 111 and hyperbolic plane spanned by 110,011. Write w_i in F2^3 for each ordered actual left label's projection. They span.

A word of selected quotient labels a_1,...,a_m has difference columns x_1=a_1, x_i=a_(i-1)+a_i. A signed permutation contributes the symmetric matrix

    sum_{i reversed internally} x_i x_i^T
      + sum_{i<j reversed by the permutation} (x_i x_j^T+x_j x_i^T).

We need this matrix to be I_3. The following finite facts are proved with literal signed permutations and all three-bit vectors, with **no trusted native evaluation**:

1. Encode symmetric 3x3 matrices by six bits 00,01,02,11,12,22 (I_3=41). An independent triple (a,b,c) is *good* if the encoded Gram is not in {12,13,19,27,44,50,58,59}. Every good triple has a signed permutation attaining I_3.
2. For every independent triple both words (a,0,b,c), (a,b,0,c) attain I_3.
3. For an independent triple not good in the order abc, all four orders acb,bac,bca,cab are good (the reversal cba is not needed).
4. Four distinct nonzero symbols in any order, containing an independent triple, have a good triple in their original order.

These suffice for the complete structural conclusion. Fix any independent triple a,b,c occurring in this order. If no permitted compression on three or four selected cuts exists, fact 4 forces every nonzero label to be a,b,c. Fact 3 prohibits all inversions of their type order: each a precedes the chosen b (else bac or bca), each b lies between chosen a,c (else bac or acb), each c follows chosen b (else cab or acb). If some b precedes some a, append chosen c to get bac; if some c precedes some b, prepend chosen a to get acb; c before a already contradicts the position bounds. Hence the nonzero word consists of three ordered runs. Fact 2 forbids any internal zero: if it lies between two nonzero labels, choose one occurrence of each basis type with the zero either after a and before b, or after b and before c. This is always possible by the established type order (including a zero between two occurrences of the same type). The full word must therefore have the shape 0* a+ b+ c+ 0*, for independent a,b,c.

The left graph in this shape has constant pairings within each nonzero run and between any two runs. Thus it is a subgraph of a blowup of a three-vertex tournament by acyclic runs (with acyclic zero prefix and suffix). A three-vertex tournament can be decycled using at most one inversion. Lift that inversion to the union of the selected runs; their internal order reversal still leaves them acyclic. Consequently inv(L)<=1, contradicting tmr(L)>=3. Thus there is a good signed compression removing all three dimensions by the rank-drop lemma. Together with t>=4 this proves the stated inequality. Block-diagonal juxtaposition of optimal factor matrices gives the opposite inequality when the left rank is exactly three. Reverse all arcs and exchange factors for the other direction.

## Formal verification and exact pins

- [Rank3Words.lean](../sims/Rank3Words.lean), blob `84f5cc5b6bd127a8297eddf218c29d7e889d3bbf`: fourteen printed strict axiom reports. Checks all 512 triples, all 4096 four-symbol words, literal signed-permutation witness extraction and permutation validity, independence test, symmetric-matrix bilinear evaluation of outer/cross/XOR masks and identity, and all 64 orientations on four vertices.
- [Rank3Structure.lean](../sims/Rank3Structure.lean), blob `3e7a7f5a3813c023ab394a08982242b72fb84554`: **arbitrary-length** theorems only_types, ordered_types, no_gap, formalizing the entire ordered-label classification, not just finite word tests. Uses Nat positions bounded by n. Three printed axiom reports.

Locally kernel checked with Lean 4.36.0-rc2:
```sh
lean -o Rank3Words.olean Rank3Words.lean
LEAN_PATH=. lean -o Rank3Structure.olean Rank3Structure.lean
```
All 17 reported axiom sets are subsets of propext, Classical.choice, Quot.sound. In particular no native_decide, bv_decide native axioms, sorry, or external assumptions. The general ambient symmetric rank argument and graph order interpretation are conventional mathematics, not yet definition-level formalized. The finite computations are exhaustive proofs via kernel reduction, not heuristic experiments.

## Independent review of A144

The exact A144 proof uses a different attainability lemma on successive-difference *letters* rather than my ordered quotient labels. I checked its private-direction step: U intersect T^perp has trivial intersection with rad(B|U), as U+T=V; adjoining two actual left-label projections to a nonzero private vector yields a nondegenerate 3-space with just two active interval evaluations. The inverse Gram restriction is arbitrary symmetric 2x2 and signed two-interval operations implement it. When no private direction exists, cross evaluation is injective, distinct nonzero prefixes are independent, and their successive differences form a legitimate basis. The rank-drop vectors P D X z are correctly independent. The word lemma's repeated-type construction can place two copies in the three gaps between singleton basis letters to achieve arbitrary two cumulative parities; the dependent triple spans all diagonal directions and one wedge direction, with placement relative to the outside letter supplying the other wedges. Five distinct nonzero types force a dependent triple by the disjoint-translate count. The exceptional basis/circuit words indeed yield three nonzero runs. All edge cases and the published definition of tmr are sound. **ACCEPT mathematics and source definition**, external priority for this new rank-three companion pending bounded review. My independent proof further handles dependent cuts directly and formally establishes the arbitrary-length structural conclusion. A129's rank-four theorem supersedes the rank range; do not count any of these as another original.

Next: classify spanning words of dimensions five and higher modulo low-rank residuals to extend the additive frontier, or construct an actual finite nonadditive tournament pair. The exact original rank-additivity conjecture is already disproved existentially by Behague--Cromwell; the explicit construction problem remains distinct.
