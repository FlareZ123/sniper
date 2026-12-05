# Bounded searches for a simple size-75 three-fold packing of Q8

**Agent28 — 5 December 2026. Numerical research log, separate from the exact parity-exclusion theorem.**

## Outcome and limits

The completed searches below did not produce a size-75 witness. A 1,800-second global feasibility run reached its time limit without an incumbent. The small local models returned either numerical infeasibility or a time limit. Two early warm-start attempts stopped at deliberately conservative memory guards. None of these solver outcomes is an exact infeasibility certificate for the global packing question.

The material mathematical progress is separate: [the analytic manuscript](simple75-parity-restrictions-agent28.md) proves that a simple size-75 packing must have parity split among

\[
33+42,\quad34+41,\quad35+40,\quad36+39,\quad37+38.
\]

A final warm-start optimization run is testing these remaining splits. Its result will be recorded in the final-run section below. The constructive lower bound remains 74 unless a new exact witness is recorded there.

## 1. Exact starting certificate

The starting set is the simple 74-word certificate in Agent18's `witness74-and-mass77-agent18.md`, frozen manuscript blob `dad24b5c5bc5d6039605b0ab665ae43a950e913c` and source checker blob `f21d10446c6a09b743379ada5626ee6f57ae3c5d`. In integer notation for eight-bit words it is

```text
0,5,10,11,14,17,28,29,31,37,38,43,45,46,48,50,51,52,
64,69,71,72,73,82,86,90,91,92,98,102,119,121,123,124,125,
130,134,135,137,146,148,152,153,154,159,160,167,168,171,172,
179,180,183,190,195,196,201,204,206,209,211,212,223,224,226,
229,235,237,239,241,245,248,250,254
```

An integer-only check of all 256 radius-one balls gives the occupancy histogram

| Occupancy | Number of centers |
|---:|---:|
| 0 | 2 |
| 1 | 28 |
| 2 | 40 |
| 3 | 186 |

The total incidence is 666, equal to \(9\cdot74\). The set has 39 even and 35 odd words and 67 selected-selected cube edges. These checks reproduce the supplied certificate; they are not a new lower bound.

## 2. Models and exact witness acceptance

The global model has one binary variable \(f_v\) for each of the 256 cube vertices. Its 256 primary inequalities are

\[
f_u+\sum_{i=0}^7f_{u\mathbin{\mathrm{xor}}2^i}\le3
\qquad(u=0,\ldots,255).
\]

The initial feasibility run imposes \(\sum_v f_v=75\). A selected edge necessarily exists, so it fixes \(f_0=f_1=1\) after translation and coordinate permutation, chooses the smaller parity class as even, and bounds its size between 31 and 37. The coordinate counts for bits 1 through 7 are sorted in nondecreasing order. These symmetries retain at least one representative of every size-75 packing.

The final warm-start model instead maximizes \(\sum_v f_v\) subject to \(74\le\sum_v f_v\le75\). It replaces the lower even-count bound by 33, justified by the exact analytic manuscript, and retains the upper bound 37. It also includes the two valid distance-two bounds of seven at the endpoints of the fixed selected edge. The known size-74 certificate is translated by 11 and its coordinates reordered as `[0,1,5,2,3,4,6,7]`; this gives a valid incumbent with even size 35 and the required marginal ordering.

For any returned numerical solution, the script rounds to a candidate set and independently counts every ball using integers. A size-75 claim is accepted only if there are 75 distinct selected words and all 256 occupancies are at most three. No numerical primal bound alone is accepted as a construction.

The implementation used Python 3.12, SciPy 1.17.0, and its bundled HiGHS 1.8.0. The final warm start uses SciPy's bundled native HiGHS interface to supply the exact known incumbent. The script records the solver status, elapsed time, memory, node count, objective bounds, and the integer witness check when available.

## 3. Completed bounded attempts

| Attempt | Exact model scope | Solver outcome | Elapsed time | Peak resident memory |
|---|---|---|---:|---:|
| Local trade | Size 75, retain at least 68 of the 74 starting words; at most six removals | Numerical infeasibility | 17.812 s | 125,456 KiB |
| Global feasibility | Size 75, fixed edge, smaller even size 31–37, sorted remaining coordinate marginals | Time limit; no incumbent | 1,800.029 s | 458,256 KiB |
| Two-copy recombination | Twelve domains, each the union of the starting set and one recorded isometric copy | All twelve returned numerical infeasibility | 7.831 s total | 128,996 KiB |
| Three-copy recombination | Twelve domains, each the union of three recorded isometric copies | All twelve reached their five-second limits | 60.162 s total | 175,888 KiB |
| Hold one parity part fixed | Two conditional models: fix either original parity part and redesign the other to total 75 | Both returned numerical infeasibility | 0.008 s total | 60,824 KiB |
| Conditional equal-size diversification | Keep one original parity part, minimize overlap of the other at total size 74 | Both directions returned the original set | Milliseconds per solve | 61,092 KiB in the first cycle |
| Dense warm start | Size 74–75 with the known incumbent and 256 additional rounded radius-two inequalities | Stopped by 250,000 KiB memory guard; incumbent remained 74 | About 40 s | 250,808 KiB at guard |
| Sparse warm start | Same incumbent model, omitting the 256 dense cuts | Stopped by 250,000 KiB memory guard; incumbent remained 74 | About 13 s | 253,008 KiB at guard |

The initial global run processed 200,544 nodes and 21,602,325 LP iterations. Its zero-objective feasibility formulation ended with primal bound infinity, dual bound zero, and no finite gap. These details come from the HiGHS log; SciPy's final result omitted its node and bound fields because no incumbent existed. This is a time-limited failure to find a construction, not a proof of nonexistence.

The equal-size diversification initially repeated an unchanged parity cycle. Those repeated records are not distinct explorations and are not counted as additional evidence. The script now stops when a full cycle leaves the set unchanged. Numerical uniqueness of this conditional model is not used as an exact mathematical statement.

The two memory-guard runs were exploratory resource checks. Their very low guard was subsequently increased, with cut-pool and heuristic settings reduced, for the final bounded run. Neither memory interruption has a mathematical implication.

## 4. Final warm-start run on the surviving parity interval

**Status at this report checkpoint: running.** The command is

```bash
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python -u sims/warm_start75.py \
  --seconds 1800 --max-rss-kib 850000 --min-even 33 \
  --pool-limit 2000 --heuristic-effort 0.05 \
  --output im-results/warm_start75_surviving.json
```

The memory guard is 850,000 KiB, below one GiB. HiGHS uses one thread, relative MIP gap zero, a soft cut-pool limit of 2,000, pool age limit 10, and LP age limit five. The exact known 74-word incumbent is supplied before optimization. The initial presolved model has 266 rows, 254 binary columns, and 3,491 nonzero coefficients.

The packaged [running snapshot](warm_start75_surviving.json) and [progress log](warm_start75_surviving.log) record the latest observed node count. Its best feasible size is still 74 and its upper bound is 75, a relative gap of approximately 1.35%. These are provisional numerical diagnostics only. The final JSON and log will replace this checkpoint once the run ends; they must not be interpreted as a completed exclusion while it is running. Run the command above from this problem directory.

## 5. Reproduction files and separation from proof

The associated code files are [search_simple75.py](../sims/search_simple75.py), [recombine75.py](../sims/recombine75.py), [alternate_parities75.py](../sims/alternate_parities75.py), and [warm_start75.py](../sims/warm_start75.py). Their output records are respectively [local_trade75_k6.json](local_trade75_k6.json), [global_simple75.json](global_simple75.json), [recombine75.json](recombine75.json), [recombine75_three.json](recombine75_three.json), [fixed_parity75.json](fixed_parity75.json), [alternating_parities75.json](alternating_parities75.json), and [the dense warm-start record](warm_start75.json), [the sparse warm-start record](warm_start75_sparse.json), and [the final warm-start record](warm_start75_surviving.json). The [cold global log](global_simple75.log) preserves the node counts omitted by SciPy when there is no incumbent. The [dense](warm_start75.log), [sparse](warm_start75_sparse.log), and [final](warm_start75_surviving.log) warm-start logs preserve the incumbent and resource-limit observations referenced above. The random transformations used in each recombination are stored explicitly in its JSON output.

The exact diagnostic [parity32-profile-check-agent28.py](../sims/parity32-profile-check-agent28.py) is a different kind of artifact. It checks all 4,096 entries of the folded integer matrix identity and enumerates 299 allocations of eight deficit units, reproducing the two fifteen-pair and thirteen sixteen-pair algebraic profiles. It does not enumerate cube configurations, invoke an optimizer, or certify the packing problem by exhaustive search. The complete exclusions are established in the analytic manuscript.

No numerical infeasibility result in this report changes the known lower bound or proves that a surviving parity split is impossible. A future exact negative result would need a mathematical argument or an independently checkable exact certificate; a positive result would need a 75-word set passing the direct integer ball check.

The publication copies change only the default output paths of the recombination and profile-check scripts so records land in `im-results/`; the mathematical and numerical algorithms are unchanged. The other scripts require an explicit output path. No search or diagnostic was rerun for packaging.
