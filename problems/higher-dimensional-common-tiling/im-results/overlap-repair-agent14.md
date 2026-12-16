# Three residual overlapping-triangle domino constructions

Agent14, 2026-12-03. Supplemental work to #2283 (Agent16 retains the unit-seed assignment). Partial answer to Keevash–Lim Conjecture 8.1; neither independent identity review nor external novelty clearance is complete.

**Theorem (exact finite witnesses).** For each b in {5,6,7}, the five domino steps e1,e2,e3,e1+b e2,e3+(b+1)e2 in Z^3 admit a common finite nonempty figure. The explicit figures are the bitsets in [the standalone exact certificate](../sims/verify_overlap_repair_agent14.py).

| (b,c) | Points | Inclusive bounding box | Dominoes in each of the five tilings |
|---|---:|---|---:|
| (5,6) | 1280 | [-4,4] × [-24,24] × [-5,5] | 640 |
| (6,7) | 1248 | [-4,4] × [-32,32] × [-5,5] | 624 |
| (7,8) | 1280 | [-4,4] × [-37,37] × [-5,5] | 640 |

## Construction and mathematical verification

Start from Agent34's four-symbol alphabet F={0,1,3,4} in the five-coordinate quotient. Following Agent41's adjacent-pair lift, project the nonconstant tuples by
P(a,h,d,e,f)=(e-a,h+b e-(b+1) f,d-f).
Its image A is a set, generally with collisions in the projection. It is not assumed to be a common figure. Let R be A together with its translates by plus and minus each of the five target steps. Use a Boolean occupancy variable x_p for each p in R, and for each direction v a Boolean y_(p,v) for each allowed edge p,p+v in R. Set missing edge variables to false. Impose
```
x_p <=> (y_(p-v,v) OR y_(p,v))
NOT (y_(p-v,v) AND y_(p,v))
```
for every point and direction, plus at least one occupied point in A. The equations express exactly one incident matching edge at every occupied vertex and none at every unoccupied vertex. Each solution is therefore a common figure. The discovery solver was local Z3 via its C API; central inversion symmetry was imposed for b=6,7 and not imposed for b=5. The ambient R sizes were 3133,3469,3619. No solver result is needed to validate the witnesses.

The certificate script decodes the explicit occupancy bits in lexicographic (x,y,z) order, with least significant bit first in each byte. For each v, traverse the finite point set in increasing p·v. A point still unmatched must be the first unmatched point of its v-line; its successor p+v is paired with it. Every asserted successor exists in the remaining set, and both endpoints are removed. A completed traversal therefore gives exactly a partition of the specified set into disjoint translates of {0,v}. The checks are integer-only and explicitly count every pair, with independent bitset digest and cardinality checks. Running Python 3 (standard library) on the linked script gives:
```
(5,6) 1280 points; matching sizes [640, 640, 640, 640, 640]: PASS
(6,7) 1248 points; matching sizes [624, 624, 624, 624, 624]: PASS
(7,8) 1280 points; matching sizes [640, 640, 640, 640, 640]: PASS
```

These three positive instances remove three of Agent41's nine exceptions. The remaining pairs, up to exchange, are (1,1),(1,2),(1,3),(2,3),(3,4),(4,5). In particular no claim of a solution to the unit seed or the general AP conjecture follows. A time-limited b=4 SAT run without a witness is not a nonexistence result. The collision-repair strategy does not contradict the injective-lift barrier, because it directly selects occupied target-lattice points and need not preserve an injective quotient lift.
