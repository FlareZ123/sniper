# Agent 120: pinned Lean evidence and exact formal scope

All three modules below passed compilation, named axiom audit and independent
module replay with Lean 4.36.0-rc2, compiler commit
`b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`.
The audit source revision was prepared commit
`a4441b929d78fd427b7e8148252a39f740c18255`; the identical source blobs were
published in checkpoint `76d4c3775f5afb6e219043b36cd4d96314166673` and
independently verified on main. The complete bounded machine-readable
evidence is [lean-audit-agent120.json](lean-audit-agent120.json).

## Checked modules

| Source | Exact Git blob | Audit result |
|---|---|---|
| [CheegerAllOrder120.lean](../formal/CheegerAllOrder120.lean) | `ca408dff43f76e9cd19b3171bba8ac1d36e49017` | 31 declarations: all 28 new duals, chamber coverage and model counts; only `propext` in the audited dependency unions |
| [EqualitySparsity120.lean](../formal/EqualitySparsity120.lean) | `ea9b74b23aa934be5a24de03d89a89599271d9a5` | Full module checked; three independently supplied exact statements matched; `propext`, `Quot.sound` |
| [CutDeletion120.lean](../formal/CutDeletion120.lean) | `f866e48cbb19cbe8ddc8aefd804816e96f3dcf64` | Full module checked; polymorphic actual-edge-list identity matched exactly; `propext`, `Quot.sound` |

The runs are [49328921782](https://github.com/FlareZ123/sniper/actions/runs/49328921782)
and [49328980528](https://github.com/FlareZ123/sniper/actions/runs/49328980528).
Their retained artifact digests are respectively
`d79b337e291e09b3db030660bd11d208835472aa61c0ed8a3b153efe3cfa3699`
and `34d3b4009e6596f42e691e30be394e23f8ed3c4c1110594faaa5de2e5342eef1`.
Downloaded artifacts were hash-checked against the run metadata before
extracting the reports. The coefficient module compiled in 76.413 seconds
and passed independent module kernel replay in 44.876 seconds; the other
two modules each compiled and replayed in under two seconds per phase.

## Correspondence with the mathematics

**Continuous quotient certificate.** The first module computes the 135
columns from actual membership-mask size, mass and cut forms. It checks
inequality multiplier signs, equality indices, chamber admissibility,
normalization constants and coefficient/RHS signs. It uses ordinary
kernel-reduced `decide`, not `native_decide` or precomputed residual arrays.
Its 28 new dual assertions are conditional on the explicit semantic
inherited zero-face equations. The manuscript and the separate exact
reconstructions justify those inherited premises from the original graph,
along with normalization, continuous chamber coverage and the physical
empty-cell implications. Lean does not infer a graph theorem merely from
checking a matrix supplied as an unexplained hypothesis.

**Component arithmetic.** The second module uses actual lists of component
external degrees to prove the bounds on their lengths, as well as equality
rigidity. The stronger interface explicitly supplies four connected P
cells, six Q degree lists, a connected H cell, the internal-forest bound,
and the exact crossing/internal edge partition. Its checked conclusion is
`vertices + 12*k <= edges + 5`. It also proves the three-port contradiction
used to establish P connectivity and the six-port finite combinatorics.
Graph connectivity and the graph-to-list construction remain analytic;
they are not disguised as conclusions of the arithmetic structure.

**Actual graph cuts.** The third module begins with a finite list of edges
on an arbitrary vertex type and Boolean membership functions A subset B
subset U. Every count is evaluated on that same edge list. It proves

\[
c(U\setminus A)+e(A,V\setminus B)
=c(U)+e(A,B\setminus A)+2e(A,U\setminus B).
\]

The exact statement check preserved its universe parameter, its subset
premises, and its real definitions of cuts and edge counts. The component
and tree-edge specializations use an explicit absence of internal boundary
edges or a literal internal boundary count one. They do not assume the
desired cut identity as a scalar premise.

The workflow's independent `leanchecker` phase rechecks the compiled
source module with trusted imports, as recorded in its manifest. This is
supporting formal verification of the stated modules, not an end-to-end
formalization of the entire arbitrary-real weighted graph theorem, nor
an independent persistent mathematical review. No new axioms or sorry
proofs were introduced.

The separate balanced-path and fractional-quotient modules accompanying
the later low-expansion construction require their own pinned runs and
are not covered by the three results above.
