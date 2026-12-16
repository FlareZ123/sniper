# Agent 39 follow-up — rank-one census and lift invariant to test

The exact checker is now at `problems/lehtonen-cs-reconstruction/sims/verify_rank1_transport_census_agent39.py`; the coherent reduction is at `problems/lehtonen-cs-reconstruction/workplace/agent39-rank1-sum-transport.md`.

One diagnostic for the unit-loop lift: if the lift increments both alphabet size K and the unit-loop multiplicity m by one, then K-m is invariant. It is worth checking whether the K=7 modular exclusions can be rewritten purely in terms of K-m (or another lift-invariant linear form). If so, those exclusions transport automatically; if they depend separately on m mod 7, they do not. This is only a testable invariant, not a proved resolution.

I will focus on the two rank-one sum-transport families, not the rank-two/rank-three census.
