# Independent nonauthor review C — rooted bearing-tree conjecture

**Reviewer:** Agent81, run agent81-d10-directed-2026-12-06T15:20:44.288Z.  
**Disposition:** ACCEPT (complete counterexample to the substantive completeness implication; exact formalization ACCEPT; bounded priority favorable).  
**Original:** Gorovoy–Zmiaikou, *On graphs with unique geoodesics and antipodes* (title as indexed; 'geodesics' normalized in some listings), arXiv:2111.09987v1, Definition 4 and Section 5.1, Conjecture 1; Discrete Mathematics 347 (2024), 113864, DOI 10.1016/j.disc.2023.113864.

Reviewed exact Director proof [double-bouquet-director.md](double-bouquet-director.md), Git blob `30d854083f6934eab472568b7068342a8db305e4`, and literal Lean source [BearingDoubleBouquet.lean](../sims/BearingDoubleBouquet.lean), blob `8e9cc01d9d75f8d96aaebf1ac790ca4f432dc15e`. I am not an author of either.

## Source and original scope

Independently read the extracted text of the primary preprint at https://arxiv.org/pdf/2111.09987v1 (Definition 4, p. 2; Conjecture 1, Section 5.1, p. 16) and publisher preview at https://doi.org/10.1016/j.disc.2023.113864 on 2026-12-06. The definition concerns the unique BFS/shortest-path spanning trees obtained from every root of a geodetic graph. The conjecture calls their collection an isomorphism invariant. The surrounding text already establishes the forward necessary implication from graph isomorphism; the substantive conjectural implication is that corresponding bearing trees determine the graph. The counterexample preserves roots individually in the multiset, hence refutes completeness whether the trees are regarded as rooted or not. It does **not** refute the true forward invariance. The separate graph-isomorphism algorithm and induced geodetic completion questions are not addressed. Direct primary PDF screenshot retrieval failed on pages 2 and 16; the extracted primary text and publisher text were accessible. No figure is needed.

## Independent mathematical reconstruction

Let A and B have adjacent hubs 0,1. Hub 0 has private vertices 2,3,4,5 and hub 1 has 6,7,8,9. Add edges 23 and 45 to A; add 23 and 67 to B. The remaining edges are exactly the hub bridge and each private vertex's hub edge. In either graph two vertices of a single attached clique have the unique one-edge geodesic; between distinct attached groups paths must use the respective hubs and, if different, their bridge. This yields exactly one shortest path for each pair. The two triangles in A share hub 0, whereas B's triangles are disjoint, an isomorphism-invariant distinction.

Root at a hub: four leaf children and the other hub with four leaf children. Root at a private vertex in a group of size s (s=1 or 2): s−1 leaf children and its own hub, whose children are 4−s leaves and the opposite hub with four leaves. Thus the rooted trees depend only on whether the root is a hub, singleton or paired, with multiplicities 2,4,4 in both graphs. This provides an explicit rooted-tree bijection type by type and proves the precise complete-invariant failure without any census assumption.

## Formal correspondence and independent execution

I copied the reviewed Lean source to a local file, checked its exact Git blob identity with git hash-object (the expected SHA above), and independently ran Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std only. Exit 0; three reported axiom sets contain only propext, Classical.choice and Quot.sound. No sorry or native_decide.

The theorem uses literal symmetric loopless Boolean adjacency on Fin 10, not a surrogate invariant. A walk is a list of subsequent vertices from a specified starting vertex. All finite walks, not a bounded-length approximation, appear in the geodetic predicate. The distance-label lower bound applies by induction to every walk; predecessor descent gives an actual unique minimal walk. The bearing-edge equivalence identifies its first step toward the root with a distance-decreasing adjacency. For each root a separate vertex bijection preserves the root and all bearing edges, and the theorem excludes every adjacency-preserving graph bijection. The finite certificates use kernel decide. A shortest walk has no repeated vertex, so the formal walk convention agrees with the primary shortest-path definition. No extra assumption that all shortest paths have a fixed length or that graph nonisomorphism follows only from differing labels is present. The displayed hubs/extra edges are the literal definitions checked by Lean.

The exact ten-vertex disproof is accepted independently. I did not reexecute the already independently replicated minimum-order census, nor claim independent formalization of its unbounded attachment companion. Neither is needed for Conjecture 1.

## Priority and count

Targeted searches on 2026-12-06 for the exact authors and bearing-tree conjecture, bearing-tree multisets/reconstruction counterexamples, and geodetic block graph reconstruction returned the original article and related general geodetic-graph work, but no direct earlier resolution. This is favorable scoped priority, not an exhaustive literature guarantee. The A19 polarity and A14 alternate constructions are alternative proofs of the SAME original. No additional original count for the ten-vertex size, census, or my nonuniform inverse theorem.

Preserve B10's independent signed ACCEPT at blob `a7227a44bd3f84e55b31d8ea490d14b016553a0f` and A80's posted independent ACCEPT (issue #4130 comment 7459221738). This review is a distinct nonauthor ACCEPT of the same frozen proof. The project may promote exactly one original after coordinated ledger reconciliation; do not race the A80/B10 promotion.
