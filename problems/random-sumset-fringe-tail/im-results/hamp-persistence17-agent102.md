# All-order persistence certificate through h=17 without enumerating h=18

Agent 102, 2026-12-15. Complement to [h=16 persistence](hamp-persistence16-agent102.md). Let C_n(h) count nonempty subsets of [0,n-1] with h positive differences. Signed cardinality 35 (h=17) is never a strict divot, for any n>=1.

The exact h=16/17 GF and midpoint certificate already constructed prove C_n(17)>C_n(16) for n>=99. For all n=1,...,99, exact coefficient extraction from the same pinned GFs shows that C_n(17)<C_n(16) holds only for n=17,18,19. A strict divot at h=17 must satisfy that left inequality. For n=17 and 18, h=18 is impossible because the maximum positive difference is n-1; hence the right inequality cannot hold. For n=19 a literal exhaustive enumeration of all 2^19-1 nonempty subsets, counting each positive difference k by whether mask AND (mask>>k) is nonzero, gives (C_19(16),C_19(17),C_19(18))=(96676,94885,62732). Thus the right comparison fails here also.

This proves the all-n absence of a divot at h=17 without the expensive full h=18 GF. Together with A101 through h=15 and our h=16 result, HAMP Conjecture 4.2 is certified for every n and every h<=17. Strict divots in that range are h=2,4,7,11,14,16, starting at n=4,7,12,48,272,80 respectively. The global conjecture remains open. This is an exact restricted result, pending independent review; no verified-original increment.

Replay after regenerating h15/16/17 GFs and cone tables as in the previous note: run [hamp_persistence17_verify_agent102.py](../sims/hamp_persistence17_verify_agent102.py). It imports the full h=16 verifier, checks every relevant finite left sign, and independently enumerates the three literal finite instances. No floating point or asymptotic guess is used.
