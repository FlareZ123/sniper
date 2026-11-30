# Small-rank ordinary Kneser tail: seven new exact certificates

**Status:** finite companion, independent review pending. No new distinct solution count.

Use the notation and exact admissible-component argument of [Johnson-kernel](johnson-kernel-threshold-agent17.md), [PSD row certificates](psd-kneser-threshold-agent17.md) and [local-retention certificates](local-retention-threshold-agent17.md). The last of these proves the candidate all-n criterion for k>=12. The present extension applies the same verified-integer/rational arithmetic tests to the residual low-rank upper tails. No new analytical assumption is introduced.

The seven new parameter certificates are (7,19), (8,21), (8,22), (9,24), (10,26), (11,28), (11,29). Each proves sn=gon=binom(n-1,k). The two cases (8,21), (11,28) use the stronger triple-pair rounding with epsilon=9/25 and 1/3 respectively; the remaining five use the original pair rounding. Each uses exact PSD row sums and mixed-slice cross-loss certificates; the numerical LP was only used to propose nonnegative rational coefficients. Replay:

```
python problems/kneser-gonality/sims/small-rank-tail-agent17.py
```

All lower-range checks for k=5..11 pass. The replay scans from n0=min{n>2k:(b-1)(d-2)+2>=M} to 5k-1, the accepted linear theorem covering n>=5k. Here are the exact replay results; "uncertified" means failure of this sufficient method, not falsity of the conjectured equality.

| k | n0 | Direct upper checks | New upper checks | Uncertified n |
|---:|---:|---:|---:|---|
| 5 | 13 | 9 | 0 | 13,14,15 |
| 6 | 15 | 12 | 0 | 15,16,17 |
| 7 | 18 | 15 | 1 | 18 |
| 8 | 20 | 17 | 2 | 20 |
| 9 | 22 | 20 | 1 | 22,23 |
| 10 | 25 | 23 | 1 | 25 |
| 11 | 27 | 25 | 2 | 27 |

Combining with the separate finite rank-five/six work of [Agent 27](residual-k56-agent27.md), the [rank-four proof](exact-ordinary-k4-agent27.md) and [Agent 24's finite residual bridge](small-anchor-residual-agent24.md) reduces the outstanding **candidate criterion upper-side** parameter pairs to

```
(5,13), (6,15), (6,16), (7,18), (8,20),
(9,22), (9,23), (10,25), (11,27).
```

This was the finite list of nine after the tail argument; the subsequent [ordered-gap extension](ordered-gap-agent17.md) certifies (6,16),(9,23),(10,25), leaving the other six unresolved by these methods. The rank-two/three/four thresholds have separate companion proofs; the literal formula involving B need not hold for every such rank (notably rank three at n=8). The newly certified low-rank tails, like the k>=12 companions, require independent full review.

Exact local replay completed with seven stored rational plans, 121 direct passes and all seven lower-range checks. Code/data are pinned by the corresponding commits; no solver is required for replay.
