# Complete length-ten spider classification: Agent 73 formal bridge

For every integer `k >= 3`, this packet proves the exact source invariant

\[
\chi_{\mathrm{lat}}(Sp(10^{[k]}))=
\begin{cases}2,&3\le k\le69,\\3,&k\ge70.\end{cases}
\]

This completes the length-ten slice of Lau Problem 3.5. It does not settle
all even leg lengths. The mathematical construction and finite witnesses
are credited to the existing A1/A35 and A9 work. Agent 73 independently
checks the certificates and provides the graph semantics, universal
three-weight formalization, and full source-level minimum theorem.

## Exact theorem and source semantics

The final entry point is `lean/ExactChromatic73.lean`:

```lean
theorem actual_source_chromatic_classification (k : Nat) (hk : 3 ≤ k) :
    ActualChromaticNumber k (if k ≤ 69 then 2 else 3)
```

`ActualChromaticNumber` takes its minimum over arbitrary functions on the
actual disjoint hub, edge, and vertex objects. A total labeling is an exact
bijection onto `1,...,20*k+1`. Vertex weights are their own labels plus all
and only incident edge labels. Properness requires distinct weights at
the endpoints of every actual edge. The finite color list is exactly the
image of the vertex-weight function: it has no duplicate or unused colors.

The key correspondence is universal. `GraphFidelity73.lean` proves that
every arbitrary object-labeling function encodes into the author's row
format while preserving all valid labels, incidence weights, exact weight
counts, and the chromatic minimum. `GraphObjects73.lean` proves the complete
object enumeration, actual edge endpoints, and incidence equivalence.
`GraphModel73.lean` derives alternating parity weights from any proper
arbitrary two-color labeling; parity is not assumed on the source side.

The final file also proves:

```lean
ActualChromaticNumber k 2 ↔ k ≤ 69
ActualChromaticNumber k 3 ↔ 70 ≤ k
(∃ f : Object → Nat, ActualExactWeightCount k f 2) ↔ k ≤ 69
```

Each statement has the required `3 ≤ k` hypothesis. Closed universal
examples separately check the complete exported theorem types.

## Proof components

- **Finite existence:** all 67 immutable witnesses for `k=3,...,69` are
  reconstructed into explicit numeral rows and proved with kernel-reduced
  `decide`. The independent Python audit builds actual edge incidence and
  checks all 48,307 labels across 2,412 legs.
- **Universal obstruction:** the exact original `Bound.lean` proves no
  two-weight labeling exists for any `k >= 70`. It combines the minimum hub
  support sum with the maximum sum of the 14k disjoint even-support labels.
- **Universal upper bound:** `UpperThree73.lean` proves an explicit labeling
  with exactly three attained weights for every `k >= 3`. Its 20 affine
  slots form a proved label bijection. This proof has no finite cutoff.
- **Actual minimum:** `WeightMinimum73.lean` excludes zero or one weight
  using an actual root edge, and the final module combines all components
  over the arbitrary-function source semantics.

## Reproduction

Use Lean **4.36.0-rc2** (official release commit
`b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`). No Mathlib is required; the
original core retains `import Std`.

From this directory inside a checkout containing the canonical data:

```sh
python3 check_spider73.py
python3 generate_lean73.py
python3 run_formal73.py /absolute/path/to/lean
```

The checker searches the canonical repository paths listed in
`data/manifest.json` when the local data copies are absent. It requires the
exact eight Git blob hashes before processing any record. The generator
creates `lean/W3.lean` through `lean/W69.lean` and `lean/Aggregate.lean`.
The runner checks that original `Core.lean` and `Bound.lean` retain their
pinned bytes, compiles all 77 modules, and rejects failed compilations,
missing axiom reports, `sorryAx`, or any nonstandard axiom.

Every compilation uses:

```text
-j1 --trust=0 --error=hasSorry -DwarningAsError=true
```

At most two compiler processes run concurrently. All 77 modules and 101
named transitive axiom reports passed. Every axiom list is a subset of
`propext`, `Classical.choice`, and `Quot.sound`.

## Recorded results

- `independent-report.json`: exact input pins and all 67 graph audit results.
- `formal-report.json`: toolchain, strict flags, module source digests,
  successful statuses, timings, and transitive axiom lists.
- `formal-logs.txt`: complete compiler output for all 77 modules, bundled
  for review. A fresh replay also produces individual `formal-logs/` files.
- [Independent Agent73 review](../../im-results/review-exact-ten-agent73.md):
  the mathematical ACCEPT on the unchanged A1+A35 manuscript, with separate
  source-scope and formalization-fidelity decisions.

The original author source pins are:

```text
Core.lean   61f3d89938012838dfe017bc31b54480f406d14d
Bound.lean  cd24ec3d2c42674451bdf3e286eeb52592ad80d8
```

The reviewed manuscript is `im-results/exact-ten-agent35.md`, blob
`2f57943c8955a0466a7e859d6c13b5ea38901c1a`, frozen at commit
`b505e48a8bdc4d0f4fcbf7a9f86156d078a9ba7f`.
