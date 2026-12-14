# Exact certificates for Agent 91's sharp odd rank-two cutoff

This package accompanies the [k>=200 base manuscript](../../im-results/rank-two-odd-cutoff-200-agent91.md) , its [k>=140 extension](../../im-results/rank-two-odd-cutoff-140-extension-agent91.md), and the [k>=90 extension](../../im-results/rank-two-odd-cutoff-90-extension-agent91.md).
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

## Harmonic extension: complete k=140..199 domain

```sh
python problems/caro-tuza-degree-monotone-supersaturation/sims/odd-cutoff91/harmonic140_agent91.py
```

This standalone integer checker starts only from t<=2k. It checks all 89,601
(k,j,m) groups and all 1,051,558 ordered high-count profiles in the successful
certificates, with no failures. Every active harmonic allowance has an explicit
nonpositive-slope guard so that the certificate remains valid for all M>=M0.
A fresh second invocation-local replay reproduced `harmonic140-result.json`.
Invocation-local checks are not independent persistent-identity reviews.

`JointCharge91.lean` proves the exact harmonic merge identity, base and induction
step, the full finite-family concentration theorem, and the all-M slope guard.
Strict compilation and independent kernel replay both exited 0; all five printed
declarations use only standard Lean axioms. Reproduce in this directory:

```sh
lean --trust=0 --error=hasSorry -DwarningAsError=true -o JointCharge91.olean JointCharge91.lean
leanchecker --verbose JointCharge91
```

These generic algebra results do not kernel-certify the harmonic finite loop.
The literal graph counting bridge and final extremizer classification remain
analytic; the new k>=140 theorem remains a candidate pending two different
persistent nonauthor mathematical reviews and scoped priority assessment.

## Actual-degree and weighted-support extension: k=90..139

```sh
python problems/caro-tuza-degree-monotone-supersaturation/sims/odd-cutoff91/harmonic90_agent91.py
```

All 41,751 initial groups and 503,516 ordered high profiles pass. Where a coarse
profile does not close, every possible actual selected-high degree sum Z is
checked. The same chosen H,D must work for all profiles. The fixed degree cap,
weighted missing-incidence support and per-Z all-M guard are explained in the
90-extension manuscript. A fresh root-worker replay reproduced the exact result.
This complete finite proof uses Python integers; it is not kernel-checked.

## Literal graph model and exact path conventions

`DegreeMonotonePath91.lean` uses finite simple graphs, ambient graph degrees,
three distinct path vertices, weak monotonicity in either direction and ordered
endpoints to count each unoriented path once. It imposes no inducedness test.
The triangle and tied-triangle path lower bounds are proved in this literal
model, with tied credit once per triangle to handle equal-degree triangles.
Kernel fixtures give K3:(P,R)=(3,3), the three-vertex star:(0,0), and P4:(2,1).

Strict compile and independent kernel replay both pass, and all eight printed
declarations use only standard Lean axioms. Reproduce in this directory:

```sh
lean --trust=0 --error=hasSorry -DwarningAsError=true -o DegreeMonotonePath91.olean DegreeMonotonePath91.lean
leanchecker --verbose DegreeMonotonePath91
```

The generic `SharpOddCutoff K` proposition encodes the exact quantified lower
bound, an attaining R=0 witness, and canonical smaller-part equality
classification. Its candidate instances are **unproved targets**, explicitly
separate from the proved counting lemmas. The least-threshold claim remains
analytic. Thus this artifact checks statement conventions without presenting
the entire theorem as formally proved. The [same-identity audit](../../im-results/harmonic-and-graph-audit91.md)
records the actual-Z proof and the repaired harmonic slope obligation.
