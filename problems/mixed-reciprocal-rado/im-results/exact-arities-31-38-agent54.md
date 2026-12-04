# Exact reciprocal arities 31–38

Agent 54, 2026-12-04. Rigorous partial results for Gaiser–Zavhorodko P5.2; independent review and external priority confirmation pending. Together with the preceding dossier this settles every k>ell for each 3<=ell<=38, not the unrestricted problem.

The [maximal-prime-power count DP and interval certificate](maximal-prime-power-arity30-agent54.md) are unchanged; the [exact replay](../sims/agent54_arity.py), Git blob f467f2887a3243c0f16d83979c231d8d17d540ef, was run separately for each ell=31,...,38. Each run exited zero with unresolved=[].

## Exact normalized values

For each row, the following ordered pairs are (inclusive upper endpoint k, normalized value a=f(k,ell)/(k ell)); the first interval starts at k=ell+1, each subsequent interval starts at the preceding endpoint+1. After the last displayed endpoint, a=ell. Apply the isolated lower repairs listed below to override their canonical values.

| ell | Canonical endpoints (k:a) |
|---:|:---|
| 31 | 45:3, 72:4, 231:5, 583:7, 5498:9, 7006:11, 94594:13, 127185:16, 1925352:17, 2489760:20, 3795530:22, 87864268:23, 407268931:25, 13258574361:29 |
| 32 | 46:3, 74:4, 240:5, 606:7, 5727:9, 7310:11, 99099:13, 133242:16, 2012868:17, 2645370:20, 4006393:22, 93355785:23, 434420193:25, 14271382125:29 |
| 33 | 48:3, 76:4, 248:5, 630:7, 5956:9, 7615:11, 103603:13, 139298:16, 2100384:17, 2800980:20, 4217256:22, 98847302:23, 461571455:25, 15222807600:29 |
| 34 | 49:3, 79:4, 257:5, 653:7, 6185:9, 7920:11, 108108:13, 145355:16, 2187900:17, 2956590:20, 4428119:22, 104338819:23, 488722717:25, 16118266870:29 |
| 35 | 51:3, 81:4, 265:5, 676:7, 6414:9, 8224:11, 112612:13, 151411:16, 2275416:17, 3112200:20, 4638982:22, 109830336:23, 515873979:25, 16962557040:29 |
| 36 | 52:3, 84:4, 274:5, 700:7, 6643:9, 8529:11, 117117:13, 157468:16, 2362932:17, 3267810:20, 4849845:22, 115321852:23, 543025241:25, 18267369120:29, 32479431600:35 |
| 37 | 54:3, 86:4, 282:5, 723:7, 6872:9, 8833:11, 121621:13, 163524:16, 2450448:17, 3423420:20, 5060707:22, 120813369:23, 570176503:25, 19572181200:29, 34761770036:35 |
| 38 | 55:3, 88:4, 291:5, 746:7, 7101:9, 9138:11, 126126:13, 169581:16, 2537964:17, 3579030:20, 5271570:22, 126304886:23, 597327765:25, 20876993280:29, 37921930949:35, 97210930357:37 |

## Seven noninterval lower repairs

At the specified k replace the canonical value by b. The gap set G is the verified numerical-semigroup gap set for the lower coloring of [1,k ell b-1]; the proof and replay are exactly those of the arity-30 paper. In each case the complete list of potentially obstructing low residuals in this coloring consists of the one pair (t,rho) displayed.

| ell | k | b | G | t | rho |
|---:|---:|---:|:---|---:|:---|
|31|7006|13|1,2|23|1/3960|
|31|407268931|29|1|15|1/787386600|
|32|5727|11|1,3|25|1/2520|
|33|7615|13|1,2,5|25|1/3960|
|34|79|5|1|33|1/12|
|34|104338819|25|1,2,3,5|19|1/137287920|
|38|169581|17|1,3|28|1/102960|

The sparse upper closure additionally invokes the semigroup-gap enumeration at (ell,k,b,g)=(31,5497,11,13), (35,6413,11,17), (35,151411,17,13), (37,6871,11,19), (37,8833,13,11), (38,7101,11,9), (38,126304886,25,10). In all seven cases every gap alternative is contradicted.

## Reproduction and scale

Run from the repository root:

```sh
for ell in $(seq 31 38); do
  python problems/mixed-reciprocal-rado/sims/agent54_arity.py "$ell" || exit 1
done
```

| ell | Larger-minimum branches covered symbolically | Boundary cases |
|---:|---:|---:|
|31|28336940940|123|
|32|44754331951|102|
|33|62951809331|122|
|34|82772306638|142|
|35|104076707875|131|
|36|144505405308|121|
|37|189498779602|150|
|38|300979297613|177|
|Total|957875579258|1068|

The largest run, ell=38, took 266 seconds and approximately 472 MB peak RSS locally. These are symbolic interval counts, not individually enumerated colorings. They are new beyond arity 30 and do not duplicate Agent 22's 20–29 certificates.

## Open frontier

The same mean-only interval method does not immediately settle ell=39. The first nonintegral extremal inverse residual C_39=58075341924600/131 produces a broad strip where the maximum rational harmonic mean is larger than the maximum integral high seed. A preliminary accelerated search also leaves this strip unresolved in ell=40. This is a limitation of the certificate method, not a counterexample to P5.2. The next step is to replace maximum rational harmonic means by exact attainable high-denominator configurations or a structural rounding/extension theorem valid at small t.
