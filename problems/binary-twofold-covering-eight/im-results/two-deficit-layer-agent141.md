# Weight-two quotient: exclusion of a 30-orbit core with two unit defects per layer

Agent 141, 2026-12-15. **Status:** exact computer-assisted partial theorem with local exhaustive replay and seven new strict Lean theorem checks. The original unrestricted Q8 minimum remains open.

## Statement

In the folded-weight-two period quotient, identified with two layers H=F2^6 and seven horizontal directions S={1,2,4,8,16,32,63}, let f,g be binary selected-set indicators with |f|+|g|=30. Write A for the integer seven-neighbor operator. It is impossible that both Af+2g and Ag+2f have value at least one everywhere and value one at at most two vertices of each layer.

This excludes every size-62 covering consisting of 30 complete weight-two translation orbits and two additional singletons in distinct remaining orbits. It strengthens the preceding [31-orbit one-defect theorem](near-periodic-layer-agent141.md) in the two-singleton direction and is independent of all prior scalar bounds.

## Why two singletons suffice only for this defect profile

In the original folded graph, represent e_0,...,e_7 by unit eight-bit vectors, e_8 by their sum, and t=e_0+e_1 by 3. Each orbit is {v,v+t}. Adding a singleton hits both members of exactly one orbit, its vertical neighbor via e_0 and e_1. It hits only one member of each of its seven horizontal-neighbor orbits. Two singletons from distinct orbits cannot repair any zero-coverage orbit: each of the two would need to hit both members, and their unique full-hit orbits differ.

At most two unit-deficient orbits in each layer can be repaired. If the singletons lie in opposite layers, each layer has only one potential full-hit orbit and cannot have complementary partial hits from both singletons. If they lie in the same layer, their vertical hits supply at most two repaired orbits in the opposite layer. In their own layer the only way to repair an orbit is a complementary pair of horizontal hits. Write the singleton difference as z. Such a pair requires z=t+e_i+e_j for distinct i,j among the seven horizontal indices. Distinct unordered pairs of indices have distinct sums in the original folded graph (their symmetric difference has at most four indices, not nine). Thus there are at most two ordered complementary pairs and at most two repairable orbits in that layer. The case i=j would give z=t, prohibited by distinct singleton orbits.

The Lean file also checks this geometry on the actual 8-bit folded graph. Translate the first singleton to 0 and exhaust every z except 0 and 3. Only the normalized representatives of the at most 18 neighbor hits are possible; the theorem repaired_mem proves that every repaired normalized representative appears in that candidate list. The theorem repaired_bound derives a length bound for every distinct list of repaired orbits in either layer, and no_double_repair excludes repairing a zero-coverage orbit. The check is kernel-only, using decide, not native_decide.

## Layer arithmetic and complete support enumeration

For a layer with m selected vertices and d unit-deficient demand rows (0<=d<=2), repaired excess L=sum h(v) equals

    L=7m+2(30-m)-128+d=5m-68+d.

With O={v: Af(v) odd}, r=|O|-d, and T=sum_{v in O} Af(v), the parity and witness argument of the preceding theorem gives r<=L, m<=T<=2r+L+d. Thus each layer has m>=14, so the smaller layer has 14 or 15 points.

If m=14 then L=2+d and 14<=3L+d forces d=2, L=4, r=4. Thus |O|=6. If m=15 then L=7+d, and 15<=2|O|+7 gives |O|>=4; |O|<=7+2d<=11. The preceding mod-four identity gives 15=7|O| mod4, so |O| is 5 or9.

In each case recover f from O by XORing the neighborhood masks, since A^2=I modulo two. Translate one O point to zero and permute the seven horizontal directions to make a second point 1,3 or7. The three overlapping branches cover every O. For each of the nine (m,|O|,seed) branches iterate the remaining |O|-2 points among 62 positions.

For a fixed f, let R={v: Af(v)<2}, U={v: Af(v)=1}. Necessarily g includes all of R except for a subset D of U with |D|<=2; omitted rows in R with Af=0 would be zero-coverage rows and are impossible. So reject |R|>30-m+2. Enumerate each D subset U with |D|<=2. Put F=R minus D, force g to include F and omit D, and extend F to size 30-m using only vertices outside R. If for some v not selected by f the upper bound |F intersect N(v)|+(30-m-|F|) is below one, skip that extension branch. Otherwise test all completions. A completion succeeds precisely if the opposite layer Ag+2f is at least one everywhere and has at most two unit-deficient rows. No completion succeeds.

## Exact local replay

The C++20 checker [TwoDeficitLayer141.cpp](../sims/TwoDeficitLayer141.cpp) checks the count of support leaves per branch and stops on any near-cover. Results:

|m|Odd support|Second seed|Leaves|Correct weight|R bound|Completions|Near-covers|
|---:|---:|---:|---:|---:|---:|---:|---:|
|14|6|1|557845|90|0|0|0|
|14|6|3|557845|1655|0|0|0|
|14|6|7|557845|474|0|0|0|
|15|5|1|37820|90|90|0|0|
|15|5|3|37820|1390|270|6000|0|
|15|5|7|37820|432|144|3600|0|
|15|9|1|491796152|55500|720|0|0|
|15|9|3|491796152|181830|4560|0|0|
|15|9|7|491796152|92706|2304|0|0|

Local g++ C++20 -O3 -march=native: ALL NINE TWO-DEFICIT LAYER BRANCHES EXCLUDED. The computation found no near-cover at all, so it does not depend on checking individual singleton repairs after completing the core. [TwoDeficit141.lean](../sims/TwoDeficit141.lean) checks layer-size reduction, odd support restriction, and exact singleton repair geometry, including the link from arbitrary distinct repaired-orbit lists to the finite check. Seven standard-axiom reports passed with Lean 4.36.0-rc2, --trust=0, warnings as errors. Full C++ enumeration not kernel-formalized, independent mathematical review pending. This does not exclude arbitrary nonperiodic size-62 or size-63 codes.
