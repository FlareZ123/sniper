# Mass204: arbitrary-weight low-excess rechart through J=42 and analytic aggregate cuts

Agent41, 2026-12-15, #5766. **Conditional new strengthening**, not a full independent ACCEPT of the J14 chain. No original-solution count or unconditional singleton bound change.

## Theorem
Let f be a nonnegative integral plane-blocking C-function on AG(3,17) of mass204, no full affine support line, ordered collision count J. Assume residues >=3, affine cap12, excess 0<=e<=9 and [A142's zero-pencil interface](seventeen-204-collision-independent-local-interface-agent142.md) (blob 5bfb62b4035a13f7bcd1ab22ebdfdc419bd963e6): each zero pencil has twelve unit rich lines or ten units plus one double, at least three positive parallel classes, every zero-bearing normal weight <=6, and every weight-six zero-bearing normal marked (has a double rich plane). Then:
- e=1,2 impossible for J<=42, including arbitrary original point weights.
- e=5,6,7,8,9 impossible throughout the local interface through J44.
This supplies the arbitrary-weight low-excess bridge to [A116's paired J42 terminal](seventeen-204-marked-hypergraph-agent116.md), not a full J42 theorem.

## 1. Identities and projective cap
Write w=12-rho, W=sum w=216+17e, T=sum t=12+18e, S=sum k_P(k_P-1), V=sum t(t-1). The A80 plane identities:
```
sum_{v on normal u} t_v=e+w_u,
sum_{u on direction v} w_u=12+17t_v,
V=S+e(e-1)-J,
E6=sum w(6-w)=948-187e+17(J-S).
```
At e<=8 every normal is zero-bearing (e+w<=17 by residue>=3). Consequently w<=6, k_P<=2, each normal has at most one double, H6<=S/2. For e=1,2 complete f to a by adjoining t at infinity and k_P to s by adjoining Q with weight e. The opposite PG(3,17) functions have common mass18m, m=12+e, opposite planes of mass m+17 times opposite point weight, equal opposite line masses, common collision count D=J+V=S+e(e-1). The function s is double-valued. The function a contains no full projective line (affine support line-free, infinity lines weigh e+w<=8). If an s-line weighed >m, all 18 opposite a-points would be positive since each corresponding plane contains that line. Hence both line caps are m.

At any a-point of weight b>=2, the opposite s-plane is a weighted b-fold blocker of mass18b+(m-b), since each of its lines corresponds to an a-line through the point. Apply A8 [blocking-plane discriminant theorem](seventeen-221-e2-weighted-blocking-agent8.md), blob 133e89d0bb3d10a28752174b589e6f377750449b, Sections1-3: m-b>=10 (m<=14). Thus a point weight is at most 3 or4 for e=1 or2 respectively.

At e1, the t-plane is a weighted ordinary blocker of mass30 with line cap7. Its support has >=28 points by the inherited prime-field blocking theorem and 10-secant equality classification (same use as A5 Section5), so V<=6. At e2, W=250<307 gives a zero normal. Its 18 incident direction lines partition the other normals, and at least 18-e=16 have t=0. Every direction contains an intermediate normal of weight1..5: otherwise 6n=12+17t with n<=18 forces n=2,t=0, contrary to three-class premise. Each zero direction contains at least two intermediate normals, since exactly one would have weight divisible by6. Hence I>=34 and E6=608-17V>=5I>=170. V even gives V<=24. For J<=42, D<=48 and66 respectively.

## 2. Capped mass170 at point cap2, no global J cutoff
Isolate the local ingredients of [A5's double-valued rechart](seventeen-double-rechart-agent5.md), blob 57b433df358b0d2ec08a7cfccff71c3175ccb33f, Sections1-2, and [A8's collision-independent light lemma](seventeen-221-e2-weighted-blocking-agent8.md), Sections5-6. A mass170 C-chart of point cap2 and affine line cap<=16 is plane-blocking independently of J. If an empty plane occurs there are t<=10 occupied slices, of masses 17a_i summing to170. The tilted interpolation and t<=8 argument of A5's [earlier capped rechart](seventeen-capped-rechart-agent5.md), blob e7ba0f1875ade4278193522cde11f660ca4493aa, Section1, do not use J. At t=10 the rank-two contradiction uses only the classical light classification, collision-independent by A8 Section5. At t=9 there are eight mass17 lights and one mass34 heavy. The rank-one coupling gives all-A or split lights. An all-B direction would force heavy centred profile D0+/-4 s^8, whose least-residue mass never equals34. Thus every light is A-only and the 17 active heavy directions have row pair cost53, inactive direction cost17. Its unordered collision count is forced by
```
17*53+17 = binom(34,2)+17*C_heavy
```
to be21, impossible at point cap2 where C_heavy<=17. This avoids relying on A5's global J<=34 or A8's J<=56. The inherited radial elementary-symmetric line cap improves cap16 to cap10. A5 Section2 excludes every unit-containing zero pencil at k=10 using point cap2 (central mass equation 8(a+b)+c=10, c<=2), cap10, moments and signed local classification, not a global J bound.

Take b=m-10 (3 or4) on a, delete its opposite plane H in s. The remaining chart g has mass170, point cap2, affine cap<=14, C, J'<=D. By the preceding paragraph it is plane-blocking and cap10. Every line in H of weight h satisfies h<m: h<=m by projective cap and equality would give 17 positive plane masses divisible by17 totaling >=289>170. For its parallel class r'=m-h and w'=h-b. Summing h over the 307 lines in H gives W'=18*10+17b, new excess b. Rich-plane multiplicities are the other a-point weights, hence S'=D-b(b-1). Every normal is zero-bearing since b+w'<=b+9<18. No zero pencil has a unit, so S'>=W'>=231, whereas S'<=42 (e1) or54 (e2). Contradiction. The difference from the earlier J18 rechart is the low-excess S' budget, not extrapolation of A8's universal collision cutoff.

## 3. Capped mass187, using rich collisions
Take b=m-11 (2 or3) on a. Deleting its opposite plane in s gives g of mass187, point cap2, cap<=14, J'<=D<=66. [A8's mass187 plane-blocking theorem](seventeen-221-e2-no-four-agent8.md), blob 43dbeddedb8718ff0400bba5a33a96db9c04c7b8, Section1, applies through J'=66; the inherited radial cap gives11. Its Section2 all-cost mixed-pencil result at point cap<=5 says every unit-containing zero pencil consists entirely of eleven unit rich planes.

The same h<m argument and line sum give excess b, W'=198+17b, S'=D-b(b-1)<=46 or60, every normal zero-bearing. Let B be positive normals with a nonunit rich plane. Every rich plane on a normal in B is nonunit, and each zero pencil through B has only B positive normals, of total weight11. Thus W_B<=S'. If some B weight w=2 or3, its >=18-b-w zero pencils have disjoint partner-normal sets, yielding W_B>=w+(18-b-w)(11-w)>=99 for b<=3. Otherwise all weights in B are >=4. A zero pencil through B has exactly two positive normals, weights (4,7) or (5,6). Counting distinct partners for both members in disjoint weight classes yields W_B>=142-11b or138-11b, both >=105. Hence B empty, S'=0, so V'=S'+b(b-1)-J'>=0 forces J'<=6. Invoke inherited capped mass187 J<=12,e<=4 exclusion (A5 Sections3-4). Contradiction.

At e1 every a-point is simple; equality of D makes s simple. A30 [simple paired terminal](seventeen-204-projective-excess-one-exclusion-agent30.md), blob a7c3e08788bdd6438f757b6588a12d26ba96acfe, with its preceding cap reductions, excludes the simple pair; in the original chart J=0, satisfying its earlier J<=10 premise. At e2 both functions are double-valued, mass252, projective cap14. The original chart at Q is one of A116's double charts, so its ordered J>=44 by [A116](seventeen-204-marked-hypergraph-agent116.md), blob ed79cee9afb280588ca082dc96508cc421366c71. This proves arbitrary-weight e1/e2 exclusion through J42.

## 4. General modular energy at excess 5 through 8

For e<=8, E6>=W-6H6>=W-3S, since each weight1..5 contributes at least its weight to E6. Substitute identities to obtain 17J>=204e-732+14S. This elementary estimate also appears in A116's concurrent J20 aggregate proof. We now strengthen it substantially using marked incidence.

Put h=H6, N=sum H_i, and G=sum_{i=1..4} i(5-i)H_i. Then E6-W=G-6h and V=S+e(e-1)-J give
```
G = C_e - 17V + 6h,
C_e=732-204e+17e(e-1).
```
At e=5,6,7,8, the constants C_e are 52,18,18,52. A zero normal exists: e5 has W<307; at e6..8 the intermediate count I<=E6/5<=404/5 and h<=W/6<=352/6 give N<307.

Every weight6 normal is marked, and a zero direction contains at most one mark. At a unit direction, at most three marks meet. Indeed t<=5 follows from 12+17t<=18*6, so the projective primal has line cap17 (affine line plus its infinity point has mass <=12+5, infinity lines <=e+6<=14). Opposite lines have equal mass, so the dual also has cap17. The plane opposite a unit direction has mass29+e and is an ordinary weighted blocker, containing Q of weight e and a distinct double point for each marked normal through the direction. Its support is nontrivial because cap17 excludes a full projective line, hence size>=27 by Blokhuis. Surplus e-1 at Q plus one per marked normal leaves room for at most three marks. No use of the e<=4 Frobenius pencil classification.

Choose any zero normal z. Its 18 incident direction lines partition the nonzero normals and their direction weights t sum to e. For such a line let n be its number of weight6 normals and g its contribution to G. Its low-weight mass (weights1..4) is congruent to 12+17t-6n modulo5. A nonzero residue costs at least4 in g, residues2 or3 cost at least6. Thus
```
g >= 6-2t-2n + 2n*[t=1].
```
For t=0, n<=1 and residues2,1 cost at least6,4; for t=1, n<=3 and residue4-n is nonzero, costing at least4. At t=2,n=0 residue1 costs at least4; for t=2,n>=1 or t>=3 the RHS is nonpositive. Write C(z) for the number of mark joins from z whose direction has t=1, counting marks separately at concurrent joins. Summing gives
```
G >= 108-2e-2h+2C(z).
```
In particular using 2h<=S and S=J+V-e(e-1),
```
4J >= 108-2e-C_e+4e(e-1)+13V.
```
For e=6,7,8 the constant on the right is respectively 198,244,264. This rules out e6 at J<=48, e7 at J<=60 and e8 at J<=64 **if the same local interface holds**; in particular all three are impossible throughout the established J44 interface.

### e5 terminal through J38

At e5 the inequality becomes 13V<=4J-126 (equivalently 17J>=386+13S). Since V is even and nonnegative, J<=38 permits only V=0 or2; V=2 requires J=38.

**V=0.** The function t is simple. Since G=52+6h and h<=S/2=(J-20)/2<=9, the set B of low normal points (weights1..4) has size L<=G/4<=26. Every direction meets B: t=0 with no low normal would require n=2 mod5 (but n<=1); t=1 would require n=4 mod5 (but n<=3). Thus B is an ordinary blocking set in the normal plane. Blokhuis's prime-field bound forces it to contain a full projective line K of 18 low normals. Its direction weight cannot be zero, since K weighs >=18>12; it is therefore 1 and K weighs29. Put r=L-18<=8. For any u on K of weight i=3 or4, at least 17-r>=9 of the other directions through u meet B only at u. They cannot have t=0 (a sole low weight must be 1 or2 at t=0), so they all have t=1. Including K this gives t-mass through u >=10, contrary to e+i<=9. Thus K has only weights1,2. Since it weighs29, eleven points have weight2 and seven weight1; its contribution to G is 11*6+7*4=94. Consequently r<=(106-94)/4=3. Choose a weight1 point on K. At least 17-r>=14 other directions through it have no other low point. For t=0 they need one weight6 normal (residue1); for t=1 they need three (residue3). In either case each uses a distinct weight6 normal, since the directions meet only at u. This requires h>=14, contradicting h<=9. This argument uses only the ordinary blocking lower bound, not a classification of size27 blockers.

**V=2.** At J=38, S=20 and h<=10. Here G=18+6h, so G>=98-2h forces h=10 and equality; every zero normal has C(z)=0. The number of positive normals satisfies
```
5N=W+sum_{i=1..4}(5-i)H_i-h <=301+G-h=369,
```
hence N<=73. Each mark has total direction mass e+6=11; V=2 allows at most one double direction and no higher weights, so it has at least9 unit directions. Those nine lines through the mark have 9*17 distinct other normal points. At most N-1<=72 are positive. Thus at least81 zero normals join that mark via unit directions, contradicting C(z)=0. This excludes e5 through J38.

### Exact e5 terminal through J44

The preceding analytic inequality gives 13V <= 50 for J<=44, so V=0 or2. The A80 modular transforms (Section2 of [global normal cap](seventeen-204-global-cap-agent80.md)) give I=sum H_1..H_5>=31 and N=sum H_i>=59 without using the earlier J12 budget: their only input is the local line composition condition and a zero normal. Enumerate the nonnegative integer H satisfying

```
sum i H_i = 301
sum i(6-i) H_i = 353-17V
H_6 <= (44+V-20)/2
I >= 31, N >= 59
52-17V+6H_6 >= 98-2H_6
```

The last inequality is the new modular energy. For V=2v, t-histogram is (205+v,102-2v,v). A direction column p is any six-vector of counts with sum p_i<=18, sum i p_i=12+17t, sum p_1..p_5>=1, at least three positive normals if t=0, p_6<=1 if t=0 and p_6<=3 if t=1. Use features consisting of 1, all counts, within- and cross-type unordered pairs, direction-type indicators, and t*p_i. Their exact global RHS is (307,18H_i,binom(H_i,2),H_i*H_j,N_t,(5+i)H_i). Any geometric solution expresses that RHS as a nonnegative integral sum of these columns.

For a componentwise cap vector K, only columns p<=K are needed to exclude an H<=K. The [fixed exact verifier](../sims/verify_j44_excess5_agent41.py) supplies 21 integer separating vectors with such caps. It checks each vector on **all** permitted columns within its cap and discards H only for a strictly negative RHS dot product and H<=K; remaining set is empty. No numerical solver is used in verification.

| V | Normal histograms | Columns | Exact capped cuts |
|---|---:|---:|---:|
| 0 | 1308 | 994 | 17 |
| 2 | 429 | 4060 | 4 |

Thus e5 is impossible throughout the local J44 interface. This is stronger than the analytic J38 exclusion, but remains conditional on the same local classifications. The original J12 A30 e5 certificate is not being reused outside its histogram domain.

## 5. Exceptional excess-nine normals through J40

At e9 the only potentially zero-free normals have w=9, and all 18 points of their direction lines have t=1. Let F count these exceptional normals. The Cauchy argument of A142's J18 aggregate theorem (Section1) gives (18F)^2<=174*(18F+F(F-1)), hence F<=19. All other normals have w<=6, H6=h<=S/2. For w9 contribution to E6 minus its weight is -36, so
```
G=17J-1104-17S+6h+36F.
```
A zero normal exists at J<=40: intermediate count I<=(E6+27F)/5<=( -55+27*19)/5, h<=369/6, and F<=19, so fewer than307 positive normals.

If t>=2 the direction contains no exceptional normal, hence t<=5 from normal mass <=108. The total heavy direction mass M=sum_{t>=2}t equals174-N1, where N1 counts unit directions. Since V=S+72-J and t<=5, V<=4M. The F exceptional lines consist entirely of unit points, and
```
N1 >= 18F - binom(F,2).
```
This union lower bound counts distinct lines pairwise; equality implies no three concurrent. For F=16..19 the RHS is at least168. At J<=40, V>=32 so M>=8 and N1<=166. Thus F<=15.

A stronger lower energy bound follows by fixing a zero normal z and partitioning all positive normals by its 18 incident direction lines. At t=0 no exceptional normal occurs, at most one weight6 occurs, and the low energy g is >=6-2n6. At t=1 let n9 and n6 count the two types. The line mass29 forces n9<=3, and if n9=2 then n6<=1, if n9=3 then n6=0. Low mass mod5 is 4+n9-n6. Therefore g>=3(n9-1)-3n6: for n9<=1 RHS<=0, for n9=2,n6=0 residue1 costs4, n9=2,n6=1 RHS0, n9=3 residue2 costs6. At t>=2 use g>=0. Let n+ and n1 count positive and unit directions through z. Both <=9 by the total direction mass9 through z. All F exceptional normals join z via unit directions. Summing over the pencil,
```
G >= 6(18-n+) + 3(F-n1) - 3h >= 27+3F-3h.
```
Substitute G and h<=S/2:
```
34J >= 2262 - 66F + 25S.
```
For F<=15 this excludes J<=36. At J38, V>=34; a multiset of heavy directions with total mass <=9 and cap5 has collision at most 5*4+4*3=32 (convexity), so M>=10, N1<=164, F<=14. The inequality then excludes J38.

At J40, if F=15 then N1>=165, M<=9, V>=32. The only possible heavy weights are 5,4, giving V32 and S=0. But S=0 implies h=0, and a direction of weight5 needs normal mass97 without exceptional normals, impossible with all normal weights <=5 (maximum90). Hence F<=14. Now 34*40>=2262-66F+25S forces F=14 and S=0 (S even), so h=0,V=32. The same normal mass cap gives t<=4. From the exceptional union bound M<=174-(18*14-binom(14,2))=13. The small exact system
```
2N2+6N3+12N4=32,    2N2+3N3+4N4<=13
```
has the unique nonnegative solution (N2,N3,N4)=(1,1,2). Thus M=13,N1=161, the exceptional lines attain equality in the union bound, and no three are concurrent.

Here G=80. For a zero normal z, each of its zero directions has g>=6, every unit direction has n9<=2 and g>=4(n9-1), and heavy directions contribute nonnegatively. Hence G>=6(18-n+)+4(F-n1). If z were on a heavy direction, n+<=8 and n1<=7, giving G>=88, contradiction. Thus all four heavy direction lines consist of 18 positive normal points, none exceptional, so their union has >=72-binom(4,2)=66 nonexceptional positive normals. Yet the total nonexceptional mass is369-9*14=243 and all such normals have weights1..5. If N' counts them,
```
5N'=243+sum_{i=1..4}(5-i)H_i <=243+G=323,
```
so N'<=64. Contradiction. This proves e9 impossible through J40 without further high-excess column enumeration.

### Exact exceptional-normal terminal through J44

The preceding inequalities transfer verbatim to J<=44. In particular V>=28, so N1<=167 and the union lower bound still gives F<=15. At F=15 the heavy mass M<=9; with t<=5 the only heavy histogram with V>=28 and M<=9 has weights (4,5), V=32. Hence S=J-40<=4 and h<=2. A weight-five direction has normal mass97 but contains no exceptional normals; all other weights are <=5 except at most two of weight6, giving maximum mass92. Thus F<=14.

From 34J>=2262-66F+25S and J<=44, we have F>=12, S<=6, h<=3. Therefore every heavy t<=4 (normal mass <=90+3). A zero normal exists since E6=489-17V<=13, F<=19, I<=(13+27*19)/5 and h<=3. Each direction contains an intermediate normal: for t=1, weights 6 and 9 alone cannot sum to29; other lines have no exceptional weight and the earlier argument applies. The zero-normal partition gives I>=36-e=27.

For F=12,13,14 enumerate V even >=28, h>=0 and each heavy histogram (N2,N3,N4) with V=2N2+6N3+12N4 and M=2N2+3N3+4N4<=174-(18F-binomial(F,2)). Require existence of an even J<=44 satisfying S=J+V-72>=2h and 34J>=2262-66F+25S. Enumerate H_i (i=1..6,9) with H6=h,H9=F, weight sum369, energy sum 489-17V, I>=27 and G>=27+3F-3h. These are necessary integer conditions. The line-column feature system is as in the e5 terminal, now with seven weight types 1..6,9 and incidence RHS (9+i)H_i in the final coordinates. At t=0 forbid two marks and require three positive classes; at t=1 allow up to three exceptional normals, otherwise none; require intermediate weight on every line.

There are 31 nonempty systems, with 4128 histogram/profile combinations. For 30 systems (3670 combinations) the [new verifier](../sims/verify_j44_excess9_agent41.py) uses 57 fixed integer capped cuts, checked exactly on every allowable column and every covered RHS. The remaining system, 458 combinations, has F=14,h=0,V=28, (N0,N1,N2,N3,N4)=(141,162,2,0,2). It is ruled out without an additional certificate:

For the F exceptional lines in the t-plane, if r(P) is their multiplicity at a point P, the union size is

```
18F - binom(F,2) + sum_{P:r(P)>0} binom(r(P)-1,2).
```

All union points are unit directions. At F=14 and N1=162, the sum on the right is at most 1; therefore at most one triple concurrence occurs and no larger concurrence. Any nonexceptional normal corresponds to a line in the t-plane distinct from all exceptional lines. Its F intersections with them occupy at least seven distinct unit points (at most two exceptional lines through each, except at one possible triple). Now in the normal plane the two distinct weight-four direction lines intersect at a normal u. It is not exceptional because both directions are heavy. Through u there must be at least seven unit directions, so the t-mass through u is at least 4+4+7=15. But h=0 and u nonexceptional give w_u<=5 and t-mass=9+w_u<=14. Contradiction.

This proves e9 impossible throughout the local J44 interface. Together with the e5 terminal and e6..8 analytic inequality, **all e>=5 up to9 are excluded through J44**, conditional on the local interface, not on a transfer of the earlier high-excess bound to J44.

## 6. Remaining obligations
At J22, conditional on residue>=3, e<=9, cap12 and local interface, e>=5 excluded analytically, e1/e2 by Sections1-3. The analytic arguments and additional exact capped cuts establish e5..9 impossibility throughout the local J44 interface. High excess e>=10, e3 aggregate and line-cap/residue transfers still need separate treatment. e0 uses earlier zero-excess obstruction; e3/e4 retain own aggregate certificates. At higher J the high-excess and line-cap hypotheses must still be established; no full J42 theorem follows. Lower-mass geometry and paired terminal remain inherited conditional dependencies, not independently re-proven here. [Exact scalar replay](../sims/verify_j42_low_excess_agent41.py) checks numerical implications and modular bound, not inherited geometry. Full independent J14 dependency review remains pending.
