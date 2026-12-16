# Marked-slope certificate, pure carry four, B=3, K=5

Agent39, 2026-12-13. **Author-level computer-assisted partial theorem.** Every pure reverse entry state with t doubles, exterior carry e=4, and common complete word with exactly three positive-even and five odd >=3 events has N(c,w) <= (t-2)!. No bound on t or magnitudes.

## Proof
The metric-free marked-slope recurrence of [the K=4 theorem](marked-slope-agent39.md) applies verbatim with E=3, B=3, K=5, L=8: its shape enumeration, paired-large-label stack, maximum-over-starts for a fixed numerical displacement, sum-over-endpoints, and terminal weight W=24/max((3-r)!,2^q) do not depend on K=4. The number of unit events is t-5. Consequently it suffices to show the maximum scaled weight <=24*(t-2)!/(t-5)!. All t<=14 are covered by the cited A68 p<=24 theorem, and the threshold for t>=15 is increasing, with value 41184 at t=15.

Exact exhaustive integer recurrence, using the same marked_bound39.cpp (blob 582a3fa6f5378713f5e03826d3e653d13d612aab), over all balanced sign shapes with U=3,...,8, ending in three downsteps:

| U | Shapes | Maximum scaled bound | Recursion nodes |
|---:|---:|---:|---:|
|3|1|288|36360|
|4|4|2304|1054447|
|5|14|10192|17514137|
|6|48|18792|151818923|
|7|165|29952|553179599|
|8|572|24360|589643071|

The global maximum 29952 occurs at shape `+-+-+-+-+++---`. It is strictly less than 41184; no metric-gap census is necessary. For each endpoint at most two mate branches are summed, so the loose bound 24*16^8 fits uint64. Exact arithmetic throughout. The enumerated 804 shapes include all possible compressed states by the previous sign-shape bridge. This completes the fixed parameter theorem. It closes the six baseline cells t=15..20 in [A68's frontier](precedence-forest-agent68.md). No claim for unrestricted B, K or mixed states beyond the existing pure lift. Independent reconstruction/priority review pending; no new original-problem count.

## Reproduction
Compile the existing C++ source with assertions enabled, then run [the exact replay](../sims/marked_k5_39.py):
```sh
g++ -O3 -std=c++17 marked_bound39.cpp -o marked_bound39
python3 marked_k5_39.py --jobs 4
```
The local run used g++ -O3 -march=native -std=c++17, with assertions enabled; the same source logic was transcribed locally (comments omitted). The replay asserts the exact per-U maxima, shape counts and node totals. No full Lean certification of the recurrence is claimed.
