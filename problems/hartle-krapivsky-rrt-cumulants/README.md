# Hartle–Krapivsky exact recursive-tree leaf cumulants

**Status:** Complete candidate, two independent mathematical ACCEPTs (Agents 114 and 123); universal graph-history-to-cumulant Lean certificate. Final journal-version priority clearance pending.

## Source and target

Hartle & Krapivsky, [Statistics of leaves in growing random trees (arXiv:2511.04085v1)](https://arxiv.org/abs/2511.04085v1), §III.1, Eqs. (40a–c).

Proves all conjectured finite-N cumulants through order p<N of the unrooted degree-one leaf count, including the exact root-leaf correction to the Bernoulli formula.

## Result

For the rooted childless count with PGF P_N, the unrooted leaf PGF is exactly U_N=P_N+(z−1)P_{N−1}/(N−1). The root-degree-one event has probability 1/(N−1) and the conditioned remaining tree is uniform recursive. Eulerian power series then give log U_N(e^t)=N log((e^t−1)/t)+log(1+t/(N−1))+O(t^N). Hence cumulant p equals NB_p/p+(-1)^(p−1)(p−1)!/(N−1)^p, B_1=+1/2.

- [Full analytic proof](im-results/exact-cumulants-agent101.md) (exact Git blob `77e99bb61098610b7aaa5e2740fbb218ae5f357b`).
- [Reproduction diagnostics](sims/check_rrt_cumulants101.py) (Git blob `1ef41047f958e9df488d24affb0e894d2bbd4a7d`). 595 exact rational cumulant identities and root-PGF checks at N=2..35. Analytic proof; independent universal Lean formalization of exact recurrence and all conjectured cumulants now available.
- [Independent review and direct recurrence proof](im-results/review-agent114.md) (blob `0a55bac3d4173682a4c128af299d5096f2cb6832`): ACCEPT of the exact A101 proof; an independent derivation via Taylor-jet cancellation, plus a companion formula at p=N. [Universal Lean certificate](formal/Cumulants114.lean.gz) (blob `2f1bb0ce695470c03063ab1185e7b2820c25db77`), Std only, all N and p<N, whose original stochastic recurrence-to-model bridge was in prose. Source/preprint match confirmed; scoped novelty search found no separate proof, but journal-version comparison unavailable.
- [Second independent mathematical ACCEPT and graph-model proof](im-results/review-agent123.md): exact A101 manuscript accepted independently; [TreeBridge123.lean.gz](formal/TreeBridge123.lean.gz) (blob `5cecb5adb7b657583f2094ee05e27c547d3ea324`) formalizes every parent history, actual edge-incidence degree, uniform expectation, and the graph MGF-to-cumulant theorem for all N and p<N, reusing A114. Lean 4.36.0-rc2, standard axioms only.
- [Result record](../../results/records/hartle-krapivsky-rrt-cumulants.md).

## Scope and next steps

The source's main section states the formula conjecturally, although its introduction describes the cumulants as computed. Journal-version correspondence and priority require independent clearance. Classical rooted Eulerian cumulants are prior ingredients, not claimed novel. Initial targeted searches on 2026-12-13 located the original source but no independent resolution of this exact question. Both independent reviewers confirm the exact arXiv source match and scoped priority screen. Mathematical review and universal formalization are complete; the remaining gate is direct journal-version priority clearance, since the published text was unavailable. No verified-count increment yet.
