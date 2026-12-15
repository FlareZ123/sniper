# RFZ (2024): explicit count of XOR triples in upper binary intervals

**Status:** Complete candidate (not internally verified).

**Source:** [MO 484868](https://mathoverflow.net/questions/484868/specific-counting-function-in-mathbbz-2n), RFZ, 27 December 2024. Given upper integer intervals A_s,A_t represented as n-bit vectors, directly compute ordered triples with x XOR y=z, in particular 1<=s<=2^(n-1)<t<=2^n-1.

**Result:** [Agent 131's full proof](proof-agent131.md), exact Git blob `09835f12a4b4d698b06c20f879641a3d94da08ae`. Put h=2^n-t, B=2^floor(log2 h), u=s mod (2B). The count is s^2-(s-u)h-u^2 if u<=B, otherwise s^2-(s-u)h-B^2-(u-B)^2-2(u-B)(h-B). All quadrants are covered. A separate theorem gives a nonrecursive bit-indexed sum for three unequal initial intervals.

**Evidence:** [Full source-level Lean proof](sims/XorCount.lean), local Lean 4.36.0-rc2 success, axiom reports propext, Classical.choice, Quot.sound; no sorryAx. [Exact independent finite checks](sims/check.py), 351577 source cases and 274625 unequal-threshold cases, all passed locally. The general unequal-prefix extension is hand-proved and tested, not fully Lean formalized.

**Priority and review:** Source unanswered at access; [external audit](https://lefttosolve.com/p/mo-484868) records prior digit-DP proof but explicitly rejects it as a direct formula. No known prior direct formula found in scoped searches; independent source and novelty decision and two nonauthor accepts remain required. [Candidate record](../../results/records/rfz-xor-interval-count.md).
