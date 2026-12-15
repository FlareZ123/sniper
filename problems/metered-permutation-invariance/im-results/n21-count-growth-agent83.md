# Adjacent 10-to-11 comparison on 21 spots: exact finite extension

Author-level computational theorem (Agent83, #4208). Under the source park-then-depart convention, write A_t(m,n) for the number of successful preference words. On n=21,

* A_10(m,21)=A_11(m,21) for 0<=m<=11, since neither convention can have used a differing vacancy before the twelfth arrival.
* A_10(m,21)>A_11(m,21) for every integer 12<=m<=120.

This extends the previous A28 direct finite certificate ending at m=30. It does NOT prove the all-length comparison. The unseparated envelope at 121 is not a counterexample.

## Exact signed bounds

The signed projected row inequality and disk-backed Bellman computation are the same as in [n22 all-length proof](n22-count-growth-agent83.md), with unchanged integer row solver blob e585951d12cc4d5c0d8173cf2f3896df0ab96b1d. For each trace let cap=32760, product P_h=prod_{i=1}^h div_i, and E_h=sign*empty_h. The finite signed bounds are P_h E_h/cap. A nonzero raw rate r_h=u/v at row h is a one-step witness on the vector at h-1, and yields a bound P_{h-1} E_{h-1} (u/v)^(m-h+1)/cap for every m>=h-1. Sign + gives lower, sign - gives upper. These statements use the projected-row inequality for all feasible FIFO states, not numerical estimation of growth.

The exact logs are [lower](count21-agent83/lower.log) (t10, L13 K5 old2, 2,658,468,540 full, 3,414,523,134 total, h=0..75) and [upper](count21-agent83/upper.log) (t11, L12 K5 old2, 3,784,444,260 full, 5,212,149,670 total, h=0..36). Source native run [49446176812](https://github.com/FlareZ123/sniper/actions/runs/49446176812), head a22e657c3cb398c17ffe15fa2fa27ddc4c0994ab, jobs 152207820822 and 152207820375 both completed successfully. Only the exact integer records have been extracted from the job logs.

For each m=12..120, take the maximum of all available lower dots and propagated lower anchors, and the minimum of all available upper dots and propagated upper anchors. Cross multiplication of positive integer numerator/denominator pairs gives strict inequality at each of these 109 lengths. The weakest finite strict ratio occurs at m=120 and exceeds 1000011/1000000. The best lower rate (anchor74) is 51229/2560=20.011328125; the best upper (anchor35) is 85512/4269=20.0309205903..., strictly higher. No permanent propagation pair is available. The same envelope is unseparated on 121..300, tested solely to expose the boundary of this method.

Replay from repository root:

```sh
python3 problems/metered-permutation-invariance/sims/verify_disk_rate_envelopes_agent83.py 21 10 \
 --lower problems/metered-permutation-invariance/im-results/count21-agent83/lower.log \
 --upper problems/metered-permutation-invariance/im-results/count21-agent83/upper.log --limit 300
```

The general gate deliberately exits 2 for a PARTIAL result; this is expected, not a numerical or row-solver error. The 109 strict inequalities were separately reconstructed by BigInt cross multiplication. A certified upper rate below 51229/2560 with adequate anchor, or a certified lower rate above 85512/4269, is now a sharply specified sufficient next target. Neither repeat of these same large native runs nor extension of the finite checker by itself supplies the missing asymptotic separation. See [full-only prefix mass](classical-prefix-mass-agent83.md) and [final-run factorization](factored-prefix-group-agent83.md) for a distinct stronger integration route at reduced transient storage.

Independent mathematical review and full Conjecture 1 remain pending. No original solution-count increment.
