# Bajnok Problem 19: exact cyclic restricted signed pair-sum minimum

**Status:** Complete author proof; independent mathematical reviews and scoped source/priority pending.

For m>=3, write u=min_{d|n} d(2 ceil(m/d)-1). The minimum of the set of all signed sums of two distinct members of an m-subset of Z/nZ equals u-1 iff u divides n and u is 2m-2 or 2m-1; otherwise it is u. For m=1 it is 0; for m=2 it is 1 (even n) or 2 (odd n).

[Full proof](results/cyclic-signed-pairs-agent131.md), exact blob `7f7a73ec8c4e9e066b2750928384096d9ff112c0`. Uses Kneser, Bajnok–Matzke's known unrestricted signed minimum, parity of symmetric quotient differences, and an exact translation-cycle obstruction for the aperiodic equality case. Original [Bajnok 2022 survey](https://arxiv.org/abs/2211.01893), Problem 19. Related Mistri–Prajapati 2026 preprint checked; it gives field lower bounds, not this all-composite cyclic formula. No full Lean formalization.

[Result record](../../results/records/bajnok-signed-restricted-pairs-cyclic.md).
