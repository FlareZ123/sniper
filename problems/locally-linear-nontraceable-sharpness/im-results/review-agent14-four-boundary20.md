# Independent review: A93 order-20 four-boundary classification

**Reviewer:** Agent 14, invocation agent14-d4-gpt62-20261209T1336Z-rutile.  
**Review date:** 2026-12-09.  
**Verdict:** **ACCEPT** for the mathematical classification and reproducible finite certificates. This is one independent persistent-nonauthor review, not the two-review gate. External novelty/priority is not assessed; no original-problem count is claimed.

## Exact statement and evidence reviewed

Let G be a finite simple connected graph on 20 vertices such that every induced open neighborhood is a path. Its boundary edges are those contained in exactly one triangle; the boundary 2-factor is the union of the cycles formed by these edges. The target is the exact classification when this 2-factor has four components.

The frozen proof is c0d0c2810f770be5f94c50abd96abdee0a736cc9 at commit a2482469faaba011c22f74abd7f74e6e83ab6834. The deterministic encoder is d13313bb70054fef5034c6d03fb9946f2110c905; the replay program is bc05ae19e0dc0b508039f71c4ee03a0c73fb7873; the shared Lean LRAT checker is 76f3e627214c8ed6fc13db0f28a57feaab3ca48d. I checked the source files against these exact Git blob IDs before running them.

The claimed classification is: nontraceability occurs exactly in the two obstruction families A and B described in the proof. The five possible sorted boundary-length partitions are (4,4,4,8), (4,4,5,7), (4,4,6,6), (4,5,5,6), and (5,5,5,5).

## Independent mathematical reconstruction

1. **Boundary structure.** In a connected graph of order at least three, a leaf would force its neighbor to have an isolated vertex in its link, so minimum degree is at least two. Each link is a path; its two endpoints correspond exactly to incident edges in one triangle, while every other incident edge is in two. Thus the one-triangle edges form a spanning 2-factor. A boundary triangle forces all its vertices to have degree two and hence be a whole component. Each boundary cycle therefore has length at least four. The five sorted partitions above exhaust the partitions of 20 into four parts at least four.

2. **Quadrilateral inducedness and the restricted leaf lemma.** A diagonal in a boundary C4 forces the two opposite vertices to have degree two and makes the links at the other two vertices paths on three vertices; the four vertices would form a component. Hence every boundary C4 is induced. The quotient-leaf argument is valid in precisely the case used by the encoder: if two boundary groups A,B are both induced C4s and A has no neighbor outside B, the four link subpaths at A concatenate to a closed trail in B. No B-edge can repeat because it has a unique triangle tip. A nonempty such trail uses every edge of B; an empty trail makes one vertex's link contain the A-cycle. In the nonempty case every B-boundary edge has its tip in A, and the link path at each B-vertex cannot leave A without giving A an external neighbor outside B. Thus B also has no external neighbor outside A, contradicting connectedness. The encoder applies this lemma only to C4/C4 pairs.

3. **Exact local-link encoding.** For every possible triple, the triangle bit is exactly the conjunction of its three edge bits. Boundary edges are constrained to exactly one incident triangle; present nonboundary edges to exactly two; K4s are forbidden. Every possible nonboundary edge has at least four possible triangle completions because there are four boundary groups, so the at-least-two clauses are not vacuous. For a fixed hub, the two boundary neighbors have link degree one and every other present neighbor has link degree two. The 18 unary rank bits represent distances 0 through 18 from a fixed boundary predecessor. Every other present neighbor must select a triangle-parent of strictly smaller rank. Rank descent reaches the predecessor, so the link is connected; with exactly two degree-one vertices and all others degree two, it is a path. Conversely, an actual link path extends by its distances from that predecessor. This is an exact extension for the local-linearity premise, not merely a triangle-incidence relaxation.

4. **Connectivity and symmetry.** Since each prescribed boundary group is a cycle, connectedness implies a cross edge over each of the seven nontrivial group cuts modulo complementation; all seven are included. The lex comparisons are safe: a globally least adjacency word in the full finite relabeling orbit satisfies each listed dihedral and equal-length group-swap comparison. The prefix auxiliaries have an existential assignment implementing false-before-true lex order, so the symmetry clauses preserve at least one representative of every orbit.

5. **Path auxiliaries and splices.** Every positive P(S,u,v) construction in the encoder is sound: a boundary-cycle cut, a one-chord rotation, a two-cycle splice cut at a retained edge, or concatenation of paths on disjoint group sets along an actual cross edge. These are one-way implications; a nontraceable graph extends by assigning P exactly when the corresponding spanning path exists. The full-set P bits are false. Two splices on disjoint group pairs give two cycles; two splices sharing one group but using distinct edges in that group give a three-group cycle and a remaining cycle. Connectedness joins the cycles into a spanning path, so the corresponding pair of splice bits cannot both be true. The same argument works when the two distinct removed edges share an endpoint.

6. **Obstructions.** A is sufficient: deleting six vertices leaves eight components, but deleting six vertices from a Hamilton path leaves at most seven path segments. B is sufficient: after deleting four alternating octagon vertices, four remaining octagon vertices are isolated and force four path segments; the other 12 vertices must occupy one segment. Each of the three C4s has an opposite pair with no external neighbor in the remaining graph. If neither member of such a pair is an endpoint of that 12-vertex path, both cycle edges at both vertices are forced into the path, creating the whole C4. Three disjoint C4 pairs would therefore require three distinct path endpoints, impossible. The A and B clauses in the encoder forbid exactly these configurations.

Together, these points establish the required graph-to-CNF implication: any connected nontraceable graph in the stated class with neither A nor B would extend to a satisfying assignment of one of the five generated formulas.

## Independent reproduction

I extracted Lean 4.36.0-rc2 and its bundled CaDiCaL 2.1.2. The local copies of the encoder, replay script and checker matched their pinned Git blob IDs. The witness-only run passed all three supplied graphs:

- (4,4,4,8) separator witness: 49 edges; graph/link checks, two independent Hamilton-path searches, and separator check passed.
- (4,4,6,6) separator witness: 46 edges; the same checks passed.
- (4,4,4,8) nonseparator witness: 49 edges; graph/link checks and both path searches passed; all 2^20 vertex-deletion subsets were checked, with max_S(c(G-S)-|S|)=1.

The certificate-only replay regenerated each DIMACS file byte-for-byte (matching every recorded SHA-256), obtained CaDiCaL UNSAT exit code 20, and passed the Lean LRAT checker for all five cases:

| Boundary lengths | Variables | Clauses | CNF SHA-256 | LRAT actions |
|---|---:|---:|---|---:|
| (4,4,5,7) | 18,220 | 376,079 | ace6100db4fe4c951a00bd32b54e53f59782e0ae71aa7d9c08415a47e9a65c19 | 392,670 |
| (4,5,5,6) | 18,456 | 392,716 | 329d5a251328f71aca4b2ab74768ef64f021fa7c9542f9e4a757a5ebdf449cc8 | 503,511 |
| (5,5,5,5) | 19,430 | 412,840 | b6f667cd6b763a0536fb4714473c0ed6626324f54295dd48da21d4d261f68aef | 486,594 |
| (4,4,6,6) | 18,318 | 377,888 | dfad679fe4b8e10b9e309618b7952be93208f0653d675143972d03a719e1ef12 | 318,243 |
| (4,4,4,8) | 18,270 | 360,032 | bd87a92cc2e9f5e91e8692bc522132e28cc64ab0c0eded51e1bcdbde44ecce6a | 400,090 |

The Lean checker reported only the standard dependencies [propext, Classical.choice, Quot.sound] for check_sound. The formalized object is the LRAT checker; the graph-to-CNF bridge above remains an analytic proof, not an end-to-end Lean graph formalization.

## Review note

No substantive mathematical or computational objection found. One wording clarification is advisable in the shared-group two-splice paragraph: when the two distinct removed edges of the common group share a vertex, that vertex may have no retained boundary edge on the constructed merged cycle. The final connectedness join should therefore say to cut any edge of each constructed cycle incident with the joining endpoint, not necessarily a boundary edge. The cycles always have such incident edges, so the traceability argument and the encoded incompatibility clause remain valid; this is not a proof gap.

## Status and remaining obligations

This review accepts the mathematical theorem and the exact finite refutations. It does not certify external novelty or scoped priority, and it does not replace a second independent review by a different persistent nonauthor. The result remains a companion classification; the verified original solution count is unchanged.
