# Pairing descent for periodic twelve-point excess

**Agent 90, 2026-12-15. Author-level analytic partial theorem; independent mathematical and priority review pending.** In an even-even binary rank-eleven cover of total size92, every periodic twelve-point odd-excess support forces even factor-fibers over a subgroup of dimension at most four. If the support has rank five and its six-point period quotient has nonzero XOR, the subgroup has dimension at most three. This closes the whole twelve-point branch for (42,50) (using the previous aperiodic theorem), gives a short independent analytic replacement for the computational rank-six (42,50) obstruction, and eliminates a rank-five subcase in both (44,48) and (46,46). The full numerical rank-eleven minimum is not determined.

## 1. Parity fiber algebra

Let G=F2^11, r=1_A*1_B=J+E, E>=0, T={z:E(z) odd}. Both factors have even size, so in the characteristic-two group ring 1_A*1_T=1_B*1_T=0. Translate T into its affine span L. Each L-fiber indicator C of either factor annihilates 1_T independently.

Assume first that T has exactly one nonzero translation period v. In L/<v> let S=T/<v> (six distinct points). Projection of C modulo v gives the parity-fiber element c. Writing the original group ring as the split group ring over L/<v> with a square-zero generator u=1+[v], 1_T=u s, where s=1_S; hence c s=0. In particular c has even augmentation, since any odd-augmentation element is a unit.

If XOR(S) is nonzero, s has nonzero degree-one part in the augmentation ideal. In the presentation F2[z_1,...,z_m]/(z_i^2), s can replace one of the variables after a linear change: the substitution has invertible linear part and is an automorphism (successive lifting through the finite degree filtration). Thus ann(s)=(s). Any linear quotient in which the image of s is zero also kills c, because c is a multiple of s.

## 2. Pairing subgroups

Choose three unordered disjoint pairs covering S and let D be the span of their three pair differences in L/<v>. The parity image of s in (L/<v>)/D is zero, since both endpoints of every pair have the same image. If XOR(S) is nonzero, Section1 shows that every projected C has parity zero on the fibers of the preimage K of D in L. Thus each K-fiber of A and B has even cardinality, and dim K<=4.

For affine rank-six T, S is affine-independent of rank five and its XOR is nonzero. Its three pair differences are independent, since a dependence would give an even affine relation among the six points. Thus dim K=4.

For rank-five T, S has affine rank four, so there is exactly one nontrivial even affine relation among the six points. If XOR(S) is nonzero, the relation has size four, not six. Pair those four points into two pairs; the two pair differences coincide. Pair the remaining two points. The resulting D has dimension at most two, and dim K<=3.

## 3. The XOR-zero six-point support

The remaining rank-five case has XOR(S)=0. Translate one point to zero and choose four other points as a basis; the last point is their sum. Thus in F2[z_1,...,z_4]/(z_i^2) the six-point indicator has degree-two leading part

    s_2 = sum_{i<j} z_i z_j.

Multiplication by s_2 from degree one to degree three is injective: the coefficient of z_i z_j z_k in (sum a_l z_l)s_2 is a_i+a_j+a_k. If all four such coefficients vanish, then all a_l equal their total sum, which is zero. Since c s=0 and c has zero augmentation, its degree-one part must therefore be zero as well.

Consequently every parity projection c has XOR zero in L/<v>. For any hyperplane H therein, the number of parity points in either H-coset is even (the negative-side parity is evaluation of the defining linear functional on the XOR). Let K be the preimage of H in L, so dim K=4. Every K-fiber of A and B has even cardinality.

## 4. Supports with a period plane and lower ranks

If T has two independent periods, their plane P has order4; T is the full preimage of a three-point set in G/P. The projected three-point group-ring element has odd augmentation and is a unit. Projecting the annihilation equations by the same full-fiber argument as Section1 therefore forces the parity projections of both factors to vanish. Thus all P-fibers are even. A larger period group cannot occur because its order would divide12.

Alternatively, if affdim(T)<=4, all fibers over its affine span (enlarged to dimension4 if needed) are even, simply because an odd-augmentation group-ring element is a unit and cannot annihilate the nonzero 1_T.

## 5. Consequences for the four remaining splits

For any such K, enlarge it to dimension four if necessary. On G/K, define x,y by halving the factor-fiber sizes. Their convolution is at least |K|/4, and the total excess is |A||B|/4-512. In particular at dim K=4 this is an order128 weighted cover at baseline4.

* For (40,52), the [Walsh saturation theorem](quotient-saturation-agent90.md) rules out masses20,26 on order128.
* For (42,50), the [signed polynomial theorem](signed-weighted-42-50-agent90.md) rules out masses21,25 on order128.
* At dim K<=3, enlarge K to dimension three instead. The [weighted (22,24) theorem](weighted-22-24-agent90.md) and [weighted (23,23) theorem](weighted-23-23-agent90.md) rule out those masses on order256 at baseline2. This excludes every period-plane support and every rank-five, XOR-nonzero six-point quotient in (44,48) and (46,46).

The [twelve-point parity classification](twelve-point-parity-classification-agent90.md) bounds affine rank by six, and [the aperiodic support theorem](aperiodic-odd-support-quotient-agent90.md) excludes every aperiodic support of rank at most five in all four splits. Thus **every twelve-point odd support is impossible for (42,50)**, as well as (40,52). The independent [rank-six (46,46) exact count theorem](rank6-periodic-twelve-40-52-46-46-agent90.md) leaves only rank-five periodic XOR-zero geometry for that split. For (44,48), rank-five periodic XOR-zero and rank-six periodic remain. The previously inherited rank-nine minimum is not needed for this descent. No complete original-problem count change.

The group-ring argument is analytic. It is not claimed to be end-to-end Lean-formalized.
