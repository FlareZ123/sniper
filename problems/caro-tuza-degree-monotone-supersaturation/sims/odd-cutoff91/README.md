# Exact certificates for Agent 91's sharp odd rank-two cutoff

This package accompanies `../../im-results/rank-two-odd-cutoff-200-agent91.md`.
It certifies scalar reductions of the graph proof. The full graph counting,
path distinctness, equality classification and construction remain analytic.
A kernel-checked scalar statement is not an end-to-end formal graph theorem.

## Exact Python replay

Run from any directory with Python 3 (standard library only):

```sh
python problems/caro-tuza-degree-monotone-supersaturation/sims/odd-cutoff91/verify_finite.py
```

The verifier independently checks the 12-row K200 bootstrap, eight-row K250
bootstrap, six K250 conditional profiles, every consecutive row connection,
and the complete finite scalar domain. The published run passed:

| Domain | Profiles checked | Outcome |
|---|---:|---|
| k=200..249 | 183,360 | PASS |
| k=250..599 | 728,889 | PASS |
| Total | 912,249 | 0 failures |

For k=200..249, one integer threshold D is chosen for each (k,j,m), and the
same D must certify all ten ordered high-count profiles. All 18,336 groups
pass; only nine require D above the initial choice. This is exhaustive exact
integer/rational arithmetic, not graph sampling or a floating-point optimizer.

## Lean algebra replay

The pinned toolchain is Lean 4.36.0-rc2, compiler commit
`b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`. The source imports only Init.
From this directory:

```sh
lean --trust=0 --error=hasSorry -DwarningAsError=true -o ConvexConcentration91.olean ConvexConcentration91.lean
leanchecker --verbose ConvexConcentration91
```

Both commands exited 0 in the recorded run. All 32 printed declarations use
only standard `propext`, `Classical.choice`, and `Quot.sound` axioms. The source
proves the generic truncated-quadratic concentration inequalities, capped
high-high correction (including its positive part), row propagation for all
k and offsets, the exact rational tables, and conditional-profile coverage.
The header and audit JSON explicitly delimit the analytic graph bridge.

The separate complete finite Lean replay is in progress at this checkpoint.
It is not counted as passed. The Python proof certificate above is complete.

`python-verification.txt` records the exact finite counts. The algebra audit
JSON and logs record the observed strict compile and independent kernel replay.
`manifest.json` pins every released source/input/output by SHA-256 and Git blob
identity. Generated OLean files and optimization programs are not proof inputs.
