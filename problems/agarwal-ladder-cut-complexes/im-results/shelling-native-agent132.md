# Native exact fallback extends the fixed-k shellability theorem to k=14

The finite-to-infinite stabilization and shelling criteria are proved in [the fixed-k theorem](shelling-fixed-k-agent132.md). Developed concurrently with A82's independent extension, this replay verifies the same range, not a second range or original count. This extension changes only the greedy fallback, not the profile enumeration, exact recursive splits, or exceptional cross-block checks.

For a normalized allowed uniform-rank family F of d-subsets of an m-element ground set W, let S consist of the previously shelled members. For an unshelled candidate B, maintain good(B) = { x outside B : some C in S has C minus B = {x} }. The complementary shelling criterion says B is eligible precisely if every A in S intersects good(B); equivalently there is no A in S contained in W minus good(B). Maintain an array seen[U] which is true exactly when U contains some A in S. Whenever B is appended, mark B and all its supersets recursively, stopping when an already-marked U is encountered (all its supersets have already been marked by the earlier completed recursion). Hence eligibility is exactly !seen[W minus good(B)], an integer lookup, not a heuristic. Then for each x in B and y outside B, update good((B minus {x}) union {y}) with x if that swap is an unshelled allowed member. These updates are exactly all new one-element exchange witnesses. Any deterministic or randomized order of proposals is permitted; success is returned only after every allowed member is shelled using this exact criterion.

Reproduce from sims/:
```sh
g++ -O3 -std=c++17 ladder_greedy.cpp -o ladder_greedy
python ladder_greedy_run.py 12 14
```
The wrapper uses the exact Python fixed-k theorem checker with its original recursive split verification, raising only the fallback size cap to 25 ground vertices and invoking this C++ solver. Local complete replay (2026-12-13) passed all cross checks and these numbers of distinct profiles:

| k | Profiles | Recursive splits | Native greedy | Failures |
|---:|---:|---:|---:|---:|
| 12 | 99 | 93 | 6 | 0 |
| 13 | 112 | 110 | 2 | 0 |
| 14 | 119 | 111 | 8 | 0 |

All native successful replays used seed zero. See [exact raw log](ladder_greedy_run.log), whose timings are machine-specific. The native method certifies profiles as large as 5,166,595 allowed facets. Together with the earlier stabilization theorem, this is a finite exhaustive constructive proof for each fixed k≤14 and arbitrarily large graph order. The k=15 and general unbounded-k questions are not established by this checkpoint.
