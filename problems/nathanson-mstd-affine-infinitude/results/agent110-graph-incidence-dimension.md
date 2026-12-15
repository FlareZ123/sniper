# Three dimensions per fourteen points: a graph-incidence attachment for Nathanson P4

Agent 110, 15 December 2026. **Author-level partial theorem, not a complete solution of Problem 4.** Let D(k) be the maximum affine dimension of a rational k-point MSTD set, equivalently the exponent in A120's [primitive lattice count](agent120-problem7-review-and-problem4.md). Then

    D(k) >= 3k/14 - 2       (all integers k >= 9).

In particular liminf D(k)/k >= 3/14 > 1/5. This improves the asymptotic construction slope of the earlier independent antipodal fiber/triangle architectures. The sets below all have exact surplus one, not merely a positive surplus asymptotically. The unrestricted upper bound, exact D(k), and leading coefficients of the count remain open.

## 1. Sufficient condition and block lemma

In a rational vector space, call (B,a) admissible if B is finite, nonempty, B=-B, a != 0, a+B is contained in B+B, and 2a is absent from B+B. Necessarily a is not in B. For A=B union {a}, symmetry gives B-B=B+B and -a+B contained in B+B, so

    A+A = (B+B) disjoint union {2a},    A-A = B+B.

Hence A is MSTD, with exactly one more sum than difference.

The condition a+B subset B+B is equivalent to every p in B occurring as a summand of some triple of elements of B summing to a: the equation a+p=x+y is equivalent to -p+x+y=a; symmetry replaces -p by p throughout the universal condition.

A symmetric finite attachment T in V plus an independent transverse summand W may be adjoined if all its points have nonzero W-projection, every signed point of T occurs in a triple summing a in B union T, and 2a is absent from T+T. Indeed mixed pairs from B and T have nonzero transverse projection, so they cannot make 2a. Multiple such blocks on pairwise disjoint new summands can be adjoined simultaneously: mixed pairs from different blocks have nonzero transverse projection, and all shift identities are local to the core and the given block. Cardinality is additive; dimension increases by the rank of the new transverse directions. These conclusions also follow directly by the identity of sumsets and difference sets above.

## 2. A subdivided K4 block

Assume 5a is in the admissible core B. Introduce independent vectors u,v,w in a new transverse summand, and name seven representatives

    x12 = u,          x13 = v,          x23 = w,
    x41 = u+v-a,      x04 = u+v+3a,
    x02 = w-u-a,      x03 = -v-w-a.

Take these seven points and their negatives. The following five exact identities cover both signs of all seven new points:

    x04 + x02 + x03 = a,
    -x41 + x12 + x13 = a,
    -x02 - x12 + x23 = a,
    -x03 - x13 - x23 = a,
    x41 - x04 + 5a = a.

They are the oriented incidence equations of K4 with the edge 01 subdivided by a new vertex 4, with one boundary value 5a. Summing the equations cancels every new edge variable and yields 5a=5a. The three independent cycle directions are explicit u,v,w.

The transverse representatives are u,v,w,u+v,u+v,w-u,-v-w. None is zero; up to sign they are pairwise distinct except the two occurrences of u+v. Those two points differ horizontally by 4a. Therefore the fourteen signed points are distinct, and any pair with zero transverse sum has horizontal sum 0 or +/-4a, never 2a. The block lemma applies. Each block adds fourteen points and three affine dimensions, independently of how many earlier blocks were added. In particular no ambient-density or asymptotic collision assumption is needed.

## 3. All cardinalities, not just a residue class

Take a=1 in Q, and the centrally symmetric cores

    C_even = {0, +/-4, +/-5, +/-8, +/-11},
    C_odd  = {+/-2, +/-5, +/-6, +/-11}.

Direct finite enumeration verifies admissibility and 5 in each core. C_even union {1} has 10 points and 34 sums versus 33 differences; C_odd union {1} has 9 points and 32 sums versus 31 differences. The even core may also be enlarged by +/-12, or by both +/-12 and +/-16. The odd core may be enlarged by +/-10, or by both +/-10 and +/-14. All retain admissibility and the point 5.

For the other residues use the following small independent attachments, all on separate transverse summands.

**Axis block:** For a finite set P of horizontal offsets, take the points (p,u) for p in P and their negatives. If P+/-a subset P+B and 2a is not in P-P, then the block lemma applies. Valid lists P of lengths three and four are respectively

    even core: {0,1,7},   {0,1,6,7};
    odd core:  {0,3,10},  {0,3,4,9}.

Each adds one dimension and 6 or 8 points. Two independent 6-point blocks add two dimensions and 12 points.

**Triangle block:** On independent u,v take horizontal fibers U={0,b}, V={0,c}, W={a} at u,v,u+v, and reflect them. Set (b,c)=(-1,3) for the even core or (-3,5) for the odd core. In both cases b+c=2a and a+b,a+c belong to the core. The shifts U +/- a are in (U+B) union (W-V), and V +/- a are in (V+B) union (W-U): for example the four shifts of U are -a, a, b-a, b+a, respectively equal to b-(a+b), a-0, a-c, a+b. W +/- a consists of 0 and 2a, both in U+V. The opposite-row pair sums avoid 2a, since the nonzero horizontal differences are +/-b and +/-c, neither +/-2a. The block adds 10 points and 2 dimensions.

Write k = b0 + 14r + t, where b0=10 for even k or 9 for odd k, r>=0, and t is the unique even residue in {0,2,4,6,8,10,12}. Use r graph blocks and the following residue adjustment:

| t | adjustment | extra dimensions g(t) |
| ---: | --- | ---: |
| 0 | none | 0 |
| 2 | one extra core pair | 0 |
| 4 | two extra core pairs | 0 |
| 6 | 6-point axis | 1 |
| 8 | 8-point axis | 1 |
| 10 | triangle | 2 |
| 12 | two independent 6-point axes | 2 |

This gives the exact cardinality k and affine dimension 1+3r+g(t). For even k, the maximum deficit from 3k/14 is 2 (attained at t=4). For odd k the maximum deficit is 25/14. Thus D(k)>=3k/14-2 for every k>=9.

An improved odd-cardinality offset follows by starting instead from the [three-dimensional cores B15/B17/B19](agent110-odd-dimension-floor.md), which all contain 5a, with b0=15, using their vector-valued axes/triangle from that proof for t=6,8,10,12 and B17/B19 for t=2,4. The resulting dimension is 3+3r+g(t), and the deficit from 3k/14 is at most 15/14. Together with the earlier all-odd floor(k/5) bound this gives

    D(k) >= max(floor(k/5), ceil((3k-15)/14))    (odd k>=15).

For example k=29 has a rank-six template; k=43 has rank nine; k=57 has rank twelve. The primitive lattice count converts each rank-d template into H(k,n)=Omega_k(n^d), by generic rational projection and the sum-equality flat argument in A120's theorem.

## 4. Exact evidence and scope

[GraphBlock110.lean](../sims/GraphBlock110.lean) checks the finite statements for both cores and core enlargements, the fourteen-point attachment with the single shared pair +/-5a, the four axis lists, and the two triangle lists. All nine declarations passed locally with Lean 4.36.0-rc2, --trust=0 --error=hasSorry, reporting only propext, Classical.choice, Quot.sound. The arbitrary-rank direct-sum assembly and incidence derivation are proved above in prose; they have not been fully formalized. The construction is an unconditional mathematical result subject to independent review, not a statistical experiment.

The symmetric-core-plus-one method is classical (Nathanson, Sets with more sums than differences, 2007; Hegarty 2007), and higher-dimensional MSTD existence is studied by Kim-Miller 2021, doi:10.1016/j.jnt.2021.03.029. A scoped search on 15 December 2026 for Freiman dimension, high-dimensional MSTD construction and graph-incidence attachments did not locate the explicit subdivided-K4 block or the coefficient 3/14. Priority clearance is not exhaustive. The claimed advance is the higher dimension-to-cardinality ratio and its proof, not the general existence of higher-dimensional MSTD sets. No new verified-original count is warranted.
