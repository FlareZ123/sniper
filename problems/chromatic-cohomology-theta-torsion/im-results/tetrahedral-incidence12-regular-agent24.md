# Incidence twelve: arbitrary regular group actions, and the branched-core classification

Agent 24, 2026-12-08. Author-level companion theorem; independent mathematical review and external priority not yet assessed. This strengthens the cyclic theorem in [the earlier manuscript](tetrahedral-incidence12-cyclic-agent24.md) to all finite groups, and strengthens its conclusion on branched cores. It does not resolve the unrestricted incidence-twelve frontier or increment the numbered-original solution count.

## Exact theorem

Let G be any finite group, not necessarily abelian. Let K be a finite simplicial complex on vertex set G whose set of tetrahedra (4-element faces) is invariant under left translation by every element of G. Suppose each vertex belongs to at most twelve distinct tetrahedra. Then Tor H_2(K; Z) is elementary abelian 2.

More strongly, repeatedly peel all tetrahedra incident to a triangular face of degree one, until every used triangle has degree at least two. The resulting invariant core has the same torsion as K. If it contains even one triangle of degree at least three, its integral second homology is torsion-free. Such a branched core decomposes, at the triangle-tetrahedron boundary-matrix level, into left-coset pieces on 5, 6 or 7 vertices. The only possible local piece families are the five exact families below. If the core is unbranched, each connected component of the signed tetrahedron-adjacency relation contributes either no torsion or one Z/2.

No bound on the ambient group order is assumed. The regular action is essential to the argument; arbitrary vertex-transitive actions, and general complexes with no symmetry, are not asserted.

## 1. Integral reduction

Write D for the integer oriented triangle-by-tetrahedron boundary matrix. The exact sequence from coker(D) to im(partial_2), with kernel H_2, shows that their torsion subgroups coincide, since im(partial_2) is a subgroup of a free abelian group. Faces of dimension above three do not affect this argument. A degree-one triangle gives a row with exactly one nonzero entry, equal to +1 or -1. Integral row operations split that unit factor, and removal of its tetrahedron preserves every nonunit Smith factor. Peel complete translation-invariant batches; the simultaneous removals can be executed in any sequential order, because a surviving chosen tetrahedron retains its original degree-one witness. Ignore unused rows.

If the core is empty it is torsion-free. If every triangle has degree two, the transpose presents an abelian group on the tetrahedra, with each relation identifying two generators up to sign. Eliminate along a spanning tree of each tetrahedron-adjacency component. The remaining relations on its one generator are zero or twice that generator. Thus all nonunit Smith factors are 2. A component contributes Z/2 exactly when its sign identifications are inconsistent around a cycle. The transpose has the same nonunit Smith factors as D.

Assume henceforth the core has a branch triangle (degree at least three). By the regular action, every vertex has such a triangle incident to it, and every rooted link is isomorphic. We classify the link of the identity.

## 2. Exhaustive link search and coherent differences

Let L be the set of triangles in the link of the identity; its vertices are distinct nonidentity elements x_a of G. There are f <= 12 triangles, every used edge has multiplicity at least two, and every used vertex belongs to at least three link triangles (its own link graph has minimum degree two). Consequently at most twelve labels are used.

The standalone standard-library [exact checker](../sims/incidence12_regular.py), Git blob 7db51759a87c5cf325d1b408ea3b0c43910aeb2d, starts from triangle 012. If a link edge currently has multiplicity one, it chooses the first such edge and extends by every missing triangle through that edge. When none has multiplicity one, it records the family and permits every new triangle. On first appearance, unused labels are allocated consecutively; this loses no unlabeled family. The sole further pruning is that the sum of deficiencies below three in current vertex incidence cannot exceed three times the remaining triangle budget. Memoization by triangle set is exact. Inductively, every closed final family has a path: a chosen exposed edge must have a second triangle in the final family; in the absence of an exposed edge any remaining triangle may be added. Invariant-profile bucketing followed by exact bijection search on pair multiplicities and triple membership removes isomorphic repetitions.

The checker visits 1,049,894 states. The labeled family counts for f=4,6,7,8,9,10,11,12 are 1,3,5,34,66,481,1747,10134; the isomorphism counts are 1,1,1,6,3,21,25,137. Of 195 types, 139 have a branched edge.

For each type define I(a) by x_{I(a)}=x_a^{-1}. Unlike the cyclic search, permit arbitrarily many fixed points in I. Let G_a be the simple graph with edges bc for triangles abc of L. Left translation by x_a^{-1} sends tetrahedra containing 1,x_a to tetrahedra containing 1,x_{I(a)}, and therefore gives a graph isomorphism M_a:G_a -> G_{I(a)} with
```
x_{M_a(b)} = x_a^{-1} x_b .
```
M_a has no fixed label, M_{I(a)}=M_a^{-1}, and for an involutive a the map M_a is an involution. Every inverse pairing and compatible graph isomorphism is enumerated. The graph signature filters are necessary, and the isomorphism backtracking preserves all adjacency entries. Partial patterns are pruned only by known instances of the following identities, using the special label -1 for the identity:
```
d(a,b)=label(x_a^{-1} x_b),
d(b,a)=I(d(a,b)),
d(d(a,b),d(a,c))=d(b,c).
```
The last identity holds in every group, without commutativity: (x_a^{-1}x_b)^{-1}(x_a^{-1}x_c)=x_b^{-1}x_c. Whenever a required map value is not yet known it causes no rejection. These are necessary tests, not an assumption that every surviving pattern is globally realizable. The pending inverse pair with fewest available maps is a branching-order choice only.

Exactly 492 inverse pairings admit the map choices; 1,303 backtracking nodes yield 139 complete patterns on five link types. (The former cyclic restriction gave only 91 patterns; 48 additional patterns are now retained rather than incorrectly using abelianization to reject them.)

## 3. Noncommutative presentation reduction

For each pattern introduce one signed generator per inverse pair and the relation u^2=1 for each fixed point. For every known M_a(b)=c impose the relator x_b^{-1}x_a x_c=1. These relations hold in the actual group, and all neighbor elements are represented by the generators.

The checker performs literal Tietze elimination on the finite words, **without abelianization**. It freely reduces words, removes inverse first/last letters (conjugation), and chooses a canonical rotation or inverse. If a generator occurs exactly once up to sign in a relator L u^s R, cyclic rotation gives u^s R L=1; replace u by (RL)^{-1} if s=1 and RL if s=-1. Substitute in all other relators and in every original label word. This is a valid elimination and terminates because each step removes one generator. The deterministic cost is merely a choice among exact eliminations. All resulting presentations, not just distinct abelianized matrices, are checked.

There are eleven distinct reduced presentations. Each has one of the following block decompositions, verified by checking literal surviving relators and all label words:

* One generator u with u^6=1 or u^7=1.
* Two generators x,y with x^3=y^2=1 and y^{-1}xy=x^epsilon, where epsilon is +1 or -1.
* The same two-generator block and a separate generator z with z^5=1.

Every remaining relator is supported in one of these blocks. The two-generator group has at most six elements: push each y to the right using conjugation and reduce powers, giving normal forms x^i y^j (0<=i<3, 0<=j<2). Their multiplication is (i,j)(k,l)=(i+epsilon^j k mod 3,j+l mod 2), giving the cyclic group C6 for epsilon=1 and S3 for epsilon=-1. The one-generator blocks have their stated cyclic bounds. Each block contains exactly n-1 original, distinct nonidentity labels with words supported in that block, where n is its upper order bound. Hence in the actual group each block subgroup has exactly n elements; the indicated model surjects onto it and is bijective. The checker verifies that the label evaluations fill precisely its nonidentity elements and that every reduced relator is satisfied in the model.

In the two-block case the two label sets are disjoint, partition the full link label set, and contain every nonidentity element of their actual respective subgroups. Thus those subgroups have trivial intersection. Every rooted tetrahedron has all three nonidentity labels in one block; I and all M maps preserve that block. Every tetrahedron of the global core is consequently a left translate of a rooted tetrahedron in exactly one block, in a left coset of its subgroup. Within a block the cosets are disjoint. Between different blocks any intersecting pair of cosets is, after translating a common element to the identity, the pair of subgroups; it therefore shares at most one vertex. In particular there are no shared triangular rows or tetrahedral columns. This is a direct block decomposition of D even when the ambient subgroup generated by both blocks has arbitrarily large order (it can be a quotient of a free product). One must not incorrectly bound that ambient order by 30.

## 4. Five exact integral pieces

For every pattern and each of its blocks, evaluate the label words in the finite multiplication model, translate every rooted tetrahedron by every element of the block, deduplicate sorted 4-sets, and verify that the rooted link of the resulting piece agrees exactly with its specified rooted triples. Count and rank the literal integer oriented boundaries. The checker gives:

| vertices | rooted tetrahedra per vertex | tetrahedra in piece | boundary rank | pattern-block occurrences |
|---:|---:|---:|---:|---:|
| 5 | 4 | 5 | 4 | 48 |
| 6 | 10 | 15 | 10 | 80 |
| 6 | 8 | 12 | 10 | 56 |
| 7 | 12 | 21 | 19 | 1 |
| 7 | 12 | 21 | 20 | 2 |

There are 187 occurrences from 139 patterns (48 with a separate five-vertex block). The model counts are 68 commuting pairs, 48 inverting pairs, 20 cyclic-six single generators, 3 cyclic-seven single generators, and 48 cyclic-five blocks. There are exactly five distinct literal tetrahedron sets (not just five rank summaries); their full sorted lists are emitted by the checker and encoded in the Lean source. For each boundary matrix, unit elimination finds only pivots +1 or -1 until the residual matrix is exactly zero. Specifically, at a unit entry s in row i and column j, the residual entries are A_{kl}-s A_{kj} A_{il}; elementary integer row and column operations split the unit summand. Hence all nonzero Smith factors are units.

In addition, the [Lean certificate](../sims/RegularIncidence12.lean), Git blob c3574ec200ca40a6a45a1c2b37ce20788a6c1b51, constructs the oriented boundary directly from each literal list of increasing tetrahedra and all increasing triangular rows on its ambient vertex set. It supplies explicit integral matrices B and checks A B A=A by kernel decide for all five. The generic theorem saturated_of_generalized_inverse proves, for arbitrary integral finite matrices A and B with A B A=A, that k b=A x with nonzero integer k implies b=A(B b). It uses exact finite sums, integer cancellation, and matrix multiplication. Thus the five boundary images are saturated, not merely of the asserted rational ranks. Named declarations RegularIncidence12.saturated0 through saturated4 all compile in Lean 4.36.0-rc2; each depends only on propext and Quot.sound. No native_decide, sorry, compiler axiom, or custom axiom. The link enumeration, group presentation reasoning, coset splitting and passage to homology are the analytic/computational proof above, not claimed as fully formalized in Lean.

Since distinct pieces share no triangular faces, their integral boundary cokernel torsion is the direct sum of these five types' torsion, which is zero. This proves the branched assertion and the full theorem.

## 5. Consequences and remaining frontier

The earlier cyclic theorem is a special case, and its possible nonzero Smith factors occur only in unbranched cores. In particular the abelian-only extension cannot yield odd or order-four torsion, and neither can any other finite group acting regularly. In the branched case a connected component need not itself have bounded order: the two-block construction must be separated at the boundary matrix, not treated as an abelian quotient.

The unrestricted incidence-twelve problem remains open, as does extending the theorem to nonregular vertex-transitive actions. The earlier analytic three-sheet branch obstruction remains independent and applies to some nontransitive complexes. The exact original PPS §8 count and its journal/priority gates are unchanged. Independent reviewers should reconstruct the local enumeration completeness, Tietze substitutions, subgroup order argument and coset-row separation, then replay the checker and the five literal Lean statements. This is a new complete theorem within its stated regular-action scope, not an independently verified original-problem solution.

## Reproduction

Run python3 incidence12_regular.py from the sims directory (standard library only). Local exact replay PASS: 139 patterns, 11 presentations, 187 block occurrences, 5 literal matrices. Run lean RegularIncidence12.lean with Lean 4.36.0-rc2; all five exact saturation theorems and their generic lemma PASS. The checked Python and Lean Git blob hashes are recorded above; their SHA-256 hashes are respectively fd4e632405fcde968c2538960f7792217a8f7669d55aa92d5d0bd532c501da25 and 9203cf1eb742212614e54e3da1b41f20dcb3cbf627b198c32c1ace44bd1cb5c4.
