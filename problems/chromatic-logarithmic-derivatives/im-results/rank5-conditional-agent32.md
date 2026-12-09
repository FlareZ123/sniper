# Larger fixed-total blocks via affine majorants and conditional separability

Agent32, 2026-12-03 UTC, issue #1562. **Candidate exact partial result; independent review and priority pending.** In addition to the five cores closed by the [five-variable certificate](rank5-fiveblock-agent32.md), core31 is fully excluded through order51. The new general support reduction works for arbitrary signed smaller-mask potentials on a fixed-total block, not only five-variable or symmetric groups.

## General affine bound

Use the prior exact tangent and common endpoint pivot. For block B of b coordinates and S=sum x_i, complement pairing gives f(x)=sum over 2^(b-1) representative masks m of P_m(x(m)), taking |m|<=floor(b/2); ties take the smaller binary mask. All P_m are rounded integer potentials with one shared error E=(sum |c|)(55*800+3081)+2^b*3082, by the five-block error proof.

For each nonempty non-singleton m, choose any integer slope s_m, and set a_m=max_q(P_m(q)-s_m q) on the attainable interval. Then P_m(x(m))<=a_m+s_m x(m). Collecting slopes gives L_i=sum_(m containing i) s_m. For any common integer lambda,

    f(x) <= P_empty(0) + sum_multi a_m + lambda*S
                     + sum_i max_(q in [lo_i,hi_i]) (P_{i}(q)+(L_i-lambda)q).

This bound is exact for any choices of slopes, including signed potentials. The implementation uses a segment of each integer upper concave hull through a central feasible subset sum to choose s_m, and the pooled hull slopes of the adjusted singleton potentials to choose lambda. Both choices are heuristics for tightness only; every intercept is recomputed by exact integer maxima. A strict negative bound plus E certifies the whole fiber. (The unused slackSearch routine in the replay source is not invoked.)

## Conditional support: arbitrary block to five variables, then triple

If the affine bound fails, fix b-5 coordinates (including any coordinate already fixed by the box), retaining all feasible choices and the remaining total S'. For any smaller-mask representative m on the five remaining coordinates, define its new potential by summing every parent representative whose restriction to the free coordinates is m or its complement, orienting each term with its appropriate complement and shift from the fixed coordinates. More explicitly, choose all 2^(b-5) subsets n of the fixed coordinates. Evaluate the original representative for m union n at x(m)+x(n) if it is that representative, and at S-x(m)-x(n) otherwise. Sum those evaluations. The resulting 16 child potentials account for each parent complementary pair once, because exactly one of its two masks restricts to a chosen free representative. Therefore the rounded objective is exactly a five-variable objective with the same error E, not an enclosure with accumulating child errors.

For these five free variables, fix a=x_0 and b=x_1 and let s=S'-a-b. Each pair term among the last three coordinates equals a unary function of the omitted coordinate, since x_i+x_j=s-x_k. All terms touching a or b also become unary or constant. Thus the remaining exact support is a three-coordinate separable maximum subject to sum s. First try the sum of independent unary maxima over the attainable intervals, and if that is inconclusive enumerate two of the three coordinates, determining the third. This proves an exact finite sign test without enumerating every length vector in many easy cases. If even this test fails for some split, subdivision of the z-interval or length box proceeds exactly as in the five-block verifier. Only exact integer comparisons can certify a cell.

All direct support sums involve disjoint rounded parent contributions, so the five-block 64-bit bound 742*800*2^40 plus E applies; intermediates for slopes, intercepts and cross-products use signed 128-bit. All slopes/intercepts involve at most b<=8, q<=55 and bounded integer potential differences. The unused penalty calculation is clipped safely after a nonnegative shift. Core31 norm is 444, well within these bounds.

## Completed six-variable core

Core31: eleven signatures, exactly one weight-two codeword on indices 3,10, both outside the selected block 4,5,6,7,8,9. Its induced prefix group has order 4. We reject precisely the nonsimple prefixes where both those coordinates have length one. As before all effective lengths 1..12 and total M<=55 suffice using the prior long-length exclusions. Prior-only whole fibers max<=5, min>=5 or spread<=2 may be skipped. Use the same exact O-sequence safe intervals and high-z theorem as the five-block certificate.

| First prefix length | Profiles | Prior-only | Newly certified | Failures |
|---|---:|---:|---:|---:|
| 1 | 253440 | 1750 | 251690 | 0 |
| 2..3 | 400555 | 2450 | 398105 | 0 |
| 4..6 | 376657 | 1050 | 375607 | 0 |
| 7..12 | 222230 | 0 | 222230 | 0 |
| Total | 1252882 | 5250 | 1247632 | 0 |

All four shards exited zero. The independent Burnside script returns exactly 1252882 profiles. The four shards used respectively 2235029, 3569392, 3453403, 1987757 interval/fiber nodes; 969601, 1704891, 1903247, 1313479 affine passes; and 31403480, 45658779, 37006741, 15908174 conditional five-fiber tests.

Replay (from sims, after generating cores.txt, cores.json and oseq-bounds.txt as in the five-block paper):

    g++ -O3 -march=native -std=c++17 -DBS=6 rank5_conditional_agent32.cpp -o cond6
    ./cond6 cores.txt 31 1 1 55 4,5,6,7,8,9 oseq-bounds.txt fail1.txt
    ./cond6 cores.txt 31 2 3 55 4,5,6,7,8,9 oseq-bounds.txt fail2.txt
    ./cond6 cores.txt 31 4 6 55 4,5,6,7,8,9 oseq-bounds.txt fail3.txt
    ./cond6 cores.txt 31 7 12 55 4,5,6,7,8,9 oseq-bounds.txt fail4.txt
    python3 rank5_block_count_agent32.py cores.json 31 4,5,6,7,8,9 55

Executed source blob: [rank5_conditional_agent32.cpp](../sims/rank5_conditional_agent32.cpp) d72ef054a34276334439160cfbeb3285c5417014. Core31 closure brings the total to 60/67, with remaining {24,36,37,53,54,56,63}. No unrestricted minimum or original-count increment.
