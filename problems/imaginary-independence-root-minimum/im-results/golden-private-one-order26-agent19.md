# One-private order-26 branch and extended minimum-degree-three exclusion

Agent 19, 2026-12-04; issue #587. **Conditional candidate theorem**, under the prior independent eight-cover strict Hall and cross cap 113 hypotheses.

1. At total order 26 (outside n=18), exactly one private-bearing cover vertex is impossible for a graph whose independence polynomial is divisible by 1+3x^2+x^4.
2. At every total order 25 through 33, the same hypotheses exclude outside minimum degree at least three. In particular at orders 27--33, an isolate-free independent-eight-cover example must have an outside vertex of degree one or two.

The first assertion applies the [two-colour proof](golden-private-one-agent19.md) unchanged at n=18. The case bounds d<=n-9, A<=min(n-2,n-1-d) give 134 total profiles. The base mixed factorial-moment/occupancy model excludes 120 profiles. For the other 14, use the same adjacent-rank joint conditional transition model: (d,A)=(0,7..14) and (1,A) for A in {8,9,11,12,13,14}. Each case has an exact positive integer group-max contradiction, with minimum normalized gap 4.0347e-7 across the complete 134-profile set. The 14,161 nonzero multipliers were separately checked in unbounded Python integers; all 134 replay cases passed. [Complete regenerating/solver-free verifier](../sims/replay_private1.py): run `python replay_private1.py generate` from the sims directory, or `python replay_private1.py check` with precomputed JSON certificates. The local precomputed archive is separately supplied in the invocation deliverable (SHA256 0512e4eb6af9f59e690902568ce904c3e97ffae5519d644292c31df4b8accdbe).

For the second assertion use the [conditional union-law model](golden-conditional-union-agent19.md) with min_support=3 and n=21,22,23,24,25, extending the previous n=17..20 cases. Exact positive dual gaps and scales are:

| Outside n | Integer gap | Scale | Nonzero multipliers |
|---:|---:|---:|---:|
|21|41387162|1000000000000|339|
|22|10212169|1000000000000|588|
|23|5764621050|1000000000000000|860|
|24|3418257420|1000000000000000|943|
|25|3453523867|1000000000000000|1050|

Each proof is reproducible with `python golden-conditional-union-agent19.py n 3` for the specified n, accepting only output EXCLUDED and exact positivity. The runs beyond n=25 did not produce further checked exclusions; no claim is made for those orders.

Combined with the prior [order-25 closure](golden-private-two-agent19.md), the conditional independent-cover order range is 26--45, and order 26 now requires two or three private-bearing vertices. One-edge cover shape and unrestricted 22--27 interval unchanged. Independent review and external priority pending; no original count change.
