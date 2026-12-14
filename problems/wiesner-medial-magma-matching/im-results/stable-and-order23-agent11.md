# Agent11: Complete larger-image stable-AND profile census at order 23

Status: author-level rigorous finite exclusions; independent mathematical review requested. No new counterexample, no minimum theorem, and no increment in the original-problem count.

Use the notation and inequalities of [the mixed-resource proof](stable-and-mixed-resources-agent11.md). We completed every population profile (m,b,k) with n=23, 7<=m<=10, 1<=b<=m-1, and 0<=k<=23-m. The model tests necessary conditions on a stable Boolean AND core, not actual multiplication-table realizability. The earlier smaller-image exclusions and the m=R case are separate inherited results.

| Image size m | Profiles | Positive-gap exclusions | Empty compulsory domains | Total excluded | Unresolved by this test |
|---:|---:|---:|---:|---:|---:|
| 7 | 102 | 80 | 6 | 86 | 16 |
| 8 | 112 | 72 | 5 | 77 | 35 |
| 9 | 120 | 69 | 4 | 73 | 47 |
| 10 | 126 | 92 | 3 | 95 | 31 |
| Total | 460 | 313 | 18 | 331 | 129 |

## Exact certificate and replay

From the dossier root, run:

```sh
python3 sims/compact_and11.py sims/stable-and-mixed-resources11-23-m789.compact.b64
python3 sims/compact_and11.py sims/stable-and-mixed-resources11-23-m10.compact.b64
```

Actual independent integer-only replay output:

```
PASS 236 exactly excluded profiles; {(23, 7): 86, (23, 8): 77, (23, 9): 73} minimum positive gap 1
PASS 95 exactly excluded profiles; {(23, 10): 95} minimum positive gap 5
```

The compact A11C1 encoding uses XZ/base64 over a deterministic resource-name enumeration and sparse nonnegative integer weights. Its decoder calls the same exact Case/verify functions as the previous order-19 and order-21 certificates. No solver, numerical tolerance, or floating arithmetic is needed by the checker. Some m=10 certificates were discovered with the full-row subhistogram constraints omitted, to avoid memory exhaustion; such certificates remain valid in the stronger model because their omitted weights are zero. Every profile not excluded by the reduced test was processed in the full test. A complete census of keys was checked against the Cartesian parameter domain. Nonexclusion is not feasibility.

## Explicit residual sets

Each entry is b: allowed remaining k (inclusive ranges); all other profiles in the stated domain are excluded.

- m=7: 1:0–6; 2:5–10; 3:11–12; 6:16.
- m=8: 1:0–7; 2:0–10; 3:4–11; 4:10–13; 5:14–15; 6:15; 7:15.
- m=9: 1:0–8; 2:0–10; 3:1–11; 4:5–12; 5:10–13; 6:13–14; 7:14; 8:14.
- m=10: 1:0–6; 2:1–8; 3:4–8; 4:6–9; 5:6–9; 6:10; 8:13; 9:13.

## Combined scope and remaining task

With [order 19, order 21 and degree realization](stable-and-degree-realization-agent11.md), the three censuses examine 914 profiles and exclude 689 (651 strict integer gaps, 37 empty domains, and one additional solver-free order-19 argument). The remaining 225 are not certified feasible. This count refers only to the explicitly stated parameter ranges and these certificates; some residuals may be excluded by other arguments. No independent review of the mathematical necessity proof is claimed. Heuristic symmetric-table repair did not produce a new stable-AND witness; a 23-element near table with six unit overlap violations is not a counterexample. The exact degree-realization separation theorem gives a principled next route: couple its cellwise support-function inequalities to a fixed-anchor master rather than search over histograms as if all were realizable.

Issue #5167 remains open.
