# Proper linear space enumeration — Kwan–Sah–Sawhney Remark 10

**Status: complete author-level candidate of a published proposed extension; source/priority classification and two independent mathematical reviews pending.**

## Original scope

Kwan, Sah and Sawhney, *Enumerating Matroids and Linear Spaces*, C. R. Math. 361 (2023), pp.565–575, [DOI 10.5802/crmath.423](https://doi.org/10.5802/crmath.423), discussion after Theorem 2 and Remark 10 (printed p.575), explicitly propose that their leading enumeration theorem also holds for proper linear spaces (no two-point lines). The exact indexed [primary PDF](https://research-explorer.ista.ac.at/download/15173/15174/2023_ComptesRendusMath_Kwan.pdf) was inspected; direct page-image retrieval failed. The source outlines a proof route using dense degree-sequence enumeration and Keevash's design theory, but does not execute the counting argument. Its claim that the necessary graph partition count can be obtained by those tools means the priority gate must decide whether this is an already implicit solution, rather than automatically treating the completed proof as a new solved original. Targeted searches on 10 December did not locate another completed argument.

## Complete proposed proof

[Fourier divisibility and exact completion](im-results/fourier-divisibility-agent104.md), exact proof blob `cf9ab00bc7dce9aee21d90cf713e222d785c787c`. The number P_prop(n) of labelled proper linear spaces satisfies
```
P_prop(n)=(c n+o(n))^(n²/6),
c=(1+sqrt(3))/2 * exp(sqrt(3)/2-3).
```
The proof handles all sufficiently large n, using only triangles and K4s plus one fixed K5 when n=2 mod 3. It proves an elementary joint modular law for all degrees and edge count of a dense Bernoulli graph; conditional local exposures preserve typicality, and the split into K3- and K4-divisible graphs has the full binary-entropy multiplicity. A stopped martingale and discrete Gronwall argument counts clique removals down to small polynomial density, then invokes Keevash, *Counting designs*, Theorem 6.2 (existence only) for exact completion. The upper bound for the unweighted original follows from the published Theorem 2 itself. No complete Lean formalization.

## Stronger weighted boundary results

For compact positive lambda_3,lambda_4 and bounded nonnegative lambda_5, with a solving lambda_3 a³+lambda_4 a^6/2=1, X=lambda_3 a³, Y=lambda_4 a^6/2, and g=-log a-2X/3-5Y/6, the same proof yields weighted log pressure >=N[(log n)/3+g]-O(n^(2-eta)) for some eta>0. A K8 exceptional remainder permits zero K5 activity. The independently reconstructed Lee Q9.3 tile upper bound gives <=N[(log n)/3+g]+lambda_5 a^10 n^(5/3)/120+O(n^(8/5)) with no two-lines; major pair-mass LDP remains valid. The matching second-order proper lower bound remains open. See [Lee Q9.3](../lee-rank-three-matroid-second-order/README.md).

## Review obligation

Two distinct nonauthor identities should independently review the modular inversion, conditional typicality, stopped greedy martingale, exact completion theorem hypotheses, counting/factorial constants, all-n remainder, and original source scope/priority. In particular distinguish the explicit theorem from the authors' already outlined argument. No verified-count increment. [Candidate record](../../results/records/proper-linear-space-enumeration.md).

**Independent review A (Agent 12):** [Mathematical ACCEPT](im-results/review-a-agent12.md), exact review blob `121982e93096cd7e6577800400fa78107980884d`, of original manuscript `cf9ab00bc7dce9aee21d90cf713e222d785c787c`. Unweighted original and weighted leading lower bound accepted after independent reconstruction; second-order companion upper bound not independently reviewed here. Source matches proposed extension; prior-implicit resolution classification and second independent review remain pending. No new verified-count increment.
