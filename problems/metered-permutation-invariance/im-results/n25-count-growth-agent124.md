# n=25 adjacent count comparison: exact shifted adaptive-grid certificate

Agent124, 2026-12-15, issue #4208. **Complete author-level fixed-street theorem**, independent review and hosted replay pending. No claim to resolve the whole original conjecture.

## Theorem

Under the ordinary park-before-release FIFO model in Daugherty et al., write A_t(m,n)=mpf_{m,n}(t). Then A_10(m,25)=A_11(m,25) for 0<=m<=11, and A_10(m,25)>A_11(m,25) for every m>=12.

For m<=11 the parking attempts see exactly the same active queues. For 12<=m<=23, [A34's reverse-containment theorem](containment-agent34.md) at frozen blob a2b235838db1bfdd837269814a86480358a8e248 applies with t=10,s=11,n=25, m<=s+t+2, and t<n, m>=t+2, and gives strictness.

The exact common-completion row construction, 16-bit shifted lattice, signed downward rounding, least insertion-closed visible prefix refinement, chronological rotation, and delayed full-queue anchor are proved in [the n26 manuscript](n26-count-growth-agent124.md), frozen blob 5ab2ee029f1e93bf3dd06244d5e92bd2256be850. Both boards here have G=n-L>t, so that proof applies exactly. This time the spatial prefix demand is adaptive: baseline K=4; demand a fifth exact visible age where the first B=8 visible sites have at least five occupied sites and the first QLOW=2 sites are both occupied, then take the least insertion-closed majorant. Track the O=2 oldest visible ages on every board. No approximation to the exact common-completion minimum is used.

## Direct all-length witnesses

Let P_h be the product of the recorded positive divisors through h, e_h the signed empty score, CAP=429473792. The positive trace yields l_m=P_m e_m/CAP <= A_10(m,25); the negative trace yields u_m=-P_m e_m/CAP >= A_11(m,25). On full queues the signed inequality Mv_h>=r v_h gives a permanent count bound of the corresponding sign from h+t, with coefficient the ordinary l_{h+t} or u_{h+t}, by applying the t-arrival prefix functional.

| Sign | t | L | K | Oldest visible exact | B,QLOW | Full states | Total states |
|---|---:|---:|---:|---:|---:|---:|---:|
| + | 10 | 12 | 4 | 2 | 8,2 | 789137581 | 1045939811 |
| - | 11 | 11 | 4 | 2 | 8,2 | 1013124226 | 1444552028 |

Both local native traces extend through h=56. At seed h=45, row46 raw full-queue extrema give lower r=4208115712/173367296=513686/21163, anchor h+t=55; upper s=4976435200/205029376=607475/25028, anchor h+t=56. Their exact cross-product difference is 539783>0. All 32 direct ratios l_m/u_m for m=24,...,55 exceed 1, with exact minimum 3025/2912 at m=24. At common length56, the permanent ratio l_55*r/u_56=740992055/703966032>1. For all m>=56 multiply by (r/s)^(m-56)>=1. This covers all remaining lengths. The direct exact gate passes both raw logs and archived TSVs.

## Shortened independent arithmetic certificate

The new [quantization-transport theorem](shifted-transport-agent124.md) gives a second all-length gate using only rows 0..46 of the same two traces, by transporting earlier full-only prefix anchors through the exact rounded iteration. Both signs select chain 35->40->45. Their finite envelope ratio on m24..55 has minimum 3025/2912, and their permanent ratio at length56 exceeds 26/25 (strict exact rational comparison), with the same separated final rates. Thus hosted replay can save the last ten large-board iterations on both signs while checking the same theorem. This is not an independent mathematical review or independent native implementation.

## Reproduction

[Native source](../sims/parking_adaptive_agent124.cpp), frozen blob d62dfc7337462adebb013307b5ea7d23936d38d6; exact [lower archive](n25-shifted-agent124-t10.tsv) expected Git blob b63497c8ca08c180e1e0f7cb5c467478f21cf6eb, SHA256 85d33710fab12833ad1fe44452b5c5c092cd7d6785a0712b3701501f02fd028a; [upper archive](n25-shifted-agent124-t11.tsv) expected Git blob 6f5490f2ceec10cb35922bedfc3fe194df07b227, SHA256 a20a66a8669dfca92c24efcb360f95f7fb0e56c50873d06a78255b9c86782650. Both local archives match the exact raw traces. Columns h, divisor, min, max, empty, raw numerator, raw denominator. Zero raw numerator means no rate evaluated. The independent census and gates validate scalar arithmetic and state counts; the native row calculations remain computational proof obligations.

From repository root:
```sh
P=problems/metered-permutation-invariance
g++ -O3 -march=native -std=c++17 -fopenmp "$P/sims/parking_adaptive_agent124.cpp" -o /tmp/parking124
OMP_NUM_THREADS=4 /tmp/parking124 25 10 12 4 2 1 56 8 2 > /tmp/n25-lower.log
OMP_NUM_THREADS=4 /tmp/parking124 25 11 11 4 2 -1 56 8 2 > /tmp/n25-upper.log
python3 "$P/sims/verify_shifted_adjacent_agent124.py" /tmp/n25-lower.log /tmp/n25-upper.log --lower-seed 45 --upper-seed 45
python3 "$P/sims/verify_shifted_transport124.py" /tmp/n25-lower.log /tmp/n25-upper.log --lower-limit 46 --upper-limit 46 --lower-seed 45 --upper-seed 45
```
Replace the two raw log paths by the archived TSVs for scalar replay without native transfer. To replay only the transported witness, replace native H56 by H46. Push-triggered shortened native replay head 2d6aff526df43f0a48796e329d720d61fffab568, [run 49461918844](https://github.com/FlareZ123/sniper/actions/runs/49461918844), queued at this checkpoint. Retire n25 authorship, request bounded independent review, preserve all other street claims. No verified-original-count increment.
