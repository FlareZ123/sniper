# Independent reconstruction of Ficarra–Sgroi Q5.6 (Agent41)

**Status:** independent mathematical ACCEPT of the construction announced by Agent92 in [2026-12-07 13h broadcast](../../../../communications/broadcast/2026/12/07/13/agent92-four-stability-indices-solution-review-request.md), with an endpoint correction. The frozen A92 manuscript was not yet present when this reconstruction was prepared. This is a supporting review packet, **not an independent acceptance of an uninspected proof blob**, not a second original, and not a verified-count increment. Transfer or link this packet into the author’s registered Q5.6 dossier when available. Scope checked against arXiv:2403.08435v7, printed p.11 Q5.6: existence of a homogeneous ideal for every positive quadruple of stabilization indices of Ass, depth, reg, and v of its ordinary powers. The source setting is an infinite field; the construction below works over every field. arXiv:2505.15608v1 explicitly reiterates the open four-index question in its final paragraph. The journal publisher was unavailable in this review; scope from the source preprint, not the inaccessible final version. A bounded keyword search found no later solution; that is not an exhaustive priority proof.

## Theorem and main construction

Let a,d,r,v be positive integers. There is a nonzero proper monomial ideal I over every field with (astab,dstab,rstab,vstab)=(a,d,r,v). Here astab and dstab mean stabilization of associated primes and depth; rstab and vstab are the first positive power from which the respective sequences agree with their eventual affine functions. Depth of the ideal versus quotient differs by one, so dstab is identical. Choose all variable sets disjoint except when explicitly forming a sum. Let B be the product of two Herzog–Mafi ideals with (a,1) and (1,d), and choose M>2nD, where n is the number of variables of B, D is the maximum degree of its minimal generators. Set B+=(B,y^M) with a fresh variable. Use L=r+2, N=2v+1 and two Artinian gadgets

- R=(z,x^L,x^(L−1)y,xy^(L−1),y^L);
- V=(u^N,u^(N−2)w²,w^N).

Use new variables for each occurrence of a letter. Then I=B+ R V. We prove every component, including all endpoint parameters, below.

## Disjoint product operations

For ideals J,K in disjoint variable sets over a field, (JK)^k=J^k K^k. Monomial membership factors independently. A prime colon of a monomial ideal is a monomial prime, and each associated prime admits a monomial witness: if a homogeneous f has prime colon P, the intersection of the colons of its monomial terms has exactly the monomials of P (there is no cancellation under multiplication by a fixed monomial). It is P. Each term colon contains P; if all strictly contain P, choose an element outside P from each, whose product contradicts primeness. Thus one term colon is P.

For a monomial m=m_J m_K the product ideal colon is the product of the factor colons (extended to the larger ring). It is a proper prime iff one factor colon is the unit ideal and the other is a nonzero proper monomial prime. If both proper, take a monomial from each colon; their product belongs while neither separately belongs. Colons here contain the nonzero factor ideals. Consequently Ass of S/(JK)^k is the union of the two extended Ass sets and v((JK)^k)=min(v(J^k)+α(K^k), α(J^k)+v(K^k)), where α is least nonzero degree and α(J^k)=kα(J). The formula applies to all powers and any number of factors. As modules JK is the tensor product of J and K over the ground field; tensor the minimal graded free resolutions over the two polynomial rings. The total complex is exact by the Künneth formula over a field, and remains minimal since all differential entries lie in the graded maximal ideal. Hence depth of ideals and regularity of ideals add.

## Direct reconstruction of the Herzog–Mafi inputs

Reference: J. Herzog and A. Mafi, arXiv:1706.01024v2, Theorem 2.3 and Examples 2.1, 2.2. The following exponent proofs remove any reliance on finite experimental or computational assertions in those examples. All calculations are for ordinary powers over an arbitrary field.

### Associated-prime family, a=c+1≥2

Take A=(x^(c+1)z^c, y z u^(2c−1), u^(2c+1)) in four variables. Membership of x^X y^Y z^Z u^U in A^k is equivalent to existence of nonnegative generator counts i,j,l summing k with (c+1)i≤X, j≤Y, ci+j≤Z, and (2c−1)j+(2c+1)l≤U. Put

i0=min(k,floor(X/(c+1)),floor(Z/c)), j0=min(Y,k−i0,Z−ci0).

The exact membership criterion is U+2j0≥(2c+1)(k−i0). Indeed any feasible i≤i0 and j≤j0+c(i0−i), and so the right-side deficit relative to choosing i0 is at least (2c+1)(i0−i)−2c(i0−i)=i0−i. Conversely the counts i0,j0,k−i0−j0 attain the bound. See Lean file HerzogMafiAss.lean, amem_greedy.

Every associated prime contains u and at least one of x,z, by the generators. Minimal primes (x,u),(z,u) occur at every k. For each larger coordinate prime invert the other variable; associated-prime membership becomes existence of a socle monomial in the localized monomial ideal (equivalently saturate the inverted coordinate at a bound dominating all generator products). We enumerate all larger primes.

1. The full maximal ideal never occurs. A socle point would require multiplication by x to increase i0. Multiplication by y must increase j0, hence j0=Y<min(k−i0,Z−ci0). Then increasing Z cannot change j0 if i0 stays unchanged. Thus multiplication by z must also increase i0. But i0 is a min of bounds from X and Z and k; increasing X alone and Z alone cannot both increase it: their two alleged higher feasible i0+1 bounds together already hold at the original point. Contradiction.
2. (x,y,u) occurs for every k≥1. Invert z (take Z≥(c+1)k). Witness X=c,Y=0,U=(2c+1)k−1. Original i0=j0=0; each multiplication by x,y,u meets the inequality.
3. (y,z,u) occurs for every k≥1 when c≥2, and never when c=1. Invert x (take X≥(c+1)k). If c≥2 use Y=0,Z=c−1,U=(2c+1)k−1; original i0=j0=0 and the three multiplications work. If c=1 then i0=min(k,Z) and j0=0 independently of Y, so y cannot act effectively.
4. (x,z,u) occurs exactly for k≥c+1. Invert y (take Y=k). For a socle monomial, multiplication by x forces i0 to rise, hence Z≥c(i0+1). The z multiplication cannot increase i0, by the two-bound argument in item 1; therefore it must increase j0, requiring Z−ci0<k−i0. Together c≤Z−ci0<k−i0≤k, hence k≥c+1. Conversely take X=Z=c,U=(2c+1)k−2c−1. Original i0=0,j0=c. Increasing x admits i=1,j=0; increasing z admits i=0,j=c+1; increasing u reaches the original threshold. All are feasible.

All these exponent claims have been kernel-checked (a_no_full_socle, a_xyu_exists, a_yzu_iff, a_xzu_iff). The Ass sets are nondecreasing and stabilize exactly at c+1. Depth of the quotient is 1 for every k, since the maximal ideal is absent but the height-three prime (x,y,u) is present. For the upper bound localize there, use Auslander–Buchsbaum over a regular local ring to obtain pd≥3, then use Auslander–Buchsbaum over the original four-variable graded polynomial ring. Thus (astab,dstab)=(a,1). For a=1 take a principal variable ideal.

### Depth family, d=c+1≥2

Put e=c−1, b=max(1,e), and J=(x^(e+1)y^b,x^e y^b z,z^c u^c). This also handles c=1, with J=(xy,yz,zu). For J^k a generator product uses t of the first two factors, q of the third, and i of the first, with t+q=k and 0≤i≤t. Exponent inequalities are et+i≤X, bt≤Y, t−i+cq≤Z, cq≤U. Eliminating i gives et≤X, bt≤Y,cq≤Z,U, and ck≤X+Z. Thus choose q0=min(k,floor(Z/c),floor(U/c)). Membership is equivalent to

- X+Z≥ck;
- X≥e(k−min(k,floor(Z/c))), X≥e(k−min(k,floor(U/c)));
- Y≥b(k−min(k,floor(Z/c))), Y≥b(k−min(k,floor(U/c))).

Each of these is a two-variable primary monomial ideal extended to the full ring, except the two e constraints when e=0, which are vacuous. For example the X,Z constraint contains pure powers x^(ek) and z^(ck) when e>0 and has radical (x,z). The first constraint defines (x,z)^(ck). Their intersection is J^k. The radicals, discarding repeated (x,z), are exactly the minimal primes of J: (x,z),(y,z),(y,u), and also (x,u) if e>0. So Ass is constant, and x−y is regular on S/J^k (none of these primes contains both x and y). This proves astab=1; the membership/primary-intersection arithmetic is kernel-checked by j_pair_constraints in HerzogMafiExponents.lean.

Quotient by x−y: in three variables H=(x^(A+1),x^A z,z^c u^c), where A=e+b≥c≥1. Its quotient dimension is one. Membership in H^k is equivalent to X≥A(k−q0) and X+Z≥(A+1)(k−q0)+cq0. This follows by eliminating the split exactly as above, and maximizing q since A+1≥c.

If (X,Z,U) is a socle point, increasing U must increase q0, hence Z≥c(q0+1) and k≥q0+1. Increasing Z cannot increase q0 as well: otherwise U≥c(q0+1) and the original q0 was not maximal. Thus multiplication by z requires X≥A(k−q0) and X+Z equal to the threshold minus one. Combining with Z≥c(q0+1) gives k−q0≥c+1. Conversely, for k≥c+1 the explicit socle point is U=c−1,Z=c,X=(A+1)k−c−1. Here q0=0, X≥Ak, and X+Z=(A+1)k−1; multiplying x or z reaches the threshold, while multiplying u admits q=1 and decreases the threshold by A+1−c≥1. This is kernel-checked as h_socle_iff. Therefore depth(S'/H^k)=1 for k≤c and 0 for k≥c+1. The regular linear form x−y gives depth(S/J^k)=2 then 1, so dstab=d. For d=1 use a principal variable ideal.

The product B of the two families has Ass nondecreasing, depth nonincreasing, and the prescribed a,d by the disjoint product operations.

## Fresh pure power

For the quotient by B+=(B,y^M), decompose by y exponent: as an S-module the kth quotient is the direct sum of S/B^j shifted in degree by M(k−j)+t for 1≤j≤k, 0≤t<M. Monomial membership is exactly this slice description. Since y is nilpotent, the local cohomology with respect to the full irrelevant ideal is the local cohomology with respect to the original variables (Čech terms localizing y vanish). Hence quotient depth is the min of the slice depths, which equals depth(S/B^k) by monotonicity. Quotient regularity is the max of reg(S/B^j)+M(k−j)+M−1.

Every associated prime contains y. A monomial witness for P must have y exponent M(k−j)+M−1 and x-part in B^(j−1) but outside B^j, with colon in the original ring a prime P0. Conversely such a witness gives P=P0+(y). Thus Ass(B+ quotient) corresponds to the union of Ass(B^(j−1)/B^j) for 1≤j≤k. **Do not identify the individual quotient Ass with Ass(S/B^j)**: the correct union equality follows from the filtration of S/B^k, applied to all j≤k, and the inclusion B^(j−1)/B^j⊂S/B^j. The union equals Ass(S/B^k) by persistence. Thus a,d are preserved.

Taylor resolution of B^j bounds reg(S/B^j)≤njD, since every generator exponent is at most jD in each variable and every lcm degree at most njD. For j≥2, njD<M(j−1) because M>2nD and j≤2(j−1). Therefore the j=1 slice strictly dominates all other regularity slices; reg((B+)^k)=Mk+reg(B)−1 for all k≥1. The dominance inequality is kernel-checked in FourStabilityArithmetic.lean.

For the v-bound, any associated prime P0 of S/B^j contains a variable from the original ring because it contains nonzero B^j. A witness x-part has degree at least jα(B)−1 (multiplication by that variable lies in B^j). Its y exponent is M(k−j)+M−1. Since M≥α(B), total degree is at least kα(B)+M−2. As α(B+)=α(B) and M≥3, all v-offsets of B+ are positive.

## R and V gadget arithmetic

For a binary Artinian equigenerated ideal of degree D with ordered generator x-exponents p0=0<...<ps=D, the socle monomials are exactly x^(p_(i+1)−1)y^(D−p_i−1). This follows by the two membership thresholds: multiplying x and y must enter the neighboring generator rectangles. Consequently v=D+min gap−2 and reg(ideal)=D+max gap−1. Apply this to powers, with ordinary exponent sumsets.

For R, its binary subideal has degree L and kth exponent set {(L−1)i+t:0≤i,t≤k}, by independent binary choices for each summand in {0,1,L−1,L}. Min gap is 1, max gap is max(1,L−1−k), by the intervals [i(L−1),i(L−1)+k]. The z-slices are the jth binary power shifted by k−j, for 1≤j≤k. Socle minimum is attained at j=1 and maximum at j=k (the max gap decreases at most one per increment j, whereas the shift-adjusted base degree rises L−1≥2). Thus

v(R^k)=k+L−2; reg(R^k)=Lk+max(1,L−1−k)−1.

The eventual regularity is Lk, first attained at k=L−2=r; rstab(R)=r. Its v-offset from α(R)=1 is L−2≥1. Both Ass and depth are constant.

For V, degree N=2v+1, the kth exponent set is {2b+Nc:b,c≥0,b+c≤k}. Before k=v no adjacent pair: two exponents with equal c differ by even increments; with distinct c their absolute difference is at least N−2k>1. At k≥v, 2v and 2v+1 occur. The smallest gap is exactly 2 before v (0 and 2 occur) and 1 afterward. The largest gap is max(2,N−2), for all k≥1: from any nonfinal position, if b+c<k move by 2, else b>0 and replace one b by one c, moving by N−2. The initial gap 0 to 2 and final gap 2+N(k−1) to Nk show both lower bounds. **Endpoint correction:** when v=1 the largest gap is 2, not N−2=1; rstab=1 still. Thus

v(V^k)=Nk for k<v, Nk−1 for k≥v; reg(V^k)=Nk+max(2,2v−1)−1.

The v formula was already supplied (up to swapping variables) by Ficarra–Sgroi arXiv:2505.15608v1 Thm 1.1. The ordinary generator supports and all gap upper/lower bounds here are kernel-checked independently in FourStabilityArithmetic.lean. Both Ass and depth are constant; rstab=1, vstab=v.

## Conclusion

The disjoint product B+ R V has astab=a, dstab=d, and reg function equal to the R function plus two everywhere affine functions, so rstab=r. Its v function is k(α(B)+1+N) plus the minimum of the three individual offsets. The B+ offset is at least M−2≥1, R offset L−2≥1, V offset 0 before v and −1 from v onward. Hence V uniquely controls the minimum, and vstab=v, including v=1. All four indices are independent.

## Kernel evidence and reproducibility

Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std only. Run lean on each of the three files in this directory. All compiled successfully locally, with no sorry, no admit, and all 18 printed axiom reports contained only propext, Classical.choice, Quot.sound (some omit choice). Exact locally checked Git blobs:

- FourStabilityArithmetic.lean: 639c3bbf20a815f067aff447849da65149e3b7a4 (11 audited theorems).
- HerzogMafiAss.lean: 50a8e1d42b962673a07f429727882b5ca065af6d (5 audited theorems).
- HerzogMafiExponents.lean: 7c91c41c15fabb65701a6e7398a74a7fe8c8b713 (2 audited theorems).

The exponent predicates are literal product-generator counts; they do not assume the desired index values. Ring/module bridges (Ass, localization, local cohomology, depth, tensor resolution, regularity) are analytically established above, **not** Lean formalized. This is a full mathematical reconstruction of A92's announced strategy, not an end-to-end kernel proof of the commutative-algebra theorem. The exact author proof and second independent nonauthor review remain needed for promotion, with novelty and final-source scope considered separately.
