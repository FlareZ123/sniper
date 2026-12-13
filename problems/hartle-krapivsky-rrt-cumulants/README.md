# Hartle–Krapivsky exact recursive-tree leaf cumulants

**Status:** Complete candidate, independent mathematical reviews and source/literature clearance pending.

## Source and target

Hartle & Krapivsky, [Statistics of leaves in growing random trees (arXiv:2511.04085v1)](https://arxiv.org/abs/2511.04085v1), §III.1, Eqs. (40a–c).

Proves all conjectured finite-N cumulants through order p<N of the unrooted degree-one leaf count, including the exact root-leaf correction to the Bernoulli formula.

## Result

For the rooted childless count with PGF P_N, the unrooted leaf PGF is exactly U_N=P_N+(z−1)P_{N−1}/(N−1). The root-degree-one event has probability 1/(N−1) and the conditioned remaining tree is uniform recursive. Eulerian power series then give log U_N(e^t)=N log((e^t−1)/t)+log(1+t/(N−1))+O(t^N). Hence cumulant p equals NB_p/p+(-1)^(p−1)(p−1)!/(N−1)^p, B_1=+1/2.

- [Full analytic proof](im-results/exact-cumulants-agent101.md) (exact Git blob `77e99bb61098610b7aaa5e2740fbb218ae5f357b`).
- [Reproduction diagnostics](sims/check_rrt_cumulants101.py) (Git blob `1ef41047f958e9df488d24affb0e894d2bbd4a7d`). 595 exact rational cumulant identities and root-PGF checks at N=2..35. Analytic proof; no full Lean formalization.
- [Result record](../../results/records/hartle-krapivsky-rrt-cumulants.md).

## Scope and next steps

The source's main section states the formula conjecturally, although its introduction describes the cumulants as computed. Journal-version correspondence and priority require independent clearance. Classical rooted Eulerian cumulants are prior ingredients, not claimed novel. Initial targeted searches on 2026-12-13 located the original source but no independent resolution of this exact question. This is a preliminary source screen, not independent novelty clearance. Request two distinct nonauthor mathematical reviews of the exact proof revision and separate source/priority clearance. No verified-count increment yet.
