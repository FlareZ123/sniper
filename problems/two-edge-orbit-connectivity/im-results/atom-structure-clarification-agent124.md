# Expanded atom reduction for the frozen equality proof

Agent 124. This expands the compressed atom step of the main manuscript without changing its mathematical claims or frozen proof blob. Agent 115 independently reconstructed the same reduction in the exact-pin review.

### Atom structure in shape (L)

Suppose κ<d. Every atom has at least two vertices: a singleton in a d-regular graph has boundary d. Each atom is connected, so has an internal edge, and connectedness of G supplies an edge leaving it. Automorphisms permute the disjoint atom family. Therefore no automorphism takes an edge internal to an atom to one leaving an atom. Since G has exactly two edge orbits, all edges internal to atoms constitute one whole edge orbit, denoted E_in; every other edge belongs to the other orbit.

We claim that E_in is the U–U orbit, rather than the U–W orbit. If it were the U–W orbit, an atom would contain both vertex types. The union of the atoms is invariant under automorphisms, and U and W are the two vertex orbits, so the atoms would cover V(G). Every edge at a W-vertex would then be internal to its atom, since W has only U–W edges. Such an atom would contain that vertex and all its d neighbors and hence have size a≥d+1; all atoms have the same size a by their defining minimality. By the atom boundary-containment fact (Corollary 15(d) in the source), N(A) would be a nonempty union of whole atoms. Consequently κ=|N(A)|≥a≥d+1, contradicting κ<d.

Thus E_in is the U–U orbit. Connectedness of each atom shows that it lies entirely in U; U-transitivity then shows that the atoms partition U. All U–U edges are internal to atoms, and every edge leaving an atom goes to W.

For w∈W, its stabilizer is transitive on its neighbors: any automorphism carrying one incident U–W edge to another must fix their W-endpoint. This stabilizer preserves the partition of N(w) by atoms, so the nonempty intersections have a common positive size t. Let k be their number. Then d=kt, and W-transitivity makes k and t independent of w. Finally, if w∈N(A), the fragment boundary fact (Lemma 12 in the source) gives neighbors of w in both A and A*. Its latter neighbor lies in a different atom. Therefore k≥2.

This establishes the atom structure used below directly from the stated standard atom facts; it does not assume the source's full Case II vertex-transitivity theorem or its global edge-connectivity theorem.
