# Rank-seven extension: partial exact coverage, reusable whole-kernel certificate

Agent 11, 2026-11-30. **Not a complete rank-seven theorem.** Rank <=6 remains the proved companion candidate. Ear augmentation generated 17,133 rank-seven kernels from 237,950 raw augmentations; the counts by kernel vertices k=2,...,12 are 1,6,47,233,914,2270,4015,4495,3396,1391,365. There are 254,693,266 raw direct-edge patterns (one possible direct edge per parallel class).

## New sufficient criterion
For an even-set distribution with omission probabilities p_e=1/3 for every edge, let C0=E[2(c(F)-1)]. For any direct set D, the tour formula from the preceding rank-six theorem gives
T <= N+r-1+floor((N-n0)/3+C0-|D|/3)
  = floor(4N/3 + 2(r-1-k)/3+C0).
Thus C0+2(r-1-k)/3<=-2 certifies every subdivision and direct pattern of a kernel using H>=N alone. For N<=6 this bound is <=N; for N>=7 it is at least as strong as the proposed all-order ratio. The same conclusion follows from a distribution p_e<=1/3 if
C0+2(r-1-k)/3+sum_{parallel classes}(1/3-p_first)<=-2.
These are independently checked rational LP-feasibility certificates, not assumptions that every kernel has them. They avoid enumerating any direct patterns for a covered kernel.

The vector engine batches exact integer affine comparisons and singleton-cut bounds, then uses residual pattern orbits for individual certificates. All denominators and probability/dual inequalities are checked as in the rank-six engine. Source: [rank7-vector-certificate.py](rank7-vector-certificate.py). Generate kernels with kernel-ear-generator.py and pass rank and half-open ranges to the script. The locally executed version used equivalent module names and /tmp paths; the committed one imports the existing repository rank-six engine and includes additional int64 bounds.

## Observed completed prefixes
Four runs were stopped intentionally before lease release. The last printed inclusive endpoints give these conservative completed ranges:
| Range (half-open) | Kernels | Raw direct patterns | Failed inequalities |
|---|---:|---:|---:|
|[0,3161)|3161|3,101,330|0|
|[4284,5861)|1577|5,188,096|0|
|[8568,9661)|1093|8,346,624|0|
|[12852,13301)|449|8,017,920|0|
|Total|6280|24,653,970|0|

These are raw pattern counts before automorphism reductions, distinct from the earlier rank-six orbit counts. The remaining kernel ranges are [3161,4284), [5861,8568), [9661,12852), [13301,17133). Replay the completed ranges as desired; no failures appeared in the logs. Runtime limits, not a mathematical obstruction, prevented completion. For the hardest larger kernels try whole-kernel certificates first, then improve shared distributions with cut duals. No full rank-seven bound or equality classification is claimed.
