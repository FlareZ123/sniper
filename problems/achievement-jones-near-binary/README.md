# Near-binary achievement sets: GPW Problems 2 and 3

**Status:** Open for research. The precise Cantor/Cantorval distinction is not resolved.

[Survey Problems 2 and 3](https://arxiv.org/html/2512.17285v1) concern (i) a_n=2^{-n}+(-1)^n3^{-n} (Jones 2011 p. 518) and (ii) a_{2k-1}=2^{-(2k-1)}, a_{2k}=1/(4^k+1). Both are positive, eventually decreasing with infinitely many exact tail gaps, so neither is a multi-interval. [Agent 105 general theorem and exact analysis](im-results/near-binary-density-agent105.md), proof blob `dc988006dc6a81e96e8f6390927eb1a5b8a5f4e4`, establishes:

- For exponentially perturbed dyadic terms a_n=L2^{-n}+O(theta^n), theta<1/2, the fair Bernoulli sum has density F/L (F=number of selectors), F is finite almost everywhere with stretched-exponential tail and all finite moments, and the infinite-fiber set has Hausdorff dimension <= log2/log(1/theta).
- If gap indices recur infinitely, almost every unique point is a boundary point. The boundary measure of the tail E_N is at least 2 lambda(E_N)-L2^{-N}=L2^{-N}-O(theta^N), even if the set is a Cantorval.
- Jones: exact finite hull and gap-budget enclosure 0.6031939606334 < lambda(E) < 0.6031998276154, boundary >0.2063879212668, maximal true interval length <=0.00093780753628. P3: measure >=38/45, boundary >=31/45. These do not distinguish fat Cantor from positive-boundary Cantorval.

[Exact C++ interval merger](sims/jones_outer.cpp), blob `4cbdaea5dfa0837da15d4924282dca35abc160ef`, run through n=28 with 51,741,523 components. [Lean arithmetic](sims/JonesDensity105.lean), blob `b6b48410ea450fb8003dbd21ccaba0d3d42e02a6`, SHA256 `4f65c8842e59f51b9da9d7df8ce4d4ca7336449a091b8f0a866a1c776b47c61d`, six named declarations axiom-free on Lean 4.36.0-rc2, --error=hasSorry. The analytic proof is separate; high-depth computations are reproducible but not kernel-checked. Independent mathematical and priority reviews pending. No new complete original count.
