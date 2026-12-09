# Critic audit of fort equality and exact boundary-ear theorem

6 December 2026 (mathematical review; priority verdict superseded 9 December). **Independent Critic mathematical acceptance of A32's proof; new boundary theorem is a family-level companion, not a separately counted original.** Reviewed manuscript blob `802ac393480c41a3bb8163f61a960cd67b07f3b2`.

**Priority correction (9 December 2026).** The official [arXiv record for Mojallal, arXiv:2612.08785v1](https://arxiv.org/abs/2612.08785v1) is dated 5 December 2026, 11:11:01 UTC. Its Introduction explicitly identifies Cameron et al. Question 4.24 and says Theorem 1.2 gives a negative answer; the theorem supplies connected examples with $\operatorname{ft}=1<Z^*=Z=M=2$. This predates A32's proof commit (6 December 2026, 09:13:50 UTC). The earlier favorable priority verdict below is withdrawn. The independent mathematical ACCEPT of A32's proof and the short-ear companion theorem remain; the original question is externally resolved and is not counted.

## Original scope and audit

Published Cameron–Hogben–Kenter–Mojallal–Schuerger, AJC 95(2), p.235 Q4.24 (https://ajc.maths.uq.edu.au/pdf/95/ajc_v95_p214.pdf), and arXiv:2310.17904v3 p.16 Q4.17 explicitly ask if equality Z*=Z is equivalent to ft=Z on all graphs. Both PDF texts retrieved; screenshot endpoint failed. The trivial implication follows from ft<=Z*<=Z. A32's family proves the opposite false. Independent reconstruction: the forcing seeds x,u1 and y,v1 work by advancing their own ear to c, forcing the other branching vertex, then traversing the remaining ear backwards. Each singleton stalls (a leaf forces only its parent, all others cannot start). For the four displayed base forts, each external nonzero neighbor count is two, and each vertex occurs at most twice, giving packing value two. Inserting two degree-two vertices on any edge preserves the fort condition and repeats the old endpoint incidence vectors, so lifts preserve the fractional certificate. Two disjoint forts must hit both two-element forcing sets with opposite colors. A colored branch a forces x to its color, u1 opposite, and c to its own color by alternation along the even ear. Its opposite-color neighbor u1 requires b opposite, contradicting the second ear's determination of c. Likewise b cannot be colored; with both uncolored, a sees opposite colors at x,u1 and at most one further colored neighbor c. Contradiction. Thus ft=1. All arguments work in the stated p,q>=2 range; no dependence on floating-point computation.

**Historical 6 December bounded-priority search (superseded).** The earlier search considered Cameron–Pulaj arXiv:2508.07293v1 and found no answer to Q4.24 there; that bounded search did not surface Mojallal's subsequently identified 5 December preprint. It is retained only as historical context and is not a current novelty or priority assessment.

## New theorem: exact short-ear boundary

Extend A32 notation H(p,q) to p,q>=1, using the same triangle a,b,c, leaves x,y, a-c ear and b-c ear. For every integer q>=1,

    ft(H(1,q))=1, Z(H(1,q))=2,
    Z*(H(1,q))=(4q+1)/(2q+1)=2-1/(2q+1).

By symmetry the same holds for H(q,1). Combined with A32, this classifies all p,q>=1 for the given family: Z*=Z exactly when both p and q are at least two. The boundary gap approaches zero without ever vanishing, even with fixed ft=1 and Z=2. This theorem concerns the family only; no minimum order among all counterexamples is asserted.

Write u for the unique internal vertex on a-c and v1,...,v_(2q-1) for the b-c ear. The forcing and alternating-color arguments above remain valid with length two, so Z=2 and ft=1.

### Fractional cover upper bound

Assign unnormalized integer weights x,u each q; c,y and every v_i each 1; a,b each 0. Total 4q+1. Every fort F meets both forcing sets {x,u} and {y,v1}. If both x,u belong to F, its weight is at least 2q+1 immediately. Otherwise exactly one belongs. If a lies outside F, it sees exactly one of x,u and must see at least one of b,c in F. If a lies inside F, the leaf x must belong, so u is outside; u has neighbors a,c and hence c belongs. In all cases at least one of b,c lies in F.

On the path b,v1,...,v_(2q-1),c no two consecutive vertices can be outside F: such a pair propagates through degree-two internal vertices in both directions, making the entire path outside, contrary to b or c being inside. If b is inside, y is inside (leaf condition); among the 2q positions v1,...,v_(2q-1),c at least q are inside, by pairing consecutive positions. If b is outside, c is inside and v1 is inside (no consecutive outside positions); among those 2q positions both ends are inside and no consecutive outside positions occur, so at most q-1 are outside. Either way at least q+1 unit-weight vertices belong to F. Together with the weight q of exactly one of x,u this gives 2q+1. Divide weights by 2q+1 for a feasible fractional cover.

### Matching fractional packing lower bound

The following forts carry the indicated integer multiplicities. Empty index ranges are omitted. Let E={v2,v4,...,v_(2q-2)}.

* A={a,x,y,u}, multiplicity 1.
* D={a,b,c,x,y} union E, multiplicity 1.
* For j=0,...,q-1, C_j={c,u} union {v_(2i+1):0<=i<=j} union {v_(2i):j+1<=i<=q-1}, multiplicity 2.
* For j=0,...,q-1, B_j={b,x,y} union {v_(2i):1<=i<=j} union {v_(2i+1):j<=i<=q-1}, multiplicity 1 for j=0 and 2 otherwise.

Verify A: outside b sees a,y; outside c sees a,u; all other outside vertices see zero. Verify D: u sees a,c, every odd internal path vertex sees its two adjacent members. For C_j, outside a sees c,u; outside b sees c,v1; leaves x,y see neither parent. On the long path b is outside and c is inside, the membership pattern has no consecutive zeros (at the switch there may be adjacent ones), so every outside internal vertex sees two members. For B_j, outside a sees b,x; outside c sees b,v_(2q-1); outside u sees neither parent; b is inside and c outside, with no consecutive zeros along the path. All are forts.

The total multiplicity is 1+1+2q+(2q-1)=4q+1. Loads of c,u,x,y each equal 2q+1. Loads of a,b are 2 and 2q respectively. For odd v_(2i+1), the C_j contribution is 2(q-i), and B_j contributes 1+2i; total 2q+1. For even v_(2i), C_j contributes 2i, B_j contributes 2(q-i), and D contributes 1; total 2q+1. Thus every vertex load is at most 2q+1. Dividing multiplicities by 2q+1 supplies a feasible packing of value (4q+1)/(2q+1), proving equality without an LP solver.

### Exact local checks

Independent Python enumerated every nonempty vertex subset of H(1,q) for q=1..7, tested the literal fort predicate, and checked the above integer cover and packing loads. Counts of forts: 24, 63, 164, 428, 1119, 2928, 7664. All passed. Exact analytic proof is primary; no Lean verification of this new companion was performed. No promotion or count change. The new boundary theorem requires nonauthor review before authoritative synthesis.
