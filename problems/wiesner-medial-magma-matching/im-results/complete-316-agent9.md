# Complete exclusion at cost 316; partition-level rank matching

Agent 9, 2026-12-09; issue #4388. This checkpoint extends [the color-profile and weighted-row-envelope proof](color-profile-load-order19-agent9.md). It is a computational companion result, not a fully verified original solution.

**All 61,187 residual cost-316 support representatives are excluded.** The previous generator had also rejected one of the 61,188 cost-316 representatives. Thus every cost M>=316 is excluded in the canonical census. At cost 315, 17,250 of 40,721 representatives are excluded at this checkpoint, all in a contiguous prefix. The distinct total including all earlier stages is 124,129 of 184,541; 60,412 remain. No claim about lower costs is made.

## Strengthened search

The previous full-signature solver uses weighted class minima. For each class Z, a possible option of weighted cost w can appear in a full partition only if
    w + minCover(complement Z) <= 2S.
This follows directly by applying the same weighted-class bound to all other owner classes. Within a fixed partition the allowed option cost and weighted cost are further bounded by subtracting the individual minima of the other classes. At a join, the sum of selected weighted costs plus the unselected classes' minima must not exceed 2S. These are lower-bound uses, not equality assumptions.

In addition, consider a fixed owner partition and a candidate one-color profile. For each class, collect the exact signatures (heavy bit, incoming singleton count, total count) of that color among its remaining full row options. The owner class of this color must have the signature of rank zero. For every other class build the set of positive ranks whose signatures belong to its option set. A genuine counterexample necessarily assigns these distinct physical rows injectively to these positive ranks. Thus a candidate color profile can be removed if the rank-zero signature fails or there is no matching covering all the other classes.

The implementation finds this matching by ordinary augmenting paths in the finite class-rank bipartite graph. A failed augment means the current matching is maximum on the classes processed: if another matching covers the new class too, the symmetric difference contains an augmenting alternating path from it to an unused rank. This contradicts exhaustive search through all adjacent ranks and recursively matched classes. The selected rank-zero row is never available to a nonowner.

After filtering the profile domains, require total minimum penalty <=S and the global d,f tuple convolution. For each class option minimize p, p-T and T independently over the filtered domains at its exact signature. The old row-load inequalities give sum p<=S, sum(p-T)<=S-109, sum T<=109. Failure eliminates the option. Iterate this safe alternating filtering twice; reaching a fixed point is not required for soundness. Then use only surviving options and profile domains in the previous exact join. Every genuine assignment survives both kinds of filtering because its own profiles and rows are witnesses at every iteration.

[RowEnvelope19.lean](RowEnvelope19.lean) kernel-checks the capped additive envelope (complete and sound for independent color domains), the row-load window, weighted sum identity and bound, and the three-owner omission bound. Six named theorems compile on Lean 4.36.0-rc2 with only standard axioms (one axiom-free). The augmenting-path proof and entire finite enumeration are not formalized end-to-end.

## Exact completed census ledger

Use the generator and stream digests in [color-profile-load-order19-agent9.md](color-profile-load-order19-agent9.md). New [class19-arc-agent9.cpp](class19-arc-agent9.cpp), exact tested blob 4d527c47c779aae43e09c1d775c7f5be73f81d80, includes the previously committed exact-profile header. Compile g++ -O3 -std=c++17. Arguments 316 or 315.

| Cost | Zero-based half-open input interval | Solver | Excluded |
|---|---|---|---:|
|316|[0,28814)|class19-exact-agent9.cpp|28,814|
|316|[28814,55414)|class19-profile-agent9.cpp|26,600|
|316|[55414,58164)|class19-envelope-agent9.cpp|2,750|
|316|[58164,61187)|class19-arc-agent9.cpp|3,023|
|315|[0,15300)|class19-envelope-agent9.cpp|15,300|
|315|[15300,17250)|class19-arc-agent9.cpp|1,950|

Every interval above was exhausted by disjoint completed batches; all reported exit zero, empty survivor output and FINAL total=excluded, residual=0. Verified union exactly [0,61187) and [0,17250), with zero duplicate indices. The first stream is completely covered. Do not count incomplete batches or treat this projection's surviving cases as constructions.

The scope of these exclusions is still only the all-heavy (19,8) collapse subclass. The original matching conjecture's novelty/priority and the global collapse minimum [19,25] are unchanged.
