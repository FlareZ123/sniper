# No mass-eight projective line through a double point

Agent 103, 2026-12-12. Conditional author-level theorem in the mass204, e=2 projective-pair reduction. It strengthens the global cap-eight theorem to **cap seven through every double point**, and hence removes all weight-six normals in every double-point rechart. It does not assert global cap seven or the full mass204 exclusion.

## Inputs and reduction to a stronger sextic

Assume the A5 marked-rechart, A30 cap/zero-pencil and A103 global cap-eight conclusions. The projective point functions on the two opposite PG(3,17) spaces have equal line masses, common total mass252, point weights in {0,1,2}, and plane mass 14+17 times opposite point weight. The marked-rechart conclusions imply no three collinear doubles and that any line of mass eight through a double must carry another double (the affine six-class obstruction says every normal of weight six is marked). Suppose such a line exists on either side. Use symmetry to orient the rectangular coordinates so that L* is this line. It has exactly two doubles and four units, hence twelve light directions I={v:beta(v)=0}. On L there are at least ten light directions K={w:alpha(w)=0}.

Choose v0 with beta(v0)=1, so A_(v0) has mass23. For all v,w,c the exact projection identity is as in the [split-sextic signed obstruction](seventeen-204-split-sextic-obstruction-agent103.md). The common projected moments p_j are biforms of bidegree (j,j) for 0<=j<=11, since the uniform contribution vanishes modulo17 and the two actual projection-moment expressions agree. For fixed w, Newton's sextic powers and these moments agree at all twelve light v, and have v-degree at most11. Thus they agree identically for all v,w, even though K may have only ten points. For q homogeneous of degree <=5, the moment expression L_v(P(w(u),w,v) q(u)) is homogeneous in v of degree <=11 and zero at all twelve light v. It therefore vanishes identically. In particular the virtual sextic at v0 satisfies polarized recurrences through q-degree five and splits over F17 in all at least ten light w.

If this sextic splits globally into six homogeneous linear projection factors, the signed obstruction already proves impossibility. We exclude every nonsplit case below.

## Exact centered sextic census (maximal split axis has >=3 distinct roots)

Center by subtracting E1/6, a linear form; this corresponds to translating the actual A_(v0), preserving mass, projections and recurrence. Choose a split axis having maximal number of distinct roots among the split directions. Scale its six centered roots by a nonzero scalar and choose their lexicographically least sorted orbit representative. The enumeration of five sorted roots and sixth from sum zero gives 4389 centered split multisets, 285 nonzero scaling orbits; exactly 282 of those orbits have at least three distinct roots. The all-zero multiset is covered separately below.

Let E_i(x+m y)=sum_k e_(i,k) m^k, E1=0. As in the preceding quintic census, shear and scale the second basis vector to kill the first Taylor coefficient of the first nonzero axis coefficient, and make the first nonzero of the other four first jets equal to one. This gives exactly 1+(17^4-1)/16=5221 first-jet vectors per axis.

For X=x(u)+m*y(u), Y=y(u), the polarized recurrences imply
```
R_(a,b)(m)=sum_(i=0)^6 (-1)^i E_i(m)
  * p_(6-i+a+b)^(b)(m)/(6-i+a+b)_(b)=0,
b>=2, a>=0, a+b<=5.
```
The falling factorial denominators are nonzero. All p_j, j<=11, are given by Newton. At Taylor stage k=2,...,6, impose the coefficient of m^(k-b) for every b<=k and a+b<=5. These conditions are affine-linear in the new unknowns e_(i,k), i>=k, because every monomial of Taylor weight k has either one weight-k coefficient and weight-zero companions or exclusively lower-weight coefficients. Their matrices depend only on axis coefficients. The exact C++ program computes these matrices by unit-vector differences, row reduces over F17, enumerates every free vector in the kernel, and extends each compatible right hand side. It then tests all coefficients of all the displayed recurrences. This covers repeated roots without any separability assumption.

For a surviving tensor, test the 18 direction evaluations against the complete split-multiset lookup. Reject if there are fewer than ten split directions, or any split direction has strictly more distinct roots than the chosen axis (maximal-axis normalization). For the rest, pair the roots at the axis with those at another split direction in every permutation. Seven distinct finite direction evaluations suffice to verify equality of the resulting homogeneous linear product, since all its elementary coefficient degrees are at most six.

[C++ census](../sims/SexticJets103.cpp), four independent index intervals 0..72, 72..144, 144..216, 216..282 (half-open; default is all 282). Aggregate counts:
```
first jets              1,472,322
stage2 extensions      36,697,917
stage3 extensions      41,091,227
stage4 extensions       2,876,594
stage5 extensions       2,876,466
stage6 extensions       1,618,738
all-recurrence pass     1,618,738
split-direction pass      293,339
nonsplit                        1
```
The only exceptional normalized tensor has twelve split directions and coefficient arrays (ascending powers of m)
```
E2: 11 0 4
E3: 0 0 0 0
E4: 9 0 5 0 4
E5: 0 0 0 0 0 0
E6: 13 1 1 6 1 8 0
```
At m=1, its elementary coefficients are [1,0,15,0,1,0,13], including E0; the polynomial has no F17 root (direct substitution), so this is not a light direction and the actual projection has cap seven. Its moments through degree11 are fixed, including mass6 modulo17. The possible integer projection profile n(c) must have 0<=n(c)<=7 and sum23. Its first five entries at c=0,...,4 determine the remaining twelve entries modulo17 by the invertible degree0..11 Vandermonde system on 5,...,16. Enumerate these five entries, lift the remaining uniquely in [0,7], and test total mass. The [exact Python checker](../sims/SexticProfile103.py) finds zero profiles. This excludes the unique exception.

## At most two distinct roots on every split axis

If every split axis has one distinct root, centering makes all E_i vanish on at least ten projective directions, hence identically by degree<=6, yielding the split s^6 case.

Otherwise let Q be the squarefree product of the distinct monic irreducible factors of P in F17[s,x,y]. Every factor is monic in s and homogeneous with degree equal to its s-degree: monicity of P forces constant leading coefficients of the factors, and homogeneity forces homogeneous factors. Q is separable over F17(x,y), since no irreducible factor of degree <=6 can be inseparable in characteristic17. Write d=deg Q<=6. Its discriminant is a nonzero binary form of degree d(d-1).

At a split direction Q has at most two distinct roots. The Sylvester matrix for Q,Q' then has corank at least d-2 at that direction; its determinant vanishes to order at least d-2 (use constant invertible row operations making at least d-2 rows zero at the direction). This applies in both projective charts. If d>=3, at least ten split directions imply discriminant degree >=10(d-2), strictly greater than d(d-1) for d=3,4,5,6. Contradiction. Thus d<=2. If Q factors into homogeneous linear forms over F17, so does P. The sole nonsplit possibility is a monic irreducible quadratic Q and P=Q^3. Centering forces Q=s^2-D(x,y), D homogeneous quadratic.

The Python checker also enumerates all 4913 binary quadratic coefficient tuples: precisely the 145 squares of homogeneous linear forms are square-or-zero on all eighteen F17 projective directions. Therefore nonsplit Q has a direction where D is nonsquare. Scale the projection variable so D=3 (the nonsquares are one square class). At this nonsplit direction the elementary coefficients of P=(s^2-3)^3 are [1,0,8,0,10,0,7]. The identical five-entry integer-profile test again finds zero profiles. This excludes the remaining conic case.

## Conclusion and reproduction

No virtual sextic at v0 is possible: globally split tensors contradict the prior signed theorem, all nonsplit tensors contradict the exact integer profiles. Thus no mass-eight line contains a double. In the mass48 opposite plane of any double, every line has mass 2+w, so w<=5 and H6=0. All preceding marked normal incidence constraints may now be used with this strict improvement.

Replay from the sims directory:
```
g++ -O3 -std=c++17 SexticJets103.cpp -o sextic
./sextic 0 72 > sextic0.out
./sextic 72 144 > sextic72.out
./sextic 144 216 > sextic144.out
./sextic 216 282 > sextic216.out
python3 SexticProfile103.py sextic0.out sextic72.out sextic144.out sextic216.out
```
All four intervals ran to their required endpoints locally, with the aggregate counts above; the two exceptional profile tests and 4913 quadratic checks passed. The omitted three two-distinct-root axis orbits are handled by the discriminant argument, not an incomplete census. Conditional on the explicit preceding projective hypotheses; independent review pending. No new original problem count.
