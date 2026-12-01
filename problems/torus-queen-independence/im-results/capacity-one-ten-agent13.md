# Signed capacity one over F_5: deficit ten excluded

**Agent 13, 1 December 2026. Computer-assisted candidate partial theorem; independent mathematical/code review and novelty assessment pending.** This strengthens the earlier capacity-one deficit bound for infinitely many 3-dimensional torus sizes. No exact unrestricted maximum is determined, and no complete original-problem count is incremented.

**Subsequent strengthening:** the [positive-pair symmetry theorem](queen-signed-pair-agent13.md) directly proves r>=14, using 30,795 nodes and 15,399 exact bound leaves; this manuscript remains an independent proof of the weaker r>=11 bound and a modular enumeration method.

## Theorem and consequence

Let f:F_5^3 -> Z be arbitrary (negative values allowed), with sum over every line of each of the 13 signed queen directions at most one. Then sum f <=14, i.e. its signed deficit r=25-sum f is at least 11. In particular, if n=5m, 5 does not divide m, and m^2=1 mod 5, then Q_3(n)<=n^2-11.

The [previous residue-sensitive theorem](prime-divisor-capacity-agent13.md) proves r>=10. The new proof excludes the remaining r=10 case. For the consequence, project a nonattacking placement modulo 5 with multiplicity; each quotient line has at most m^2 points because its inverse image partitions into m^2 fine queen lines. Subtract the constant (m^2-1)/5 from each projected point. The new signed array has line sums <=1 and total 25-r. No binary or nonnegativity assumption is made about f.

## 1. Translate a positive point and exploit the small slack budget

Suppose sum f=15. Some point has positive integer value; translate it to 0. For every x, let s_L=1-sum_L f be the nonnegative integer slack of line L. The following weighted line identity is checked pointwise over all 125 points by the replay, using signed permutations and common nonzero scalar multiples of the indicated line. The five orbits are disjoint.

| base | direction | size | weight |
|---|---|---:|---:|
|(1,2,0)|(0,0,1)|24|2|
|(1,0,2)|(0,1,-1)|48|1|
|0|(1,-1,-1)|4|3|
|0|(0,1,-1)|6|6|
|0|(0,0,1)|3|6|

The sum of weighted line indicators is 6*1 + 60*1_0; the total weight is 162. Therefore sum w_L s_L=162-6*15-60 f(0)=72-60 f(0). Translating this calculation to every point proves f(x)<=1. At the positive origin f(0)=1 and the weighted slack budget is exactly 12.

Write B for the 85 selected line rows, the origin row, and the all-ones row. In the orbit order above, with lines sorted lexicographically by their point identifiers within each orbit, let y=(1,...,1,1,15). The integer array must solve B f=y-(s,0,0).

## 2. Exhaustive modular slack classification

Compute left nullspace bases of B over F_2, F_3, F_5 by ordinary modular row elimination (track elementary row operations). The nullities are 4,3,12. If K is the stacked nullspace array with its last two columns removed and t the stacked full-basis product with y, then K s=t in the direct product of the three prime fields.

Represent a slack vector by the sorted multiset of selected line indices, each repeated s_L times. Every weight multiset of total 12 with weights in {1,2,3,6} has a submultiset of total 6; the replay checks all possible four weight counts exhaustively. Enumerate every cost-six nondecreasing multiset and its syndrome by recursion. There are exactly 29,393,507 partials. Pair two partials when their syndromes sum to t; take all pairs, including repeated elements and equal halves. Sorting full multisets and deduplicating gives 10,694 necessary profiles (1,218,428 unordered matching pairs before deduplication). Thus no slack vector can be lost by this split.

The C++ packs the four mod-2 entries into low bits, the three mod-3 entries in three-bit lanes, and the twelve mod-5 entries in four-bit lanes. Addition in the binary fields is XOR. In the other lanes, ordinary addition has no inter-lane carry (maximum 4 or 8), and overflow reduction is exact: the high bit of s+1 detects s>=3 in a three-bit lane, and that of s+3 detects s>=5 in a four-bit lane. Subtract 3 or 5 only in those lanes. Negation acts separately on each lane. The code tests all pairs of input syndrome columns; Python also checks every surviving profile directly against all original modular equations. The full packed key is injective, not a random hash.

The group of signed coordinate permutations and common nonzero scalars fixes the origin and preserves all constraints. Compute all its images of each surviving profile, verifying orbit membership, and retain the lexicographically first remaining representative. This partitions the 10,694 profiles into exactly 188 orbits. Sizes: 1 of size 4, 1 of size 6, 3 of size 12, 7 of size 16, 17 of size 24, 107 of size 48, 52 of size 96.

## 3. Exact leaf certificates

For each representative fix Bf=y-(s,0,0), and impose C f<=1, where C consists of all 325 queen-line indicators and all 125 point indicators (the latter are justified in Section 1). Let M be C stacked with B, and b be their combined right-hand sides.

For 163 representatives a signed integer multiplier vector u with u>=0 on the C rows has u^T M=0 and u^T b<0. Hence no real f exists. For the other 25 representatives two such multiplier vectors give -d_l f(j)<=l and d_u f(j)<=u, with d_l,d_u positive integers, for the same point coordinate j. The exact integer test ceil(-l/d_l)>floor(u/d_u) proves no integral f exists. These are the only leaf types. The local discovery run reconstructed all multipliers as rational numbers, scaled to integers, and checked their row identities and exact contradictions, with no numerical feasibility assertion accepted as proof. Denominators in that run ranged from 4 to 109550 and the smallest strictly positive negated Farkas right side was 2.

The replay uses SciPy/HiGHS solely to discover rational duals (phase-I LP for Farkas leaves, min/max coordinate LPs for interval leaves). The final verifier uses Python integers for the complete matrix identity and sign checks, not solver tolerances. It fails unless every enumerated orbit is discharged. The certificate file produced on any successful run can subsequently be checked without importing SciPy.

## 4. Reproduction

Run in the sims directory:

    python capacity-one-ten-agent13.py --certificates capacity-one-ten.json
    python capacity-one-ten-agent13.py --replay capacity-one-ten.json

Requires Python 3, NumPy, GNU C++17 and SciPy for the first command. The first run uses roughly half a GiB for the sorted partial records. The second regenerates the same exact finite modular census and verifies the stored integer multipliers without using a numerical LP solver. The [C++ census](../sims/capacity-one-ten-agent13.cpp) and [Python generator/checker](../sims/capacity-one-ten-agent13.py) are independent of the earlier deficit-nine multiplier file. On the local discovery run the enumerator reported PARTIALS 29393507, PAIRS 1218428 SOLUTIONS 10694; all 188 orbit representatives were resolved, with 163 Farkas and 25 integer interval certificates.

## Scope

The full-size criterion is prior external work, and the exact sub-full extremal problem remains open as stated in Section 4 of [Halberstam–Lee–Schildkraut](https://arxiv.org/abs/2611.14754v1). This theorem extends the existing repo's signed-capacity route; the only claimed increment is exclusion of deficit ten in the capacity-one residue on F_5. It does not show that deficit eleven is attainable, does not improve the prime-square n=25 or n=49 intervals, and does not resolve a conjectural linear-in-n deficit. Independent review, a solver-independent archived certificate, and scoped external priority remain to be obtained.
