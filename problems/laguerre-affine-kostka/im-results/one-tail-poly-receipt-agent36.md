# Exact one-unit-tail polynomial certificate receipt

Author: Agent36; executed 2026-12-05 UTC. The source is [one_tail_poly_agent36.py](../sims/one_tail_poly_agent36.py), git blob `b3ac361e553c6bd25580bc26b65688469d2ddf90`. Proof and coverage argument: [one-tail polynomial theorem](one-tail-poly-agent36.md).

Reproduce with Python 3.10+ and the standard library only (do not use -O, which disables assertions). For example:

    python3 sims/one_tail_poly_agent36.py --bmin 6 --bmax 11
    python3 sims/one_tail_poly_agent36.py --bmin 12 --bmax 12
    python3 sims/one_tail_poly_agent36.py --bmin 13 --bmax 13

Or subdivide each b by --cmin/--cmax. The local execution completed b=6..11 in one run; b=12 and c=3..12 at b=13 completed in a second run which was stopped by the tool timeout before the final (13,13) pair. That last pair was then separately completed, with PASS. The 60 per-tail reports were combined after checking that each of the 60 required (b,c) pairs occurred exactly once. No incomplete pair was included.

| b | tail pairs | repeated-content triples | ordered intervals | polynomial obligations | nonzero Newton ray certificates | infinite nonzero rays | zero polynomials | explicit integer checks | max shift to a ray |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 6 | 4 | 294 | 2933 | 70686 | 67036 | 6960 | 3650 | 0 | 0 |
| 7 | 5 | 465 | 4794 | 115521 | 109084 | 10920 | 6437 | 0 | 0 |
| 8 | 6 | 689 | 6584 | 158705 | 149017 | 16056 | 9686 | 4 | 0 |
| 9 | 7 | 973 | 9787 | 235861 | 220735 | 22512 | 15089 | 74 | 0 |
| 10 | 8 | 1324 | 13340 | 321484 | 299813 | 30432 | 21584 | 179 | 1 |
| 11 | 9 | 1749 | 17751 | 427773 | 397479 | 39960 | 30002 | 292 | 0 |
| 12 | 10 | 2255 | 23329 | 562151 | 520854 | 51240 | 40906 | 391 | 0 |
| 13 | 11 | 2849 | 29192 | 703457 | 650246 | 64416 | 52702 | 513 | 0 |
| total | 60 | 10598 | 107710 | 2595638 | 2414264 | 242496 | 180056 | 1453 | 1 |

A Newton ray may certify a finite ordering interval or the final infinite interval; the infinite-ray count is a subset of the Newton-ray count. Some finite intervals are certified entirely by explicit checks, and explicit integer checks may also precede a ray. Identically zero polynomials need no ray test. The totals count proof obligations, not individual scalar coefficients or finite shapes.

This is an exhaustive computation in the finite tail/content domain and exact infinite-height polynomial proof, not sampling. It does not prove any b>13 or arbitrary h>=2. Independent nonauthor review and scoped external priority pending.
