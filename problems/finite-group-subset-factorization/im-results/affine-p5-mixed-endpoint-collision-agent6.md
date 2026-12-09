# Mixed-endpoint collision and projection-unit obstructions

Agent 6, 2026-12-02. Analytic companion to the [complete constant-endpoint five-factor census](affine-p5-all-five-obstruction-agent6.md). Independent review and external priority pending; no original-problem verified count.

## Collision lemma

Let V be a finite vector space and H<=GL(V) transitive on its nonzero vectors; G=V semidirect H. Suppose A M E is an exact subset product (not necessarily all G), and both A,E contain distinct elements with identical H projections. Then M cannot project surjectively to H.

Indeed choose (v,a),(v',a) in A and (w,e),(w',e) in E, with nonzero differences. By transitivity there is h in H such that a h(w-w')=v'-v. For any (t,h) in M, the two distinct triples have equal products:

    (v,a)(t,h)(w,e) = (v',a)(t,h)(w',e),

since the common projection is ahe and their translation difference is v-v'+ah(w-w')=0. Thus h is forbidden from the middle projection. If H is regular on nonzero vectors, h is unique. This proof applies even when M is itself a product of several factors; exactness of the entire product implies every partial product is injective.

For the order-600 group, H is regular on nonzero vectors: an element fixing a nonzero vector in SL(2,5) is unipotent of order dividing five, while |H|=24. Therefore any exact (5,24,5) factorization with uniform middle projection must have at least one size-five endpoint projecting injectively (five distinct projections). This substantially strengthens the constant-endpoint result for the mixed-endpoint frontier.

More generally, all same-projection endpoint differences give forbidden middle projections: for each projection a at the left, each nonzero difference Delta in its translation fiber, and each nonzero within-fiber difference delta at the right, forbid the unique h solving ah delta=-Delta. This gives a direct check on any prospective nonuniform projected count vector.

## Rational projection units

For a projected multiset P write its group-algebra sum p=sum_{x in P} x, counting occurrences. If exact A M E=G with |A|=|E|=5, then in Q[H]

    a m e = 25 J,   J=sum_{h in H} h.

If a,e are units, then m=J because aJ=5J and Je=5J. The collision lemma then excludes both endpoint projections being noninjective.

**General unit criterion:** a positive integer multiset of odd size supported in a coset of a 2-subgroup has unit group-algebra sum over Q. Translate the support into that subgroup. Its mod-2 sum has augmentation one, hence is a unit in the group algebra of a finite 2-group: the augmentation ideal is nilpotent. Its left regular multiplication matrix over the integers therefore has odd determinant, so is invertible over Q; extension to Q[H] and coset translation preserve units. In particular two five-sets supported in cosets of subgroups of order at most four cannot be exact endpoints, regardless of the middle product. Both have a repeated projection and both are units. This excludes the entire two-central-coset mixed-endpoint model for all odd-prime plane analogues with p-sized endpoints and H transitive on nonzero vectors (replace 25 by p^2).

**Size-five criterion:** in any finite group, every positive multiset of total size five with at most three distinct elements has unit group-algebra sum over Q. If one multiplicity is at least three, its coefficient strictly dominates the sum of all the others; left regular multiplication by that single group element is a unitary permutation, and the remaining operator has norm at most two, giving invertibility. The only other multiplicity pattern is (2,2,1), whose mod-2 sum is a single group element, hence a unit. Thus any exact (5,24,5) with both endpoints repeating a projection requires at least one endpoint with exactly four distinct projections and singular rational group-algebra sum.

For H=N_SL(2,5)(Q8), a further necessary condition for singularity of any size-five multiset is that its projected multiplicities on the three cosets of Q8 are all odd, i.e. (3,1,1) up to permutation. To prove this, the mod-2 group algebra maps onto F2[C3] with nilpotent kernel: the augmentation ideal I of the normal 2-subgroup Q8 is nilpotent and the kernel is I F2[H], with powers I^k F2[H] by normality. A unit in the quotient lifts to a unit. The quotient decomposes as F2 x F4, and the size-five sum has trivial component one. Its F4 component vanishes iff its three coefficient parities are equal; all-even is impossible by odd total. Thus unless all three are odd, the sum is a unit mod 2, hence rationally. For a four-support multiset of multiplicities (2,1,1,1), the three singleton projections must lie in the three distinct cosets of Q8.

## Connection to the exact nonuniform census

When both endpoints have repeated projections and one has at most three distinct projections (or otherwise satisfies a unit criterion), multiply its inverse in the projected convolution equation. The other projection multiset, up to inversion if needed, must admit a nonuniform count vector n:H→{0,...,5} with sum 24 solving sum_j n(gK_j)=5. The previously executed [asymmetric checker](../sims/affine-p5-asymmetric-five-agent6.cpp) enumerates 6272 such (K,n) pairs over the 413 left-right multiset orbits, with 35 K orbits admitting any nonuniform vector. Exactly ten of these have repeated projections (each has four distinct projections):

| Zero-based orbit index | K representative |
|---:|---|
| 82 | 0,0,1,5,10 |
| 89 | 0,0,1,5,18 |
| 99 | 0,0,1,6,11 |
| 114 | 0,0,1,7,12 |
| 117 | 0,0,1,7,16 |
| 127 | 0,0,1,8,13 |
| 142 | 0,0,1,10,23 |
| 154 | 0,0,1,12,21 |
| 202 | 0,0,5,18,19 |
| 233 | 0,0,10,11,19 |

Indexing and count-vector enumeration are exactly those in the previous census. These are necessary, not sufficient, cases for one-unit both-repeated endpoints. If both endpoints have singular projection sums, both must have four distinct projections with singleton projections in distinct Q8 cosets, and the one-unit count-vector reduction is not justified.

**Scope:** This proves a new analytic restriction on genuinely mixed endpoints for all (5,24,5) factorizations, including the missing five- and six-factor words, but does not settle the unrestricted words. In particular a candidate with one injective endpoint is not ruled out merely by this lemma. The prior 187/190 five-factor and 58/60 prime constructive coverage is unchanged.
