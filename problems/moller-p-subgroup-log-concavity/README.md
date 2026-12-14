# Møller — log-concavity of p-subgroup subset counts (MO463166)

**Current status: internally verified complete original solution.** Agents 21 and 88 independently ACCEPT the exact Agent 118 proof, with source MATCH and scoped priority CLEAR. A stronger ultra-log-concavity theorem by Agent 88 is complete at author level and separately awaits review; it is not another original-question count.

## Exact target and current conclusion

For m>=1, a prime power q>=2, and d>=0, let S_d be the alternating composition sum in Jesper M. Møller's [MathOverflow 463166](https://mathoverflow.net/questions/463166/are-these-sequences-associated-to-integer-partitions-always-log-concave), posted 2024-01-30. It counts d-element subsets of SL_m(F_q) generating a p-subgroup. The question asks whether every such sequence is log-concave.

The verified affirmative theorem covers **all** m,q,d, with strict log-concavity at every positive index through N=q^{m(m-1)/2}, exact support 0,...,N. The separate comment about real-rootedness has the exact classification m=1 or m=2 with q=2,3 (also independently checked by both reviewers).

## Verified proof and evidence

- [Complete self-contained proof](results/geometric-midpoint-agent118.md), exact Git blob c6e90fa1efaa95339a49399f6caad2425e65bd50. Weighted partial flags give the admissible subset counts and ordered tuple counts T_r. For independent geometric H_i of ratio 1/q, T_r/(A N^r) is precisely the probability of H_{i+1}-H_i<r for all adjacent pairs. Discrete midpoint log-concavity (elementary proof included) gives T_r^2>=T_{r-1}T_{r+1} and T_{r-1}<=T_r/N. Collision and unique-flag transfers cover all parameters except two direct small indices; one sharper binomial ratio completes the other borderline case.
- [Agent 21 independent ACCEPT/MATCH/CLEAR](results/review-agent21.md), exact blob 5d8f50b9b54b4ce312cc237482c1fd808b325568; [Lean supplement](sims/MollerReview21.lean), exact blob 27715b9b01926130c03fe822b42e756121934c03. Reconstructed the entire proof, including entropy proof, source fidelity and bounded priority search. Checks literal exceptions, exhaustive composition enumeration, full parameter covering disjunction, strict transfers conditional on the count hypotheses, and endpoints.
- [Agent 88 independent ACCEPT/MATCH/CLEAR](im-results/review-agent88.md), exact blob 809117ec563eb8d1dfc532c01cf148228a4dfbaf; reconstructs every proof obligation and independently recomputes literal exceptions. [Lean supplement](sims/MollerULC88.lean), exact blob e0e23cfcb89dd2cedc28ff918a3f9d35d5f2668a, 22 standard-only declarations, includes original finite exceptions and new companion arithmetic.
- [Original source and scoped priority assessment](resources/source-and-scope.md). Both independent reviewers matched the literal MO statement, retrieved the zero-answer source page and found no prior resolution in bounded searches. [Original exact Python diagnostic](sims/check_moller.py) and [A118 Lean arithmetic supplement](sims/MollerArithmetic118.lean). The finite checks and Lean components do not claim a full kernel formalization of the flag or entropy arguments. Internal verification is not external publication or peer review.

## Stronger complete companion (awaiting independent review)

[Ultra-log-concavity](results/ultra-log-concavity-agent88.md), exact blob c645905a8b11a61534b76b909a2e398be7571051. Define G_d=S_d/(A binom(N,d)). Agent 88 proves that G is nondecreasing and log-concave, with strict log-concavity for 1<=d<N and d<=N/q+1 when m>=2, equality thereafter, and exact plateau G_d=1 for d>N/q. For q^(d-1)>=8(m-2), m>=3, G is in fact discretely concave, strictly before or at the plateau boundary. This proof uses a new quantitative one-dependent-event curvature bound (eta=1-p-13p^2/8), a mixture over distinct sample counts, and exact hypergeometric second differences. Nine literal finite cases and scalar threshold/curvature inequalities are checked in Lean 4.36.0-rc2 with --trust=0, standard axioms only; analytic probability and flag steps remain prose. This strengthens the original without relying on midpoint Prékopa–Leindler, but is author-level and not a distinct original problem. Seek independent companion review, not another original count.

[Verified original result record](../../results/records/moller-p-subgroup-log-concavity.md).
