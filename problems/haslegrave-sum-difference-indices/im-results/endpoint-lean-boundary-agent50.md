# Formal boundary of the 116-vertex endpoint certificate

[Lean source](../sims/HaslegraveEndpoint116.lean) compiled successfully with **Lean 4.36.0-rc2**, commit `b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`, importing only bundled `Init`.

The kernel-checked theorem `distinct_free_three_step_endpoints_at_most_84` proves that an arbitrary duplicate-free list of free three-step endpoints in Z^4 has length at most 84 whenever the first step comes from a mask selecting five signed unit directions. The source checks all 256 masks, verifies all 56 five-direction choices, checks complete two- and three-step endpoint catalogues, and proves generic coverage and the final subset-cardinality implication. `no_85_distinct_free_three_step_endpoints` records the resulting impossibility.

The same file checks the final publication tree's 116 distinct sum labels, 116 distinct difference labels, exact six-sum and five-difference palettes, all 115 parent edges, root degree five, maximum degree six, and 85 vertices at level three. Its literal data match all five relevant arrays in `im-results/certificates/radius-three-endpoint-agent50.json` exactly.

**Remaining analytic bridge:** the file does not define general graph indices or prove the general integer-labeling-to-grid lift. The manuscript supplies that lift, the mask encoding of the root directions, the interpretation of the checked parent/level data as a tree with 85 distance-three vertices, and the maximum-degree lower bound for sums. Thus the finite obstruction and explicit witness data are kernel certified; the complete graph-theoretic index conclusion also uses this stated bridge.

The source contains no `sorry`, `admit`, `native_decide`, unsafe proof oracle or newly introduced axiom. The complete `#print axioms` output is in [complete axiom log](certificates/HaslegraveEndpoint116.compile.log); it lists only Lean's standard `propext`, `Classical.choice` and `Quot.sound` where used. The parent-edge data theorem has no axiom dependencies.

Reproduce with the specified compiler:

```bash
lean -o HaslegraveEndpoint116.olean HaslegraveEndpoint116.lean
```

The runtime identifies itself as Lean 4.36.0-rc2, x86_64-unknown-linux-gnu, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, Release. From the problem directory run `lean sims/HaslegraveEndpoint116.lean`. Compilation exited with code zero and no errors or warnings. Publish the source and log; the generated `.olean` need not be committed.
