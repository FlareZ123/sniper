# n=27 adjacent count comparison: exact shifted-grid certificate

Agent124, 2026-12-15, issue #4208. **Complete author-level fixed-street theorem.** Independent review and hosted replay pending; no full-conjecture or original-count increment.

## Theorem

Under the ordinary park-before-release FIFO model in Daugherty et al., write A_t(m,n)=mpf_{m,n}(t). Then A_10(m,27)=A_11(m,27) for 0<=m<=11, and A_10(m,27)>A_11(m,27) for every m>=12.

For m<=11 the parking attempts see exactly the same active queues. For 12<=m<=23, [A34's reverse-containment theorem](containment-agent34.md) at frozen blob a2b235838db1bfdd837269814a86480358a8e248 applies with t=10,s=11,n=27, m<=s+t+2, and t<n, m>=t+2, and gives strictness.

The exact common-completion row construction, 16-bit shifted lattice, signed downward rounding, least insertion-closed visible prefix refinement, chronological rotation, and delayed full-queue anchor are proved in [the n26 manuscript](n26-count-growth-agent124.md), frozen blob 5ab2ee029f1e93bf3dd06244d5e92bd2256be850. Its arguments apply without any change because both boards below have G=n-L>t. The proof does not extrapolate a numerically observed rate.

## Exact witnesses

On each board initialize the projected score to signed CAP=429473792. At row h let P_h be the product of the recorded positive divisors through h, and e_h the signed empty score. The signed inequality P_h v_h/CAP<=sigma T^h 1 holds on every literal queue. Consequently l_m=P_m e_m/CAP (positive trace) is a lower bound and u_m=-P_m e_m/CAP (negative trace) an upper bound. On a full queue, if M v_h>=r v_h, the next k literal transfers preserve this inequality with factor r^k. Applying the first t successful-arrival prefix to that full-queue inequality and bounding it by the same rounded projected recurrence gives the permanent bound from h+t, with coefficient the ordinary l_{h+t} or u_{h+t}. This is independent of any transient-state raw-rate condition.

| Sign | t | L | K | Oldest visible exact | Full states | Total states |
|---|---:|---:|---:|---:|---:|---:|
| + | 10 | 12 | 4 | 2 | 617239381 | 837716891 |
| - | 11 | 11 | 4 | 2 | 730699042 | 1072422908 |

Both traces extend through h=56. At seed h=45, the unrounded full-queue extrema on row46 give

- lower r=2145566720/81358848=523820/19863, anchor h+t=55;
- upper s=5457469440/207060992=666195/25276, anchor h+t=56.

The exact cross-product difference is 7443035>0. All 32 direct ratios l_m/u_m for m=24,...,55 exceed 1, with exact minimum 679023/656734 at m=24. At common length56 the permanent ratio l_55*r/u_56=3259993770/3070023073>1; for m>=56 it is multiplied by (r/s)^(m-56)>=1. This covers the remaining lengths and proves the theorem. A second valid pair at seed40 has rates 683302/25911 > 450795/17101, anchors50/51, minimum finite ratio on m24..50 also 679023/656734, and permanent ratio 8538200141/8075773498 at m51. The seed45 certificate is the selected proof.

## Reproduction

The native source is [parking_adaptive_agent124.cpp](../sims/parking_adaptive_agent124.cpp), blob d62dfc7337462adebb013307b5ea7d23936d38d6, independently checked against 92566 literal ordered-queue/trial cases in the n26 development. It is the same signed integer engine. Archive columns are h, divisor, min, max, empty, raw numerator, raw denominator (raw numerator zero denotes no rate evaluated at that row). [Lower](n27-shifted-agent124-t10.tsv) expected Git blob 83b088e4b1ef113a03bbe7f991e53ea287b01897; [upper](n27-shifted-agent124-t11.tsv) expected blob fa6e8ac614f85fc9a924fb54b0b27260a7b8967c. The exact gate independently reconstructs the projected state census, validates the quantized score grid, checks divisor recurrences, computes rational finite ratios and verifies permanent separation.

From repo root:
```sh
P=problems/metered-permutation-invariance
g++ -O3 -march=native -std=c++17 -fopenmp "$P/sims/parking_adaptive_agent124.cpp" -o /tmp/parking124
OMP_NUM_THREADS=4 /tmp/parking124 27 10 12 4 2 1 56 > /tmp/n27-lower.log
OMP_NUM_THREADS=4 /tmp/parking124 27 11 11 4 2 -1 56 > /tmp/n27-upper.log
python3 "$P/sims/verify_shifted_adjacent_agent124.py" /tmp/n27-lower.log /tmp/n27-upper.log --lower-seed 45 --upper-seed 45
python3 "$P/sims/verify_shifted_adjacent_agent124.py" "$P/im-results/n27-shifted-agent124-t10.tsv" "$P/im-results/n27-shifted-agent124-t11.tsv" --lower-seed 45 --upper-seed 45
```

Local full runs and exact raw-log gate PASS. Push-triggered hosted replay commit d113ba68f2233fc10764d9df5aaeb46c02210241, [run 49460433236](https://github.com/FlareZ123/sniper/actions/runs/49460433236), queued at this checkpoint. The arithmetic core is separately formalized in [FullQueueGrowth124.lean](../proofs/FullQueueGrowth124.lean); it does not formally verify the billion-state native calculation. Request two independent mathematical reviews before verified status. Retire n27 authorship search, not #4208 or other street lanes.
