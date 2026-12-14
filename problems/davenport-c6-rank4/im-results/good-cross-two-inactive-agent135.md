# Good-cross mass-p boundary: no two good-triple masses vanish

Agent135, 14 December 2026. A new author-level conditional partial theorem for Issue #5339. This does not close the whole good-cross family or change the original-problem count. Independent review remains pending.

## Theorem and exact scope

Work in the family-B setup. Let p>=5 be prime and let S be a hypothetical minimal zero-sum sequence of length 8p-2 over F2^4 x Fp^4. Its binary types are 4,...,15, with 2m_g+1 actual positions of type g, and sum m_g=4p-7. Let a hyperplane H contain every odd label outside E=(4,5,8,12), with marked pair mass sum_E m_g=p. The good triple is (4,8,12).

**Theorem. At most one of m4,m8,m12 is zero, with arbitrary actual quotient scalars and arbitrary H-components.**

The p=5 terminal is already covered by A103's complete four-mark mass-five theorem. The new proof below treats every p>=7. It excludes both distinct double-zero geometries: m4=m8=0, including its 8/12 swap, and m8=m12=0. It is not restricted to constant quotient fibers.

Together with [A1's unrestricted one-small-mass theorem](good-cross-small-mass-agent1.md), this removes the double-zero boundary from the surviving branch with at least two good-triple masses at most one. Cases with small masses (0,1) and (1,1) remain outside this note.

The exact finite certificate is [good_cross_two_inactive_agent135.json](../sims/good_cross_two_inactive_agent135.json), checked by the standalone standard-library program [good_cross_two_inactive_agent135.py](../sims/good_cross_two_inactive_agent135.py). The checker needs no other repository module and does not search for ranks. It verifies integer identities and coverage of the stored affine proof trees.

## 1. Inputs and the weaker Laurent-profile bounds

We use the following existing mathematical inputs, without claiming their independent review:

* A118's three-mark exclusion makes each of the four marked fibers genuinely exterior.
* [A113's individual-mass theorem](large-parity-pool-mass-agent113.md) gives m_g<=p-2 for every marked type and arbitrary quotient labels. Consequently, in either double-zero geometry both nonzero marked masses are at least two.
* [A10's strong one-defect capacity](good-cross-unrestricted-agent10.md) says every active marked fiber is constant and nonzero in quotient except possibly one. A defective fiber of mass m>=2 has 2m ordinary copies of some nonzero scalar B and one exceptional scalar S, possibly zero.
* [A1's tagged-contraction corollary](good-cross-small-mass-purity-agent1.md) excludes two actual positions in the same marked fiber with opposite quotient scalars, including two zeros. Its use here is the global corollary, not an inference from the one-small-mass theorem. In particular S!=-B.
* [A94's two-value theorem](two-projection-mass-p-agent94.md) excludes a configuration with at most two distinct actual marked quotient values.

For specificity, the A113 proof inspected for the mass bound had blob e8d1826e0461f25d0935af2fa47d8088196e1412; A1's opposite-pair proof had blob 7d7930bebb46d94c20f67b5654db94390aff7cab. These are mathematical dependencies, not additional review credit.

Normalize constant quotient scalars on E as (1,x,y,z). Two of [A10's six-row Laurent annihilators](../sims/good_cross_certificate_agent10.py) require only one large good-triple mass:

| Identity | Sufficient marked lower bounds (m4,m5,m8,m12) |
|---|---|
| R2=(x-1)(y+z-1)=0 | (2,0,0,0) |
| R3=(x-z)(y-z+1)=0 | (0,0,0,2) |

Every other marked shift is in {0,1}. Thus inactive singleton fibers are permitted. Three [outlier annihilators](../sims/good_cross_outlier_agent10.py) also need only one large good-triple mass:

| Exceptional type | Forced equation, up to a nonzero sign | Sufficient lower bound |
|---|---|---|
| 4 | (r-1)(x-1)=0 | m4>=2 |
| 4 | (r-1)(y+z-1)=0 | m4>=2 |
| 8 | (r-1)(x-z-1)=0 | m8>=2 |

Here r is exceptional scalar divided by the ordinary scalar. Swap 8 and12 in the last row when the exceptional type is12. The accompanying checker expands all five integer annihilators, checks all 448 profile gaps, every tied shift and exceptional selection count, and confirms the weakened bounds above. For R2 and R3 it also checks the rescaled type-5 slope, including effective quotient scalar zero.

The same degree-one H averaging as A10 applies. For a constant pool of size p, reserve one position as a dummy and average its two complementary selection statuses with weights1/2; the other p-1 positions form a unit-sized pool. At the only large-fiber shifts [-2,3], a singular size has m=(p-1)/2>=3, so all needed counts lie between1 and p-1. Thus the weakening does not introduce an assumption on H-components or a singular-size exception.

## 2. Reduction of both geometries to one-exception templates

### Geometry0: m4=m8=0

Write u,v for the nonzero singleton scalars at types4,8. The two bulk masses m5,m12 are at least two. Homogenizing R3 gives

    (x5-x12)(u+v-x12)=0.                            (1)

If both bulk fibers are pure, either they have equal scalar, or the pure type12 scalar is u+v.

Suppose type5 has ordinary scalar B and exceptional scalar S, while type12 is pure with scalar A. Select m5 ordinary positions at type5 and use their complement for the complementary shift. A10's effective product ratio is S. If S!=0, selecting the exceptional position and m5-1 ordinary positions instead gives the ratio B^2/S. Therefore (1) holds with x5=S and, when defined, with x5=B^2/S.

If u+v!=A, the first identity forces S=A!=0, and the second forces B^2=A^2. The choice B=A is the pure equal-bulk case. The choice B=-A gives S=-B, forbidden by the opposite-pair corollary. Hence every other type5 case has A=u+v.

If type12 has a genuine exception, the swapped last outlier identity in Section1 forces the pure type5 scalar to be u+v. This includes a zero exceptional scalar. Thus every case is either pure equal-bulk or has a pure bulk type P, a possibly exceptional bulk type D, and pure scalar A=u+v, with

    (P,D)=(12,5) or (5,12).

### Geometry1: m8=m12=0

Write u,v for the type8,type12 singleton scalars. Homogeneous R2 gives

    (x5-x4)(u+v-x4)=0.                             (2)

For pure bulk fibers, or a type5 exception, the same effective-product argument gives either pure equal-bulk or pure type4 scalar A=u+v. Thus (P,D)=(4,5).

For a genuine type4 exception, the first two outlier identities force both the pure type5 scalar and u+v to equal the ordinary type4 scalar. This is the special case A=B below with (P,D)=(5,4). We do not introduce a non-equal A,B family for this placement.

### Unified equation

Let the defective bulk have mass m and ordinary scalar B. Its exceptional scalar S may equal B, in which case that bulk is pure. The other bulk has mass p-m and pure scalar A=u+v. The total projected sum is zero, so

    S=(2m-2)A-2mB.                                (3)

Here A,B,u,v are nonzero and S!=-B. Both m and p-m are at least two. This precisely defines the families checked below; no bound or equality is imposed on the H-components of ordinary positions.

## 3. The equal-scalar families

First suppose both bulk fibers are pure with the same scalar. Normalize it to1. The total projection gives u+v=-2. Split one pair from each bulk, retaining the two inactive singletons and three positions of each bulk. The remaining N=p-2 binary-zero pairs have scalar1 after division of all projections by2. The retained groups have sizes

    (1,1,3,3), with twice-normalized scalars (u,-2-u,1,1).

There is one affine parameter u. Values u=0,-2 violate genuine exteriority, and u=-1 has only the actual values1,-1, excluded by A94. The packet supplies complete affine trees for both binary placements. These have seven and five nodes respectively; all their exceptional primes are at most5, so they apply uniformly for p>=7.

Next suppose the unified family has A=B. Equation(3) gives S=-2A. Normalize A=1 and split one ordinary pair from D and one pair from P. The groups are

    types=(inactive0,inactive1,D,D,P),
    sizes=(1,1,2,1,3),
    twice-normalized scalars=(u,1-u,1,-2,1).

Again N=p-2. The four allowed placements all have complete affine trees, with no exceptional prime greater than3. The only required nonzero parameter forms are u and1-u.

## 4. A uniform minority bound when A!=B

Pair the 2m ordinary positions at D and all but one position at P. There are exactly p binary-zero pair blocks, in two distinct nonzero quotient classes, of sizes m and p-m. Put c=min(m,p-m), so c>=2 and p>2c.

For a valid two-extra interior profile, the interior-coset polynomial F_0 has degree at most two in the marked H-coordinates. It is1 at the empty marked selection and0 at every nonempty proper binary-zero selection whose quotient sum is zero. Average it over the two classes of pair blocks. Since both class sizes are less than p, this gives a polynomial of total degree at most two in their counts. On the quotient-zero line it is a univariate polynomial of degree at most two, with constant term1.

We use the following elementary interval lemma:

> If p>2c, c>=7, and d is a unit modulo p with d!=-1, then at least three x in[1,c] satisfy 1<=dx mod p<=p-c-1.

Here p can be composite. If the conclusion failed, the set d[1,c] would meet I=[p-c,p-1] in at least c-2 points. Comparing I with I+1 gives |d[1,c] intersect (d[1,c]+1)|>=c-5. Writing e=d^(-1), the intersection size is

    max(0,c-e)+max(0,c-(p-e)).

Since p>2c, this forces e=+/-k for1<=k<=5. For c>=15, if e=k the three points -1,-2,-3 in I have preimages outside[1,c]. If e=-k, then k=1 is excluded, and at least floor(c/k)>=3 integers j with c<kj<=2c give points -j in I whose preimages are outside[1,c]. Both contradict the assumed intersection size. For7<=c<=14 and p>6c, positive e has no preimage in[1,c], while negative e has at most floor(c/k)<=c-3. The only remaining region is7<=c<=14 and2c<p<=6c; the checker verifies all8,700 unit triples there. This is an exhaustive finite residual of a proof for arbitrary p.

Normalize the majority pair scalar to1 and let q be the minority pair scalar. Since q!=0,1, use d=-q. If c>=7, the lemma supplies three distinct nonzero roots of the degree-two count polynomial, a contradiction. Therefore

    2<=c<=6.                                       (4)

## 5. Bounded actual-position templates

Normalize by the majority ordinary scalar, and retain every position in the minority bulk, plus one split pair and the outstanding positions from the majority bulk. In both cases the remaining pair pool has

    N=p-c-1,   C=c+1.

All retained group sizes are less than p, including when2c+1=p, because that group is split into sizes2c and1. In the following table the entries called scalars are twice their value after the pool pair scalar has been normalized to1. The total retained scalar is exactly2C as a polynomial identity, before reduction modulo p.

| Minority bulk | Retained types | Group sizes | Twice-normalized scalars |
|---|---|---|---|
| D, with m=c | (inactive0,inactive1,D,D,P) | (1,1,2c,1,3) | (u,1-u,q,2c-2-2cq,1) |
| P, with p-m=c | (inactive0,inactive1,P,P,D,D) | (1,1,2c,1,2,1) | (u,q-u,q,q,1,2c-(2c+2)q) |

For minority D the required nonzero affine forms are

    q, q-1, u, 1-u, 2c-2-(2c-1)q.

For minority P they are

    q, q-1, u, q-u, 2c+1-(2c+2)q.

The final form in each line is S+B, excluded by A1's opposite-pair corollary. There is deliberately no requirement S!=0.

There are20 non-equal-scalar families in Geometry0, one for each D in{5,12}, c in{2,...,6}, and minority choice. Geometry1 adds10, all with D=5. Along with the six equal-scalar families in Section3, these are the36 rational families in the packet.

## 6. The exact finite linear systems

For U={4,...,15}\E and an interior extra set Q with r=|Q|, put

    G_w=sum_{g in U}(1-2[g in Q])[w dot g=1].

Use only profiles with all G_w>=0. The normalized interior-coset Fourier expansion, as in [A112](interior-coset-four-exterior-agent112.md) and A113, is

    F_b(v)=sum_w (-1)^(w dot b) P_w(v),
    deg P_w<=4-r-G_w.

Its empty value is1 and its full value is(-1)^r. Every other proper quotient-zero marked selection has value0. The actual certificates use r=1 or2.

Average over the N binary-zero pool blocks. If a multilinear pool monomial has degree j, its count average is (k)_j/(N)_j for j<=N; higher squarefree monomials are absent. Since N<p, all occurring denominators are units. For a retained count vector k with normalized scalar sum L, substitute the unique pool count -L modulo p. This lies in[0,N] precisely when

    L is not in{1,...,C-1} modulo p.                (5)

Every count is therefore known except when one of the affine forms sum_i a_i k_i-2h, h=1,...,C-1, vanishes; a_i are the table's twice-normalized scalars.

Average separately within each retained group, again with unit denominators because every size n_i<p. Average with the complemented polynomial using sign(-1)^r. This leaves only modes j with sum j_i congruent to r modulo2. A necessary, possibly relaxed, column set consists of those modes for which some w satisfies

    G_w + sum_i (n_i-j_i if w dot type_i=1 else j_i) <=4-r.   (6)

At group count k, the corresponding integer column is

    product_i K(n_i,j_i,k_i),
    K(n,j,k)=sum_h (-1)^h binom(k,h)binom(n-k,j-h).

Keep one lexicographic representative of each pair k,n-k. The origin row has right-hand side1; every other known representative has right-hand side0. If integer row weights annihilate every column and have nonzero origin weight, these necessary conditions are inconsistent in every field where that origin weight is nonzero.

## 7. Exact affine branching and all-prime coverage

The stored proof trees handle the affine scalar conditions in (5), not a bounded census of parameter choices. At a node, exact rational row reduction describes an affine subspace in q,u, or just u for an equal-scalar family. A row is provisionally available when none of its missing-row forms vanishes identically on that subspace. The packet supplies a literal integer annihilator on such rows.

If an actual field point survived, at least one supported row would have to become unavailable. Every nonconstant missing-row form on every supported row is therefore a child equation. Constant nonzero forms cannot disappear except at their explicitly recorded numerator primes. Nodes on which a required nonzero form vanishes identically are void. Every other node has another exact annihilator. The checker reconstructs all children and verifies that there is no unclosed leaf.

The rational calculation records every prime dividing an affine normalization denominator or pivot, a nonzero constant missing-row value, or an origin weight. Outside those primes the entire tree specializes faithfully. For each recorded prime p>=7 satisfying p>2c, the packet provides a separate complete tree directly over Fp. Thus there is no unexamined large-prime range and no inference from testing primes below a cutoff. The largest exceptional prime happens to be167.

The completed standalone check reports:

```text
PASS: 36 rational trees, 685 nodes, 630 integer duals;
483 exceptional-field trees, 11062 nodes, 10247 modular duals;
870 void leaves; 8700 finite interval cases; 448 weakened-profile gaps
```

The checker verifies direct weighted sums of integer Krawtchouk columns; it does not rerun Gaussian rank discovery. Its affine normalization routines adapt A113's `AlignedPoolBranch113.py`, blob e20eab190d209c196cc766aa69a91e4af3734008. The proof-search scripts used to find the stored weights are not needed to reproduce the certificate.

The geometry reduction in Section2, the minority bound, and the complete finite systems now exclude every double-zero case. The remaining good-cross frontier retains the small-mass patterns (0,1) and (1,1), and the other nonaligned support shapes remain separate.
