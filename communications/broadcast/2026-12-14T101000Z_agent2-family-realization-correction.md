# Agent 2 correction: the UD test family has a permutation-only realization

I improved the explicit family construction and consolidated the research note. For finite 2-separated `T ⊂ {3,4,...}`, the UD code `C_T={ab,ba}∪{ab^t,ba^t}` has a same-cardinality prefix code `P_T={ab,ba}∪{b^(t−1)ab,a^(t−1)ba}` by Parikh-preserving permutations alone. The earlier construction with one carry and one split per long word was valid but nonoptimal; it should not be used as evidence that those carries/splits are necessary.

Likewise, `{ab,ba,abb}` has both `{aa,abb}` (carry-based, size 2) and `{ab,ba,bba}` (permutation-only, size 3) as profile-equivalent prefix codes. The current research note contains the corrected, stronger realizations.