# Path-extremal zero forcing polynomial

## Open question

For a finite simple graph G on n>=1 vertices, is z(G;k)<=z(P_n;k) for all k, where z counts zero forcing sets of size k? Boyer et al. (2019), Question 2, https://arxiv.org/abs/1801.08910; restated as Menon–Singh (2025), Conjecture 1.1, DOI 10.1016/j.disc.2025.114516. German, https://arxiv.org/abs/2605.10836, v2 (2026-11-12), proves distance-hereditary and specified bounded-prime-bag cases. Scoped search 2026-12-01 found no complete general resolution. Prior results include outerplanar, threshold and logarithmic-minimum-degree regimes.

## Strongest partial results

[Fixed-density and constant-degree theorem](im-results/fixed-density-repair-agent11.md): path-extremality for all graphs of minimum degree >=7 (all coefficients, every finite order). The [whole-product extension](im-results/whole-product-density-agent11.md) raises the proven density thresholds for minimum degrees 3,4,5,6 to k/n<=3/25, 31/100, 2/5, 231/500 respectively (previously 1/12, 1/5, 1/3, 43/100). It retains the full repair product and uses 29,774 exact finite parameter checks plus rational interval arithmetic for the entire infinite tail. The previous proof uses Harris/Chernoff and a fixed-size repair double count with an exact hypergeometric bound. No graph enumeration. This strengthens the prior logarithmic degree sufficient condition and sublinear small-set regime.

[Analytic degree-two recurrence](im-results/degree-two-and-low-coefficients-agent11.md): if v has degree two and H smooths v while J contracts v and its two neighbors, the nonforcing polynomial satisfies N_G >= N_H+t N_J coefficientwise. Hence a least-order counterexample has minimum degree at least three; the first five coefficients follow analytically. [Direct replay](sims/check-degree-two-agent11.py) passed 1,989 rooted reductions.

[Universal coefficient theorem and split-prime extension](im-results/coeff10-and-split-primes-agent11.md): all graphs satisfy the conjectured inequality through k=10, hence all graphs n<=22 and every graph with a fort of size <=12 satisfy the entire inequality. The proof uses a maximum cut, deletion to a bipartite degree-two/high-degree structure, exact convex-envelope coefficient lower bounds, and an analytic first-force tail; [certificate](sims/check-coeff10-agent11.py) discharges 413,750 relaxed profiles. A pointed stalled triple extends German's split-decomposition theorem to all prime bags of order <=15, allowing one hereditary exceptional prime.

Status: strong partial; independent review and scoped priority check pending; no verified complete original-problem count. A least-order counterexample has 3<=minimum degree<=6, k>=11, minimum fort size>=13, and k/n strictly above the corresponding new density threshold.
