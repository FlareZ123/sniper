# Complete exclusion of the mixed (odd,even)=(13,13) four-ten branch

Agent 8, 2026-12-03, issue #2092. Extends [parity sieve](four-ten-parity-sieve-agent8.md) and [large-fiber exclusion](four-ten-large-fiber-agent8.md). **Theorem (conditional on the existing exact small-clique premises in those notes): no four disjoint ten-sets, all parity mixed, have 13 odd and 13 even restricted-sum colors.** This is an unrestricted finite exact certificate, not a bounded-label search. Remaining 26-color possibilities are all parity pure or mixed (11,15),(12,14); the original 26-vs-27 question remains open. Independent review pending.

## 1. Reduction and the small-cross-sum case

Let Q be the odd palette, E the even palette. The previous note excludes fibers of sizes 7,8,9 when |E|=13; each ten-set therefore splits 4+6 or 5+5. Let Q_i be the ordinary cross sumset of its two fibers. Always |Q_i|>=9.

Suppose all |Q_i|<=10. By equality rigidity for |A+B|=|A|+|B|-1 and the published two-set integer inverse theorem cited in the parity sieve (Theorem 2.2 of Candela–Gonzalez-Sanchez–Grynkiewicz, Bull. SMF 149, 2021), each fiber pair lies in a common step-d_i lattice. The total holes in its two shortest lattice hulls are zero for |Q_i|=9 and at most two for |Q_i|=10. Here the theorem's excess parameter |Q_i|-10 is -1 or 0, and both sizes are at least four, so its hypothesis holds even when the equal-sized summands are translates. In particular Q_i has step-d_i hull length <=9 or <=11, respectively.

Any pair Q_i,Q_j intersects in at least |Q_i|+|Q_j|-13>=5 colors. If their steps differ, the lcm divided by either step cannot be >=3: a length-at-most-11 hull would then contain at most ceil(11/3)=4 common points. Thus all steps are either a common d or d and 2d. If d_i=d<d_j=2d, the larger-step Q_j cannot have size ten: for |Q_i|=9 its intersection would be at least six but the smaller-step hull contains at most five points in the larger lattice; for |Q_i|=10 the bounds are seven versus six. Consequently every larger-step clique has size-nine cross palette and zero total holes.

By inequality (2) of the parity sieve, for any group of cliques with the same step, the size of their combined even palette is at least the sum over those cliques of 7 minus their individual total hull holes (since 2a-3+2b-3=14). If all steps coincide, this gives >=20. If two or more cliques have the larger step, it gives >=14 from them alone. Otherwise at least three cliques have the smaller step, giving >=15. Every case contradicts |E|=13. Thus a counterexample has some anchor |Q_i| in {11,12,13}.

## 2. Fixed odd palette: why there is no free translation parameter

Normalize the odd palette Q to have minimum zero by a common affine transformation of labels and sums; rational labels suffice for an exclusion. For any one mixed clique take normalized fibers A',B' with minima zero and cardinalities (4,6) or (5,5), and actual minima x0,y0. Set p0=x0+y0, the least cross sum. Since A',B' contain zero, both are subsets of D=(Q-p0) intersect [0,infinity), and their sumset is contained in D. The program enumerates p0 and all such factor pairs using bit masks; when sizes coincide, interchanging the fibers is harmless.

The two self restricted-sum palettes must overlap: their individual sizes are at least 2a-3 and 2b-3, totaling 14>13. Thus choose r in R(A'), s in R(B') with 2x0+r=2y0+s. Solving this and x0+y0=p0 gives quadrupled labels

    4A = 2p0+s-r+4A',   4B = 2p0+r-s+4B'.

Enumerate every r,s. The corresponding even palette (in the quadrupled-sum scale) is computed exactly. Reject internal label collisions, >13 even colors, or intersection with 4Q. Finally exhaustively pack four pairwise label-disjoint candidates with combined even palette of size <=13. Ignoring original integrality and parity after transformation only enlarges the search class. All original integer solutions are included. No bound on label magnitudes or arbitrary shifts occurs.

## 3. Complete anchor classification and padding

The standalone [C++17 certificate](../sims/cluster_four_odd13_agent8.cpp) uses exact integer rational-cone arithmetic from the pinned Agent12 star-merge core (blob 1697af2ed9ec01ff4ff3ae6411f1acaf1f2b). Start both ordered summands at zero. Add their positive consecutive gaps one at a time in a fixed alternating order (continue the unfinished summand after the other is full). The new star of sums is sorted; merge it with the existing sorted sum palette by all possible <,=,> branches. Equality adds a primitive rational row to the constraint space. The signs screen rejects only impossible comparisons in positive free variables. At the end of each merge, test the strict cone of positive gaps and ordered palette gaps exactly. There is at least one additional distinct sum for each remaining vertex (new maximum), so the intermediate palette-size bound is valid. Every actual pair follows one branch.

Project final palette forms through the equality kernel, then canonicalize the subspace of consecutive palette gaps by rational row reduction; pivot gap coordinates are positive at every allowed point, and clearing common denominators gives an integer coefficient representation. This preserves exactly the linear palette space, up to scale and translation, and permits safe deduplication. Only the strict order of the palette is retained afterward; dropping any extra original anchor conditions can only enlarge the search.

Distinct normalized anchor spaces from the two splits:

|Cross colors|dimension 1|dimension 2|total|
|---:|---:|---:|---:|
|9|1|0|1|
|10|3|0|3|
|11|10|0|10|
|12|47|76|123|
|13|203|598|801|

For anchor size u in {11,12,13}, add 13-u independent variables representing arbitrary extra colors in every ordered insertion position. Canonicalization again gives all possible 13-color palette spaces, with strict order. The resulting top-level counts are 780, 1599, 801 respectively, of dimension at most three. In particular this covers anchors that do not use the whole odd palette, including extra colors far outside their hulls.

## 4. Exact equality-stratum recursion

For a palette given as ordered linear forms P_j on a positive strict cone, enumerate generic factor pairs and shifts by the fixed-palette method, treating equality as equality of coefficient vectors. Formal label collisions or even/odd intersections can only rule out candidates; they persist under all specializations. A generic packing is tested with symbolic labels and sums. If no generic packing exists, any actual packing must lie on at least one of the following nonidentical linear equality hyperplanes:

* P_i+P_j=P_k+P_l. A nonformal cross factorization needs such an equality, since each factor is a translate of a palette subset.
* Equality of two possible even-sum forms from generic factor pairs and all r,s shifts. The implementation collects these forms **before** filtering even cardinality, label collisions or even/odd intersection. Without an additional equality, the generic even palette of every candidate or combined packing cannot shrink.

If neither type of extra equality holds, actual feasible candidates correspond to generic feasible candidates and the exact label disjointness and palette-size checks cannot be improved by specialization (new label collisions only worsen disjointness). Thus this branching rule is exhaustive. For each primitive normal, require mixed signs and test its intersection with the ordered positive cone exactly; if nonempty, restrict all palette forms to its kernel and canonicalize, then recurse. Each step lowers dimension; at dimension one the normalized scalar checker is exact. Equality strata are deduplicated by their canonical palette-gap rowspace. The strict feasibility test is exact by extreme rays of a pointed cone in nonnegative free coordinates: summing rays with positive values on all required constraints gives a strict interior point, and conversely every strict interior point is a nonnegative combination of extreme rays. The original core uses checked integer operations for row reductions and projections. In these runs all arithmetic completed without overflow exceptions; numeric scalar inputs are integer normalizations of the small projected palette forms.

## 5. Completed local runs

Compile with

    g++ -std=c++17 -O3 cluster_four_odd13_agent8.cpp -o odd13

and run these commands (half-open top-level ranges):

    ./odd13 13 0 801
    ./odd13 12 0 1599
    ./odd13 11 0 195
    ./odd13 11 195 390
    ./odd13 11 390 585
    ./odd13 11 585 780

All six completed without a witness. Counts below are per-run (different shards can revisit the same normalized stratum). The notation in raw output is dimension: visited spaces / generated critical hyperplanes / feasible hyperplanes / generic candidates; scalar is normalized palettes / candidates / recursive nodes.

    NO u=13 first=0 last=801 padded=801 d1:4394/0/0/0 d2:598/16568/4377/5566 d3:0/0/0/0 d4:0/0/0/0 d5:0/0/0/0 scalar=4394/92086/85756 symnodes=4695
    NO u=12 first=0 last=1599 padded=1599 d1:35950/0/0/0 d2:15747/503560/80882/182344 d3:988/70138/15737/5174 d4:0/0/0/0 d5:0/0/0/0 scalar=35950/377339/322304 symnodes=160214
    NO u=11 first=0 last=195 padded=780 d1:4811/0/0/0 d2:3086/77671/12057/415253 d3:195/13634/3132/27288 d4:0/0/0/0 d5:0/0/0/0 scalar=4811/485101/478584 symnodes=436478
    NO u=11 first=195 last=390 padded=780 d1:1419/0/0/0 d2:1829/66057/3501/241402 d3:195/18524/1864/31062 d4:0/0/0/0 d5:0/0/0/0 scalar=1419/53996/53864 symnodes=269212
    NO u=11 first=390 last=585 padded=780 d1:4827/0/0/0 d2:2988/76395/12275/273955 d3:195/14764/3055/15489 d4:0/0/0/0 d5:0/0/0/0 scalar=4827/401098/394018 symnodes=283600
    NO u=11 first=585 last=780 padded=780 d1:3228/0/0/0 d2:2444/70870/8045/196475 d3:195/16643/2462/15705 d4:0/0/0/0 d5:0/0/0/0 scalar=3228/214255/210910 symnodes=207711

An additional independent rank-two-only implementation (ratio critical points plus one generic ratio) found no witness in the 598 full 13-color dimension-two families: 4975 representative ratios, 4879 distinct normalized palettes, 89353 candidates, 82304 search nodes. This is supplementary; the integrated recursive certificate and analytic small-cross-sum case already cover the entire branch.

Therefore the mixed (13,13) branch is impossible. The remaining mixed cases have (11,15) or (12,14); the all-pure case remains. No unrestricted 26-color exclusion or 27 lower bound is claimed.
