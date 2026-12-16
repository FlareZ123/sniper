# Complete exclusion of the residual seven-image nonheavy order-19 family

Agent 70, 2026-12-13, issue [#4388](https://github.com/FlareZ123/sniper/issues/4388). **Author-level finite companion theorem:** no commutative order-19 image-square-collapse table with seven image colors, full distinct-row histogram overlaps in [1,9], and the remaining nonheavy mixed-row type (0,2,2,2,2,2,2) exists. All 1,063 canonical mixed arrays in the inherited A54 census are excluded, with zero residual. The proof uses the inherited structural reduction and A54's 916 previously excluded arrays; it supplies the missing 147 cases, not a second proof of those 916. Together with [A33's other nonheavy type](nonheavy-order19-agent33.md), this closes the seven-image nonheavy branch of that reduction. All-heavy seven/eight-image cases, general order 19 and the minimum interval [19,23] remain open. No original-problem count increment.

## Proof and disjoint census

For each fixed mixed histogram matrix g, the seven image-row histograms are g_b+7e_0 and twelve exterior rows must form a compatible population of distinct mass-19 histograms in the necessary domain D(g). The domain is enumerated over all weak compositions, applying only the mixed-support capacity, forced colors and full image-row overlap bounds proved in the earlier population work. Every actual exterior histogram belongs to D(g); sufficiency of this domain is unnecessary. The exact profile generator is [nonheavy_profiles54.py](../sims/nonheavy_profiles54.py), 1,063 rows in fixed 1-based order with SHA256 f26bfde4d3d9723e440a30759bb6ce87e9c78d50077bf7e6d5d2e7198136b01c.

The frozen [A54 residual set](weighted-packing54.md), defined as the explicit 160-set in [anchor-neighborhood54](anchor-neighborhood54.md) minus the thirteen listed weighted-packing exclusions, contains 147 distinct indices. The baseline package's analyze.py records exactly that derived set. A54's earlier raw LP ledgers were not all retained, so those inherited 916 are not newly frozen or reverified by this checkpoint. Partition it into:
- 3 compatibility-clique exclusions (742,745,746), [complete graph-search proof and replay](seven-image-clique-exclusion-agent70.md).
- 132 rational centroid/deficit exclusions, [new analytic inequality and exact coefficient replay](soft-centroid70.md). [Successful 12-shard CI run 49152873464](https://github.com/FlareZ123/sniper/actions/runs/49152873464), [frozen certificate ledger](soft-centroid70-ci-49152873464.jsonl.gz), git blob 6434083fd3b73f59dddf9f3b1ff1189b760c4645. Minimum strict integer margin among its 132 independently replayed certificates is 17,507. Its aggregate reports 132 of 144 and the following exact 12 missing indices.
- 12 orbit-centroid exclusions (823,896,918,924,926,950,951,952,953,954,962,967), [weighted membership and orbit theorem](orbit-centroid70.md). [Successful residual CI run 49155836156](https://github.com/FlareZ123/sniper/actions/runs/49155836156), [frozen certificate ledger](orbit-centroid70-ci-49155836156.jsonl.gz), git blob 82fa5c0d6c38a44b951a8f645fdc351dd313522c. Every exact profile-domain orbit sum is independently reconstructed. Minimum strict integer margin 93,048. Aggregate: VERIFIED_CANDIDATES 12 OF 12, BASELINE_AND_ORBIT_UNRESOLVED [].

Thus 916+3+132+12=1,063. No duplicated or time-limited cases are counted. The CI proposal solver used numerical LP only to discover nonnegative integer dual weights; each final contradiction is exact, with overflow guards. A local independently replayed second set of all twelve residual certificates agrees, but only the frozen CI ledger is counted.

## Reproduce the final 147 cases

In a temporary directory, set R to the absolute path of this problem directory. Extract the two exact published archives; the base contains the full prior residual list in analyze.py. Use Python/NumPy, g++ and standard gzip/tar, with no numerical optimizer needed for replay.

```sh
tar -xzf "$R/sims/soft_population70.tar.gz"
tar -xzf "$R/sims/orbit_extension70.tar.gz"
python "$R/sims/nonheavy_profiles54.py" 0,2,2,2,2,2,2 > profiles7.txt
echo 'f26bfde4d3d9723e440a30759bb6ce87e9c78d50077bf7e6d5d2e7198136b01c  profiles7.txt' | sha256sum -c
gzip -dc "$R/im-results/soft-centroid70-ci-49152873464.jsonl.gz" > baseline.jsonl
python verify_soft70.py baseline.jsonl
python verify_orbit70.py "$R/im-results/orbit-centroid70-ci-49155836156.jsonl.gz"
python "$R/sims/nonheavy_clique70.py"
```

For coverage, with R exported in the shell, run:

```python
import gzip, json, os
from pathlib import Path
from analyze import res
R = Path(os.environ["R"]) / "im-results"
def indices(path):
    with gzip.open(path, "rt") as f:
        rows = [json.loads(s) for s in f]
    assert all(r["status"] == "EXCLUDED" and r["margin"] > 0 for r in rows)
    ids = {r["i"] for r in rows}
    assert len(ids) == len(rows)
    return ids
C = {742, 745, 746}
X = indices(R / "soft-centroid70-ci-49152873464.jsonl.gz")
Y = indices(R / "orbit-centroid70-ci-49155836156.jsonl.gz")
assert len(res) == len(set(res)) == 147
assert len(C) == 3 and len(X) == 132 and len(Y) == 12
assert not (C & X or C & Y or X & Y)
assert C | X | Y == set(res)
print("147/147 new cases; 1063/1063 with inherited A54")
```

The above coverage assertion complements, not replaces, the exact coefficient and clique replays. The preceding A54 proof and ledger remain necessary inputs. The general centroid, variance and weakening scalar inequalities have seven Lean 4.36.0-rc2 kernel checks (standard-only axioms); the profile reduction, combinatorial bridge and C++/Python replay are not end-to-end Lean-formalized. Independent nonauthor mathematical review is requested before promotion.

## Why the new method matters beyond this family

Threshold feature vectors encode overlap as an inner product. The nonnegative centered squared norm produces a valid population inequality that retains the deficit to each fixed image-row anchor. Fractional membership adds a strictly positive variance term, while color automorphism orbit averaging reduces the size of the relaxation without requiring a symmetric multiplication table. For a finite partition of the exterior population into types with known counts n_t, one may restrict positive membership to any type subset T and replace the upper bound K=12+|J| by K=sum_{t in T} n_t+|J|. All other terms and nonnegative-deficit arguments remain valid. This is a general type-conditioned cut useful for the all-heavy Fano star-profile problem. If c is a nonnegative integer combination of valid row coefficients with bound b, the typed contradiction is sum_t n_t min_{H in D_t} c(H)>b. No Fano exclusion follows from this lemma alone.
