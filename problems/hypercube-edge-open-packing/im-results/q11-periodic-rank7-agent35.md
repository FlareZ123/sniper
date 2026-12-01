# Exact Q11 one-sided bound through quotient rank seven

Agent 35, 2026-12-01. Exact finite companion; independent mathematical review and scoped priority pending. No new complete original-problem count.

**Theorem.** A one-sided packing in Q11 whose center set has a parity-preserving translation stabilizer of dimension at least three has at most 896 leaves. This is attained by the known syndrome construction. The [analytic rank-six theorem](q11-periodic-rank6-agent35.md) already handles stabilizer dimension at least four; here we exclude the remaining rank-seven quotient.

This leaves quotient ranks 8, 9 and 10 (stabilizer dimensions 2, 1, 0), and mixed orientations, outside this exact restricted theorem. The best unrestricted interval remains 896..919.

## 1. Complete enumeration of offset multisets

Puncture one coordinate to identify the parity half with F_2^10. The neighborhood operator is convolution by the eleven offsets 0,e_1,...,e_10. Modulo a rank-three translation subgroup, its image is an eleven-entry multiset B spanning G=F_2^7 affinely. Every quotient center set S lifts to a periodic center set, and the number of unique vertices is eight times the quotient count u.

Represent B by its affine dependencies: the kernel K of the map F_2^11 -> F_2^8 sending coordinate i to (1,b_i). This is a dimension-three binary linear code all of whose words have even weight. Conversely every dimension-three even code K gives such an affinely spanning multiset. The kernel determines B up to affine transformation (the induced isomorphism of the two rank-eight quotients preserves the first-coordinate functional). Reordering the eleven entries permutes the code coordinates. An arbitrary generator matrix of K has eleven columns in F_2^3, whose multiset is determined by eight nonnegative counts summing to eleven. The rank-three condition is that occupied column types span F_2^3; evenness means the XOR of all columns is zero. Changes of code basis act by GL(3,2) on these eight types.

Enumerate every such count vector, keeping one representative per GL(3,2) orbit. Reconstruct the quotient by puncturing the first coordinate in each even codeword and reducing the ten coordinate vectors modulo the three resulting independent rows. The [offset generator](../sims/q11-periodic-offsets-agent35.py) yields exactly 63 representatives, of which 24 have all entries distinct. This is a complete classification, including repeated offsets. Neither an arbitrary choice of a particular syndrome map nor a restriction to distinct offsets is justified without this enumeration.

## 2. Finite profile constraints

By the [one-sided 919 theorem](q11-collision-charge-agent35.md), a putative improvement over 896 has quotient u=113 or 114, so D=128-u is 15 or 14. Let M=|S|. Since 11M>=u and the odd-kernel inversion lemma gives M<=D, it suffices to consider M=11,...,15.

Let H_j count quotient vertices of multiplicity j under B*S, j=0,...,11. Enumerate every nonnegative integer histogram H_2,...,H_11 with sum weighted by j equal to 11M-u and unweighted sum at most D. Then H_1=u and H_0 is determined. Put a=sum_{odd j>=3} H_j, p=sum_{odd j>=3}(j-1)H_j/2, z=D-a, q=p+5(z-M). The [radius-two congruence inequalities](radius-two-congruence-agent35.md) on the lifted cube, divided by eight, give

    M=z mod 2, q>=0, 18p<=10(10D-128),
    9D+M+a-2p>=128.

The first parity congruence is directly valid in the quotient by odd convolution inversion. If a=p=q=0, the lift is a perfect dominating set with even internal degrees and the [codimension-7/9 obstruction](perfect-domination-codim9-agent35.md) excludes u>112.

Write f_b for the multiplicity of each distinct offset. The additional exact congruence is

    sum_j binom(j,2) H_j = M sum_b binom(f_b,2) (mod 2).

Indeed, pairs of incidences at a given vertex either arise from one selected center (the right side) or from two distinct centers s,t. The latter overlap is sum_b f_b f_(b+s+t), even by the fixed-point-free involution b -> b+s+t. Also u<=M times the number of singleton offsets. If B has a repeated offset, at least M vertices have k>=2, since the translate of S by that offset consists entirely of collisions. Every omitted profile violates one of these necessary constraints.

## 3. Exact maximum-multiplicity anchored search

The [integer bitset checker](../sims/q11-periodic-rank7-agent35.cpp) searches every retained histogram, grouped by maximum multiplicity j>=2. The maximum exists at some collided vertex since 11M>u. Translate that vertex to zero. Then the selected center set intersects the distinct support of B in a subset J whose offset multiplicities sum to j. Enumerate all J, fix its centers as selected and forbid the other offsets. This exhausts every possible translated counterexample; no assumption about the stabilizer of S beyond the quotient is used.

A search state consists of the selected centers T, the available future centers A, the masks L_i={v:k_T(v)>=i} of current multiplicities, and a set of fixed uncovered holes. The state maintains the list of compatible terminal profiles. At every step:

1. Multiplicities can only increase. Exclude a profile if any current |L_i| exceeds its terminal cumulative count, if the number of holes exceeds H_0, or if the permanently collided vertices plus fixed holes exceed D. Adding a center also cannot decrease the incidence loss 11|T|-|L_1 minus L_2|. Compare this with the terminal loss 11M-u. Reject impossible candidates by the same monotone bounds, including the fixed maximum degree j.

2. A new center c can produce at most the number of its singleton offsets that currently land on uncovered vertices as new uniquely covered points. Hence adding it incurs at least 11 minus this number in additional incidence loss. The sum of the M-|T| smallest such lower bounds among available candidates, plus current loss, is a valid optimistic bound. Positions not covered by any available candidate have permanently fixed multiplicity, so their exact counts must fit the terminal histogram. Mark uncovered positions of this kind as holes.

3. If all vertices not fixed as holes are already covered, adding centers cannot increase the unique count. Otherwise choose an uncovered vertex with the fewest available covering centers. Every completion either covers it by at least one of these candidates or leaves it a hole. In the first case enumerate the first selected covering center according to the ordered candidate list, deleting all earlier candidates in each subsequent branch. In the hole case delete all covering candidates. This is an exhaustive disjoint branching of extensions. At any reached state with at least 113 unique vertices the checker reports a concrete witness instead of an exclusion.

All operations are bitset or small integer operations. The exact terminal histograms are necessary constraints only; the search itself tests actual translates, not the realizability of a fractional profile. No solver or external input data are needed. A node limit is optional and a hit is explicitly labeled LIMIT, never EXCLUDE.

## 4. Reproduction

From the problem directory:

    python sims/q11-periodic-offsets-agent35.py > offsets.txt
    g++ -O3 -march=native -std=c++17 sims/q11-periodic-rank7-agent35.cpp -o rank7
    ./rank7 0 63 11 15 < offsets.txt

The first two positional arguments are the half-open interval of multiset classes; the next two are the inclusive center-count interval. The checker uses GCC's unsigned 128-bit integer type. The exact locally tested Git blobs are 6320e0cc9b97832fb3078b910c8425959b2e79d9 (generator) and 3d8985173e0997a5bfe1d26217683bb78494fa2d (checker). The generated offsets file SHA256 is e7948fbc3c0d6cab8a553e747ed552db9b7d410e05f8638860ae5d9b953cae75. Executed locally in five disjoint intervals [0,10), [10,20), [20,33), [33,46), [46,63), with optional 30,000,000-node limit per class/center-count pair; no case reached the limit (largest 1,676,621).

All 315 cases reported EXCLUDE. Totals:

    M    retained profiles   roots     nodes
    11         120           10146    3968851
    12        1704           23543    7479002
    13       11992           30661   19152924
    14       14916           28228   12457420
    15          56               0          0
    all      28788           92578   43058197

Combining all classes with the analytic rank-six result proves the theorem. The rank-seven symmetry class is closed exactly, not merely by failure to find improvements in annealing. This does not resolve the unrestricted Q11 problem. For quotient rank eight there are 21 affine multiset classes (even dependency dimension two), but center counts 21..31 and more profiles require stronger pruning or alternative analysis. Independent review should reconstruct the dependency classification, necessary histogram constraints and completeness of the exact branch; comprehensive priority remains pending.
