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


## Equality boundary: mandatory heavy owners even when a=pδ

A final structural refinement handles the equality case of the heavy-owner lemma. Suppose a=pδ, with p=m-b unmarked image labels and δ=R-m>0. If a B0 mixed row g has no entry greater than δ, its a entries in the histogram force g=(δ,...,δ). Every other B0 mixed row g' has mass a and overlap with g at most δ. If all coordinates of g' were less than δ, their clipped sum would be a>δ (here p>1). Thus a coordinate at least δ exists, and the overlap bound forces every other coordinate zero. These p-1 rows are pure, with distinct owners. Their combined mixed collision cost, including the uniform row, is

    p*C(δ,2) + (p-1)*C(a,2).

For each B1 row its unmarked mixed vector v has mass a-k and clipped sum Σ min(v_i,δ)<=δ+b by overlap with g. Its marked mixed mass k is on b labels. Writing L for the minimum Σ C(v_i,2) over those clipped unmarked vectors, each B1 row contributes at least L+bal(k,b), with bal the balanced-bin collision minimum. Hence the total mixed collision cost is at least

    p*C(δ,2)+(p-1)*C(a,2)+b*(L+bal(k,b)).

Compare with the symmetric-grid cap from the mixed-resource proof. The minimum L can be computed exactly over descending partitions of a-k into p entries. Strict positivity of lower bound minus cap excludes the uniform row. The [small independent integer checker](../sims/verify_uniform_boundary11.py) covers every equality profile in the three larger-image censuses:

| (n,m,b) | Values of k for which the uniform row is impossible |
|---|---|
| (19,7,1) | 0–12 |
| (23,7,3) | 0,1,2,16 |
| (23,8,3) | 0,1,14,15 |
| (23,9,2) | 0,1,11,12,13,14 |

For n=19,m=7,b=1 the minimum gap is 7, so this rules out uniform B0 rows in every possible k, including the six surviving profiles. For n=23,m=9,b=2 it additionally covers the residual k=0,1 profiles. In each listed case the p B0 rows must therefore have distinct heavy owners: each has at least one coordinate greater than δ; no two can share such a coordinate by the pair-overlap bound, and there are exactly p rows and labels. Thus the usual unique-owner support and offowner bounds extend to these equality cases. A supplementary LP imposing the unique-owner conditions in the six residual order-19 profiles did not exclude a complete profile. This is a genuine structural reduction within residual profiles, not an increment to the 689 count.


### Stronger residual n=19 owner bound

For (n,m,b)=(19,7,1), k=0,...,5, all six B0 rows now have unique heavy owners. In fact every owner count is at least 4. Suppose instead one row g has owner count 3. Its mass 12 and five offowner coordinates at most 2 force entries 3,2,2,2,2,1. Among the five other owners, the four at coordinates where g=2 have pure mixed rows (their overlap budget 2 is exhausted at their owner). The fifth owner, at g=1, has at most one unit of offowner mass. Their combined Q, including g, is at least 4*C(12,2)+C(11,2)+[C(3,2)+4*C(2,2)]=326.

Let v be the B1 unmarked mixed vector, of mass 12-k>=7. Its overlap with each B0 mixed row is at most 3. The four pure and one almost-pure owners force v_j<=3 at every coordinate except the owner i of g. If v_i<=3 as well, the overlap with g cannot accommodate mass >=7: its clipped sum is at most 3, and among coordinates the sole g_j=1 can save at most two units of clipped mass, each g_j=2 at most one, and g_i=3 none. If the g_j=1 coordinate saves two units, there are at most two remaining units of clipped budget, allowing at most one further unit of saving. Without that coordinate, at most one unit of saving is possible. Thus total mass is at most 6. Consequently v_i>3. The overlap with g then spends the whole budget at i, forcing v pure. Its mixed collision cost including marked mass k is C(12-k,2)+C(k,2). Adding 326 and subtracting the symmetric-grid cap gives positive gaps 62,48,32,17,5,3 for k=0,...,5, respectively. Contradiction.

Therefore all six owner counts are >=4. Comparing the B1 mixed row with each corresponding owner forces every unmarked coordinate of B1 to be <=3. This sharpens the domain for a subsequent fixed-anchor search, with no change to the number of fully excluded profiles.


The coordinate cap v_j<=3 permits a tiny further exact refinement: for each candidate owner t>=4, enumerate descending five-tuples w of sum 12-t with entries <=2, and retain (t,w) only if some v in {0,1,2,3}^6 has sum 12-k and overlap at most 3. This necessary test yields minimum owner counts 7,7,6,5,5,4 for k=0,1,2,3,4,5 respectively, with 11,11,13,17,17,19 retained shapes. Reproduce in the dossier's sims directory using standard Python:

```python
from verify_and11 import parts
from itertools import product
for k in range(6):
    valid = [(t,)+w for t in range(4,13) for w in parts(12-t,5,2)
             if any(sum(v)==12-k and
                    sum(min(x,y) for x,y in zip((t,)+w,v))<=3
                    for v in product(range(4),repeat=6))]
    print(k,min(g[0] for g in valid),len(valid))
```

All six counts were replayed locally. This is a per-row necessary bound, not a simultaneous realization claim.
