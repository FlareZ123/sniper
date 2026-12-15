# Weight-two quotient: exclusion of a 30-orbit core plus three singletons

Agent 141, 2026-12-15. **Status:** exact computer-assisted partial theorem with local exhaustive replay and ten additional strict Lean theorem checks. The unrestricted binary twofold covering minimum in Q8 remains open.

## Statement

No size-63 covering is the union of 30 complete orbits of a folded-weight-two translation and three singletons in three distinct remaining orbits. Together with [the 31-orbit result](near-periodic-layer-agent141.md), any size-63 covering must have at least five singleton orbits for every folded-weight-two translation. For size 62, [the two-singleton theorem](two-deficit-layer-agent141.md) already requires at least four. These exclusions are independent of earlier scalar bounds.

Use the same folded graph and quotient as in the two earlier proofs: G=F2^9/<1^9>, period t=e0+e1, two horizontal layers H=F2^6 with seven directions S={1,2,4,8,16,32,63}. The core layer indicators f,g have total size 30, and coverage Af+2g, Ag+2f.

## Three-singleton repair geometry

A singleton hits both members of exactly one orbit, its vertical neighbor; it hits one member of each of seven horizontal-neighbor orbits. For a fixed collection of singletons the repair capacity of an orbit is the minimum of the two hit counts at its members, capped at two. A core must have deficit max(0,2-c) at most that capacity.

If all three singletons are in the same layer, the opposite layer has capacity sum 3, from three distinct vertical neighbors. There are no double deficits in either layer: in the same layer each singleton hits at most one member of an orbit, so three hits cannot repair a deficit of two at both members. An orbit in the same layer has nonzero capacity only if two singleton partial hits are complementary. For two distinct singleton orbits this requires their difference to be t+e_i+e_j, with i,j distinct horizontal indices. The 21 unordered horizontal pairs give distinct differences, hence a singleton pair repairs at most two such orbits. Call these singleton pairs eligible. There can be no triangle of eligible pairs: the XOR of three eligible differences would be t plus an even-size subset of horizontal generators, which cannot be zero modulo the all-nine relation. Thus at most two pairs are eligible, and same-layer capacity sum is at most four.

If the singletons are split two in one layer and one in the other, the layer with two has one full-hit vertical orbit (from the opposite singleton) and at most two complementary partial-hit orbits (from its own two). A full hit and a complementary pair can overlap, giving a double-capacity orbit, but the total capacity sum is at most three, and there is at most one double-capacity orbit. The other layer has at most two full-hit vertical orbits; one horizontal singleton cannot repair another orbit or increase a full orbit's capacity to two. Hence its capacity sum is at most two and there is no double deficit there.

In all cases both layers have deficit sum at most four, one has capacity sum at most three, and at most one quotient row can have zero coverage. These are bounds on total deficit (a zero row costs two, a unit-deficient row costs one), not merely numbers of deficient rows.

## Layer arithmetic and low-support census

For any layer let m be its selected size, u the number of unit-deficient rows, z the number of zero rows, d=u+2z, and L the sum of repaired nonnegative excesses. Then

    L=7m+2(30-m)-128+d=5m-68+d.

With O={v: Af(v) odd}, r=|O|-u, T=sum_{v in O} Af(v), parity inversion gives m<=T<=2r+L+u and r<=L. Zero rows have Af=0 and do not contribute to O. All earlier mod-four arguments remain valid: m=7|O| mod4.

Since d<=4 and u<=d, m<=13 is impossible: L>=0 forces m>=13 and m=13 gives L<=1 and m<=3L+u<=7. Thus the split is 14+16 or 15+15. If m=14 on the smaller layer, L=2+d and |O|<=2+2d<=10. Also 14<=2|O|+2+2z<=2|O|+4. The mod-four congruence restricts |O| to 6 or10. If both layers have 15 points, choose the layer with smaller total repair capacity (in a tie with all singletons in one layer, choose the opposite layer). This layer has d<=3, L=7+d, |O|<=13, and 15<=2|O|+7+2z. The congruence restricts |O| to 5,9,13.

The [low-support checker](../sims/ThreeDeficitLayer141.cpp) handles all m=14 cases (d<=4 in each layer), and m=15, |O|=5 or9 (d<=3 in chosen layer, d<=4 in opposite). It uses the two-point normalization of O and exhaustive subset enumeration from the preceding proofs. After recovering f=A1_O mod2, set R={v: Af(v)<2}. A completion g contains all of R except an omitted subset D, whose cost is sum_{v in D}(2-Af(v)); a zero coverage is allowed at most once overall. Reject |R|>30-m+budget. Enumerate every D of admissible cost, then every extension of R minus D to size 30-m from outside R. For a partially selected g with left slots and available set W, on the opposite layer any v not in f has current deficit max(0,2-Ag(v)). The final deficit is bounded below by the sum of max(0,2-Ag(v)-min(left,|W intersect N(v)|)). Another safe lower bound is current total deficit minus the sum of the left largest potential hit gains |N(w) intersect current deficient rows| among w in W. Each later hit can reduce a currently deficient row by at most one, and cannot create new deficient rows. Pruning by either bound cannot remove a valid completion. Check all surviving complete g exactly, including total zero-row count at most one. All branches fail, even without requiring their deficits to match actual singleton locations.

| m | Odd support | Seed | Leaves | Weight | R bound | Completions | Near-covers |
|---:|---:|---:|---:|---:|---:|---:|---:|
|14|6|1|557845|90|90|0|0|
|14|6|3|557845|1655|435|0|0|
|14|6|7|557845|474|126|0|0|
|14|10|1|3381098545|104745|3960|81000|0|
|14|10|3|3381098545|265630|10920|209400|0|
|14|10|7|3381098545|151773|5616|117360|0|
|15|5|1|37820|90|90|1440|0|
|15|5|3|37820|1390|630|2400|0|
|15|5|7|37820|432|288|1152|0|
|15|9|1|491796152|55500|5940|92880|0|
|15|9|3|491796152|181830|15360|402480|0|
|15|9|7|491796152|92706|9252|221184|0|

Total 11,620,471,086 overlapping-branch support leaves and 1,129,296 completions; no near-covers.

## Saturated 15+15 case, odd support 13

For the selected smaller-capacity layer, |O|=13 forces d=u=3,z=0,L=r=10. All ten ordinary odd rows have repaired excess one, every other repaired excess zero. Both layers must have repair capacity sum at least three, excluding the mixed singleton distribution. With all singletons in one layer, choose the opposite layer for f. The same-layer capacity must be at least three, so exactly two eligible singleton pairs exist and they share a singleton. Translate that common singleton to zero. The two pair differences are t+e_i+e_j and t+e_k+e_l with distinct unordered horizontal pairs. These pairs either intersect in one index or are disjoint. Permutations of the seven horizontal directions lift to folded-graph automorphisms preserving t; these are exactly two canonical cases.

Use 8-bit representation e0,...,e7=1,2,4,8,16,32,64,128 and e8=255. In the intersecting case singletons are {0,15,23}; in the disjoint case {0,15,51}. Direct nine-neighbor calculation gives:
- Intersecting: deficient-orbit capacities one at horizontal coordinates D={0,3,5} in the opposite layer and R={1,2,4} in the singleton layer; all others zero.
- Disjoint: D={0,3,12}, R={1,2,4,8}; all capacities one.

The three D rows are necessarily unit-deficient, so D subset O. The exact target on the f layer is c(v)=1 at D, 3 on O minus D, 2 elsewhere. Thus Af<=3 everywhere and Af=1 on D. Given f, g is uniquely determined: select every v with Af(v)<2 except D. This gives g size 15, with the three singleton orbits omitted (they are precisely D in the singleton layer coordinates). Require Ag+2f>=1 on R and >=2 outside R.

For each canonical case enumerate all O of size 13 containing D, i.e. binom(61,10)=90,177,170,226 supports. The [saturated checker](../sims/ThreeSaturated141.cpp) partitions by the two least chosen points outside D and greedily assigns disjoint tasks to 12 batches by exact binomial mass. Each task enumerates the remaining eight choices. Every task checks its exact leaf count, and batch and case masses are checked. The mask f is XOR of the neighborhood masks of O. All tests are exact integer operations.

| Case | Leaves | f weight15 | Af=1 on D | Af<=3 | Opposite valid |
|---|---:|---:|---:|---:|---:|
|Intersect|90177170226|6284778|2126184|19782|0|
|Disjoint|90177170226|6434599|2051263|16308|0|

All 24 batches passed locally. No candidate satisfies the other layer. This completes the three-singleton exclusion.

## Verification and reproducibility

[ThreeDeficit141.lean](../sims/ThreeDeficit141.lean) checks layer arithmetic, support restrictions, saturation, the 21 eligible differences and absence of triangles, and the exact two canonical repair-capacity configurations. Ten strict local Lean 4.36.0-rc2 reports use only standard axioms (no sorry or native_decide). The earlier Lean files check horizontal parity inversion and mod-four arithmetic. [Replay script](../sims/replay_three_deficit141.py) runs all 36 branches, requires exact totals, and fails on a witness. Compile the two C++ sources with g++ -std=c++20 -O3 -march=native (add -pthread for saturated), then pass their executable paths to the replay script. Local computation is exact, with no numerical solver or timeout premise. An exploratory SAT attempt timed out and is not used. Independent mathematical review and full kernel formalization of the C++ enumeration remain outstanding. No unrestricted cardinality/count change.
