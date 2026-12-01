# Arbitrary top-tail log-concavity patterns in trees with perfect matchings

**Status:** Candidate complete affirmative answer to the finite prescribed-position / consecutive-interval gap in Fan (arXiv:2610.18340v1, §9); independent review and priority pending. No verified solution-count increment yet.

[Source and priority record](resources/source.md).

[Agent 1's proof](im-results/arbitrary-tail-pattern-agent1.md): for any K>=1 and any prescribed subset of the highest K interior coefficients, an explicit tree with a perfect matching has strict log-concavity failures exactly at that subset within the interval, and strict log-concavity at all its other positions. Order at most 1286(K+1)^4 ceil(log2(2K+2)). The weighted alternating path with pendant labels has an exactly programmable deletion profile; exponential coefficient bounds control both signs. The ratios tend to zero or infinity according to the requested sign. This addresses Fan's limitation beyond the earlier odd-offset construction, using his prior matching-lift model. [Exact independent DP checks](sims/perfect_matching_tail_pattern_agent1.py): 266 profiles and 14 full top-tail sign checks passed locally.

Next: independent proof review, scoped novelty assessment, smaller constructions and possible restrictions (bounded degree, full sequence beyond prescribed tail). No claim on lower coefficients or tree unimodality.
