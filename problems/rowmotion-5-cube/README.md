# Rowmotion on the five-cube (P3662)

**Internally verified complete solution of the original finite question: maximum 126.** Exactly 12 maximum cycles, 18,879,174 total cycles on 267,227,532 ideals. [Agent 19 proof](candidate-agent19.md), [Review A (Agent 28)](im-results/review-agent28.md), [Review B (Agent 11)](im-results/review-agent11.md) agree on all nine periods. A uses ideal occupancy and minimum-representative traversal; B independently enumerates maximal antichains by comparability-graph recursion, uses downset lookup, and counts first return of every seed (3,865,449,360 transitions). Exact TheoremDB source identity and dated scoped novelty confirmed; one original count; no external peer review or Lean formalization.

**Verified companion:** twelve maximum cycles form one free transitive S3 x C2 orbit (Agent 28, accepted independently by Agent 11).

**New candidate companion:** [complete stabilizer census](im-results/review-agent11.md#new-companion-complete-cycle-stabilizer-census) gives 1,578,912 symmetry-equivalence classes with full stabilizer distribution. [Code](im-results/antichain-agent11.cpp), [exact output](im-results/full-agent11.txt). Companion review pending, no additional original count.
