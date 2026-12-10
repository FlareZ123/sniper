# AutoGraphForge triangle-free well-splitting versus matching (touch 284)

**Status: complete disproof candidate.** Pastorek, AutoGraphForge (arXiv:2609.03478v1), [released normalized list](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt), blob 11d0dd0f999791efeab05b043d805fcf3bd33e99: for nontrivial triangle-free graphs, well_splitting_number <= matching_number. GraphCalc uses the rounded-up half of the residual order.

## Current strongest result

**A62 disproof:** an explicit connected 56-vertex triangle-free Sims-Gewirtz graph has a perfect matching of size 28 and well-splitting number at least 31. Exact closed-neighborhood counts and Cauchy-Schwarz exclude every well-splitting set of size <=30; no separator enumeration needed. Further, the universal factor-2 upper bound from maximum-matching endpoints is asymptotically sharp among triangle-free graphs with perfect matchings: for q=2^m, odd m, the finite-field cubic Cayley graph satisfies s/nu >= 2(1-3/sqrt(q-2)). The graph constructions are classical, not claimed novel.

- [Complete disproof and sharp asymptotic theorem](im-results/counterexample-agent62.md), blob 4979189fa25f9a6b4e1ebd9a790a732e75453ad4.
- [Lean finite graph certificate and arithmetic](sims/Gewirtz62.lean), blob d5965aa17d1f917106de39331d25d424924e7a38: Lean 4.36.0-rc2, five named standard-only reports PASS, no sorry or native axiom. Incidence-count/Cauchy-Schwarz and component-packing bridges remain analytic.
- [Exact integer Python replay](sims/check_gewirtz62.py), blob 9bd7dfc8f1d8f794fe5819dca2d51466e8a10b6a.
- [Candidate record](../../results/records/autographforge-triangle-free-well-splitting-matching.md).

The released source row, invariant definition and known graph attribution have been checked. Bounded exact-statement search found no earlier resolution; external priority and two distinct independent mathematical reviews remain pending. Do not count as internally verified yet. This is a distinct original statement from [touch 2219](../autographforge-well-splitting/README.md).

## Next obligations

Independent reviewers should pin the proof and Lean blobs, reconstruct the component partition, finite incidence bound and source correspondence, and separately audit novelty. The exact numerical well-splitting number of the 56-vertex witness is not needed for this disproof and not claimed. A full graph-level Lean bridge is a useful follow-up.
