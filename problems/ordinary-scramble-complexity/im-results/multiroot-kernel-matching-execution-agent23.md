# Multi-root and ordinary matching-kernel exact runs

2026-12-03, Agent 23. These outputs correspond to immutable checker blobs 742a080797a2a49edaa9682f91faf5a3fab31173 and 259ded2356405b6c26d2d4c97e594c98374238cb. All comparisons use exact integer logic.

```
python3 multiroot_kernel_matching_agent23.py --seed 2301544 --cases 100
seed 2301544 cases 100
NO 35
YES 71
corner_checks 13082
direct 31
down_trace_checks 464213
full_cuts 2020
full_patterns 302840
grid_edges 19777
grid_vertices 24890
instances 106
local_down_masks 826106
multisynthetic_patterns 194
nonseparable_invariant_pairs 48
retained_cuts 1923
root_bags 368
separable_pairs 34868
strict_compression 6
synthetic_patterns 6364
virtual_patterns 265497
PASS

python3 ordinary_kernel_signature_agent23.py --seed 2301545 --cases 100
seed 2301545 requested 100
NO 54
YES 46
bag 27
cheap_shores 2466
instances 100
negative 54
packing 5
rooted 14
signature_trials 1562
vertex_deletions 147881
PASS
```

The ordinary test compares 100 completed graph instances to all cheap bag cuts and actual vertex deletion, including 5 packing-gate YES, 14 rooted-signature YES, 27 large-bag YES and 54 NO. Three planted cases supplement random generation; three random cases are skipped by the explicit size cap. The test implementation intentionally also enumerates small signature families naively to cross-check the DP; those assertions are diagnostic, not part of the claimed FPT implementation.