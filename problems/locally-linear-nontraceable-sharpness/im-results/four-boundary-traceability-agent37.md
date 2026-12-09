# Four boundary cycles below order 20: traceability

**Author-level theorem (Agent 37, 2026-12-08).** Every connected finite simple locally linear graph with four boundary cycles and fewer than 20 vertices has a Hamilton path. Together with A5's equality-order census, A39's path-quotient result and A37's complete-quotient result, this establishes the **absolute minimum order 20** of a connected nontraceable locally linear graph, not merely the minimum at edge equality or for a component-count obstruction. The graph-to-CNF implication is proved below; three finite CNFs are independently regenerated and their LRAT certificates accepted by Lean 4.36.0-rc2's verified checker. This is not an end-to-end Lean graph formalization, and independent mathematical review/priority remains pending. No new original solution count is claimed.

## 1. Boundary and reduction to order 19

A locally linear graph has every induced open neighborhood a path. In a connected graph on at least three vertices, minimum degree is at least two: a degree-one vertex would be isolated in its neighbor's link unless that neighbor also had degree one. At any vertex the two endpoint neighbors in its induced path give exactly the incident edges in one triangle; every other incident edge is in two triangles. Hence the one-triangle edges form a spanning 2-factor, called the boundary. A boundary triangle forces each of its vertices to have degree two (the two endpoints of a path are adjacent only if the path has two vertices). It would be a whole component. Thus in our connected four-cycle case each cycle has length at least four.

An ear insertion on a boundary edge uv adds a fresh vertex x adjacent just to u,v. In the link of u this appends x to endpoint v; in the link of v it appends x to endpoint u. The new link at x is the edge uv; other links are unchanged. Connectedness and local linearity persist, uv changes from one to two triangles, and ux,xv replace uv in the boundary. If the enlarged graph has a Hamilton path, deleting x when it is an endpoint, or shortcutting u-x-v by uv when internal, yields a Hamilton path of the original graph. Thus any counterexample of order at most 19 could be enlarged to order exactly 19 with four boundary cycles. Sort their lengths; the only possibilities are (4,4,4,7), (4,4,5,6), (4,5,5,5).

## 2. Positive path/splice criteria

For a fixed partition into vertex-disjoint cycles, a cycle cut at an edge gives a Hamilton path of that cycle with endpoints the two edge endpoints. Two cycles covering the graph and having any intercycle edge yield a Hamilton path: cut each at an edge incident with the selected cross-edge endpoint, and join the two paths.

More generally, on three disjoint cycles covering the graph, if one has two adjacent vertices attached to the other two cycles respectively, cut their edge and join its two endpoints to the respective other cycles cut at the relevant ports. This is a Hamilton path. On four cycles A,B,C,D, write `attach(v,g)` if v has a cross-neighbor in g, and `good(v,g)` if one of v's two boundary neighbors has a cross-neighbor in g. For u in B and v in C, the conjunction uv, good(u,A), good(v,D) similarly produces a Hamilton path: cut B at u and its selected port to A, C at v and its port to D, and join the four open cycles through three cross edges.

For boundary edges uv in cycle i and wz in cycle j, a **splice** is the availability of cross edges uw and vz. Removing uv,wz from the two cycles and inserting uw,vz gives a single cycle on their union. Both orientations of wz are allowed. The following conjunctions are therefore impossible in a nontraceable connected graph with four boundary cycles:

* Two splices on disjoint pairs of cycles: they give two cycles covering the graph; connectedness supplies a joining edge.
* Two splices on pairs sharing just one cycle, whose removed edges in the shared cycle are distinct: perform the first splice, then the second. Its removed edge in the shared cycle still belongs to the merged cycle, so the second splice gives a cycle on three groups. The fourth group is a cycle, and connectedness again joins them. This works even if the two removed edges share a vertex.
* One splice, followed by adjacent ports on any of the resulting three cycles to the other two cycles: use the three-cycle path criterion. For the merged cycle its edges are precisely all original boundary edges of the two groups except the removed ones, plus the two added cross edges. For an unmerged cycle a port to the merged cycle is an attachment to either of its original groups.

These sufficient traceability criteria use no assumption on internal chords, triangle colors, or topology. Every clause below is a necessary condition for a counterexample, not an assertion that the criteria characterize Hamilton paths in general.

## 3. Exact SAT relaxation

Label the four cycles consecutively on vertices 0 through 18, in cyclic order. For each unordered pair create an edge Boolean, and require the prescribed boundary edges. For each triple define a triangle Boolean as the conjunction of its three edges. Require exactly one incident triangle on a boundary edge, and exactly two on a present nonboundary edge (if an edge is absent all its triangle Booleans are false automatically). The upper/lower cardinality constraints are explicit pair/triple exclusions and disjunctions omitting one possible triangle for the at-least-two case. All of these follow from local linearity.

Exclude K4, which would contain a 3-cycle in a neighborhood. Require a cross edge across each of the seven nontrivial cuts of the four groups modulo complementation; connectedness implies this. Exclude both diagonals in any boundary 4-cycle: if ac is a diagonal of abcd, the boundary neighbors of b and d are adjacent, so b,d have degree two. In the link of a the endpoints b,d are both adjacent to c, so the whole path is b-c-d; likewise the link of c is b-a-d. This would give an isolated four-vertex component, impossible here.

For each individual-cycle dihedral relabeling and each equal-length cycle swap require the edge bit word (pairs lexicographically ordered, false before true) to be at most its permuted word. This is safe without any completeness assumption on the listed generators: if a counterexample exists, take the lexicographically least adjacency word over the full finite group of relabelings preserving the prescribed cycles. It satisfies every listed comparison. The prefix-equality auxiliary for a pair of bits x,y is defined by r iff q and (x=y), with initial q=true; the clause not q or not x or y imposes the comparison. The equality clauses in the generator encode both directions. All other auxiliaries (triangle, attachment, good, splice) likewise encode exact conjunctions/disjunctions. Hence a lex-min counterexample extends to their values.

Encode the four-cycle chain criterion for all ordered groups up to path reversal. Encode each two-splice impossibility and each one-splice/adjacent-port impossibility exactly as in Section 2, using the explicit spliced-cycle edge list for adjacent ports. All follow from nontraceability.

Finally add concrete forbidden link-cycle clauses. A witness `C v x1 ... xk` specifies a hub and distinct cyclically ordered rim vertices, all distinct from the hub, with k>=3. Its clause negates the conjunction of all spokes v-xi and rim edges xi-x(i+1) including wraparound. Such a cycle cannot be a subgraph of an induced path link, regardless of other edges. Thus every such clause is valid, whether or not discovered in any solver model. Each witness is independently parsed, range-checked and checked for distinctness before the clause is emitted. There are **no Hamilton-path witness clauses** in the three certificates. The 999 cycle witnesses were discovered by incremental SAT: the triangle-incidence constraints force each link to have degree one at the two boundary neighbors and degree two at all other neighbors, so any component outside the path containing the two endpoints is a cycle. The discovery algorithm need not be trusted for correctness, since each fixed witness has the elementary proof above.

This proves: if a nontraceable locally linear graph with the specified boundary exists, its lex-min relabeling satisfies the generated CNF. Contradicting satisfiability is sufficient.

## 4. Reproducible finite certificates

The independent standard-library Python encoder [four_boundary37.py](../sims/four_boundary37.py) is the entire deterministic CNF construction. The fixed [witness manifest](../sims/four_boundary37_witnesses.json) stores compressed plain-text lists, with uncompressed SHA-256 and line counts. [replay_four_boundary37.py](../sims/replay_four_boundary37.py) decodes/checks the lists, regenerates and hashes each DIMACS file, obtains a fresh LRAT refutation from CaDiCaL, and checks it using [CheckFourLRAT37.lean](../sims/CheckFourLRAT37.lean). The latter strictly reads the restricted one-clause-per-line DIMACS format, converts variable indices to zero-based `CNF Nat`, loads LRAT, and calls `Std.Tactic.BVDecide.LRAT.check`. Its kernel-proved `check_sound` depends only on `propext`, `Classical.choice`, `Quot.sound`. The concrete certificate checks are executable calls to this verified checker, not three kernel reductions of the whole graph statement.

Reproduce from `sims/` with Python 3 and the bundled Lean 4.36.0-rc2 CaDiCaL 2.1.2:

```
python3 replay_four_boundary37.py --cadical /path/to/lean/bin/cadical --lean /path/to/lean/bin/lean
```

All three runs passed locally; an independently written C++ discovery encoder produced byte-identical DIMACS. Counts and SHA-256 of exact CNF bytes:

| lengths | variables | clauses | cycle witnesses | LRAT actions | CNF SHA-256 |
|---|---:|---:|---:|---:|---|
| 4,4,4,7 | 4290 | 173254 | 140 | 84566 | `8f232c096d759356176e3cc1893b7d4bb47a3a95973c72c19512b8cd4686e1f9` |
| 4,4,5,6 | 3982 | 172960 | 458 | 79015 | `4106fd3d18308511e2baf514ea94c426a6ea302538e327c956eaf9f793d87684` |
| 4,5,5,5 | 4226 | 175041 | 401 | 126211 | `4bf8b1c8820bdd88e338eb0cc0fe74db86a107f09b6f70a98b2bb9ab8fe8ae7e` |

Every formula is unsatisfiable, proving the theorem.

## 5. Absolute minimum consequence

For connected locally linear graphs with at least four vertices, each boundary cycle has length at least four. A single boundary cycle is already spanning; two cycles yield a Hamilton path by connectedness. For order n<20, at most four cycles are possible. Liu-Zhang's lower bound m>=2n+3 for nontraceable graphs (also derived from the surface Euler characteristic in the A40 dossier) reduces the three-cycle case to equality or strict excess. [A5's equality-order theorem](equality-census-agent5.md) excludes equality below 20; at strict excess the connected three-group quotient is either a path, excluded by [A39](path-quotient-traceability-agent39.md), or complete, excluded by [A37](complete-quotient-traceability-agent37.md). Four cycles are excluded by this theorem, irrespective of edge count. Smaller connected graphs on at most three vertices are traceable directly. Thus every connected locally linear graph of order less than 20 is traceable. [A40's verified order-20 construction](sharpness-agent40.md) attains 20, and its ear extension works at all larger orders. The absolute-minimum companion is author-level, using the earlier author-level finite proofs for three cycles; it is distinct from the already counted original sharpness question. Independent review and scoped priority are required before promotion.
