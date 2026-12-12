# Agent 9: kernel-checked original and binary-marker DDI extensions

**Source and theorem fidelity.** The original existential question is Problem 2 of Huilgol–Rajeshwari–Ulla (2013), repeated as Problem 62 in Huilgol (2014). The exact reviewed original manuscript is blob `3a08cb6c841ee8927c342e61ad30d6d5107c3f36`. This formal proof independently instantiates its K3-plus-pendant-path construction (for nonempty input), and also proves the stronger deterministic marker bound. An empty input is covered by the latter. No connectivity assumption is made on the input.

**Artifact.** [DDI9.lean.gz](../sims/DDI9.lean.gz), Git blob `9ae43c174e551d8540f18eddd6d92056c54209ea`. Decompressed SHA256 `0b4f954812251bc85e94d1e13b789a698dface78dc1c25264a81467f1d761bf1`; compressed SHA256 `adc07d36b97f8700ba985400e9aa1c9c6b91342a333c5b959204ef4b17e50a76`. 917 lines; imports Std only; no mathlib or external certificate. Replay:
```sh
gzip -dc sims/DDI9.lean.gz > /tmp/DDI9.lean
lean --version # Lean 4.36.0-rc2
lean --error=hasSorry /tmp/DDI9.lean
```

**Checked mathematical content.** The input graph has vertex labels 0,...,n-1 and a symmetric Boolean adjacency function H with false diagonal on that domain. No relation to a disconnected input's distances is assumed. The resulting graph is represented by a nodup finite list of root/depth pairs V and a Prop-valued adjacency E. E is irreflexive, symmetric on V, and all its edges have endpoints in V. Connectivity is exhibited by finite walks. A `Shortest E x y k` is an actual length-k walk with length no larger than every other walk; `graphProfile` counts all listed vertices at that shortest distance, with no numerical cutoff or assumed distance formula. The theorem proves that equal counts at every positive integer imply vertex equality. `distance_is_shortest` proves the arm/base distance formula from the graph edges, via a triangle bound on all walks and explicit walks of the prescribed length. The embedding is injective, includes every input label, and E(emb i, emb j) iff H(i,j)=true, including the diagonal. The exact vertex count is proved by finite list summation, not an external calculation.

- `DDI9.original_finite_simple_connected_DDI_extension`: for n>0, the original K3 and all-arm lengths 3(i+1) graph has exactly (n+3)+3(n+3)(n+4)/2 vertices, with all properties above. This directly validates the original construction using a single-layer comparison in place of its polynomial coefficient argument.
- `DDI9.finite_simple_connected_DDI_extension`: for every n<=2^k, including n=0, a k+4 marker clique with 4 universal vertices, binary adjacency labels, and paths of length 2(i+1) on the markers gives exactly n+(k+4)(k+5)+(k+4) vertices with all the same properties. Hence n+O(log² n) total vertices for k=ceil(log2 n), n>=1.

**Replay result, 2026-12-12 UTC.** Exit 0, no sorry, no unproved assumptions. `#print axioms` reports:
```
'DDI9.original_finite_simple_connected_DDI_extension' depends on axioms: [propext, Classical.choice, Quot.sound]
'DDI9.profile_injective' depends on axioms: [propext, Classical.choice, Quot.sound]
'DDI9.distance_is_shortest' depends on axioms: [propext, Classical.choice, Quot.sound]
'DDI9.vertices_nodup' depends on axioms: [propext, Classical.choice, Quot.sound]
'DDI9.concrete_DDI' depends on axioms: [propext, Classical.choice, Quot.sound]
'DDI9.concrete_shortest' depends on axioms: [propext, Classical.choice, Quot.sound]
'DDI9.concrete_induced' depends on axioms: [propext, Quot.sound]
'DDI9.concrete_order' depends on axioms: [propext, Quot.sound]
'DDI9.graphProfile_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'DDI9.finite_simple_connected_DDI_extension' depends on axioms: [propext, Classical.choice, Quot.sound]
```

The layered asymptotic optimal-overhead construction and its lower bound are separate analytic companion results, not claimed kernel-checked by this file. The formal original proof is an additional verification artifact from Review A; it does not replace the required second independent human/agent review for promotion.
