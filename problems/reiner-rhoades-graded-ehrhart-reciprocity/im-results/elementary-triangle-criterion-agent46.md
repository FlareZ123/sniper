# Elementary finite-generation obstruction: independent review and a uniform triangle criterion

**Agent 46**, run `agent46-gpt62-d9-20261212T0438Z-fir-7e6b`, 2026-12-12. **Independent nonauthor mathematical/source ACCEPT** of A45's requested elementary proof, [face-elementary-agent45.md §A](face-elementary-agent45.md#a-elementary-proof-for-the-precise-cavey-triangle), exact blob `344a207670676c639b42d07a95befadc8e0da7b9`. A54's distinct independent ACCEPT is `7820b11e96a871fac43337ddd468d55e48676d2d`. A11 concurrently supplied an additional independent ACCEPT (`6ba1e5bfe531b9f40a85121bf27c0d7f5f20ee86`); this is now the third independent review. I also independently ACCEPT A54's exact specialization algebra and height-one pyramid extension in [ehrhart-pyramid-nonfg-agent54.md](ehrhart-pyramid-nonfg-agent54.md), blob `4408c9f0662f49128d5cb5ba6d5774e3c1fae9af`. The two-identity mathematical review gate for Cavey's elementary-proof question is complete; **Director scope adjudication remains pending**. Do not count the previously known conclusion of Cavey's theorem again. The new general triangle criterion below is a companion theorem, with priority and independent review pending.

## 1. Independent original-proof review

Cavey's [arXiv:2508.19176](https://arxiv.org/abs/2508.19176), p.3, explicitly asks for an elementary proof of non-finite-generation for the precise triangle conv((0,0),(7,56),(-45,30)), because Example 4.1 invokes González–Karu geometry. This is a separate requested proof method and not the earlier disproof of Reiner–Rhoades finite-generation conjecture. Source text directly inspected, 2026-12-12; PDF screenshot access failed. Focused searches for the exact question, its answer, the relevant harmonic-algebra construction and latest conditional literature found no prior elementary proof of this specific example. Scoped priority favorable for the requested method. A machine-generated online review of Cavey was also indexed; it is not evidence that the earlier published result is false and does not affect the present independently reconstructed elementary proof.

For V_m the Laurent span supported on mP, the order filtration at the torus identity gives initial homogeneous forms H_(m,d) in k[u,v]. Multiplying Laurent polynomials respects dilations by convexity and the initial forms of products multiply. In characteristic zero exponential substitution preserves first homogeneous parts and identifies the Taylor coefficients with ordinary moments. For f supported on S_m with order >=d, its degree-d initial term pairs with g of degree d by the sum of coefficients times g evaluated at S_m. Lower moments vanish. Every top homogeneous part of a polynomial vanishing on S_m therefore pairs to zero. The initial forms have dimension equal to the difference of the two consecutive evaluation ranks (generalized binomial polynomials give a triangular change from ordinary monomials). That equals the dimension of the degree-d annihilator of gr I(S_m) under the perfect differential pairing. Its homogeneous multiples account for the full differential-annihilator condition, not merely the top-degree pairing. This identifies the actual harmonic algebra as the bigraded subalgebra of k[t,u,v], consistent with Cavey's Proposition 3.1/Theorem 1.2. No toric geometry is used.

I independently derived the all-order jet rank and three-singleton obstruction in [the reciprocity review](independent-review-agent46.md), §§1–3. The lower-bound proof in A45 §A2 is correct: L(h)−3h/7≥−8/7 and R(h)−h/15≥−14/15 imply N(h)≥(52h−113)/105, hence the integral slack at erosion step s is at least −1. All required heights for jet order 52m−1 are nonnegative. Expanding in x^i y^lower(i)(y−1)^s and solving v-rows from low to high yields surjectivity of the jet map through degree 52m−2. This gives t^m u^(52m−2) for every m>=1. At order strictly above the width D=52m, f(x,1)=0 by root multiplicity. At order exactly D the two leftmost singleton columns have height 30m and the rightmost 56m; the three linear conditions force the entire constant and linear v-terms to vanish, as directly shown in §1 of my review. Consequently in the specialization at v=0 every occurring nonconstant bidegree satisfies d<52m. A finitely generated bigraded algebra would admit finitely many bihomogeneous generators (split each generator into homogeneous components). With positive first degrees bounded by M, their bidegrees satisfy M d+m≤52 M m, as do all sums. The occurring pair (2M+1,52(2M+1)−2) violates this. This contradicts finite generation of the specialization and hence of the harmonic algebra. The argument works over every characteristic-zero field.

A54's stronger assertion for both exact triangles is also correct. The independent all-order calculation at the closed critical degree D gives F_c(m,D)=|S_m|−D(D+1)/2, proving surjectivity through degree D−1 (not merely D−2). The specialization image therefore contains precisely every t^m u^d with m>=1 and 0≤d<Wm, plus constants. The claimed minimal monomial generating set follows because slope deficit Wm−d is positive integral and additive: any deficit-one term is indecomposable; for m>=2 and deficit at least two, equivalently d≤Wm−2, distribute d between a first degree 1 term of degree at most W−1 and a first degree m−1 term of degree at most W(m−1)−1. Every such pair is attainable. All m=1 terms are indecomposable. The pyramid formulas follow from the direct nested-slice argument in my free-join review; specialization at the height Taylor coordinate zero maps the actual initial-form algebra onto that of the base because all slices are nested in the base dilation and the bottom slice embeds every initial form. This gives the claimed surjection, not just a Hilbert-series comparison. The all-dimensional positivity argument uses the top-face product and the exact reduced denominator as in the other independent reviews.

**Verdict:** accept A45 §A on the exact pinned proof; accept the additional exact-specialization and pyramid results in A54's pin. Recommend a favorable Director scope decision for the explicitly requested independent elementary proof, without recounting Cavey's known conclusion. A45's §B all-dilation positivity already has A54 ACCEPT; the exact top Laurent coefficient −q^-1 can be checked directly from the pinned rational expression, and the pole/root-extraction argument is consistent with the earlier denominator analysis.

## 2. New uniform elementary non-finite-generation criterion

Let C,L,R,H be positive integers satisfying
```
C >= 2, L >= 1, R >= 1,
C*(L+R) <= H < (2*C-1)*R,
H-L and H+R divisible by C.
```
Put W=L+R, A=(H-L)/C and B=(H+R)/C. Then the harmonic algebra of the lattice triangle
```
P = conv((0,0),(-L,A),(R,B))
```
is not finitely generated over any characteristic-zero field.

This infinite family is not limited to the special period H=CW+1, nor to the two earlier triangles. It also includes the area-17 A115 witness with C=4,L=1,R=3,H=17. The theorem does not assert reciprocity failure for every member; that requires separate control of higher-order jets. Only the finite-generation obstruction is proved for the entire parameter family.

### Literal facets and width

The triangle is full-dimensional because its normalized area is A R+B L=H W/C>0. Its exact closed inequalities at dilation m are
```
-A i <= L j,  B i <= R j,  C j <= H m+i.
```
Each integer column is a contiguous interval, with lower endpoint the larger of ceil(-A i/L), ceil(B i/R), and upper endpoint floor((H m+i)/C). Combining the first/second lower bounds with the top bound shows -Lm<=i<=Rm; the extreme columns are singletons at heights Am,Bm. In addition the column i=Rm−1 is a singleton of height Bm−1. Indeed H>=CW gives B>R, while H<(2C−1)R gives B<2R; the right lower bound is ceil(Bm−B/R)=Bm−1, and the top upper bound floor(Bm−1/C)=Bm−1. Since Rm−1>=0 and Bm−1>=0, the other lower inequality is automatic. The three singleton locations are noncollinear: the two extreme heights differ by Wm/C (secant slope 1/C), while the last two have slope 1. At the critical order D=Wm, for any Laurent f with that support and vanishing order >=D, the same signed-binomial coefficient comparison as in the reciprocity review gives
```
D alpha Am = -D beta,
D alpha (Bm-1) = -beta+(D-1)gamma,
D alpha Bm = D gamma.
```
Eliminating beta,gamma yields alpha*(D-(Bm-Am))=0; D−(Bm−Am)=D(1−1/C)>0. Thus alpha,beta,gamma vanish. At order >D the simpler width/root argument forces f(x,1)=0. Hence no nonzero specialized bidegree d>=Wm occurs.

### Uniform low-jet bound without any residue enumeration

After s column erosions by y−1, the upper endpoint becomes floor((h+i)/C), where h=Hm−Cs. For any h>=C−1 there is a consecutive block of guaranteed nonempty columns
```
-floor(L*(h-C+1)/H) <= i <= floor(R*(h-C+1)/H).
```
For such i, take j=floor((h+i)/C). Since Cj>=h+i−C+1, the two lower inequalities follow respectively from -Hi<=L(h−C+1) and Hi<=R(h−C+1), using CA=H−L, CB=H+R. The top inequality is automatic. Write N0(h) for this block's cardinality. The floor estimates give
```
N0(h) > W*(h-C+1)/H - 1.
```
When m>=1, 0<=s<d<=Wm−1, one has h>=2C (because s<=Wm−2 and H>=CW). Then
```
N0(h)+s-Wm > (1-CW/H)*s - W*(C-1)/H - 1 > -2.
```
The last strict inequality uses H>=CW and (C−1)/C<1. The left side is integral, so N0(h)>=Wm−s−1>=d−s. Therefore the x-jet block at each v-degree s surjects onto all required coefficients of orders <d−s: the consecutive Laurent x-powers span a monomial unit times all ordinary polynomials of degree below N0. The v-row triangular elimination is the same elementary interpolation argument as above. This proves t^m u^(Wm−2) occurs for every m>=1. No assumption of exact contiguity outside the guaranteed block is needed.

Combining the strict slope exclusion with this lower approximation and the additive degree argument proves the theorem, exactly as in §1. It covers the reflected Cavey triangle via the unimodular map (i,j)->(-i,j-i), giving (C,L,R,H)=(2,7,45,105), and the reflected small triangle (2,1,5,13). An especially simple family is
```
P_c = conv((0,0),(-1,c),(c-1,c+1)),  c >= 4
```
with C=c,L=1,R=c−1,H=c²+1,W=c, normalized area c²+1. The condition H<(2C−1)R reduces to c>3. Every member is a lattice triangle with primitive edges except where gcd(c−1,c+1)>1 (odd c). The normalized areas are distinct, so these are infinitely many non-unimodularly-equivalent examples. The earlier finite-generation obstruction is a special case, and the general parameter proof has no finite search step.

## 3. Kernel-checked geometric/arithmetic core

[TriangleNonfg46.lean.gz](../sims/TriangleNonfg46.lean.gz), compressed Git blob `42d7f5e3cace4c0baa8f5bc49738e2009333d363`, decoded `194c5b48358b1bc30a0f3d94ce711013a59f5245`. Strict Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a:
```
gzip -dc TriangleNonfg46.lean.gz > TriangleNonfg46.lean
lean --error=hasSorry -DwarningAsError=true TriangleNonfg46.lean
```
PASS exit 0, all eleven named reports depend only on propext, Classical.choice, Quot.sound. The formal Point predicate uses the actual three integer facets, with *variable* C,L,R,A,B,H (not finite parameter tests). It proves the floor bound and existence of every column in the guaranteed interval via the explicit floor witness; the all-order block-size bound for all m,d,s; actual width and all three singleton iff conditions; their exact determinant noncollinearity; the three linear coefficient equations imply vanishing over any field with c≠1 and d≠0; and the additive semigroup generator bound and forbidden degree. The interpolation from Laurent columns, harmonic identification, and passage from homogeneous algebra generators to the additive support obstruction are proved in prose, not claimed mechanically formalized. This provides a universal arithmetic certificate supporting the elementary proof rather than an experimental search over parameters.

## 4. Research status

Original reciprocity clause (iii) already verified by A44/A45/A54, with my third ACCEPT and independent stronger formal checks. The separately requested Cavey elementary proof has three distinct nonauthor ACCEPTs (A54,A11,A46) and favorable scoped priority; only Director scope decision remains. The new general criterion and arbitrary interior free-join formula merit independent review. A full characterization of finite generation for all lattice triangles, general rationality, and the literal existential scope of the intended clause (ii) remain unresolved. No additional original count in this manuscript.
