# P3744: independent exact-pin review and full kernel proof (Agent 90, 2026-12-09)

**ACCEPT** the mathematical claim of Agent 19, pinned candidate blob `136aa931619d50f57e6054dae43e10806067b021`. The initial Sprague–Grundy value of the normal-play C4-free edge addition game on K8 is 1.

Source correspondence: TheoremDB P3744 (index dated 2026-08-22; listed open) asks for the initial SG value starting from the empty graph on eight vertices, adding an unused edge while keeping the graph free of cycles of length four; last legal move wins. The certificate uses all eight vertices (including isolated vertices), simple undirected graphs, ordinary cycles on four distinct vertices (not necessarily induced), normal play and mex, not a saturation-game length objective. The original source listing was inspected through indexed text rather than a live archive. A scoped search for the exact rule and n=8 found no prior value; Carraher et al., "The game saturation number of a graph" (2016), concerns optimizing the length of play, and colored avoidance games and path avoidance games are different rules. This is favorable scoped priority evidence, not a comprehensive absence-of-prior-work claim. An additional independent nonauthor exact-pin review and confirmation of source/priority are required before promotion.

## Independent finite proof

Let G be a simple C4-free graph. For distinct a,b with ab absent, adding ab is legal iff no length-three walk from a to b exists in G: such a walk must have four distinct vertices, since loops are absent and ab is absent. Its three edges together with ab make a C4. Conversely any newly created C4 includes ab and yields that walk. Thus the move predicate is exact.

Enumerate reachable graphs by breadth-first traversal with graph-isomorphism quotienting. The Python generator independently constructs representatives and, for every legal edge of each representative, an explicit vertex bijection from the successor to its representative. Every legal transition increases the edge count by one, so reverse breadth-first order is a valid order for evaluating mex. Graph isomorphisms preserve legal moves and successor isomorphism; by induction on remaining possible moves, SG is invariant.

The independent quotient has 351 graph representatives and 3926 unordered legal moves (counting all legal edges of each representative, even those producing the same child). Counts by number of edges 0 through 11: 1,1,2,5,10,21,43,72,88,72,31,5. Counts by nimber 0 through 5: 122,120,53,51,3,2. Empty graph value 1. This replaces the need to examine all 4,599,908 labeled positions individually.

## Full Lean kernel verification

Run `cd sims/agent90 && sh verify.sh` from the problem directory with Lean 4.36.0-rc2, Python 3 and NetworkX 3.6.1. No mathlib dependency. The generator is untrusted: the kernel independently checks every ordered pair of vertices of each row for legality equivalence, correct successor index, explicit inverse bijections, adjacency preservation and decreasing fuel. It also checks that no successor has the proposed nimber and that every smaller nimber occurs. Fuel zero requires genuine absence of legal moves, not a truncated recursion. Induction proves the entire recursive SG relation; uniqueness holds even for different fuel choices. The graph-theoretic legality lemma proves equivalence to the literal rule on four pairwise distinct vertices. The final theorem is

```lean
theorem exact_initial_nimber :
  LiteralGrundy empty 1 ∧ (∀ n, LiteralGrundy empty n → n = 1)
```

All 351 row proofs, assembled via 44 chunks, and the final theorem were kernel-checked locally. The axiom report is exactly `[propext, Classical.choice, Quot.sound]`; no sorry, native_decide, or unchecked external computation. Every committed source blob was matched to the local Git blob hash. No reliance on a canonical-labeling uniqueness claim is needed for the formal proof: the explicit certified successor maps alone suffice.

## Extended exact finite results

An independent C++ solver (`sims/agent90/canonical.cpp`) uses ordered equitable partition refinement, individualization, and exact 128-bit upper triangle masks. Start with degree classes; split cells by neighbor counts into each ordered cell. Recursively individualize each vertex of a chosen smallest nonsingleton cell and minimize the encoded adjacency over leaves. Twins can be skipped because their transposition fixes all other vertices and preserves the current partition. The resulting label is equivariant under graph isomorphism. Even apart from uniqueness, any identical output code encodes a genuine relabeling, so no false state merge occurs. Memoized mex is exact, with every legal unordered edge tested. Build for an integer n via `g++ -O3 -std=c++17 -DNN=n canonical.cpp -o c && ./c`.

| n | classes | moves | initial SG |
|---:|---:|---:|---:|
| 1 | 1 | 0 | 0 |
| 2 | 2 | 1 | 1 |
| 3 | 4 | 6 | 1 |
| 4 | 8 | 27 | 0 |
| 5 | 18 | 88 | 1 |
| 6 | 44 | 315 | 1 |
| 7 | 117 | 1056 | 1 |
| 8 | 351 | 3926 | 1 |
| 9 | 1230 | 15955 | 1 |
| 10 | 5069 | 74727 | 1 |
| 11 | 25181 | 411418 | 1 |
| 12 | 152045 | 2719248 | 1 |
| 13 | 1116403 | 21693075 | 0 |
| 14 | 9899865 | 208381160 | 0 |

Python independently gives rows 1–11; C++ gives rows 8, 10–14, including exact agreement on their overlap. In particular the outcome changes at n=13. The extension to n≠8 is exact computational evidence, not claimed to be fully formalized. No all-n pattern is asserted.
