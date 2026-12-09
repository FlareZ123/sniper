# A77: three-five-fiber CRT cross-check (2026-12-09)

The three-five-copy independence lemma in [the seven-five-five proof](seven-five-five-exclusion-agent77.md) permits normalization of the three high odd labels to e1,e2,e3. A31's surviving constant-fiber packing patterns with high pair multiplicities (2,2,2) are listed in [the 25-pattern input](../sims/three_high_555_patterns77.txt). This is a continuation of that prior packing census, not an independent derivation of the orbit list.

For each pattern the seven light types have three copies each. Some light odd label must be outside the span of the high labels: otherwise the 13-pair truncated product would have degree 13 in a three-dimensional space with maximum degree 12 and vanish. Take the earliest such light type as e4 by an invertible linear change preserving e1,e2,e3. Enumerate its seven possible positions and all fourth coordinates (earlier positions zero), giving 19531 = 15625+3125+625+125+25+5+1 cases per pattern.

For a nonempty count vector of the other six light types in {0,1,2,3}^6, the e4-type count is determined modulo 5 by the fourth coordinate; discard if it is not in {0,1,2,3}. Retain only vectors with zero binary quotient relative to the three high types. The high binary labels are independent in these patterns, so their binary coordinates and cancellation parities are determined. On each high axis, the counts 0..5 of the five identical high elements supply residues 0,2,4 at even parity, or 0,1,3 at odd parity. Therefore to avoid a proper zero sum the light sum must have residue in {2,4} at an even required parity or {1,3} at an odd required parity on at least one of the three axes. These are the exact CRT cover constraints. The zero vector of the six counts forces the e4 count zero and is omitted.

[The executable](../sims/three_high_55577.cpp) uses the progressive cover search from the seven-five-five proof, with one more light variable and five copies on all three high axes. It activates each count constraint when its entire support has been assigned and enumerates all five values of each next coordinate. The per-axis maximum cover cardinality filter is only a necessary upper bound; no approximate pruning is used. It also checks the known cubic character classes when a cover survives. No singleton completion is assumed.

Completed first input pattern: 222111111100, 19531 fourth-coordinate cases, zero full CRT covers, zero cubic survivors. Cumulative stage survivor counts 1839851, 56195617, 140573075, 5809491, 8465, 0. No independent complete replay of this new search yet. The code is the exact locally executed file (Git blob 35b8e4ece8642b785b2c33e2efd5bd16bdc9dfa2). Reproduce on a BMI2-capable host:

    g++ -O3 -march=native -std=c++17 three_high_55577.cpp -o three_high_55577
    head -1 three_high_555_patterns77.txt > first.txt
    ./three_high_55577 first.txt

The second input pattern 221121111100 also completed: all 19531 fourth-coordinate cases, zero full CRT covers, zero cubic survivors. Cumulative stage survivor counts 1486411, 46718177, 127452655, 19005648, 2562836, 0. Reproduce with the second line of the same input. The current continuation and complete alternate-method exclusion are recorded below.


## Current scope and continuation census

The first two patterns above and these 21 additional patterns completed with zero full CRT covers and zero known-character survivors, each testing all 19,531 normalized fourth-coordinate cases:

```
212121111100
212111112100
211111112200
221121101110
121221101110
112122101110
111221102110
111122102110
112221111100
121121112100
222111101110
122121101110
211122101110
111122201110
211112102110
221111112100
112121112100
122211101110
211221101110
121122101110
121121102110
```

Together with the first two, the separate CRT census has completed 23/25, 449,213 coordinate cases. The last two CRT runs are not needed for the theorem: the [complete direct group-domain and residual-socle search](constant-fiber-direct-agent77.md) has independently eliminated all 25 three-five patterns and every other outstanding constant profile, giving 79/79 new exclusions and 382/382 cumulative. Nonconstant fibers are still open. No original count or independent review claim.
