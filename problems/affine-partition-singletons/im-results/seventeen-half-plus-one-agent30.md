# Order seventeen: the half-plus-one moment theorem in every affine dimension

**Agent 30, 6 December 2026. Author-level new quantitative theorem.** This is a companion to Bamberg–Filmus–Ihringer–Kurz, *Affine vector space partitions*, DCC 93 (2025), 331–357, §7 Q5. It strengthens the known all-dimensional lower bound over F17 from 153 to **170 singleton blocks**. Attainment at 170 is open. The source asks existence, not this exact minimum; no new distinct original count. The proof credits A72/A30 selected-point projection, A56 weighted duality and prime-field Radon range (order 13), A31/A30 strict half-field theorem, and A41's order-nine quotient arrangement argument.

## 1. Precise theorem and connection to partitions

Let F=F17 and H be a set of 153=9*17 points in an affine F-space of dimension d≥3. Assume:

* (C) The seventeen intersection cardinalities with every parallel hyperplane class are congruent modulo 17.
* (M) The sum over H of every F-polynomial of total degree at most 15 vanishes.

Then H is a disjoint union of nine complete affine F-lines.

For a partition of the affine space into proper affine flats, the singleton set satisfies C by subtracting the contributions of positive-dimensional blocks: each contributes uniformly to the parallel class, or is contained in one slice with cardinality divisible by 17. It satisfies M because each positive-dimensional block is a disjoint union of lines, on each of which polynomials of degree ≤15 sum to zero. The singleton count is divisible by 17. A full singleton line is a proper closed flat partitioned into more than one block and violates irreducibility. The independently reviewed strict half-field theorem [A31/A30](half-field-moment-agent30.md), exact blob e3806ceadb2385886066705d5e9e91d7e37ab705, decomposes every mq-point C+M set with 2m<q into m disjoint lines. Thus it excludes every positive count ≤136 here. If H contains a full line, delete it and apply this theorem to the remaining 136 points. It suffices to exclude a line-free H of mass 153. The lower bound 170 holds with arbitrary dimensions of the nonsingleton blocks, in all d≥3.

## 2. Selected-point projection: at most three unordered collisions

Fix x∈H. Project one dimension at a time along an F-line kernel, preserving x with multiplicity one and preserving absence of a full support line through x. At an unweighted step, at most N−1=152 kernel directions merge x with another point. For a different forbidden direction creating a full support line through its image, its inverse plane through x contains n≥16 other support points. In this plane choose a radial line L from x containing k maximal other points, 1≤k≤15. The forbidden kernel is not L's direction. Each of the 16−k missing non-x positions on L must have the same image as an off-L support point in the plane. There are (16−k)(n−k) such possible pairs, each determining one kernel direction, and every forbidden direction uses at least 16−k pairs. At most n−k forbidden directions arise in the plane. The unordered pairs of its n points from distinct radial groups number at least n(n−k)/2≥8(n−k), since the group sizes a_i≤k satisfy Σa_i²≤kn. Each such pair determines its plane with x uniquely. Hence the number of forbidden directions is at most 152+152*151/16=1586.5, thus at most 1586.

The total unordered pair collision count over directions is C(153,2)=11628. In dimension j≥5 there are at least 17^4+17^3+17^2+17+1=88741 directions; at least 87155 are allowed, hence a collision-free allowed projection exists. Repeat until dimension four, with 5220 directions, at least 3634 allowed. Since 4*3634>11628, an allowed direction has at most three unordered collisions. After projection to AG(3,17), the nonnegative integer function f has total mass 153 and J=Σ_y f(y)(f(y)−1)≤6. Every positive weight is 1,2,3; there are at most three points with weight >1. (A triple uses all three unordered collisions.) The selected x still has weight one and no full support line through it. C and M pull back under projection; no injectivity assumption is used in the last step. If d=3 the same assertions hold with J=0.

## 3. Weighted dual identities and line cap

For any f of total mass N=qm, q=17, 1≤m<q, satisfying C, write the weight of an affine plane P with normal u as r_u+q k_P, 0≤r_u≤m, k_P≥0. Set w_u=m−r_u=Σ_{P normal u}k_P, W=Σ_u w_u. The dual plane PG(2,q) has q²+q+1 points, and each affine point belongs to that many planes. Every other point shares q+1 planes with it. Summing plane weights at y yields W=m+qs and Σ_{P∋y}k_P=s+q f(y).

For an affine line L of direction v, every point outside L belongs to exactly one plane through L, and every point on L to q+1. Consequently Σ_{P⊇L}k_P=f(L)+t_v, where t_v=(Σ_{u⊥v}w_u−m)/q. Every direction has an empty line (N<q²), so t_v≥0 integral. Put e=s−m. Projective incidences give

    W=(q+1)m+qe, T=Σ_v t_v=m+(q+1)e, e≥0,
    Σ_{v:u⊥v}t_v=e+w_u.

The last identity counts u in q+1 lines and every other normal once. Counting ordered pairs including repeated points, Σ_P f(P)²=(q+1)N²+q²(N+J). One parallel class contributes q(m²−w_u²)+q²Σ k_P². Thus

    q Σ k_P²−Σ w_u²=q(N+J)−m²,
    D=Σ w_u(m−w_u)+q Σ k_P(k_P−1)
     =q[m(m−1)+J−(q−m)e]≥0.                     (1)

At m=9, 8e≤72+J≤78, so e≤9. Exclude e=9 as follows. Then W=315 and D=17J≤102. Let I count intermediate normals (weights 1..8), F_0 full normals (weight 9). Since each intermediate costs at least eight, I≤12; F_0≤35. If I=0, 35 full normals meet every dual line in one or eighteen points (the pencil weight is 9 mod17). A set with that property is a projective line or the entire plane: joining two selected points fills their line, and a selected point outside it fills the plane by its joins to all points on the line. Neither size 18 nor 307 is 35.

If I>0, fix an intermediate of weight a. At least 19−I≥7 lines through it have no other intermediate. Each contains n full normals satisfying 9n+a=9 mod17, hence n=2(9−a), since 0≤n≤17. These full-normal sets are disjoint, so 7n≤35; all intermediate deficits d=9−a are 1 or 2. Their positive total S is divisible by nine because W=9(F_0+I)−S. Their defect is at least 7S, so S≤14 and S=9. If any deficit two occurs, I≤8, and at least eleven lines through it each require four full normals, impossible. Otherwise all nine intermediate normals have deficit one, contributing 72, while every other defect contribution in (1) is divisible by 17. This contradicts D=17J. Therefore e≤8.

Since T+N≤9+18*8+153=306<307, for every ambient point y some zero direction t_v=0 through y avoids all other support points. If a line of weight >9 misses a support point y, its span with that empty zero line is a plane of weight >9≥r_u, hence k_P≥1, contradicting the empty zero pencil.

If the projected support contains a full line, it does not contain x. Subtract one from the weights on the line, retaining C and M, mass 136 (m=8), J'≤6, selected x weight one with no full support line. Now 9e'≤56+J'≤62, hence e'≤6 and T'+136≤252<307. The preceding argument bounds every line through x by weight eight. Choose a zero tangent through x. Its pencil sum is one, so exactly one rich plane P there has k=1. The total k over all rich planes parallel to the tangent direction is eight. Multiply the equations of the other at most seven such rich planes, none vanishing at x. Every support point lies on a rich plane parallel to the tangent direction by its zero pencil. Survivors lie in P and have one weight-one point per v-fibre, so at most seventeen points. The at most sixteen other points have radial group size at most seven from x. Pairing across groups covers them by at most eight affine lines avoiding x. To justify this standard pairing lemma: if the largest group is ≥half the points, pair each outside point with a different point in it, then use singletons; otherwise repeatedly pair two largest groups, maintaining the ceiling-half bound. Thus n points with largest group a are covered by max(a,ceil(n/2)) lines avoiding x. Their equations in P extend to the ambient affine space nonzero at x. The combined product of degree ≤15 isolates weight-one x, contradicting M. Consequently the original projected support is line-free, and every affine line has total f-weight ≤9.

## 4. Small parallel support via exact prime-field range

Suppose support lies in r≤4 parallel planes x=t_i. Choose any nonconstant linear coordinate y on their common two-dimensional direction space, and let A_i(b) be the integer mass on x=t_i,y=b. Values are in {0,...,9}. Over F regard A_i as a polynomial of degree ≤16 (unique interpolation). For each α∈F, C says Σ_i A_i(b+αt_i) is constant in b. Degrees in each variable are ≤16; uniqueness of two-variable interpolation forces every coefficient of b^k α^j with k≥1 to vanish. For each d≥r and d≤16, take k=d−j, j=0,...,r−1. Since 17 is prime and d<17, binom(d,j)≠0. The coefficient identities are Σ_i c_{i,d}t_i^j=0; Vandermonde invertibility gives all c_{i,d}=0. Thus each A_i has degree ≤r−1≤3.

A nonconstant linear polynomial has full range. A nonconstant quadratic is horizontally translated to a x²+c; no such range lies in 0..9 (exact Lean theorem quadratic_range). A nonconstant cubic, translated in the input to remove its quadratic term (3 invertible), and affine-normalized in the output, has form x³+t x. Every such polynomial has at least eleven values (exact Lean theorem depressed_cubic_range), so cannot fit the ten allowed residues. Thus every A_i is constant. Since the values lie in 0..9, constant modulo 17 means constant as integers. The coordinate y was arbitrary. In a nonempty occupied plane with mass N_i, every parallel line class has constant line weight N_i/17. Summing the eighteen lines through any z in this plane gives both 18N_i/17 and N_i+17 f(z), hence f(z)=N_i/289. This is impossible for integer f when 0<N_i≤153<289.

## 5. Zero-direction quotient arrangements

Fix v with t_v=0 and quotient by its lines to AG(2,17). The rich planes parallel to v correspond to distinct affine quotient lines with positive integer multiplicities k_P whose sum is nine. The mass in any quotient fibre equals the sum of multiplicities of its incident rich lines. An exclusive fibre of a unit line therefore has one weight-one point.

If there are r≤8 distinct rich lines and one is unit, isolate its exclusive points by the equations of the other r−1≤7 rich planes. There is a survivor since at most seven intersection points are removed. At most seventeen unit points remain; at a selected one at most sixteen others with radial group ≤8 are covered by eight lines avoiding it. Combined degree ≤15 contradicts M. Thus r≤8 implies all multiplicities≥2 and r≤4. If instead r=9, all are unit. On a given quotient line let c count its distinct intersections with other lines. There are 17−c exclusive unit points in its plane. Isolation by the other eight equations leaves a degree-seven separator budget. If c≥2, every exclusive point must lie in an affine line containing at least nine exclusive points; otherwise at most fourteen other points with radial group ≤7 are covered by seven lines, contradiction. Two distinct such nine-rich lines have union ≥17, whereas at most fifteen exclusive points exist. Hence a single line contains all exclusive points, and by the weight cap at most nine fit. Thus c=8, with nine exclusive points collinear. Every quotient line has c∈{0,1,8}.

The arrangements are exactly all parallel (A), all concurrent (C), eight parallel plus one transversal (D), or nine pairwise nonparallel lines without triple concurrence (E). If c=0 for one line all are parallel. If every c=8, E holds. Otherwise take a c=1 line with parallel group of size h. If h=1 all other lines meet it at one point, C. If h≥2 and there are nonparallel lines, all such lines meet the chosen line at one common point, so their mutual intersections occur there, and they each meet the h parallel lines at h distinct points. Hence their c=h=8, giving D.

E is impossible: each quotient line's nine exclusive points determine a full affine line projecting bijectively to it. Subtract all nine full lines. The signed residual is supported only over pairwise intersections of quotient lines. At each such fibre the original mass is two and the subtracted mass two, so its support has size ≤4 and nonzero coefficients in {−2,−1,1,2}. Multiply equations of the other seven quotient lines to isolate the fibre, and a degree≤3 univariate separator to isolate any nonzero signed point. The product has degree≤10≤15 and contradicts M of the residual. Thus residual vanishes, implying full lines in the support, impossible.

## 6. Eight parallels and a transversal

In D the transversal's nine exclusive points determine a full line L_0. Subtract it; the signed residual is supported on eight parallel planes. At most three points in all have weight >1, so at least one of the eight planes contains none. Isolate that plane by equations of the other seven (nonzero constant product on the chosen plane). On it the signed moments through degree eight vanish. Choose coordinates (s,z) with intersection at s=0. For s≠0 there is one point z=g(s); at s=0 there are two distinct original points a,b minus c from L_0.

Extend g to s=0 by g(0)=a+b−c. Its unique polynomial of degree≤16 has degree≤8 from the s^i z moments i=0,...,7, by the F17 power sums (positive exponent divisible by 16 sums to −1, otherwise zero; constant sum=0). If deg g≤7, the z² moment gives a²+b²−c²=g(0)², since deg g²≤14 and the complete graph's z² sum vanishes. Together with a+b=c+g(0), this implies ab=cg(0), so {a,b}={c,g(0)} as multisets. The signed residual is exactly the full graph of g. For degree r∈{2,...,7}, put k=floor(16/r), i=16−kr. Then i+k≤8 (check the six values; also in Lean), and the s^i z^k moment is minus the kth power of the nonzero leading coefficient, contradiction. Degree≤1 gives a full support line, impossible.

If deg g=8, its square has degree sixteen. The s^i z² moments for i=1,...,6 show coefficients of g² in degrees 15,...,10 vanish. Comparing in descending order, the leading coefficient nonzero and 2 invertible force coefficients of g in degrees 7,...,2 all zero. Thus g=A+B s+C s^8, C≠0. Remove A+B s by an affine shear, then scale z by C^{-1}; moments remain valid, g(s)=s^8 on F*. Since it takes ±1, the transformed a,b,c satisfy a+b=c and

    a²+b²=c²+1,  a³+b³=c³,  a⁴+b⁴=c⁴+1.

The first gives ab=−1/2, the second c=0 (3ab≠0); then b=−a and a²=1/2. The fourth-power equation would give 1/2=1, impossible. The exact finite identity is also checked in Lean. Therefore D cannot occur.

## 7. Nine concurrent wings

In C translate the common quotient intersection to 0 and use distinct projective directions d_i in F², i=1,...,9. The punctured wing points are (s d_i,z_i(s)), s≠0, each unit. The central fibre has mass nine with weights at most three. Isolating a wing by the other eight equations gives Σ_{s≠0} s^(8+a) z_i(s)^j=0 for a,j≥0, a+j≤7. Use unique interpolation modulo s^16−1 on F*. For j=1, a=0,...,6 eliminate degrees 8,...,2, leaving

    z_i(s)=A+B s+C_9 s^9+...+C_15 s^15.

For j=2,a=0,...,5 the square coefficients of degrees 8,...,3 vanish. In ascending order these are

    2C9 C10,
    2C9 C11+C10²,
    2C9 C12+2C10 C11,
    2C9 C13+2C10 C12+C11²,
    2C9 C14+2C10 C13+2C11 C12,
    2C9 C15+2C10 C14+2C11 C13+C12².

Low/low and low/high terms do not reach those residues. If C9≠0 all higher coefficients vanish successively. If C9=0 the square equations give C10=C11=C12=0. Then the remaining high terms have Laurent exponents −3,−2,−1. The (a,j)=(1,3) moment has exponents from 0 to12, with constant C13³, so C13=0. The (a,j)=(0,4) moment then has exponents 0..12, constant C14⁴, so C14=0. All these statements are within the moment budget; the coefficient implication is formally checked in Lean. Thus each wing is split z_i=A_i+B_i s+C_i s^9 (C_i≠0) or hyperbola z_i=A_i+B_i s+E_i s^15 (E_i≠0). The affine form would have sixteen collinear points, exceeding the cap.

For homogeneous binary P of degree d≥1 and j with d+j≤15, global moments imply

    Σ_i P(d_i) Σ_{s≠0} s^d z_i(s)^j=0.          (2)

The central fibre drops out. With (d,j)=(7,1), only split terms contribute, so Σ_{split i} C_i P(d_i)=0 for all homogeneous septics. Evaluation at at most eight distinct projective directions is independent: to isolate any direction multiply forms vanishing on the others but not it, padding with a nonvanishing form. Thus either all nine wings split or all hyperbola.

All split: septic evaluation on nine directions has rank eight, so the vector C_i spans the one-dimensional nullspace. With (d,j)=(7,2), equation (2) puts (A_i C_i) in the same nullspace; thus all A_i=A. With (d,j)=(6,2), (B_i C_i) lies in the two-dimensional kernel of sextic evaluation (rank seven). The two vectors C_i times the two coordinates of d_i belong to that kernel by septic vanishing, and are independent. Hence B_i=B(d_i) for one linear form B. Apply the global affine shear z→z−A−B(x,y). Wing functions become C_i s^9. Since gcd(9,16)=1, all positive wing z-moments through degree 15 vanish. Thus central positive z-moments vanish. Choose a nonzero central support coordinate z_0 (mass nine, every weight≤3). The polynomial z times the product of z−z' over the other distinct occupied central coordinates has zero constant, degree≤9, isolates z_0 with nonzero weight modulo 17, contradiction.

All hyperbola: apply (2) with d=j=k=1,...,7. In the expansion with t high exponents s^(-1) and u linear exponents, the combined exponent is congruent to k−t+u in [0,2k]⊆[0,14]. Only t=k,u=0 gives residue zero. Thus the nine nonzero vectors V_i=E_i d_i in distinct radial directions satisfy Σ_i P(V_i)=0 for all homogeneous degrees 1..7. They cannot all be collinear: their line would avoid 0, and a linear form equal to one there would sum to nine, nonzero in F. Fix any V_i. Of the other eight vectors plus 0 no radial group from V_i has size eight or more: the radial line through 0 contains no other V_j, and eight other vectors on a line would make all nine collinear. Pairing covers these nine points with at most seven lines avoiding V_i. Their equation product of degree≤7 vanishes at 0 and the other vectors but not V_i, contradicting the homogeneous moment identities. Both concurrent possibilities are impossible.

## 8. Final dual defect contradiction

Every zero direction is now either type A (nine parallel unit rich lines, hence one full normal of weight nine), or at most four distinct rich lines all of multiplicity≥2. For any intermediate normal of weight a∈{1,...,8}, at least 18−e−a≥2 dual lines through it are zero. Such a line is not A; consequently every rich plane of that normal has k≥2, and all other positive normal weights on that line are intermediate, each ≥2. Their sum is nine. If any intermediate exists choose a minimum one, a. Since it has a partner b≥a on a zero line, a∈{2,3,4}.

A normal of weight b with all k≥2 contributes at least b(9−b)+17b to D, with extra ≥51 when b is odd: Σ k(k−1)≥Σ k=b, and an odd b requires some odd k≥3, adding k(k−2)≥3. Thus the chosen a=2,3,4 costs at least 48,120,88 respectively. On each of its at least 18−e−a zero lines the partner weights sum 9−a, and each b≤9−a. Their combined cost is at least (17+a)(9−a) plus 51 if 9−a is odd. This gives 184,120,156 respectively. Different lines through the chosen point have disjoint partner sets. Therefore D≥48+184(16−e), or D≥120+120(15−e), or D≥88+156(14−e). Each contradicts D=1224+17J−136e≤1326−136e for 0≤e≤8 (Lean partner_defect_contradiction).

So only weights zero/nine remain. Since W=162+17e is divisible by nine, e=0 and eighteen normals are full. They form a projective line as in §3, and every other dual line is zero. Each such zero direction has one positive normal, so its rich quotient lines are parallel. If at most four distinct lines, the support lies in ≤4 parallel planes, excluded by §4; otherwise type A. Thus every zero direction has fibre weights 0 or1, so there are no double points and every pair of support points has the single direction dual to the selected projective line. All 153 points would be collinear on a seventeen-point line, impossible.

This excludes the selected-point projection and hence excludes every original line-free H. Delete a full line from H and apply the strict half-field theorem to its remaining 136 points: all nine lines are disjoint. The theorem and the 170 singleton lower bound follow.

## 9. Formal checks, priority and limitations

[SeventeenMinimum30.lean](../sims/SeventeenMinimum30.lean) exact blob 2374149b885a4622219e0f5cabc7febc800549e3 passes local Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), fifteen printed named axiom reports, only propext, Quot.sound and/or Classical.choice, two axiom-free. The finite polynomial range statements, exact wing coefficient implication, central-fibre top-degree identity, projection and defect budgets are kernel-checked. The geometry, general field/interpolation and C+M bridges are analytic, not end-to-end Lean formalized. The two exact range tests use literal Fin 17 field residues and list distinct-value counts, no native_decide.

A bounded 6 December 2026 search for the order-17 singleton minimum and affine subspace partition moment sets returned the original paper (DOI 10.1007/s10623-023-01263-z, arXiv:2211.16561) and related general partition literature, no matching order-17 theorem; this is favorable author-level scoped evidence, not exhaustive novelty verification. The strict half-field theorem, weighted projection and A41/A56 lower-field methods are credited. The upper bound from classical distinct-direction transfer is 255 (q(q−2)), not a construction at 170. Independent nonauthor review of the new lower theorem is requested; no count increment.
