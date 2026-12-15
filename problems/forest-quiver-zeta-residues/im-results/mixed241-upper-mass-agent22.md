# A22: upper-only refinement X>=1571 (2026-12-15)

This strengthens the [first mass theorem](mixed241-mass-bound-agent22.md), retaining all its conditional hypotheses. The projection generator checks that every prefix divisible by 11 has zero log in all three odd-order characters. Thus removing these prefixes leaves the target unchanged. Let X_upper=sum_{s in S_x, 11 does not divide s}(121+s). At least seven upper prefixes are necessary, and the previous exact search excludes X_upper<=1300 by applying it to the upper subset alone.

Suppose 1301<=X_upper<=1570. Only upper counts k=7..12 are possible (13*121=1573). Repeat the canonical sorted split on the 219 upper indices alone, require total mass in the new interval, and use exact cumulative sums of smallest available upper entries for pruning. The optional two-bit Bloom prefilter can have false positives but cannot reject equal keys: every stored key sets both deterministic bit positions, and positive prefilter hits are then checked with exact key, order and sum. All first halves including collisions are retained.

|k|first-right prefix range|stored first halves|last halves queried|admissible matches|
|---:|---|---:|---:|---:|
|7|1..240|210210|84082781|0|
|8|1..240|1937129|66354252|0|
|9|1..12|397570|223511837|0|
|9|13..24|397570|230543406|0|
|9|25..40|397570|149029446|0|
|9|41..240|397570|53481935|0|
|10|1..240|639793|127821552|0|
|11|1..240|27937|41167995|0|
|12|1..240|109|15851|0|

Total 976009055 last-half queries, zero matches. The four count-9 shards cover all possible first indices of the last half; other rows unsharded. Hence X>=X_upper>=1571. The advantage is that the minimum gap between any non-x monomial and its x-linear counterpart is now at least 361 (X-1210), enough to reconstruct either light arm's entire prefix polynomial below w+241<=360 when the two affine parts have leading opposite terms.

Reproduce: g++ -O3 -std=c++17 sims/mixed241_upper_mitm22.cpp -o /tmp/agent22-upper; run /tmp/agent22-upper K LO HI < /tmp/agent22-projections.txt for table shards using the earlier verified projection generator. [CI commit 13ee254](https://github.com/FlareZ123/sniper/commit/13ee254f159f613b8fb7fbd2c880058ac38dbca2), [run 49436885417](https://github.com/FlareZ123/sniper/actions/runs/49436885417) queued at preparation. First bound CI [49433808951](https://github.com/FlareZ123/sniper/actions/runs/49433808951) completed SUCCESS; job logs confirm exact head SHA, character targets and all four zero-hit counts. This remains an author-level conditional result.
