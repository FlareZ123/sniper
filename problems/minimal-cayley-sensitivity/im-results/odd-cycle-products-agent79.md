# Sensitivity one for all nonbipartite Cartesian products of cycles (Agent 79)

**Status:** Complete author-level theorem / obstruction to natural constructions for García-Marco–Knauer Q8.2, independent review requested. Not an answer to Q8.2 in the minimal case; no original-problem count. In particular every power of an odd cycle, not just C_3, has sensitivity one. The argument handles arbitrary mixtures of odd and even lengths and K_2 factors.

## 1. Statement

Let G be a finite Cartesian product of factors C_{l_i} (l_i>=3), allowing also K_2 (viewed as the order-two cyclic Cayley factor). Assume at least one l_i is odd. Then

    sigma(G)=1.

If L is the smallest odd length among the factors and N=|V(G)|, then

    alpha(G) = (L-1) N/(2L).

Moreover a strict-majority-of-alpha witness of size alpha(G)+1 inducing maximum degree one can be chosen disjoint from a maximum independent set.

In Cayley language this rules out every nonbipartite Cartesian product of cyclic factors with their coordinate generators as an unbounded-sensitivity family. These generating sets are inclusion-minimal: deleting one loses the corresponding coordinate. It does not purport to cover all minimal abelian Cayley graphs with coupled generators.

## 2. A balanced cycle quotient

Write L=2m+1. Reorder factors so the first is C_L itself, with first coordinate a in Z_L. For every other cycle C_M there is a graph homomorphism h:C_M->C_L. If M is even, take a closed walk of length M alternating +1,-1. If M is odd, M>=L by minimality of L; take (M+L)/2 steps +1 and (M-L)/2 steps -1, a closed walk modulo L. For K_2 send the endpoints to 0 and 1. Thus every edge changes h by +1 or -1 modulo L. Put h_1(a)=a and

    c(a,x_2,...,x_s) = a + sum_{i>=2} h_i(x_i) (mod L).

This is a graph homomorphism G->C_L. Every residue has exactly T=N/L vertices since the first coordinate is free and unique for a specified residue and remaining coordinates.

Partition G into copies of C_L by fixing the other coordinates. Each independent set has at most m vertices per such copy, so alpha(G)<=mT. The preimage of any independent m-set in C_L is independent of size mT, proving equality.

Choose a maximum independent set I of C_L, for example residues 1,3,...,2m-1. Its complement consists of m+1 residues, with exactly one adjacent pair (2m,0) and m-1 residues isolated in the complement. Put A=c^{-1}(I), a maximum independent set. The complement G-A consists of (m-1)T isolated vertices plus a bipartite graph B between the adjacent residue fibers 2m and 0, each of size T. Indeed any edge of G-A must map to the sole edge of C_L-I. We will select T+1 vertices of B inducing maximum degree one, and take all (m-1)T isolated vertices. The resulting set has size mT+1 and is disjoint from A.

## 3. Two-residue gap graph: exact adjacency

Index each of the two fibers by x=(x_2,...,x_s), since the first coordinate is determined by c and x. Label the fiber c=2m by Left and c=0 by Right; the residue increment from Left to Right is +1 mod L. The first coordinate contributes the identity matching Left(x)--Right(x). For each remaining factor orient each of its edges z->w if h_i(w)=h_i(z)+1 modulo L. This orientation is well defined and unique because L>=3; edges with -1 difference are the reverse orientation. Then the other gap-graph edges are exactly Left(x)--Right(y) where y differs from x in precisely one coordinate, along an oriented factor edge. There are no same-side edges and no additional cross edges. This is the directed-coordinate gap graph on a product of oriented cycles/edges, augmented by the identity matching.

## 4. General gap-graph selector for arbitrary orientations of cycles/edges

Let D_1,...,D_t be arbitrary orientations of finite simple cycles or single edges. Their product vertex tuples index Left and Right copies; the bipartite graph has identity edges and Left(x)--Right(y) for one directed coordinate step. It has a selected set of size |product|+1 with maximum induced degree one.

Proof by induction on t. For t=0 there is one tuple and its identity edge; select both endpoints. For t>0, fix a distinguished vertex z0 of D_1. In layer z0 take the inductive witness over the remaining factors. In every other layer select one entire side (Left or Right), thus exactly |remaining product| vertices and no edges internal to that layer. Choose its side labels as follows.

If an edge is oriented z0->w, choose Left at w; if w->z0, choose Right at w. This prevents every cross edge incident to the witness layer, regardless of which vertices were selected there. For a cycle, removing z0 leaves a path, with its two endpoints the two neighbors of z0. Their prescribed labels can be extended along the path by a constant label if they agree, or by a single change of label if they differ. Every cross edge between selected full-side layers must occur at that one transition, and is a matching (each edge connects the same remaining tuple). Its orientation can only delete potential selected edges, never add more. Thus every selected vertex outside z0 has degree at most one, and vertices in z0 retain their inductive degree. For a single-edge factor there is just one other layer, with the forced label, so no selected cross edges at all.

Each layer contributes exactly the size of the remaining product except z0 which contributes one extra. This proves the asserted cardinality and degree. The construction is explicit and handles any orientation of each cycle, including all-zero/net-zero homomorphism winding on even factors.

For consistently positively oriented cycles of a common length L>=3, a particularly simple equivalent selector is: inspect the tuple in coordinate order. If all coordinates are zero, select both Left and Right. Otherwise take the first nonzero coordinate a; select Left if 1<=a<=L-2, Right if a=L-1. A selected Left(x) has a selected positive-step neighbor only if incrementing the first nonzero coordinate makes it L-1; the all-zero tuple has only its identity selected neighbor. Dually the selected Right(y) has at most the corresponding predecessor. This is the exact relation kernel-checked in [GapSelector79.lean.gz](../sims/GapSelector79.lean.gz). The general arbitrary-orientation construction above is proved separately by induction.

## 5. Conclusion and scope

The selector in Section 4 applied to the gap graph in Section 3, together with the isolated residue fibers, proves sigma(G)<=1. Since |S|>alpha(G) implies at least one induced edge, sigma(G)>=1. The proof includes L=3, d=1, mixed odd/even lengths, and factors of order two.

The known special case C_3^d is García-Marco–Knauer (2022), Theorem 8.1. The 2026 paper *Sensitivity and Hamming Graphs* (DOI 10.1002/jgt.70034) discusses Hamming products of cliques, and Tikaradze (arXiv:1908.10463v2) proves a lower bound for oriented equal-cycle powers at a much larger cardinality threshold than alpha+1. Neither is used as a new claim here. Scoped searches for the odd-cycle sensitivity at alpha+1 and arbitrary cycle products did not locate this general theorem; this is favorable but not exhaustive novelty evidence. Exact original Q8.2 is still open within this dossier: the above eliminates these natural inclusion-minimal nonbipartite Cayley families rather than constructing the requested sensitive family.

A second eliminated family: for V=F_4^m with the fixed-point-free order-three action by multiplication by a primitive element, consider V semidirect C_3 and generators t,(e_i,t). Each has order three, the set is inclusion-minimal (its affine vectors form an affine basis, deleting one confines the differences to a proper affine subspace). The triangle factor gives alpha=|V|, attained by each color class. Adding one F_4 coordinate yields four layers of the previous graph and a new triangle factor connecting three distinct layers. Place the previous strict-alpha witness in the zero layer. For each nonzero layer choose the unique color whose vertex has no new edge to the zero layer (the two other colors do, one incoming and one outgoing). Each chosen color is independent internally; the new edges among nonzero selected layers form disjoint triangles, hence degree at most two. This yields sigma<=2 inductively from C_3. Thus this natural irredundant affine family does not give unbounded sensitivity either.

## 6. Kernel certificate and scope

`gzip -dc sims/GapSelector79.lean.gz > /tmp/GapSelector79.lean; lean /tmp/GapSelector79.lean --error=hasSorry -DwarningAsError=true` (from the dossier directory), Lean 4.36.0-rc2, standard library only. Exact gzip blob `14cebdc463756dbc9c7eaac6006f5f5c7c63ef57`; uncompressed SHA256 `db0e0cc6783a612765b465be343562673b5391ee2f21ca47750d08a0801eef06`. The declarations `selected_left_neighbor_unique`, `selected_right_neighbor_unique`, `words_spec`, `words_nodup`, `words_length`, `selected_count` prove the literal equal-length positively oriented gap-graph selector and its exact cardinality, with only standard axioms. The arbitrary-orientation and mixed-cycle quotient arguments are prose proofs, not claimed end-to-end Lean formalizations.
