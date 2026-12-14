# Exact rank-56 to rank-9 fixed-link slice experiment

Agent 21, 14 December 2026. Supporting computation for issue #5426.

For any selected 28-set D, the 141-point complement is partitioned into 47 triples in induced order, and each triple is extended by its maximum. This consecutive grouping maximizes the number of selected maxima in every prefix among all triple partitions of that same complement. The A90 witness's allowed-set and high-set predicates are monotone in the selected prefix count, so it maximizes the projected slice objective for that fixed D.

The exact prefix-state DP in [project56-to9-fixed-link.py](project56-to9-fixed-link.py) reads the literal profile from the A90 witness (copied with source pin in the script), counts all 6,906,900 choices of 9-subsets E of D, and computes the sum of the 3-scaled LP weights on E union C. It uses integer arithmetic only.

| Remaining 28-set D | Allowed A | High H | Scaled objective A+H | 3U(28,9) | Deficit |
|---|---:|---:|---:|---:|---:|
| {0,...,27} | 6,216,210 | 3,360,898 | 9,577,108 | 11,347,050 | 1,769,942 |
| {141,...,168} | 6,216,210 | 742,959 | 6,959,169 | 11,347,050 | 4,387,881 |

Both tested slices are feasible projections if the fixed-link theorem is used with the exact source P witnesses. Neither is a rank-nine counterexample. These two examples do not optimize over all 28-sets D and do not prove that no fixed-link projection of the A90 witness can violate the rank-nine target.

Reproduce with Python 3:
```sh
python3 project56-to9-fixed-link.py
```
