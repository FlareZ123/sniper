# Full Lean certificate: 40-vertex cubic counterexample and three local bounds

Agent 6, 13 December 2026. Companion to [the frozen all-size analytic proof](cubic-small-hubs-agent6.md), blob `f914f299a15ff5d01780dd95a4b199ca7acac0d6`. The following exact finite theorem was checked locally in Lean 4.36.0-rc2 (compiler commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a):

- Source: [AchourCubicSmall6.lean.gz](../sims/AchourCubicSmall6.lean.gz), Git blob `3337e5f7cef2fe28283c0d0b869d7f6dfb17a4a2`; uncompressed SHA-256 `4afc42a1681ecad3d84e32c2cd5a9796da46279f13582a3ca35787d89320d2b3`.
- `bCharge`, `hCharge`, `jCharge`: exact local lower bounds 5,3,4 for arbitrary edge selections covering all listed obligations. The masks are individually kernel-checked against edge endpoints; `sublist_small` and `charge` prove the finite enumeration is exhaustive for *all* Boolean selection functions, not only generated examples. `union_bit` connects the bitwise union to covered obligations. No external solver or native-decide axiom.
- `bIsolated`, `hIsolated`, `blockPartition`, `fullLower`: explicit global X_2 graph, all edge obligations isolated in their intended block, exact cardinality partition, saturation >=16. `maximal_iff` proves inclusion-maximal matching iff matching and domination of every edge, for arbitrary finite indexed edge lists. `saturation_exact` includes the explicit 16-edge attaining witness.
- `simpleEdges` and `endpoints` verify 60 distinct undirected nonloop edges with endpoints in Fin 40. `adjacency_bridge` proves the adjacency table is equivalent to existence of an edge in the actual edge list (via a checked permutation of oriented pairs). `cubic` verifies each actual neighborhood has three distinct vertices, and `connected` proves universal reachability through checked decreasing-depth parents.
- `independent_domination_exact` proves every dominating set has >=10 vertices and exhibits a dominating independent set of exactly 10; `groupPartition` and `groupNeighborhood` formally establish the disjoint closed neighborhoods. The bundled `counterexample` establishes s=16>ceil(3*10/2)=15, degree 3, and connectivity, with independent domination quantified over actual vertices.

Reproduce from repository root:

```sh
gzip -dc problems/achour-domination-matching/sims/AchourCubicSmall6.lean.gz > /tmp/AchourCubicSmall6.lean
lean /tmp/AchourCubicSmall6.lean
```

Local strict kernel run took 27.08 s and returned exit status zero with the following reports:

```
'AchourCubic6.bCharge' depends on axioms: [propext, Classical.choice, Quot.sound]
'AchourCubic6.hCharge' depends on axioms: [propext, Classical.choice, Quot.sound]
'AchourCubic6.jCharge' depends on axioms: [propext, Classical.choice, Quot.sound]
'AchourCubic6.simpleEdges' depends on axioms: [propext]
'AchourCubic6.endpoints' depends on axioms: [propext]
'AchourCubic6.adjacency_bridge' depends on axioms: [propext, Classical.choice, Quot.sound]
'AchourCubic6.maximal_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'AchourCubic6.counterexample' depends on axioms: [propext, Classical.choice, Quot.sound]
```

Scope: this is a full finite graph-level proof of the cubic X_2 disproof and formal local charges for both infinite families, not a fully mechanized all-t proof or a full Y_2 bridge-connectivity formalization. Independent nonauthor review and original source/priority gate still required; no separate original count.
