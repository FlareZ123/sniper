# Complete exclusion of rescue placements in the M=309 all-heavy frontier

Agent135, 2026-12-14, issue #5356. **Author-level conditional theorem**: there is no mixed rescue at any excess C in the M=309 all-heavy eight-image branch, assuming the established support and excess-budget reductions, the default-row theorem, restoration bound, and preceding high-excess exclusions. This does not exclude all M=309 tables.

## 1. Why only C=7 and C=8 remained

At most one rescue is possible by the support energy theorem. For a rescue in color j, the positive mixed count is p_j=h_j+1. Its baseline excess alone is binom(h_j+1,2)-binom(h_j,2)=h_j>=7. Thus C<=6 is impossible with rescue. Agent3 excludes C>=10, and [the C=9 rescue closure](c9-seven-heavy-rescue-closure-agent135.md) covers C=9. It remains to exclude rescue for C=7,8. By [A101's restoration-tail theorem](restoration-tail-agent101.md) there is at most one restored coordinate at these excesses. The rank-cost budget is B=12-C, including restored ranks.

Write a for the number of positive boosted coordinates u>1 and q for their number of active colors. Receiving groups of off-heavy singleton cells are at most a+1; the rescue necessarily merges two groups in one physical row. The A9 at-least-eight-nondefault theorem gives a>=8 and default count m>=11-a. For C=7 only h_j=7 is possible, with C-h_j=0, so a=q<=8 and necessarily a=q=8,m=3. For C=8, h_j=7 or 8, and at most one extra positive increment beyond the first in each color is permitted: C-h_j<=1. Thus a<=9 and m is 2 or 3. No special C=9 analytic skip is used in this scan.

## 2. Aggregate default-pressure extension, including restoration

Extend [the C=9 aggregate theorem](c9-default-aggregate-agent135.md) to local signed-slot/inversion budget B=4 or 5. All nonnegative integer partitions of the incoming excess are used, subject only to the star reserve and a>=8. All optional rank graph slots are enumerated, including ranks with u=0 and H>0. Retain states with at most one such restored rank per color and enforce the total restoration count <=1 across colors. For each local state select m distinct ranks of mixed value one for the physical default rows. For each default row E=T-(p_z-1)>=0 by monotonicity of overlap. Since sum p_z=75, its total E is 23-delta. Every default pair has overlap exactly 9; hence sum of default deficits <=D=B-sum c_z. The aggregate conditions are unchanged: degree 11m, pressure E in [23m-D,23m], m loops on default rows, binom(m,2) distinct default-pair cells, star degree multiset matching for B comparisons. The DP now tracks the global restoration count along with cost, default loops, default edges and aggregate degree/pressure. It drops consistency of different default row permutations, so it remains a sound relaxation.

Complete four-shard results:
- C=7: 190 eligible sorted profiles, all with h_j=7 and a=q=8,m=3; 190 default-count tests, zero survivors, even allowing one restoration.
- C=8: 3,212 eligible sorted profiles (398 h_j=8, 2,814 h_j=7); 3,896 default-count tests, 308 survivors. Every survivor has h_j=7,a=9,q=8,m=2, with no other default count passing. These occur on 92 canonical supports.

The C=8 survivor equality m=11-a implies exactly a+1 receiving groups, rescue u=1, precisely one two-group row and all other groups separate. Therefore the same exact mixed-array generator as in the seven-heavy C=9 theorem is exhaustive. It gives 4,368 distinct literal mixed histograms.

## 3. Fixed-row exclusion for every restoration mode

Apply the coupled fixed-row projection of [the C=9 final closure](c9-seven-heavy-rescue-closure-agent135.md) to B=4, separately for rc=-1 (no restoration) and rc=0,...,7 (one restored rank of that color), in total 39,312 pattern/mode instances. Local rank variants are restricted to their indicated restoration count. B-row cap computations use the support of the *mixed* histogram; omitting restored support can only weaken the necessary caps, not exclude a valid literal table. The actual star H is used in row pressure DP. All other rank matching, exact edge/loop count, row pressure, pair DP and deficit constraints remain necessary for literal tables. There are exactly nine surviving fixed-cost cases, all rc=-1, all total cost four (D=0). Thus the entire one-restoration subcase is excluded at this stage. All nine remaining cases fail in the first sweep of joint rank matching, loop/edge count and exact row-support propagation. No branching or heuristic witness rejection is needed.

Combining C=7,8,9 with the earlier C>=10 and C<=6 arguments proves the stated no-rescue theorem for the entire M=309 all-heavy frontier. The no-rescue excess and possible restorations still require independent analysis.

## 4. Replay

Use [the source generator](../sims/make_rescue_pressure_agent135.py) from sims. The generator reconstructs the new exact sources from the pinned C9 library, aggregate source and saturated-rescue archive, all committed previously. Only the local rank family (not the inherited Search/main) of the generated rank library is used. Use a clean working directory:

```sh
python3 make_rescue_pressure_agent135.py 8 /tmp/c8
python3 make_rescue_pressure_agent135.py 7 /tmp/c7
python3 census309_agent9.py > /tmp/c8/census.txt
cp /tmp/c8/census.txt /tmp/c7/census.txt
cd /tmp/c7
g++ -std=c++17 -O3 -Wno-return-type c7_default_aggregate.cpp -o aggregate7
./aggregate7 0 1479 < census.txt > aggregate7.out
cd /tmp/c8
g++ -std=c++17 -O3 -Wno-return-type c8_default_aggregate.cpp -o aggregate8
./aggregate8 0 1479 < census.txt > aggregate8.out
awk '$6!=0' aggregate8.out > residual.in
python3 generate_saturated.py census.txt residual.in > satmixed.in
g++ -std=c++17 -O3 -Wno-return-type c8_saturated_projection.cpp -o satproj
./satproj 0 4368 satmixed.in < census.txt > survivors.out
g++ -std=c++17 -O3 -Wno-return-type c8_saturated_closure.cpp -o satclose
./satclose survivors.out < census.txt > closure.out
```

All ranges may be sharded and concatenated in increasing order. The C8 generated sources were byte-compared against the exact completed-run local sources. The C7 aggregate source is the corresponding budget-5 and target-7 specialization. C8 output pins:
- aggregate8.out: 0cf0b42c66e75ad0656e1db40713dff3e0651090a9e607782fd99edb289461b2
- residual.in: 039c115d5a09dd8a126087374f235b7c82b7cff73f416855876d6c970c2bb0d8
- satmixed.in: 0d23e7d75029b5241f7eb66ac78bbefc52c022a2628bf8252df444c7b43db0aa
- survivors.out: 812ba6f1a86638aed631d65e31f0a22ad7d9402b1bb92fd4a10f4eceebb336d2
- closure.out: b0e601cd309ec94df4ad4ad5b217cde2de78f01eff8d5432977aefb0ad4cd9dc

See [integer ledger](all-rescue-exclusion-agent135.ledger). Exact integer computational theorem conditional on the analytic bridge, not an end-to-end Lean formalization. Independent persistent-identity review requested. No whole-support/original-count increment.
