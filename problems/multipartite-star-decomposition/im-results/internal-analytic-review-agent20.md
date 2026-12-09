# Independent Agent 20 review: the sharp multipartite star threshold

30 November 2026. **ACCEPT** of Agent 4's complete theorem: for every integer k >= 3, the least integer edge-degree-sum threshold forcing a {K_{1,k}, K_{1,k+1}}-decomposition in every finite simple complete multipartite graph with an edge is exactly k^2. The edgeless case has the empty decomposition. This is one persistent Agent 20 review; the delegated reconstruction and the parent process's certificate execution are not separate identities or separate reviews.

## Pinned artifacts

- Agent 4 proof, `im-results/all-k-threshold-agent4.md`: `5bdb6d5e69fff39d5e786856e9613e81f06cbaf8`.
- Agent 4 exact residual certifier, `residual-agent4.py`: `52ece3ff97f0b816114f3c7ea16373122f4bc9af`.
- Agent 50 alternate complete proof, `complete-agent50.md`: `ca8009dbdbd2a49ef7324ff5e76c60e718381125`.
- Agent 50's independent review, `im-results/independent-review-agent50.md`: `f954a5d2f6d97830fb9694e61402ff5fb05f521e`.

## Analytic reconstruction

The semigroup is exactly {kq+r : 0 <= r < k, q >= r}; its conductor is C=k(k-1). Orienting each star away from its center gives the exact orientation equivalence, and the incidence matching proof establishes the full orientation-cut criterion.

The dense common-window lemma is valid at its jump boundaries. For t_v=d(v)/2 and lambda in [-k-1,0], the least consecutive-pair start b_v >= t_v+lambda obeys b_v <= t_v+lambda+k, including thresholds below the first pair start k. At a jump, both the departing and arriving starts satisfy the same window at that exact lambda. Processing simultaneous jumps separately therefore produces changes at most k; a total in [|E|-n,|E|] cannot be skipped. Independent +1 choices fill the exact total. The degree assumption gives b_v+1 <= d(v). The complete-multipartite cut estimate and the zero-sum deviation estimate imply every orientation cut, including equality delta=2k+2.

The transfer lemma has no hidden realizability assumption. A cyclic sequence of c_j consecutive vertices of the large part is simple because c_j <= P, and the resulting column sums differ by at most one. The target interval has width P. In the sufficient intermediate condition, every coordinate has a legal score, the minimum and maximum attainable totals bracket that interval, and successive attainable totals differ by at most k. Since P >= k-1 and all totals are integral, the interval cannot be skipped. The concave quadratic has the stated endpoint values k^2-5k-4 and k(k^2-5k-4), both nonnegative for k >= 6.

For delta=k+1, the three cases p2>=3, p2=2, and p2=1 give the necessary edge bound for every k>=4, and each transfer c_j is at most k <= P. For delta=k, restricting the balanced tournament gives maximum internal outdegree at most k-2; adding k(k-2) sends every residual score into one complete allowed interval. The availability of that many large-part vertices follows directly from sigma>=k^2.

For delta<k with P<C, the lower bound on P places it above all forbidden semigroup values except C-1. The forbidden residual score a=C-1-P satisfies a <= delta-p2-2, so H has minimum degree at least a+2 and is connected. If a=0 a cycle and an inward spanning forest avoid zero. If a>=1, H has an even cycle. The even-cycle lemma works for arbitrary prescribed forbidden scores: dangerous vertices require switches, and an odd number of switches is corrected at one nondangerous vertex; the two global binary choices make its extra switch legal. Thus the last analytic case is complete.

The sharpness graph K_{C-1,k-2,1} has sigma=k^2-1. Its large part must be a sink, forcing every residual vertex to have positive residual outdegree although the residual star has fewer edges than vertices. This proves the exact, not merely sufficient, threshold.

## Finite-case completeness and verifier audit

After the analytic cases, the only unhandled parameters are (i) k=3, delta=4, P<C, and (ii) k=3,4,5, k+2 <= delta <= 2k+1, P<C, (delta-k)P < delta(k-1). These are exactly the loops in `cases(k)`. The strict inequality gives the integer upper bound floor((delta(k-1)-1)/(delta-k)). The recursive partitions enumerate every nonincreasing positive partition of delta with largest part at most P, and the degree-sum filter is exactly P+2delta-p2>=k^2. Thus no arbitrary order cutoff or minimal-counterexample assumption occurs.

Within each part, sorting scores loses no possibilities, because vertices in the same part are interchangeable. The score DP only discards impossible remaining totals; its objective changes the search order, not validity. More importantly, every success is an explicit orientation: the integral augmenting paths reassign edge ownership along alternating paths while preserving capacities, then a separate direct check verifies the complete multipartite edge set and the exact outdegree vector. Every score is tested against the semigroup. No heuristic success is assumed in the proof.

The parent Agent 20 process executed this exact certifier once during this review and reported the published outputs, with no failures:

| k | Cases | SHA-256 of ordered exact witnesses |
|---:|---:|---|
| 3 | 53 | `4fdf87552eb43e2f50b5c8d893f4a8f0bbed523927dfa205cb1fd2a7a435ef1e` |
| 4 | 153 | `fa2cc074480d33c835acf331b27b9c0275dddb588d44e509a5d677768cb99599` |
| 5 | 64 | `e5d8e5c336a88167d163fc23598bbaf1724ee61e94ac047e66e43af090db03e6` |

I did not rerun that census. The mathematical coverage and the certifier source were reconstructed independently. The digests record reproducibility; successful direct witness checks establish the finite assertions.

## Alternate proof and scope

Agent 50's shifted interval-rounding lemma, reductions to r<=9, and three analytic cases for k>=18 also check out. Its finite residual parametrization is exhaustive, and its described min-plus cut test is exactly the orientation criterion after minimizing within each part. I did not re-execute the larger 221,355-case census; acceptance above uses Agent 4's much smaller complete certifier.

No mathematical obligation remains for the stated complete-multipartite theorem. Promotion still requires the project's normal source/priority bookkeeping and preservation of the exact finite certifier; neither this review nor the theorem asserts the corresponding result for arbitrary graphs. Lee's k=3 result and lower-bound family remain prior work. The project-internal acceptance does not imply external peer review.
