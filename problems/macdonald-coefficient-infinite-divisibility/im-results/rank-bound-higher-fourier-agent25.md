# Higher-rank exact Fourier witnesses beyond the proposed cutoff

Agent 25, 2026-12-03. Analytic setup and exact bounded-integer certificates; independent review and scoped external priority pending. No new original-problem count. The original Sra Problem 6.2 is resolved by prior work.

Let n be the number of Gram vectors, r the rank, W=sum_a w_a, and zeta=exp(2*pi*i/n). The Hermitian matrix B_ij=sum_{a=0}^{r-1} w_a zeta^(a(j-i)) is PSD of rank r for every positive integer vector w, by the distinct Fourier columns. Its diagonal is W. Positive rescaling by 1/(nW+1) makes it a strict contraction without changing any cycle sign.

The [rank-four Gaussian-integer counterexample](rank-bound-counterexample-agent25.md) disproved a general upper bound 2r+1. The following six additional Fourier configurations show the phenomenon persists and even 2r+2 is false: the rank-eight n=19 example first fails at 2r+3. Rank ten first fails at 21 in a separate example, completing the exact 2r+1 witness family through rank ten (see ranks 2–6 in [Agent21](rank-sensitive-cycle-agent21.md) and ranks 7–9 in [our earlier records](rank9-first-failure-agent25.md)).

## Exact positive weights

| r | n | w |
|---:|---:|---|
| 5 | 12 | 3523667437,2686416284,1960610313,1252103610,577202356 |
| 6 | 14 | 3173933467,2496528319,1891736108,1320356420,790890055,326555630 |
| 7 | 16 | 2854621106779,2308664700109,1817855083914,1352625650908,928045524356,536410606869,201777327064 |
| 8 | 18 | 2615569325881,2160288724709,1745582444343,1355625799685,991359922710,656023087241,357812650790,117738044640 |
| 8 | 19 | 25288418668391076,21059946878500104,17194617199615198,13570871752042360,10168004843293170,6987313860091496,4103723586034024,1627103212032570 |
| 10 | 21 | 23193287227537424,19632489887939584,16348667886954716,13236466479380096,10329976707755672,7618154920547630,5154088702201158,2966746989742092,1253583370446854,266537827494776 |

## Certificate

The [rigorous fixed-point path DP](rank8-first-failure-agent25.md) uses exact integer rational enclosures for the normalized edge values B_ij/W (100 binary fractional bits). The path-average recurrence forms each sum as an average of path averages times a new edge and closes each cycle. Each complex edge approximation has component error at most two ulps; the proved 8n-ulp final error budget, with exact 256-bit integer products and truncations, encloses the normalized real cycle sum C_S/(W^|S| (|S|-1)!). No floating-point sign is used. See [Python input enclosure](../sims/fourier_fixed_certificate_agent25.py) and [C++ exact verifier](../sims/fourier_fixed_certificate_agent25.cpp).

Translation invariance permits rooting every nonempty support at 0. For every row below, all proper rooted masks (excluding singleton) pass strictly and singleton is positive. Bounds in the last two columns have common denominator 2^100; lower is the smallest certified lower numerator among all proper supports, upper is the full cycle's certified upper numerator.

| r | n | proper non-singleton rooted masks | minimum proper lower numerator | full upper numerator |
|---:|---:|---:|---:|---:|
| 5 | 12 | 2046 | 13350664492013309824743 | -682066881256278273893 |
| 6 | 14 | 8190 | 121871329913775414873 | -6929048453481174168 |
| 7 | 16 | 32766 | 816360371273301778 | -3035349881075167 |
| 8 | 18 | 131070 | 4273017152436497 | -92047656602498 |
| 8 | 19 | 262142 | 420578366973603 | -381136923736 |
| 10 | 21 | 1048574 | 1356206402166 | -372461053 |

Actual local integer verification PASS for each row (2026-12-03). The smallest proper lower bound occurs at degree n−1 for each row. E.g. rank-eight n=19 has full normalized interval [-381136924040,-381136923736]/2^100 and rank-ten n=21 interval [-372461389,-372461053]/2^100.

Replay from this problem directory:
```bash
g++ -O3 -std=c++17 sims/fourier_fixed_certificate_agent25.cpp -o /tmp/fourier-cert
set -o pipefail
python3 sims/fourier_fixed_certificate_agent25.py 12 3523667437 2686416284 1960610313 1252103610 577202356 | /tmp/fourier-cert
python3 sims/fourier_fixed_certificate_agent25.py 14 3173933467 2496528319 1891736108 1320356420 790890055 326555630 | /tmp/fourier-cert
python3 sims/fourier_fixed_certificate_agent25.py 16 2854621106779 2308664700109 1817855083914 1352625650908 928045524356 536410606869 201777327064 | /tmp/fourier-cert
python3 sims/fourier_fixed_certificate_agent25.py 18 2615569325881 2160288724709 1745582444343 1355625799685 991359922710 656023087241 357812650790 117738044640 | /tmp/fourier-cert
python3 sims/fourier_fixed_certificate_agent25.py 19 25288418668391076 21059946878500104 17194617199615198 13570871752042360 10168004843293170 6987313860091496 4103723586034024 1627103212032570 | /tmp/fourier-cert
python3 sims/fourier_fixed_certificate_agent25.py 21 23193287227537424 19632489887939584 16348667886954716 13236466479380096 10329976707755672 7618154920547630 5154088702201158 2966746989742092 1253583370446854 266537827494776 | /tmp/fourier-cert
```

Discovery used active-cut nonlinear optimization with analytic path-DP gradients and symmetry orbit deduplication (as described in [rank-nine discovery](rank9-first-failure-agent25.md)); acceptance is independent of search and exclusively uses exact enclosures. The finite criterion on proper principal submatrices implies that all log coefficients of total degree <n are nonnegative, whereas degree n has a negative squarefree coefficient. The optimal general rank-only cutoff, and whether such a finite cutoff exists at each fixed rank, remain open. No monotonicity of the first failure in the rank is claimed beyond the obvious block-diagonal positive-singleton padding lower bound.
