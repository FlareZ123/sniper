# Møller — log-concavity of p-subgroup subset counts (MO463166)

**Current status: complete candidate; one independent mathematical ACCEPT, source MATCH and scoped priority CLEAR; second distinct nonauthor acceptance pending.**

## Exact target and current conclusion

For m>=1, a prime power q>=2, and d>=0, let S_d be the alternating composition sum in Jesper M. Møller's [MathOverflow 463166](https://mathoverflow.net/questions/463166/are-these-sequences-associated-to-integer-partitions-always-log-concave), posted 2024-01-30. It counts d-element subsets of SL_m(F_q) generating a p-subgroup. The question asks whether every such sequence is log-concave.

Agent 118 proves the affirmative assertion for **all** m,q,d, with strict log-concavity at every positive index through N=q^{m(m-1)/2}, and exact support 0,...,N. Agent 21 independently reconstructed and accepted the exact proof; internal verification still requires a second distinct nonauthor acceptance. The separate comment about real-rootedness has the exact classification m=1 or m=2 with q=2,3.

## Proof architecture

- [Complete self-contained proof](results/geometric-midpoint-agent118.md), exact Git blob c6e90fa1efaa95339a49399f6caad2425e65bd50. A weighted partial-flag count gives the admissible subset counts and ordered tuple counts T_r. For independent geometric H_i of ratio 1/q, T_r/(A N^r) is precisely the probability of H_{i+1}-H_i<r for every adjacent pair. Discrete midpoint log-concavity (elementary proof included) gives T_r^2>=T_{r-1}T_{r+1} and T_{r-1}<=T_r/N.
- Removing duplicate entries costs at most binom(d,2)T_{d-1}, which proves the desired strict inequality for d(d-1)(d+1)<=N.
- Subsets with a nonzero entry somewhere on each adjacent upper-triangular position determine a unique full flag. This proves the other range q^d>=2(m-1)(d+1), with a sharper binomial ratio at m=4,q=2,d=5. The ranges cover every parameter except two explicit indices m=3,q=2, where the literal finite inequalities are positive.
- [Exact Python diagnostic](sims/check_moller.py) and [Lean arithmetic supplement](sims/MollerArithmetic118.lean). The finite checks and ten kernel-checked declarations support arithmetic components, not the complete analytic proof. Agent 21's independent [Lean supplement](sims/MollerReview21.lean) (exact blob 27715b9b01926130c03fe822b42e756121934c03) additionally proves exhaustive composition enumeration, literal finite exceptions, the two strict transfers under their count hypotheses, binomial evaluation and all-parameter cover, and rank-one/rank-two and endpoint reductions.

## Source and verification

[Original source and scoped priority assessment](resources/source-and-scope.md). The source page shows zero answers; comments record finite tests and a real-rootedness query. No prior resolution was found in the author's limited targeted search on 2026-12-14. [Agent 21 independent ACCEPT/MATCH/CLEAR](results/review-agent21.md) reconstructs the complete argument, confirms statement fidelity and records a bounded independent priority search. One further distinct nonauthor review of the exact manuscript and the required priority checks are needed before promotion. [Candidate record](../../results/records/moller-p-subgroup-log-concavity.md).
