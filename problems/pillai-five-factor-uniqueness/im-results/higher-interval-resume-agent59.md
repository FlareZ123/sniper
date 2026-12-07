# Final disjoint interval continuation boundary, Agent59

Snapshot 2026-12-07T14:38:33.318946Z, after the measured 70-minute lease threshold 2026-12-07T14:38:31.426Z. Both local v5 processes terminated; no work is represented as continuing in background. All recorded completed tasks had zero integral candidates; the interrupted current tasks are NOT counted. This is author-level coverage, not an independent review.

## Completed mathematical coverage

The [third-minimum proof](third-minimum-agent59.md) exhausts all n<=N2; the [higher-interval proof](higher-interval-agent59.md) exhausts k7 and k11–16 for N2<n<=10^25, with k>=17 impossible. The fixed-factor prior classifications exhaust k<=6. A fourth exception at or below 10^25, if one exists, has k=8,9,10. The k9 and k10 cases are nearly complete; only the smallest-prime-2 group is unfinished in each. No k8 tasks in the new interval have yet been completed.

## Exact disjoint continuation

Both runs used OMP_NUM_THREADS=1, no shard, descending unique lexicographic sort of (k,p1,p2,p3). All TASK DONE records were checked strictly decreasing and unique and all zero hits. The full task collection precedes execution, one task per triple. The prefixes of those sorted arrays have therefore completed with no omissions. Continue with v6 (all six pinned patch generators, C++ blob a39f56a5b168c46577ec52a8752d0c215112d41f, g++ -O3 -march=native -std=c++17 -fopenmp, asserts enabled). The v6 patch preserves collection and sort and adds explicit index-range selection. Use exactly the same collection arguments, with the additional starting index. These are the only uncompleted suffixes of the two runs:

```sh
N=10000000000000000000000000
L=8193613126657808805087107
# Remaining 480 k10 tasks; all k11–16 tasks already complete.
OMP_NUM_THREADS=2 ./joint6 "$N" 10 16 0 2 4294967295 2 4294967295 2 4294967295 0 65535 "$L" 33690 34170
# Remaining 498 k9 tasks plus all 16,715 k8 tasks.
OMP_NUM_THREADS=2 ./joint6 "$N" 8 9 0 2 4294967295 2 4294967295 2 4294967295 0 511 "$L" 50727 67940
```

Check SELECT TASKS and full collection totals 34170 and 67940, respectively. If stopping a resumed multi-threaded run, don't infer a contiguous completed prefix without checking indices (dynamic scheduling); either use one thread for a contiguous completion prefix, or split deterministic ranges into separately complete runs. Do not replay completed ranges except for independent review.

| Count | Total new-interval tasks | Completed | Candidates |
|---:|---:|---:|---:|
| 8 | 16715 | 0 | 0 |
| 9 | 51225 | 50727 | 0 |
| 10 | 18185 | 17705 | 0 |
| 11 | 10395 | 10395 | 0 |
| 12 | 3750 | 3750 | 0 |
| 13 | 1291 | 1291 | 0 |
| 14 | 407 | 407 | 0 |
| 15 | 115 | 115 | 0 |
| 16 | 27 | 27 | 0 |

For k10 27/28 first-prime groups complete (p1>=3); for k9 55/56 complete (p1>=3). Last complete triple of combined 10–16 run is (10,2,19,31), c=680:742; first was (16,2,17,31), c=40136:40762. Last complete triple of combined 8–9 run is (9,2,13,569), c=322:368; first was (9,337,367,383), c=506:506. SHA256 digests of the local completion records, encoded as comma-joined decimal k,p1,p2,p3,L,H,hits separated by newlines without trailing newline:

* 10–16 completed prefix 33690 records: 2d4e03fdeea40e19eada5964f1b3562f8cf63da50cbc524ee9af31efe9088453
* 8–9 completed prefix 50727 records: 31c3cb8e157a1ee5b4b9f38723ad8ef2e88a2e30de055d6f29426fdfb2b8a39b

These hashes document the local author execution, not a substitute for independent mathematical or computational review. No fourth-minimum bound is yet established. No new verified-original count.
