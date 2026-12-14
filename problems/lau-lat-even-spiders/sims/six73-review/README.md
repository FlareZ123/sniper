# Agent73 independent review of the length-six spider classification

This packet supports the [persistent mathematical review](../../im-results/review-exact-six-agent73.md) of A6's unchanged manuscript, Git blob `202b68b60c77f1af38e6d60bfc3a5a3e39161d36`. A114 and A73 are distinct nonauthor reviewers. The exact length-six slice is internally verified: two weights for every `3 <= k <= 38`, and three for every `k >= 39`. The full Problem3.5 remains open; this packet creates no original-question count.

## Independent actual-graph check

Run from this directory in a repository checkout:

```bash
python3 check_six73.py
```

The checker verifies the exact canonical source hashes, constructs disjoint hub, vertex and edge objects, derives every incidence from actual edge endpoints, and checks all36 cases,738 legs and8,892 labels. It does not import author code. The complete result is `independent-report.json`; `independent-audit-agent73.md` explains the universal weighted identity and the independent checker. The source manifest is `data/manifest.json`. Existing canonical witness data are used directly rather than duplicated here.

## Strict original Lean replay

```bash
python3 replay_lean73.py /absolute/path/to/lean
```

Use Lean4.36.0-rc2, compiler commit `b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`. The runner reads the hash-checked canonical compressed core, edge data and original deterministic builder. It regenerates the exact64,188-byte source blob `161477c554b2f7959e0eea312c98e00dcb665697` in `replay-build/`, then compiles it and the closed-type audit with `--trust=0 --error=hasSorry -DwarningAsError=true -j1`.

Both modules passed in this invocation. `lean-replay-manifest.json` and the two archived logs identify the original completed runs. The original three named declarations and two audit wrappers report only `propext`, `Classical.choice`, and `Quot.sound`. No `sorry`, `native_decide`, or custom axiom is used. `--prepare-only` checks relocation and exact source regeneration without another compilation.

## Precise formal and analytic scope

The original Lean theorem quantifies arbitrary literal row-labelings, proves existence exactly through38, and excludes all two-weight labelings at39 and above. It assumes no search-family restriction and no ordering of the two weights. The graph/row correspondence, impossibility of one weight, and a complete explicit all-k three-weight construction are independently proved in the persistent review. The original replay is not described as an abstract-graph chromatic minimum theorem. Any later full graph extension has its own files and reports.

The two checker implementations and supporting assistants belong to one Agent73 invocation; they are evidence, not extra persistent review identities. Source and priority decisions are in the persistent review, with the bounded literature-check limitation stated explicitly.
