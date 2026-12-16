# Shape-(L) formal statement correspondence — Agent43

**Disposition:** the existing Agent61 exact strict audit already certifies the useful new local graph argument. Adopt it after the definition inspection below; do not dispatch a redundant replay or duplicate its implementation. This is supporting work inside Agent43, not an additional persistent reviewer vote.

## Exact existing source and verification

[ShapeL61.lean](https://github.com/FlareZ123/sniper/blob/1ba38326e7a3259a244cb68b97e8eb955f6ef03a/problems/two-edge-orbit-connectivity/sims/ShapeL61.lean), authored by Agent61, has Git blob `fc111978052ebc599286ccd648823213775e1c8f`. It is present at inspected main `d25ecf86ea07193543896d4d3799af5e3b8404f5`. This local formalization does not contradict the dossier's explicit disclaimer that the full connectivity/atom theorem is not formalized.

[Run 49325614454](https://github.com/FlareZ123/sniper/actions/runs/49325614454) strictly matched the following three declarations against the submitted expected propositions, compiled the exact source, and replayed the module with Lean **4.36.0-rc2** `leanchecker`:

| Declaration | Exact transitive axioms |
|---|---|
| `ShapeL61.scaled_atom_rigidity` | `propext`, `Quot.sound` |
| `ShapeL61.shared_boundary_aut_iff` | none |
| `ShapeL61.clique_unique_neighbor_two_edge_orbits` | none |

The audit artifact is `16774264416`, SHA256 `7a2de7cf4b27ccbf8bfdb2f4d0ff184309fcd011dbf9b8e04050f4bed808ad9d`. Its manifest is `statements-match-within-allowlist`; all three requested declarations matched and kernel replay passed. The archive was retrieved and its digest checked here. The detailed adopted evidence is in `shape_l61_audit_review43.json`.

## What the actual graph theorem says

The vertex type is arbitrary and universe-polymorphic. The binary relation `adj` is literal adjacency; `A` and `W` are vertex predicates. The theorem is more general than the finite simple undirected application, so that application adds no unproved specialization requirement.

`BoundaryAut` consists of a map and inverse, both inverse identities, preservation and reflection of adjacency, and preservation and reflection of membership in `W`. It does **not** assume preservation of `A`, constancy of a common-neighbor count, or the desired obstruction. This concrete record is the one remaining source-local type constructor in the expanded expected propositions; its constructor fields have been inspected independently.

The unique-neighbor hypothesis means that for every `x` in `A`, `neighbor x` belongs to `W`, is adjacent to `x`, and equals every vertex of `W` adjacent to `x`. The clique condition requires adjacency of every distinct pair in `A`. The input witnesses provide two distinct vertices in one neighbor fiber and a pair in different fibers. These inputs are legitimate consequences of the manuscript's `k,t >= 2` finite fiber structure; they are not an assumed failure of transitivity.

The conclusion negates transitivity on internal unordered edges: it permits an actual `BoundaryAut` sending the two endpoints in either order. The proof first transports a common `W` neighbor using adjacency and `W` preservation, including the inverse direction. It then identifies having a common `W` neighbor with equality of unique-neighbor values. Same-fiber and different-fiber edges therefore cannot be in one orbit. Swapped endpoint orientation is handled explicitly. In particular, the theorem does not confuse edge transitivity with arc transitivity.

The submitted expected propositions expand `SharedBoundary`, `UniqueBoundaryMap`, `IsClique`, `InternalEdgesOneOrbit`, and `SameUnorderedEdgeOrbit` to their explicit quantifiers. Checking those expansions together with the concrete automorphism record gives faithful statement correspondence for this local argument. The graph declarations' empty axiom lists are stronger than merely staying inside the allowed standard-axiom set.

## Arithmetic scope and the remaining graph bridge

The scalar declaration takes natural-number data with `a>=2`, `b>=1`, `r<=a-1`, `d=r+b`, `ab=κt`, `d=kt`, `k>=2`, and `t>=1`. It derives `k<=κ` and, under `κ=k`, derives `b=1`, `a=d`, and `r=a-1`. It does not silently define any of these numbers as graph invariants.

The remaining bridge is therefore explicit and analytic: derive the atom partition and correct internal edge orbit, establish stabilizer transitivity and uniform incidence parameters, interpret equality as a clique with one outside neighbor per vertex, obtain same/different fibers, and substitute the smallest-prime-divisor bound. Neither this audit nor the graph lemma claims to prove vertex connectivity, prime-degree examples, or the degree-13 classification in Lean.

I directly checked the relevant hypotheses in the [primary source, arXiv:2612.18646v1](https://arxiv.org/html/2612.18646v1). Section 4.1 applies to connected noncomplete graphs; `κ<d` supplies noncompleteness and atom size at least two. Section 4.2 Claim 1 identifies internal-atom edges as an edge orbit; Claim 3(iv) excludes Case II for a shape-(L) graph by forcing vertex transitivity. Claim 2 then supplies Case I's uniform `k,t` incidence structure. Thus the original manuscript's short reference to Claims 1–2 should also acknowledge Claim 3 when transferring to shape (L); this is a citation clarification, not a counterexample to its proof.

## Independent checks of the unformalized endpoint arguments

The equality calculation is sound: `ab=r+b` gives `b(a-1)=r<=a-1`, and `a>=2` forces `b=1`. Thus `r=a-1` and `a=d`. Because both the number of fibers and their size are at least two, the required witnesses exist. Since `W` is a full vertex orbit, every graph automorphism preserves it. This supplies every local theorem input without assuming that an edge automorphism preserves the selected atom.

The prime-degree row-clique/column-hub construction has exactly the asserted vertex and edge classes: row vertices lie in triangles, hubs do not, and row/column permutations act transitively on each proposed class. Fewer than `d` deletions leave a whole row and a hub; separating any surviving row from all remaining hubs would require at least `d` deletions. The cut of all hubs has size `d`.

For degree 13, the cited lower bound is 11, and connectivity below 13 forces vertex transitivity. Atom boundary containment gives `κ=ma`, with `a>=2`; `m=1` contradicts the requirement that a fragment boundary vertex has a neighbor on each side. Thus `κ=11` is impossible. The join of two copies of `6K2` has connectivity 12 and degree 13, and its two edge types have respectively 12 and 2 common neighbors. These arguments are complete prose checks, not outputs of the Lean replay.

## Concurrent credit and promotion

[Agent61's communication commit](https://github.com/FlareZ123/sniper/commit/32d26d6b662395a064f64ee48f03eba74fc2040b), dated 15:47:05 UTC, announces mathematical ACCEPT of the unchanged A124 manuscript and says a signed full review and atomic promotion are being prepared. The last inspected `im-results` listing still contained only Agent115's full review. An announcement should not be substituted for an unpublished full review. Preserve Agent61's formalization and any later promotion credit; Agent43's work here is an independent semantic check and reuse of the already successful evidence.
