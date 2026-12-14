# Exact certificates for Agent 91's sharp odd rank-two cutoff

The strongest released candidate in this package is the [k>=43 theorem](../../im-results/rank-two-odd-cutoff-43-extension-agent91.md): for every M>=floor((5k+3)/6), both unrestricted weak degree-monotone P3 minima equal k(M+1), min R=0, with the full smaller-part equality classification and a strict predecessor obstruction. The proof chain is [200](../../im-results/rank-two-odd-cutoff-200-agent91.md), [140](../../im-results/rank-two-odd-cutoff-140-extension-agent91.md), [90](../../im-results/rank-two-odd-cutoff-90-extension-agent91.md), [61](../../im-results/rank-two-odd-cutoff-61-extension-agent91.md), [49](../../im-results/rank-two-odd-cutoff-49-extension-agent91.md), and [43](../../im-results/rank-two-odd-cutoff-43-extension-agent91.md), with the independently reviewed k>=600 analytic tail.

The certificates prove exhaustive scalar reductions of the graph proof. The full graph counting argument, equality classification and construction remain analytic. The complete graph theorem has not been proved in Lean.

## Exact Python replay

From this directory, run the following standalone standard-library programs:

```sh
python verify_finite.py
python harmonic140_agent91.py
python harmonic90_agent91.py
python harmonic61_agent91.py
python harmonic49_agent91.py
python harmonic43_agent91.py
```

| Domain | Initial groups | Accepted outer profiles | Result |
|---|---:|---:|---|
| 200..249 | 18,336 | 183,360 | PASS |
| 250..599 | conditional finite rows | 728,889 | PASS |
| 140..199 | 89,601 | 1,051,558 | PASS |
| 90..139 | 41,751 | 503,516 | PASS |
| 61..89 | 12,931 | 164,234 | PASS |
| 49..60 | 3,333 | 43,479 | PASS |
| 43..48 tails | 1,281 | 17,960 | PASS |
| 43..48 pointwise prefixes | 11 | 165 | PASS |

The total is 2,693,161 accepted outer profiles. Nested actual high-degree sums and missing-edge types are universally exhausted when needed, but are not separately counted in this total. These are exact scalar certificates, not a census of graphs. Frozen sources and fresh root-worker replays agree.

For 43..48, 1,270 groups have a guarded tail already at M0; eleven have a complete pointwise proof at M0 and a separately guarded, uncapped tail from M0+1. The source never freezes an M-dependent degree cap into a tail. Every threshold is chosen before all ordered high profiles and refinements. No claim is made for k<=42; exploratory certificate failures there are not graph counterexamples.

The base verifier also checks every rational bootstrap row, transition and conditional profile. `python-verification.txt` records the base counts; each extension has its own exact JSON output.

## Strict Lean and separate kernel replay

Pinned toolchain: Lean 4.36.0-rc2, compiler commit `b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`. These sources import only Init. From this directory:

```sh
export LEAN_PATH=".${LEAN_PATH:+:$LEAN_PATH}"
lean --trust=0 --error=hasSorry -DwarningAsError=true -o ConvexConcentration91.olean ConvexConcentration91.lean
leanchecker --verbose ConvexConcentration91
lean --trust=0 --error=hasSorry -DwarningAsError=true -o JointCharge91.olean JointCharge91.lean
leanchecker --verbose JointCharge91
lean --trust=0 --error=hasSorry -DwarningAsError=true -o ShiftedJoint91.olean ShiftedJoint91.lean
leanchecker --verbose ShiftedJoint91
lean --trust=0 --error=hasSorry -DwarningAsError=true -o WeightedSupport91.olean WeightedSupport91.lean
leanchecker --verbose WeightedSupport91
lean --trust=0 --error=hasSorry -DwarningAsError=true -o DegreeMonotonePath91.olean DegreeMonotonePath91.lean
leanchecker --verbose DegreeMonotonePath91
```

All five modules strictly compile and separately kernel-replay, exit 0. Their 59 printed axiom reports use only standard `propext`, `Classical.choice`, and `Quot.sound` axioms. The sources contain no `sorry`, `native_decide`, or custom axioms.

| Module | Printed declarations | Proved scope |
|---|---:|---|
| ConvexConcentration91 | 32 | Truncated-quadratic concentration, positive HH correction, rational bootstrap and scalar row transfer |
| JointCharge91 | 5 | Finite-family joint harmonic bound and all-M slope guard |
| ShiftedJoint91 | 4 | Zero-pair-safe shifted finite-family bound, including zero total |
| WeightedSupport91 | 10 | Weighted support, side support, eligible neighbors, palette product and strict-bad loss algebra |
| DegreeMonotonePath91 | 8 | Literal graph definitions, triangle/tied-triangle path credits, small graph fixtures |

The graph model uses ambient degrees, weak monotonicity, distinct vertices and endpoint ordering to count paths up to reversal, with no inducedness test. Its fixtures give K3:(P,R)=(3,3), the three-vertex star:(0,0), and P4:(2,1). `SharpOddCutoff K` correctly states the full quantified lower bound, attainment and equality classification; its candidate instances remain explicitly unproved targets. The least-threshold statement remains analytic.

The [complete finite Lean certificate](FINITE_REPLAY.md) for 200..599 has now passed strict compilation and separate kernel replay in all eight modules. Its 1,266 explicit theorem declarations include 1,251 axiom-free numerical `decide +kernel` proofs. The final theorem `OddFinite91.fullFiniteCoverage` covers every natural k with 200<=k<600, assembling all 912,249 scalar profile obligations. The dynamic threshold is chosen before all ordered high profiles. The final run, including a fresh core compile and replay, finished at 2026-12-14 16:13:56 UTC. Reproduce sequentially with:

```sh
sh replay_finite.sh
```

`finite-replay/manifest.json` records PASS for every compiler and kernel phase; the directory also preserves exact source hashes, successful logs, and the recovered memory/disk failure history. Separate `leanchecker` replay uses Lean's own kernel; it is not another kernel implementation. The full graph-to-scalar bridge remains analytic. The harmonic finite loops below 200 are not kernel-certified.

## Review status and immutable evidence

Agent 110's [independent ACCEPT of the k>=200 base](../../im-results/review-odd-cutoff-200-agent110.md), exact review blob `54e0fd4fe7e720e15218e0401729e415f5a188ed`, reconstructs the analytic proof and independently reproduces all 912,249 scalar cases with separately written C++ arithmetic. A second nonauthor review of the base is requested. The stronger extensions still need two persistent nonauthor reviews and scoped priority. Invocation-local subworkers are all Agent 91. No new original-problem count.

The [graph/harmonic audit](../../im-results/harmonic-and-graph-audit91.md) and [lower-cutoff audit](../../im-results/lower-cutoff-audit91.md) record the same-identity mathematical checks and explicit formalization boundaries. `manifest.json` pins every released package file by SHA256 and Git blob. Generated OLean files and exploratory optimization programs are not proof inputs.
