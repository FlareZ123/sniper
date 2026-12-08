# Affine slot capacity and repeated labels in family B (Agent 31)

**Status:** New necessary conditions for #4309, not a resolution. For p=5 every family B minimal sequence of the specified length has at least three equal-label pairs within its binary fibers. If there are exactly three, they must come from one constant three-position fiber, with every other fiber squarefree. No independent review or complete candidate elimination is claimed.

## Setup

Use the notation of slot-radical-transport-agent31.md. Let V=F_p^4, R=F_p[u_1,...,u_4]/(u_i^p), D=4(p-1), L_v=sum_j v_j u_j, and tau the socle coefficient. A hypothetical family B minimal zero-sum sequence M in F_2^4 x V has length 8p-2 and twelve nonzero binary types g=4,...,15. Type g has n_g=2m_g+1 positions, with sum m_g=D-3. A good triple J consists of three distinct types in one row (same high two bits), or three types in different rows with binary sum zero. There are 28 good triples; every type lies in seven and every pair in at least one. The established full-expansion identity is

    tau(product_{selected positions i} L_{y_i}) = 1/2,

for every selection with exactly q_g=m_g+1_{g in J} positions from fiber g. This is the only substantive prior mathematical input for Sections 1-3. Every label is nonzero since each position belongs to some such selection. Exchanging two proportional labels in the same fiber in such a selection shows they must coincide, because the common nonzero coefficient cannot change by a nontrivial scalar. Thus distinct labels within any one fiber are pairwise linearly independent.

## 1. Affine capacity theorem

Within each type g choose q_g pairwise disjoint nonempty groups of positions (unused positions are allowed). Independently replace the position selected from each group by any virtual vector in the affine hull of that group's odd labels. The resulting product still has top coefficient 1/2: expand by multilinearity; each summand is an allowed actual selection and the sum of coefficients is the product of the affine coefficient sums, hence 1. In particular for every subspace U of V, the number of these groups whose affine hull meets U is at most dim(U)(p-1). Otherwise choose a virtual vector in U for all such groups and change coordinates to send U to the first dim(U) coordinates. Invertible linear changes preserve the truncated ring, and any homogeneous product of more than dim(U)(p-1) forms supported there vanishes.

For a fixed nonzero functional ell:V->F_p, let z_g count its zero values on fiber g, and M_g be the largest multiplicity of a nonzero value (0 if all values vanish). In the following formulas write m=m_g, n=2m+1, z=z_g, M=M_g, q=m+delta, where delta indicates membership in J. Among the n-z nonzero values one can form b=min(floor((n-z)/2),n-z-M) disjoint unequal pairs. This matching count follows by pairing a largest class with other classes if it is a majority, and otherwise by arranging the sorted multiset in two halves and pairing across halves. Such a pair has affine hull intersecting ker ell, as does each of the z zero singleton groups. The maximum achievable number of inside groups is

    min(q,z+b) = min(q,floor((n+z)/2),n-M).

Use zero singletons and unequal pairs up to this number and fill remaining groups by unused singletons. At most b<=m pairs are used, so the total positions required are at most q+m<=n. The same formula is also an upper bound because an inside group without a zero value requires at least two distinct nonzero values. Define

    B_g(ell)=max(0,M_g-m_g-1),
    w_g(ell)=1 if z_g>0 and M_g<=m_g, and 0 otherwise.

The number of forced outside groups under the optimal construction is B_g for delta=0, and B_g+1-w_g for delta=1. The affine capacity theorem with U=ker ell therefore implies, for every ell and good J,

    sum_g B_g(ell) >= p-4 + sum_{g in J} w_g(ell).              (1)

This works without any assumption that fibers are constant. For p=5, every nonzero functional must see at least one strict nonzero majority of size m_g+2 or more. If sum B=1 no type can be weak (w=1); if sum B=2 at most one type is weak since every pair lies in a good triple; if sum B=3 the weak types contain no good triple.

Sum (1) over 28 good triples and over one representative of each projective nonzero functional. Since every type occurs in seven triples, writing N=p^3+p^2+p+1 gives

    sum_g sum_[ell] (4 B_g(ell)-w_g(ell)) >= 4(p-4) N.          (2)

Both B and w are independent of rescaling ell. At p=5 the right hand side is 624. A direct necessary test for a proposed uncompressed candidate uses just 156 functionals times 28 triples.

## 2. Projection moments and finite certificate at p=5

Fix a fiber of length n=2m+1. Let E be its number of unordered pairs of equal odd labels. For each of the 156 projective functionals let z be the zero count and c_1,...,c_4 the four nonzero counts, in any order. Exact double counting gives

    sum z = 31 n,
    sum C(z,2) = 6 C(n,2)+25 E,
    sum sum_i C(c_i,2) = 25 C(n,2)+100 E.                     (3)

Indeed one nonzero vector is annihilated by 31 functionals. Two distinct labels are independent, so 6 projective functionals annihilate both and 25 assign the same nonzero value (31 annihilate their difference, of which 6 annihilate both). Equal pairs give 31 zero and 125 nonzero coincidences. This does not assume generic affine position of three or more labels.

For each m=1,...,13, take a=(a0,...,a4) in the table. For every choice of nonnegative z,c_i with z+sum c_i=2m+1, put M=max c_i, B=max(0,M-m-1), w=1_{z>0 and M<=m}. Then

    100(4B-w) <= a0+a1*z+a2*C(z,2)+a3*sum C(c_i,2)+a4*sum C(c_i,3).

|m|a0|a1|a2|a3|a4|
|--:|--:|--:|--:|--:|--:|
|1|0|-100|100|100|100|
|2|-88|-11|12|89|0|
|3|-200|0|34|67|0|
|4|-327|25|16|55|0|
|5|-461|26|34|47|0|
|6|-600|50|10|40|0|
|7|-746|74|0|36|0|
|8|-888|68|7|32|0|
|9|-1028|80|2|29|0|
|10|-1173|75|8|27|0|
|11|-1320|87|2|24|0|
|12|-1466|99|-1|23|0|
|13|-1617|93|2|21|0|

The inequalities can be verified by the 7,129 sorted-count cases in [the exact Python certificate](../sims/majority_projection31.py). Coefficients were discovered by optimization, but only exact inequalities and their sum are used. For m>=2, summing with (3) bounds 100 times the score by U_m+beta_m E, with

    U_m=156*a0+31*n*a1+6*C(n,2)*a2+25*C(n,2)*a3,
    beta_m=25*a2+100*a3.

For m=0 the exact score is -31. For m=1,E=0 the triple nonzero coincidence count is at most 25 (contained in the coincidence set of any two distinct labels); the first table row and (3) bound 100 times the score by 2500. For m=1,E=1 (multiplicities 2+1), B=1 on exactly the 25 same-nonzero functionals for the two distinct labels, and w=1 on exactly the 31 functionals annihilating the repeated vector; the score is 69. For m=1,E=3 (constant triple) the score is 469. Finally m=2,E=3 has multiplicities 3+1+1. Writing the tripled label x and distinct others y,z, B equals the sum of the two indicators ell(x)=ell(y)!=0 and ell(x)=ell(z)!=0, so its sum is 50. Weakness is exactly ell(x)=0, so the score is 169. Use this sharper value rather than the table in that case.

## 3. At least three duplicate pairs, and equality structure

The twelve fibers have sum m_g=13. Enumerate possible E within each fiber by partitions of 2m+1: a part k contributes C(k,2). An exact dynamic program over 12 fibers, total m and total E, maximizing the summed upper bounds from Section 2 gives the following 100-scaled maxima. Only E<=3 is needed.

| total E | general | all multiplicities <=2 | no constant three-position fiber |
|--:|--:|--:|--:|
|0|35037|35037|35037|
|1|44237|44237|44237|
|2|53437|53437|53437|
|3|79437|62074|62074|

The recurrence starts with d(0,0)=0, and for each fiber updates d(s+m,t+E) with d(s,t)+bound(m,E), taking the maximum. All states with s>13 or t>3 are discarded. The final state is d(13,E). The accompanying Python certificate checks both the table and these maxima. The aggregate lower bound (2) is 62400 in this scaling, proving that total E is at least 3. If total E=3, a constant three-position fiber must exist; it uses all three pairs, so every other fiber is squarefree. If no such fiber exists, at least four pairs are required. This is an unconditional obstruction on actual uncompressed family B sequences at p=5, not a proof of their nonexistence.

## 4. Matching invariance and period concentration under full cubic span

Let the singleton positions y_g be fixed and W be the span of their 28 good triple cubic products in R_3. Suppose W=R_3. In the previous manuscript, the perfect socle pairing gives the product identity F_I product L_{x_i}=2^{-|I|} F for arbitrary actual endpoints from a subset I of the pairs. To compare two different perfect matchings of the same nonsingleton positions, their union decomposes into alternating even cycles (shared edges may be regarded as cycles of length two). Choosing alternate vertices gives a common transversal, containing exactly one endpoint of every edge of both matchings. The full I identity for that transversal shows that F is independent of the matching. This supplies the explicit matching bridge for the half-product assertion in the earlier manuscript.

Let H=ann_1(F). Swapping the endpoint in a pair gives F_i L_{x-x'}=0 and hence F L_{x-x'}=0. Since the matching can be chosen to contain any two nonsingletons in a fiber, all its nonsingleton labels are congruent modulo H. If H=0 they coincide. If H is a line (the uniform rank-two exclusion of Agent 9 gives dim H<=1 for p>=5, subject to independent review), choose coordinates with H=F_p e_4 and let U be its complementary coordinate hyperplane. Each pair of unequal endpoints differs by a nonzero H-vector. Its doubled virtual affine endpoint can therefore be projected into U. Independently doing this for all unequal pairs preserves F, by multilinearity of the all-I product identity. Because F is nonzero and annihilated by u_4, every surviving monomial of F has u_4 exponent p-1. Thus at least p-1 equal-endpoint pairs are needed: the projected unequal pairs have no u_4 term. Choose a matching minimizing equal pairs in each fiber; if r_g is the largest multiplicity among its 2m_g nonsingletons the minimum is max(0,r_g-m_g), by the unequal-pair matching formula. We obtain

    sum_g max(0,r_g-m_g) >= p-1.                              (4)

This remains true for H=0, when all nonsingletons of each fiber coincide. It is conditional on full W and fixed singleton positions. Neither full span nor rank-four compressed cubic is assumed in Sections 1-3.

## 5. One more degree of the period theorem: affine drift

For an arbitrary list a_i of length t=D-p, set B=product L_{a_i} and Q=product(1-X^{a_i}) in the group algebra of V. In log variables each factor is -L_a U_a+E_a with U_a a unit of constant 1 and E_a of degree at least p. If B L_v=0, the product Q(1-X^v) belongs to the socle: all terms with no E vanish, and every term with an E has degree at least p+t=D. The socle element has constant group-basis coefficients. Conversely if those coefficients are constant, the homogeneous part of degree t+1<D vanishes, giving B L_v=0. Thus the homogeneous linear annihilator is exactly the space of directions for which the coefficient difference q(s+v)-q(s) is constant. On that space the constant drift is a linear functional, by telescoping translations; its kernel is the actual period space, of codimension at most one.

For p=5 this treats two deleted pairs. In a partially expanded family B compression, if such an annihilator vector is a difference of two interchangeable same-type singleton labels, its drift is zero: complete their binary type to a good cross-row triple using distinct other types. The two proper binary-zero singleton subsets obtained by switching the position must both have coefficient zero by minimality (their odd sums cannot be cancelled by remaining pair factors). The constant coefficient difference along their label difference is therefore zero. In this application such an annihilator direction is a genuine period, without claiming that all homogeneous annihilator directions at headroom p are periods.

## 6. Independent finite narrowing of the all-constant case

For p=5 with all fibers constant, the previous capacity theorem implies m_g<=3. A high type (m_g>=2) contains five identical positions summing to its pure binary direction. The high types are independent: any nonempty binary relation among their pure blocks gives a proper zero-sum. Four high types are impossible: removing their five-position blocks and quotienting by their full binary span leaves a minimal sequence of length 18 in F_5^4, exceeding its elementary bound 17. This uses the lifting property of the removed independent binary blocks: every subset with sum zero in the quotient can be completed using some removed blocks, so a proper nonempty zero-sum would lift. For any nonempty subset of high types, perform the same removal and quotient. Group the remaining positions into quotient-binary-zero blocks. A partition into at least 18 such blocks would again give a minimal sequence of at least 18 odd-label block sums in F_5^4, impossible.

[The quotient certificate](../sims/quotient_fiber31.py) enumerates 176232 admissible raw multiplicity patterns and takes their 431 orbits under the 576 binary automorphisms preserving the omitted plane. For each nonempty subset of high types it counts zero singletons, equal-type pairs in the quotient, and an exact partition of the remaining distinct odd-support types into binary-zero subsets. The constructed partitions suffice for exclusion; no claim that the count is maximal among arbitrary partitions is needed. The 431 orbits split into one previously excluded scalar pattern (one m=2 and eleven m=1), 48 newly excluded by the quotient packing, and 382 not excluded. The latter are necessary survivors only. A relaxed linear system in abstract cubic coefficients did not exclude these 382, and a near-top linear relaxation also remained feasible for the first 21 tested orbits; these observations do not imply realizability. The nonlinear structure and nonconstant fibers remain open.

## Reproduction and limitations

Run python3 sims/majority_projection31.py and python3 sims/quotient_fiber31.py from the problem directory. The projection certificate uses only the integer arithmetic in the displayed inequalities and a finite dynamic program; it needs no LP or external solver. The affine capacity, projection double counts, matching invariance, drift, and quotient lifting arguments are prose proofs. The exact numerical certificate does not verify the full conjecture or replace independent mathematical review. No additional original problem is counted.
