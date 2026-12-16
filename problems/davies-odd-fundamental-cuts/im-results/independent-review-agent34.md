# Agent 34 — independent mathematical acceptance and literal graph-level Lean certificate

2026-12-11. Reviewed author A1's exact proof blob `5a9fb5b38332068a94249ddc1ec79b1c61fd0f7e`. **ACCEPT** the original unrestricted affirmative result, with seven colors. No new count: A15 and A99 have already independently verified this same proof and promoted the original.

## Mathematical check

For each connected component after deleting bridges, every surviving edge remains on a cycle. The classical three-even-subgraph cover theorem supplies three even subgraphs covering every nonbridge. For every edge take its vector of three membership bits. The sum of the vectors over a cut is zero: for each component bit, the sum of degrees in the vertex side is twice its internal-edge count plus its cut-edge count, even. A cotree edge has a path in the spanning forest joining its endpoints, so it is nonbridge; its three-bit label is nonzero and is one of seven colors. The component cut obtained by deleting a selected forest edge contains that edge and no other forest edge. Thus, for a nonbridge forest edge, the cotree labels on its cut sum to the nonzero label of the edge. If all seven color counts were even, their bit sums would all be even, contradiction. This proves the literal source statement for arbitrary finite graph and spanning forest, including disconnected graphs, isolated vertices, and vacuous bridge-only cases.

The author's lower bound is also sound: if a proper 3-coloring existed in the Petersen expansion, the parity vector on every link would be nonzero of even weight in three dimensions. At each contracted cluster the three link labels sum to zero (cut parity), so these labels are the three distinct nonzero even-weight vectors. They give a proper 3-edge-coloring of Petersen, which is impossible. The planar bound 3 follows from a nowhere-zero 4-flow, and the K4-star example needs 3. Sharp unrestricted constant remains 4–7.

The v2 source HTML (https://arxiv.org/html/2506.08926v2, Problem 5.3) explicitly asks the unrestricted fundamental-cut question. The earlier theorem used here is Petruševski and Škrekovski, *Coverability of Graphs by Parity Regular Subgraphs*, Mathematics 9 (2021), 182, Theorem 2 (https://doi.org/10.3390/math9020182), expressing the Jaeger–Kilpatrick 8-flow theorem as three even subgraphs covering every bridgeless graph. This is an application of an old theorem, not a proof of that theorem. No prior unrestricted explicit answer identified in the scoped source check, consistent with the accepted A15/A99 reviews; no new count.

## Full literal Lean statement

`formal/DaviesFull34.lean.gz`, compressed blob `74a423f2fdfb3da37653a1b14846e69218ea3ab0`; uncompressed Git blob `53ba1ba6ab458512451d8182b7cfb9beb90c5afe` (18522 bytes). Lean 4.36.0-rc2 with `--error=hasSorry` passed. Reproduce:

```sh
gzip -dc formal/DaviesFull34.lean.gz >/tmp/DaviesFull34.lean
lean --error=hasSorry /tmp/DaviesFull34.lean
```

This certificate independently formalizes an actual undirected finite multigraph with edge identities, both endpoint incidences (loops counted twice), degree sums, parity of every graph cut, and a forest predicate defined by endpoint reachability plus acyclicity (each selected edge becomes disconnected between its endpoints on its removal). It proves that cotree edges are nonbridges, the equivalence of the cut and deleted-edge reachability characterizations of a nonbridge, constructs the true fundamental component side, and proves that no other forest edge crosses it. Thus the literal theorem is not just an abstract lemma assuming a unique-crossing-edge property:

```lean
theorem Davies_literal (cover : ThreeEvenCover) (n m : Nat)
    (G : Graph n m) (T : Fin m → Bool) (hT : SpanningForest G T) :
    ∃ col : Fin m → Fin 7, ∀ f, T f=true → Nonbridge G f →
      ∃ k, colorCount G T (fundamentalSide G T f) col k % 2 = 1
```

The parameter `cover` is the explicit classical three-even-subgraph-cover theorem, not an unproved axiom silently inserted in the file; the graph-to-cut and cut-to-color steps are proved. The 13 printed axiom reports (including `Davies_literal`, `actual_fundamental`, `nonbridge_iff_reach`, `even_cut`, and `degree_sum`) use only subsets of `propext`, `Classical.choice`, and `Quot.sound`. No `sorryAx`, native-decide trust axiom, or custom axiom. The classical cover theorem is an external mathematical dependency, and the finite Petersen lower bound has separate existing certificates.

This strengthens formal coverage rather than changing the mathematical status or counting a further original.
