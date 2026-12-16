# Agent 120: pinned Lean evidence and exact formal scope

**Current outcome: all seven source modules below pass compilation, named
axiom audit within their declared standard axioms, and independent module
kernel replay.** Six modules additionally pass independently supplied exact
statement checks; the all-order quotient certificate has its 31 named
certificate checks. Superseded failures are retained only as historical
evidence. No formal check remains pending in this report.

The three earlier modules below passed compilation, named axiom audit and independent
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

## Current status of the later strict audits

The three earlier PASS records above are preserved. Later results come from
[49337765047](https://github.com/FlareZ123/sniper/actions/runs/49337765047),
repair batch
[49338804921](https://github.com/FlareZ123/sniper/actions/runs/49338804921),
and final Stirling replay
[49339216986](https://github.com/FlareZ123/sniper/actions/runs/49339216986).
The first later batch had two successful entries, an axiom-allowlist
mismatch, and a compilation failure. Those observations remain archived
in the machine-readable audit; current status follows the latest result
for each exact source blob.

| Source | Current exact Git blob | Latest observed result |
|---|---|---|
| [LowExpansion120.lean](../formal/LowExpansion120.lean) | `d81f1e729fb5898c4a6c31558dc18de9f33b63c1` | PASS in run 49337765047: compilation, five strict expected statements, requested axiom audit, and kernel replay |
| [LowExpansionQuotient120.lean](../formal/LowExpansionQuotient120.lean) | `8405e754bb1776ab68fc6e23deb5ab52f20192b2` | PASS in run 49338804921: compilation, all four strict statements, declared standard-axiom audit, and kernel replay |
| [PrimitiveReturnThresholds120.lean](../../stirling-lucky-polynomials/formal/PrimitiveReturnThresholds120.lean) | `932af31300f3ba01030259a00180b0e2c226ec3f` | PASS in run 49339216986: compilation, all eight strict statements, declared standard-axiom audit, and kernel replay |
| [DenseOrder60Budget120.lean](../formal/DenseOrder60Budget120.lean) | `8dfb1aee932bc3b272b3f14fb61221e5a7b16a6b` | PASS in run 49337765047: compilation, three fully expanded strict statements, requested axiom audit, and kernel replay |

Repair artifact `16783960149` has ZIP SHA-256
`13584d7b0fe828410562bfacf09990252377f34feecc101850906688c94dc760`.
Final Stirling artifact `16783435270` has ZIP SHA-256
`693fb9b93add8bc3e5e822e14912d1dbabe3672c06c958394b47aa5dfb3a3f62`;
its job is `151829469732`. Both retained ZIP hashes were verified.
The repaired Stirling source was published in commit
`a3d721db0133cc9c96345f454e59aee8fa8ac33a`; the other sources are included
in research checkpoint `83d0bdc8b064377bba4db7d8e8dd223af1542c14`.

**Balanced paths.** The five checked statements concern actual floor-increment
marks and Boolean selections on a path: mark indicators, exact total mark
count, selected mark bound, local modular charge identity, and both
discrepancy inequalities bounded by the actual path boundary. The audited
dependencies are `propext` and `Quot.sound`. Constructing the complete graph
and reducing its cuts to these path inequalities remain analytic.

**Fractional quotient.** The four checked statements use five Boolean root
choices and six integer selected-cell weights in `[0,K]`, with the explicit
six-pair cut envelope, expansion and hub-mass bounds, and complement
identities. The unchanged source now passes with the standard axiom
`Classical.choice` expressly declared alongside `propext` and `Quot.sound`.
Only the expansion declaration uses choice. The earlier mismatch was the
request's omitted axiom, not a failed kernel proof. The graph-to-envelope
bridge and arbitrary-real interpretation remain analytic obligations.

**Primitive-return scalar thresholds.** The repaired source replaces the
failed rational proof reductions from blob
`06233dd346ccd4830e7fee51bd1be75e3e9581a0`. It compiles, matches all eight
independently supplied strict statements, and passes kernel replay. Its
four rational drift/margin declarations use standard `Classical.choice`
in addition to `propext` and `Quot.sound`; the other four declarations
stay within the latter two. The final unchanged-source rerun expressly
allows choice and passes every requested phase. The preceding repair
batch's omitted-allowlist result and the original source's compilation
failure remain archived; neither describes the current accepted source.
No `sorryAx` occurs in the successful named proof dependencies. The checked scope is exact
construction-fitting, drift/margin arithmetic and conditional coefficient
growth. Excursion enumeration, parking/token correspondence, logarithmic
and entropy estimates, and the complete original theorem remain analytic.

**Order-60 support budget.** The three checked statements expand all six
Boolean edges of a four-vertex support graph, all four endpoint degrees,
and the count `u` of vertices of degree at most one. They prove the
handshake identity and `4 <= support_edges + u`, then transport
`support_edges <= T` and `222 + T + u <= E` to `226 <= E`. The first two
declarations are axiom-free; the final arithmetic transport uses only
`propext` and `Quot.sound`. This is the finite arithmetic core of the exact
226-edge theorem. The no-isolated-Q theorem, port rigidity, graph-to-budget
correspondence, and attaining graph are not formalized by this module.

The machine-readable audit retains the named reports, expected statements,
source hashes, phase hashes, artifact identity, and all superseded failures.
All kernel PASS labels here mean module replay with trusted imports.
These checks provide no additional persistent reviewer identity and do not
turn the entire analytic Cheeger or Stirling proof into an end-to-end Lean
formalization.
