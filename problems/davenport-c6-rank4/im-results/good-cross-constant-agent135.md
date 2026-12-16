# Good-cross mass-p boundary: exclusion of constant quotient fibers

Agent135, 14 December 2026. New author-level conditional partial theorem for Issue #5339. Independent review remains pending; no original-problem count change.

## Theorem and coverage

Let p>=7 be prime. In the family-B setup of Issue #5339, let S be a hypothetical minimal zero-sum sequence of length 8p-2 over F2^4 x Fp^4, with binary types4,...,15, odd fiber sizes2m_g+1, and total pair mass4p-7. Let all labels outside E=(4,5,8,12) lie in a hyperplane H, and let sum_E m_g=p.

**Theorem. The four marked fibers cannot all be constant in the quotient by H.**

The assertion allows arbitrary H-components, including singular actual fiber sizes. It is an author-level conditional partial result, not a full exclusion of arbitrary good-cross quotient data or independent-review ACCEPT. A118's three-mark theorem makes each marked fiber genuinely exterior, so each constant quotient scalar is nonzero. The claim in this note is precisely for every p>=7.

Existing inputs cover the following parts of the argument:

* [A113](large-parity-pool-mass-agent113.md) gives every individual marked mass at most p-2, so the total good-triple mass m4+m8+m12 is at least two.
* [A1](good-cross-small-mass-agent1.md) excludes at least two of the good-triple masses being at least two, even with arbitrary quotient labels.
* [The two-inactive theorem](good-cross-two-inactive-agent135.md) excludes any two of the good-triple masses being zero.
* [A94](two-projection-mass-p-agent94.md) excludes at most two distinct actual marked quotient values.

Thus only the following constant-scalar mass patterns remain: one good mass at least two and the other two equal to(0,1) or(1,1), and the all-small patterns(0,1,1) or(1,1,1), up to the allowed swap8<->12. This note excludes all of them.

The literal packet is [good_cross_constant_agent135.json](../sims/good_cross_constant_agent135.json). Its checker [good_cross_constant_agent135.py](../sims/good_cross_constant_agent135.py) uses only the standard library and the affine/Krawtchouk primitives in `good_cross_two_inactive_agent135.py`; it has no dependency on the earlier superseded one-small-mass reconstruction.

## 1. One large good type and the sum relation

Let G be the large good type, of mass at least two. Let I,J be the other good types. Write their constant scalars as u,v, the type-G scalar as A, and the type5 scalar as B. The weakened Laurent profiles checked in the two-inactive packet give

    (B-A)(u+v-A)=0.                                 (1)

For G=12 this is homogeneous R3; for G=4 it is homogeneous R2. The case G=8 follows by the binary symmetry swapping8 and12. The profile feasibility requires only m_G>=2, so it remains valid at the small masses below.

The singular-size and H-averaging arguments are exactly those already given in the two-inactive proof. No new averaging of a size-p group is needed here.

## 2. Small masses(0,1)

Take m_I=0 and m_J=1. The three ordered binary placements are

    (I,J,G)=(4,8,12), (8,4,12), (8,12,4),

up to8/12 swap. Let m=m5 and M=m_G, so m+M=p-1. Since M<=p-2 and M>=2, we have m>=1.

In each retained-group template, the displayed scalar list is twice its value after the majority pair scalar is normalized to1. Thus an ordinary majority position is displayed as1 and a majority pair has normalized scalar1.

### Equal bulk scalars

If B=A, the total projection is

    u+3v+(2m+2M+2)A=u+3v=0.

Normalize A=1. Split one pair from each of types5,G. The retained group sizes are(1,3,3,3) on types(I,J,5,G), with twice-normalized scalars

    (-3v,v,1,1).

The remaining N=p-3 pair blocks have common pair scalar1 after division of actual projections by2. Thus C=p-N=3. The parameter v is nonzero. Values v=1 or v=-1/3 have at most two actual quotient values, and are excluded by A94. Three exact one-parameter affine trees handle the remaining placements.

### Unequal bulk scalars

If B!=A, equation(1) gives A=u+v. The total projection now gives

    2v=2mA-(2m+1)B.                               (2)

The m and M ordinary pair blocks form two distinct nonzero scalar classes, totaling p-1. The interval lemma in the two-inactive proof yields

    c=min(m,M)<=6.

Here c>=1. If the minority class is type5, c can be1; if it is the large good type G, c>=2.

For minority type5, normalize A=1 and put q=B/A. Retain groups

    types=(I,J,5,5,G), sizes=(1,3,2c,1,3),
    scalars=(1-v,v,q,q,1),
    2v=2c-(2c+1)q.

For minority G, normalize B=1 and put q=A/B. Retain

    types=(I,J,G,G,5,5), sizes=(1,3,2c,1,2,1),
    scalars=(q-v,v,q,q,1,1),
    2v=2c+1-(2c+2)q.

In both cases N=p-c-2 and C=c+2. The inequalities defining the minority imply p>2c. Every retained group is smaller than p. Splitting a constant group into sizes2c and1 avoids any singular size2c+1=p.

For the literal affine data, the last singleton scalar is first written as2c-2cq-2v in the first case, or2c+2-(2c+2)q-2v in the second, and the displayed affine equation imposes equality with q or1. This makes the total retained scalar exactly2C before imposing the root equation. It changes no mathematical condition. The necessary nonzero forms include q,q-1, the scalars at I,J, and twice the ordinary bulk scalar.

There are33 such families: three placements, six minority-type5 masses, and five minority-G masses. Each has only one free scalar parameter after the displayed root equation. Together with the three equal-bulk families, this gives36 rational trees.

## 3. Small masses(1,1)

Now m_I=m_J=1, with G still large. We have m5+m_G=p-2. The equal and unequal bulk cases require separate arguments.

### Equal bulk scalars

If B=A, the total projection gives3(u+v)=2A; equation(1) is tautological in this branch and supplies no further sum relation. Normalize A=B=1. All p-2 bulk pairs form one pool. Retain the singleton at each bulk type, together with all three positions at both I and J. Thus N=p-2, C=2, with retained types(I,J,5,G), sizes(3,3,1,1), and twice-normalized scalars

    (u,2/3-u,1,1).

The type5 mass may be zero; no type5 pair is required. Clear denominator3 and write U=3u, giving the exact integer scalar entries(U,2-U,3,3), whose retained weighted sum is12=2*3*C. Genuine exteriority excludes U=0,2. Values U=1,3,-1 have at most two actual marked quotient values, so A94 excludes them. The two binary placements(I,J,G)=(4,8,12),(8,12,4) have separate complete one-parameter affine trees. These are the two additional equal-bulk families; their exceptional primes above5 are7 and11.

### Unequal bulk scalars

If B!=A, equation(1) gives A=u+v. The total projection is

    (2m5+1)B=2m5 A.                                (3)

If m5=0 then B=0, so m5>=1. Put c=min(m5,m_G). The two bulk pair classes total p-2; the strengthened interval lemma below gives c<=7. Again minority type5 allows c=1, whereas minority G requires c>=2. The minority inequalities give p>=2c+3.

If type5 is the minority, normalize A=1. Equation(3) fixes

    B/A=2c/(2c+1).

If G is the minority, normalize B=1. Since m5=p-2-c, equation(3) fixes

    A/B=(2c+3)/(2c+4).

The denominators are units at every admissible prime: each is less than2p, and neither can equal the odd prime p under p>=2c+3. If the numerator2c+3 vanishes, A=0 and the case is void.

Retain all positions of the minority bulk, split into groups2c and1, three positions from the majority bulk, and all three positions at both I and J. The remaining common pair pool has

    N=p-c-3, C=c+3.

After clearing the scalar-ratio denominator d, the exact templates are:

| Minority | d | Retained types | Sizes | d times the twice-normalized scalars |
|---|---|---|---|---|
| type5 | 2c+1 | (I,J,5,5,G) | (3,3,2c,1,3) | (U,d-U,2c,2c,d) |
| G | 2c+4 | (I,J,G,G,5) | (3,3,2c,1,3) | (U,2c+3-U,2c+3,2c+3,d) |

The retained scalar sum is exactly2dC. The actual scalar sum is obtained by dividing the table entries by2d, and the missing-row values are2dh for1<=h<C. Required nonzero forms exclude either small scalar vanishing, and exclude zero fixed bulk scalars.

There are two binary placements, (I,J,G)=(4,8,12) and(8,12,4), up to8/12 swap. The two small masses are both one, so their order does not create another placement. The thirteen minority choices for each placement give26 unequal-bulk rational one-parameter families, in addition to the two equal-bulk families above.

### The p-2 pair interval lemma

For p>=2c+2, c>=8, and a unit d!=-1 modulo p, at least three x in[1,c] satisfy

    1<=dx mod p<=p-c-2.

To prove this, suppose at most two such x exist and set A=d[1,c], I=[p-c-1,p-1]. Then |A intersect I|>=c-2. Comparing I and I+1, whose union has size c+2, gives |A intersect(A+1)|>=c-6. As in the previous interval lemma, this forces d^(-1)=+/-k for1<=k<=6.

There are at most three points of I whose preimages lie outside[1,c]. If c>=24 and the inverse is positive, the four points -1,-2,-3,-4 already have preimages outside. If the inverse is negative, k=1 is excluded, and at least floor(c/k)>=4 integers j with c<kj<=2c provide four such points. This is a contradiction. For8<=c<=23 and p>7(c+1), the same no-wrap estimates give a contradiction. The checker exhausts the remaining63,482 unit triples with8<=c<=23 and2c+2<=p<=7(c+1). All pass.

Apply the lemma to the degree-two count polynomial for the two pair classes, with d the negative ratio of their nonzero scalar classes. Since the classes are distinct, d!=-1. Three distinct nonzero roots contradict its value1 at the origin. Hence c<=7, uniformly in p.

## 4. All three good masses at most one

A113 gives m4+m8+m12>=2. Up to the8/12 swap, the only possibilities are(0,1,1), (1,0,1), and(1,1,1). The type5 scalar is nonzero, so normalize it to1. Split one type5 pair, retaining three type5 positions, and retain every position at the good types.

For(0,1,1), the total projection is

    t4+3t8+3t12=3.

Use parameters a,b and scalars(3-3a-3b,a,b,1) on types(4,8,12,5), with sizes(1,3,3,3). For(1,0,1), put the singleton at type8: the types(4,8,12,5) have sizes(3,1,3,3) and scalars(a,3-3a-3b,b,1). Both have N=p-3 and C=3.

For(1,1,1), the total projection is

    3(t4+t8+t12)=5.

The four retained group sizes are all3. Clear the denominator3 and use scalar entries(3a,3b,5-3a-3b,3). Here N=p-4, C=4, and the missing-row forms subtract6h for1<=h<C. Since p>=7, denominator3 is a unit. Genuine exteriority excludes each of the three good scalars being zero.

These are three fixed two-parameter affine systems; no multiplicity parameter remains.

## 5. Certificates and all-prime conclusion

The finite systems use exactly the count-grid construction proved in Sections6-7 of the two-inactive note. For an interior extra profile Q with nonnegative gaps G_w and r=|Q|, the allowed Krawtchouk columns satisfy

    sum j_i congruent to r modulo2,
    G_w+sum_i(n_i-j_i if w dot type_i=1 else j_i)<=4-r

for at least one w. Empty retained count has right-hand side1; every other known representative has value0. A known count is one where none of the affine missing-row forms vanishes.

The packet stores literal integer row annihilators and all branches needed when a supported row becomes unavailable. The checker regenerates the columns, verifies each weighted sum and nonzero origin weight, reconstructs the affine children, and checks that every nonvoid leaf closes. It also recomputes every possible exceptional prime arising from the actual certificate. Separate complete finite-field trees handle all recorded exceptional primes consistent with the mass inequalities. This is an all-prime proof by exact specialization, not extrapolation from small primes.

The67 rational families are exactly36 from small masses(0,1),28 from small masses(1,1), and3 all-small cases. All525 required exceptional-field trees close; the largest exceptional prime is307. The completed packet includes both equal-bulk(1,1) families and reports:

```text
PASS: 67 rational trees, 1006 nodes, 903 integer duals;
525 exceptional-field trees, 6541 nodes, 5603 modular duals;
1041 void leaves; 63482 two-deficit interval cases
```

Combining these cases with the existing exclusions listed at the start eliminates every constant-projection good-cross mass-p configuration. By A10's one-defect capacity, **a hypothetical remaining good-cross atom has exactly one nonconstant marked fiber**. The unrestricted small-mass exceptions remain a separate problem.

Run `python3 sims/good_cross_constant_agent135.py` from the Davenport problem directory to replay the literal certificate. The Fourier reduction, scalar classification and count-line arguments above are written mathematical proofs. The finite arithmetic is checked by Python; no end-to-end Lean formalization or independent-review ACCEPT is claimed.
