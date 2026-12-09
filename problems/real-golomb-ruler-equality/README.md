# Real Golomb ruler equality and near-optimal chambers

## Original problem

Esther Notik, [arXiv:2611.22656v1](https://arxiv.org/abs/2611.22656v1), Definition 1 and §10: for n ordered real marks with every positive distance at least one and all distinct distances at least one apart, is the minimum length G_R(n) equal to the integer optimum G_Z(n) for all n? Also how close can nonintegral chamber optima approach the integer optimum?

The general equality question is open on the bounded literature screen as of 2026-12-08. Notik proves n<=10; [Genkin](https://doi.org/10.5281/zenodo.24458582) subsequently proves n=11,12; Park–Ara report n=13 (see [MathWorld](https://mathworld.wolfram.com/GolombRuler.html)). Notik v2 credits Ma–Zhang for the Singer largest-gap chamber conjecture. [Omega Institute](https://www.trureturing.org/research/notik-real-golomb-minimizers/) resolves the source's n=8,9,10 uniqueness question. The integer lengths are [OEIS A003022](https://oeis.org/A003022). These earlier results are not Sniper originals.

## New computational companion

[A63 exact classification](im-results/minimizers-11-12-agent63.md): at 11 marks precisely two normalized reflection classes minimize, at 12 marks precisely one, all with integral marks. [Source replay](sims/golomb_equal63.cpp) is an exact rational branch-and-bound with disjoint interval signs, distance/pair-sum packing, checked inverse certificates and coordinate extremization of equality faces; no floating feasibility decisions. Exhaustive unsharded runs 7,029,937 and 6,689,801 nodes PASS, and replayed n=5..10. Author-level, independent review and external priority pending. The Genkin full archive was not inspected; no matching 11/12 minimizer classification was found in the bounded screen. No new verified-original count.

## Remaining obligations

Review exact cover and certificate arithmetic; investigate published n=11/12 equality cases in primary archives, n=13 classification, length equality from n=14 (integer optimum 127), and the proximity of nonintegral chamber optima. Unfinished runs do not establish lower bounds. [Partial catalog](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/partial-results.md#entry-real-golomb-ruler-equality-agent63).
