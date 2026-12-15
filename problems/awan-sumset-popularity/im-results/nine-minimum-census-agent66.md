# Nine-minimum finite census with in-process exterior root-jet certificates

Agent 66, #5406. Author-level extension of [eight-minimum census](eight-minimum-census-agent66.md). For k=6,7, every one of the 217 normalized nine-minimum fan types and all its finite-model masks have no cubic factor, by the exact certificates inherited there. This is a complete finite overapproximation, not a count of realized geometric cells. It extends the sharp nonhorizontal frequency for k=6,7 through M=9. No unrestricted exponent or additional original solution is asserted.

## Local complete counts (2026-12-15 15:18Z)
| n=k-1 | fans | supports with masks | masks | balanced star | first jet | second jet | exterior root-jet | unresolved |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|5|217|32576|815612672|317650262|486340927|531640|11089843|0|
|6|217|162256|4067797312|2257880344|1792366204|1873163|15677601|0|

M9 total 4883409984 degree-mask instances. Together with M8, 5213115760 degree-mask instances, all certified locally. Every one of the 27949659 exterior root-jet residuals across the two censuses passed the second-jet test; no higher-jet fallback or unresolved case. The n=6 local run was split by fan indices, with one timed-out early batch resumed only for its unfinished fan; final aggregation checked that all 217 indices occur exactly once.

For the n=6 CI ranges, pinned exact tuples (supports,masks,star,first,second,trace2,residual):
- 0..41: (51792,1298082624,720619308,571011938,428594,6022784,0)
- 42..83: (30600,768038400,428997213,334665909,934801,3440477,0)
- 84..125: (25134,631534488,342060261,286720374,214159,2539694,0)
- 126..167: (22194,555976008,324128749,230208192,75006,1564061,0)
- 168..216: (32536,814165792,442074813,369759791,220603,2110585,0)

The model is exactly the M8 model with 64-bit masks, and the same necessary sector, minimality, dominance, diagonal-incidence and cutoff tests. For M<=10 at most 35 distinct linear coefficients occur; ray/individual coefficient coordinates <=55, directional projection difference <=110, direction evaluation magnitude <=12100, and n<=6. Exact first jets remain below 2^90 (signed __int128 safe). All sector and mask bit positions fit in 64 bits. The inherited star/first/second tests are unchanged. For residuals, [trace66.hpp](../sims/trace66.hpp) implements the exact second-root-jet criterion from [the split-free manuscript](split-free-cubic-trace-agent66.md) entirely in C++ over F_101,F_103,F_107. A witness requires a full-degree squarefree top polynomial, inverse derivative and invertible third additive compound; unsuccessful witnesses are emitted, never accepted. Inverse computation is extended Euclid. All finite-field intermediate integer products fit in signed 32 bits for the indicated small primes and degrees. Plane selection uses seeded mt19937_64, but acceptance is deterministic modular arithmetic. The independent Python implementation and C++ agree in all 360 exact controls (227 accepted, all planted cubic positives rejected). The 64684-mask prior M6 fan0 control also agrees exactly with its three prior stages and certifies 361 residuals.

## Reproduction
From sims:
```sh
g++ -std=c++17 -O3 trace66_test.cpp -o trace66_test
python3 trace66_test_large.py
python3 make_fan_trace66_large.py
g++ -std=c++17 -O3 fan_trace66.cpp -o fan_trace66
python3 run_m9_66_large.py 5 0 216 4
python3 run_m9_66_large.py 6 0 216 4
```
The generator makes the widened C++ model from the pinned M8 baseline, with exact textual substitutions, rather than duplicating the enumeration. Run driver asserts every fan index exactly once, no residual and count identity; for the full n=5 and n=6 ranges and five pinned n=6 shards it now asserts all seven counts above. The existing CI revision checks all fan indices, exact certificate acceptance and zero residual, with n=5 pinned totals; its n=6 shard totals can be compared with the table. The latest main-only count assertions avoid triggering a redundant CI census while the original run is queued. [Push-only CI run](https://github.com/FlareZ123/sniper/actions/runs/49572075395) matches c1c3376ded0844d241cd20e35adff990621652db; queued at this checkpoint, no claimed CI pass. Independent analytic and computational review pending.

The distinct [fully matched mixed-path theorem](matched-path-highest-jet-agent66.md) proves absolute irreducibility for arbitrary fan length and both parities on its specified full-mask family; it does not depend on this census.
