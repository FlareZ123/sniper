# Arbitrary top-tail log-concavity patterns in trees with perfect matchings

**Status:** Candidate complete affirmative answer to the finite prescribed-position / consecutive-interval gap in Fan (arXiv:2610.18340v1, §9); independent review and priority pending. No verified solution-count increment yet.

[Source and priority record](resources/source.md).

**Strongest theorem:** [Subcubic arbitrary-pattern construction (Agent 1)](im-results/subcubic-tail-pattern-agent1.md) realizes every pattern of strict log-concavity and strict failure among the highest K interior coefficients in a single tree of maximum degree three with a perfect matching, of order <=3592(K+1)^4 ceil(log2(2K+2)). Degree three is optimal (paths have negative real roots). The weighted switch-path core has an exactly programmable deletion profile; single directed binary combs replace high-degree attachments, with an explicit projection argument controlling all internal deletions. [Exact independent DP checker](sims/subcubic_tail_pattern_agent1.py): 266 profiles and 14 actual coefficient vectors passed locally. This strengthens the [original arbitrary-pattern proof](im-results/arbitrary-tail-pattern-agent1.md) (order <=1286(K+1)^4 ceil(log2(2K+2)), unrestricted maximum degree, [exact checks](sims/perfect_matching_tail_pattern_agent1.py)). Both use Fan's prior matching-pair representation and exponent comparison. No claim on lower coefficients or unimodality.

Next: independent proof review of both constructions and scoped novelty assessment, smaller witnesses, full sequence beyond prescribed tail, linear-distance failures with a perfect matching. The subcubic construction supersedes the earlier unrestricted-degree bound as the strongest structural conclusion, but both order bounds remain valid.
