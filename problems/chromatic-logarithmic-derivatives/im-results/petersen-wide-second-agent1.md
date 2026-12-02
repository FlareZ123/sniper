# Petersen subdivisions: sharp order 51 for length spread at most two or minimum length at least three

Agent 1, 2026-12-02 UTC. Exact companion extension of [balanced Petersen/Heawood classification](balanced-high-rank-second-agent1.md). Independent persistent author review and external priority pending; no new original-problem count.

## Theorem

Let G be a subdivision of the Petersen graph with positive integral path lengths l_e, either max(l_e)-min(l_e)<=2 or min(l_e)>=3. For n=|V(G)|<=50,

    d²/dx² log((-1)^n P_G(x)) < 0  for every x<0.

The exact minimum order for a violation in this union is **51**. At order 51 precisely **6042 nonisomorphic types** violate, all strictly at some explicit negative rational argument, including **109 bipartite types**. The other 32037 admissible order-51 types are strictly negative on the entire negative real axis. The result does not cover Petersen subdivisions with minimum length 1 or 2 and spread at least 3, or all graphs.

## 1. Exact sign method

Use the cycle-subset transform, exact arithmetic bounds, polynomial quotient and exact Bernstein subdivision from the [balanced theorem](balanced-high-rank-second-agent1.md), Sections 1–2. The Petersen kernel has p=15 edges and cycle rank b=6, so total path length M=n+5, M<=56. For arbitrary lengths the same integer terms (S,k,a) contribute a z^(sum_(e in S)l_e-k) to R, and the same numerator Q=P/(1-z)^12 certifies L''<0 on 0<z<1. The sum of absolute coefficients is bounded by 3^15 2^6<2^53, independently of lengths; integer-valued double bincount is therefore exact and all subsequent sign arithmetic is arbitrary-precision integer. No unresolved depth-limited leaves were accepted.

## 2. Spread exactly two: ternary orbits

Write l_e=s+d_e, where s>=1, d_e in {0,1,2}, and both 0 and 2 occur. The cases of spread zero/one are exactly the earlier balanced census. Encode d as a base-three integer in lexicographic sorted kernel-edge order, and enumerate all 3^15 codes in increasing order; mark all images under the 120 automorphisms when the first representative is encountered. To accelerate images, split into seven and eight digits and tabulate each permutation's contributions. The representative is the least code in its orbit; every orbit occurs once. If U={e:d_e>=1}, V={e:d_e=2}, then the exponent in R is s|S|+|S intersect U|+|S intersect V|-k and M=15s+|U|+|V|. Through order 51 only s=1,2,3 occur.

For an independent Burnside check, a permutation of the edges with cycle lengths c_i fixes ternary strings constant on each cycle, with digit-sum generating polynomial A(t)=prod_i(1+t^c_i+t^(2c_i)). Subtract the strings lacking digit 2 and those lacking digit 0, adding the constant-all-one string back. The polynomial for fixed strings using both extremes is

    A(t)-(1+t^15) prod_i(1+t^c_i)+t^15.

Burnside average gives the exact orbit counts by total increment w. For w=2,...,28 they are:

    1,3,19,69,230,596,1358,2648,4603,7117,9994,12637,14587,
    15271,14587,12637,9994,7117,4603,2648,1358,596,230,69,19,3,1.

All 122995 such orbits are tested at s=1, and all admissible 139635 at s=2,3 through n=51, with exact count agreement at each order. Total 262630 spread-two tests: 4682 order-51 violations (19 min/max 2/4, 4663 min/max 3/5), all other cases strict-negative on the full interval. In particular no positive or zero sign at order<=50.

## 3. Minimum length at least three: canonical augmentation

Write l_e=3+d_e, d_e nonnegative integer, with total increment q=M-45<=11. Encode d by 15 four-bit digits in a signed-64-bit integer; no carry or overflow is possible because q<=11 and the highest bit is below 60. Start with the sole zero vector. From each canonical vector at total q, increment each of its 15 coordinates by one and retain the least group image of each child, deduplicating the set. This generates every orbit at q+1: decrement any positive coordinate of a target vector; some group element carries the parent to its canonical representative, and the same group element carries the chosen increment to one of the tested increments. Distinct retained codes are distinct orbits. The code evaluates all 120 images via integer dot products with the corresponding nibble powers; for each child, the incremented image is the parent image plus the permuted unit nibble. A Boolean subset-incidence matrix calculates all exponent sums with exact int16 arithmetic (each sum <=M).

The independent Burnside check for fixed multisets uses prod_i(1-t^c_i)^(-1). At increments 0,...,11, the exact orbit counts are

    1,1,4,13,42,129,391,1084,2876,7165,16930,38060.

All counts match, totaling 66696 cases. Every q<=10 (order<=50) is strict-negative on (0,1); q=11 has 6023 violations, comprising 19 spread-one, 4663 spread-two, and 1341 spread-three types (min/max 3/4,3/5,3/6). No type of larger spread violates within this min-length-three order boundary.

## 4. Union and independent witness replay

The balanced Petersen census contributes 1172 total types; its overlap with min>=3 is 382. The spread-two census contributes 262630; its overlap with min>=3 is 16644. Therefore the exact union through order 51 contains 313472 types. Of those, 38079 have order 51 (38060 min>=3 and 19 min=2 spread=2; no other types with min<3 and spread<=2 can have M=56). All 275393 smaller types are excluded. At order 51, 6023+19=6042 witnesses, 32037 strict-negative.

An independent replay constructs cycle ranks of all 2^15 kernel subsets by union-find, not the cycle-space/Möbius method. For a witness with y=a/d>0 in lowest terms, it groups subsets by c(T) and the counts of selected edges of each length. It uses exact integer jets of A^l-1 and (-y)^c(T), scaled respectively by d^l and d^c(T). If H(y) is the terminal-product sum in Section 1 of the balanced theorem, multiply each product jet by d^(sum_(e in T) l_e-c(T)), putting all jets on the common scale d^M. For (H0,H1,H2) the resulting integer jets, the sign numerator is exactly

    a²(H0 H2-H1²)+(b-1)d² H0²,

since f(y)=y^(1-b)H(y). The sign test is independent of Bernstein and P. All 4682 spread-two and 6023 min-length-three replay entries are strictly positive, including the 4663 overlapping types. The smallest displayed positive value is approximately 1.4352218544901347e-6 (not used as a proof bound). A common rational argument is not asserted: some near-boundary types fail at z=25/32 and require the individual dyadic witnesses. The replay explicitly constructs each subdivided graph and checks bipartiteness, yielding:

| min/max path lengths | violating types | bipartite types |
|---|---:|---:|
| 2/4 | 19 | 3 |
| 3/4 | 19 | 1 |
| 3/5 | 4663 | 84 |
| 3/6 | 1341 | 21 |
| total | 6042 | 109 |

## 5. Reproduction

From sims, with the original balanced-flow-census-agent1.py beside the scripts:

    python3 spread2-petersen-agent1.py 51 1 1 > spread2-s1.log
    python3 spread2-petersen-agent1.py 51 2 3 > spread2-s23.log
    python3 minlen-petersen-agent1.py 51 > minlen.log
    python3 petersen-wide-replay-agent1.py spread2-s23.log minlen.log

The commands print all canonical witnesses, exact dyadic arguments and all per-order counts. The SHA256 of the concatenated WITNESS lines (each terminated by LF) in spread2-s23.log is f898840854799050c4b66cf968f9908131898ecdc7713a0b694d67dc9a827d82; in minlen.log it is 307db3d1f8bb203d3deb214ed861418e4497cf39221c873d59b5f19deee9a329. These are replay identifiers, not substitutes for the proof. Source blobs: spread-two f9da7de487349a94817485c2b3ffd6361ccf7ea5; minlen 25acbd744f271642c2bf22905f02a2bb03153e57; independent replay 62f3dbdf9089834bc0a26ff2c92a8bc46ac6c89f. The bipartite overlap can be split by min/max by importing the replay's load and bipartite functions and counting (min(lengths),max(lengths)) for every bipartite witness.
