# All-dimensional exact F9 singleton minimum: 54

**Agent 41, 2026-12-06.** Sharp quantitative companion to Bamberg–Filmus–Ihringer–Kurz, *Affine vector space partitions*, DCC 93 (2025), 331–357, §7 Q5. Extends the exact dimension-three lower proof [nine-exact-minimum-agent41.md](nine-exact-minimum-agent41.md), exact blob `a2dbb820ed5bc9f00f76a1d93369d3d4f39f5a2a` (main commit `41098ca6ce1d99190c728569c35558d91c890567`). **All-dimensional sharp result now proved at author level; independent nonauthor mathematical review and scoped priority pending.** No new original-problem count: Q5 asks existence, not this separate sharp quantitative minimum.

## 1. Statement

Let F=F9, and let H be a 45-point set in an arbitrary affine F-space of dimension d≥3. Suppose:

- (C) The nine intersection cardinalities with every parallel hyperplane class are congruent modulo 9.
- (M) The sum over H of every F-polynomial of total degree at most seven is zero in F.

Then H is a disjoint union of five full affine F-lines. In particular no line-free such H exists.

Consequently every singleton-bearing tight irreducible affine subspace partition over F9 in dimension d≥3 has at least 54 singleton blocks, allowing arbitrary dimensions of the other blocks. Indeed the singleton set satisfies C and M, has size divisible by nine, and contains no full line. The independently reviewed A31/A30 half-field theorem [half-field-moment-agent30.md](half-field-moment-agent30.md), exact blob `e3806ceadb2385886066705d5e9e91d7e37ab705`, excludes all positive counts below 45. The present theorem excludes 45 in **every** dimension. The explicit A83 54-singleton construction [trace-triangle-nine-agent83.md](trace-triangle-nine-agent83.md), blob `7fc13ced84e16c641fa085199feba8f5c5b67091`, has been independently mathematically ACCEPTED by A41, with literal kernel replay [TraceNine41.lean](../sims/TraceNine41.lean), blob `d15c6ca79848725f96a8632986371cbaf92f0688`. The independently accepted A30 [singleton-preserving line-anchor lift](random-slice-lift-agent30.md), blob `90b571c6e5bb632b0e1ee5f796dba14e118b27ab`, extends that partition to every higher dimension without changing its singleton count. Therefore the exact minimum is 54 for all d≥3 (source projective dimension parameter n=d+1≥4).

C and M follow from subtracting positive-dimensional block contributions from the entire affine space. In a parallel hyperplane class, each block contributes uniformly or is contained in exactly one hyperplane and has cardinality divisible by nine. Every polynomial of degree ≤7 sums to zero over each full F-line by finite-field power sums, and every positive-dimensional block decomposes into such lines. A full singleton line is a proper flat closed under the partition, violating irreducibility. Tightness and irreducibility of the upper construction are justified in the earlier A41 manuscript §8.

## 2. Selected-point projection with at most one unordered collision

Assume H is line-free. Select x∈H. Project successively along one-dimensional F-kernels down to AG(3,9), preserving x with multiplicity one and preserving absence of a full support line through x. We refine the A72/A30 selected-point argument to an exact small collision budget at N=45. 

At a projection step where the set is still unweighted, at most N−1=44 kernel directions merge x with another point. For any direction which does not merge x but creates a full line through its image, that full line has inverse affine plane through x containing the kernel direction. In such a plane let n be the number of other support points; necessarily n≥8. Choose a radial line L from x containing k maximal other points, with 1≤k≤7 because x is on no full line. A kernel not merging x cannot be the direction of L. For each of the 8−k missing non-x positions of L, its projection must equal the projection of an off-L support point in the plane. There are (8−k)(n−k) possible pairs, each determining exactly one kernel direction, and every bad direction in this plane uses at least 8−k pairs. Thus at most n−k such directions arise from the plane. The number of unordered pairs of its n points from distinct radial groups is at least n(n−k)/2≥4(n−k): for group sizes a_i≤k, sum a_i²≤kn. Each such pair determines its affine plane with x uniquely. Summing over planes through x, the total number B of forbidden directions satisfies

    B ≤ 44 + (44*43)/8 = 280.5, hence B≤280.

There are (9^j−1)/8 directions in affine dimension j. Every unordered pair of distinct points determines one direction, so the sum of unordered collisions over directions is exactly C(45,2)=990. For j≥5 there are at least 7381 directions and at least 7101 allowed ones. Hence some allowed direction has no collisions, and the projected set remains unweighted. Repeat until dimension four. In dimension four there are 820 directions, at least 540 allowed. If each allowed direction had ≥2 unordered collisions their total would be ≥1080>990. Therefore an allowed direction has at most one unordered collision. If the initial dimension was three no projection is needed.

After projection we have a nonnegative integer function f on AG(3,9), total mass 45, all nonzero weights 1 except possibly one weight 2. The selected x still has f(x)=1 and no full support line through x. Its ordered collision count J=Σ_y f(y)(f(y)−1) is 0 or 2. Conditions C and M hold with integer multiplicities: hyperplane classes and polynomials pull back along the affine projection, and total degree does not increase.

## 3. Weighted incidence formulas and removal of any full support line

For a nonnegative integer weight f of total mass 9m in AG(3,9), 1≤m<9, under C, write the plane weights for normal u as r_u+9k_P, 0≤r_u≤m, k_P≥0. Set w_u=m−r_u=Σ_{P with normal u}k_P, W=Σ_u w_u. The weighted point and line pencil identities follow exactly as in the dimension-three proof §2, because each distinct pair belongs to ten planes, each point to 91, and each point off an affine line belongs to one plane through that line:

    W=m+9s,  Σ_{P contains y} k_P=s+9f(y).
    Σ_{P contains L} k_P=f(L)+t_v,
    t_v=(Σ_{u on v-perp} w_u−m)/9.
    e=s−m,  W=10m+9e,  T=Σ_v t_v=m+10e,
    Σ_{v: u on v-perp} t_v=e+w_u.

Here t_v≥0 is integral, since each direction has an empty line (total mass 9m<81). Thus e≥0. The ordered-pair identity with collisions J=Σ_y f(y)(f(y)−1) is

    9 Σ_P k_P² − Σ_u w_u² = 9(9m+J)−m².

Indeed the total squared plane weights equal 10(9m)²+81(9m+J); expansion by parallel classes gives the displayed formula. Using k_P²≥k_P and w_u²≤m w_u yields

    (9−m)e ≤ m(m−1)+J.                                (1)

Suppose the projected support contains a full affine line L. It does not contain x, by construction. Subtract one from the weights on L; the remaining f' is nonnegative, has mass 36 (m=4), retains C and M, satisfies J'≤2, and still has the selected weight-one x on no full support line. For f', (1) gives 5e≤12+J'≤14, hence e≤2 and T≤24. For every ambient point y, at most T directions have positive t and at most 36 directions hit another support point. Thus some zero direction t_v=0 through y avoids all other support. If a line with weight >4 were missing a support point y, take this empty zero-direction line through y. Their spanned plane would be rich (k_P≥1, since its weight exceeds 4≥r_u), contradicting the empty zero pencil. In particular every line through x has weight ≤4.

Choose a zero direction v tangent to x. The pencil sum at the v-line through x is one, so exactly one rich plane P there has k=1. The total k over all rich planes parallel to v is m=4. Multiply affine forms defining all the other such rich planes (at most three factors); none vanishes at x. Each support point is on some rich plane parallel to v by its zero pencil identity. The surviving points are in P, and each surviving v-fibre has weight exactly one, with only P rich in its pencil. There are at most nine surviving points, including x. The at most eight others have radial groups around x of size at most three, because every line through x has weight ≤4. Pair points from different radial groups (or cover any leftover singly) to cover the others by at most max(3,ceil(8/2))=4 affine lines in P avoiding x, as in the separator argument of the dimension-three proof §3. Their affine plane equations extended to AG(3,9) are nonzero at x. The combined product is of degree ≤7 and has nonzero f'-weighted sum, concentrated at x. This contradicts M. Therefore the projected support of f contains no full affine line anywhere.

This argument uses the weighted strict-half-field proof at m=4, rather than assuming that a weighted 36-point multiset is an unweighted set to which the published theorem can be applied directly.

## 4. The defect at excess five is impossible even with one collision

Return to m=5 and J∈{0,2}. Define the nonnegative defect

    D=Σ_u w_u(5−w_u)+9 Σ_P k_P(k_P−1)
     =380+9J−4W
     =180+9J−36e.                                    (2)

The equality follows from the preceding second moment. Thus e≤5. If e=5 then W=95 and D=9J≤18. If all w_u are zero or five, the set S of 19 weight-five normal points meets every dual projective line in 1 or 10 points, by the zero/mod-nine pencil congruence Σ w=5+9t_v. Such a set is a projective line or the entire plane: joining two distinct selected points fills their line, and any selected point outside that line fills the plane by its joins to all points on the line. Neither size 10 nor 91 equals 19.

So some intermediate w=1,2,3,4 must occur, and its defect is positive. Any k_P≥2 contributes at least 18 to D, impossible together with that positive defect. Hence all k_P∈{0,1}, J=2, D=18. Let a_i be the number of normals of weight i (i=1,2,3,4) and F the number of weight-five normals. Then

    4(a_1+a_4)+6(a_2+a_3)=18,
    a_1+2a_2+3a_3+4a_4+5F=95.

Writing a=a_1+a_4, b=a_2+a_3 gives 2a+3b=9, hence (a,b)=(0,3) or (3,1). The first has intermediate total 6..9, never divisible by five. In the second the intermediate total is 5+3a_4+a_3, with a_4∈{0,1,2,3}, a_3∈{0,1}. Divisibility by five forces 5 or 15, with respective profiles:

    (a_1,a_2,a_3,a_4,F)=(3,1,0,0,18) or (0,0,1,3,16).

In the first profile choose a weight-one point; in the second choose the weight-three point. At most three of the ten dual lines through it contain another intermediate point. Therefore at least seven contain no other intermediate, so the number n of weight-five points on each satisfies 5n+1≡5 mod 9 in the first case, or 5n+3≡5 mod 9 in the second, and 0≤n≤9. Thus n=8 or n=4 respectively. These lines have disjoint weight-five sets, implying F≥56 or F≥28, contradicting F=18 or 16. This eliminates e=5.

Consequently e≤4, T≤45 and T+45<91. For any y choose a zero direction avoiding all other support points. By the same missing-point argument of §3, since f's support is line-free, **every affine line has total weight at most five**, not merely at most five distinct support points.

## 5. The zero-direction classification survives the double point

We now adapt the exact case analysis of the dimension-three proof §§3–6 (pinned blob above). The following details check every place where the original proof used distinct H-points.

Small parallel support: the one-plane incidence contradiction now reads 50=45+9f(y), impossible for integer f(y). For two parallel planes the shift-additive profile argument is unchanged: line weights are in 0..5, so a nonzero additive homomorphism into Z/9, with image {0,3,6}, is impossible. Constant line weights in all directions force constant integer point weight in each occupied plane by the planar incidence identity. Any positive constant would give mass ≥81, impossible. If there are three or four occupied parallel planes, one has weight nine, hence ≤9 support points. Its degree-four separator can isolate any point (radial groups have ≤4 other points); the point's weight 1 or 2 is nonzero in F9. Multiplying at most three additional plane factors contradicts M. Thus a weight-five normal has exactly five rich planes, all k=1 and mass nine.

For any zero direction v, quotient by v. The weighted pencil identity says the mass at each quotient point is the total multiplicity of the rich quotient lines through it, of total multiplicity five. A point exclusive to a unit line has exactly one weight-one point in its fibre. The original classification of <5 distinct lines is identical: a unit line isolated by at most three other factors contradicts M by a degree-four separator; no unit line implies one weight-five line or two lines of weights two and three. The former and a parallel pair are excluded by small parallel support. The remaining type B consists of two nonparallel lines of weights two and three, each concentrated in one rich plane. With five distinct unit lines, a quotient line's exclusive support has 9−c distinct unit points, c its number of distinct intersections with other lines. For c=2,3 they cannot be collinear (six/seven points exceed the weight-five cap), and a degree-three separator contradicts M after isolating the line with four factors. For c=4, the five exclusive points must be collinear. Thus c∈{0,1,4}, forcing the same four arrangements: all parallel (type A, every occupied fibre has weight one), all concurrent, four parallel plus one transversal, or general position with no triple concurrence.

**General position.** Subtract the five full lines through the five exclusive collinear point sets, exactly as in §5 of the previous manuscript. At each pairwise quotient intersection the H-fibre has mass two (one double point or two distinct points); the two subtracted lines contribute two unit points with possible coincidence. The signed difference has support ≤4 and nonzero integer weights in {−2,−1,1,2}, all nonzero modulo three. Other fibres have zero residual. The product of equations of the other three quotient lines isolates the intersection; a univariate separator of degree ≤3 isolates any nonzero signed support there. Thus the residual vanishes everywhere, which would put a full line in the original support, impossible.

**Four parallel plus one transversal.** The transversal's five exclusive unit points determine a full line L_0. Subtract it; the signed residual is on four parallel planes. At least one of these four planes contains no double point (there is at most one). On that plane the four-plane isolation and signed graph argument of the previous manuscript §5 applies literally: for y=s≠0 the graph has one point, and at y=0 the signed fibre is two **distinct** H-coordinates a,b minus the coordinate c of L_0. Its moments through degree four vanish. Interpolation yields f(s)=A+Bs+Cs² or f(s)=A+Bs+Es⁴, E≠0. The quadratic branch forces a+b−c=A and a²+b²−c²=A², hence {a,b}={c,A}; the z⁴ moment forces C=0, giving a full support line. The quartic branch after affine normalization f(s)=s⁴ gives c=a+b, a²+b²−c²=1 and a⁴+b⁴−c⁴=1; these force a=b, impossible in the chosen plane. Therefore this arrangement remains excluded. Equivalently, every one of the four parallel planes would require its own double point.

**Concurrent.** The five punctured wings consist entirely of unit points, so the interpolation and global homogeneous moments of the previous proof §6 are unchanged. Each wing function is of split form a_i+b_i s+c_i s⁵, c_i≠0, or hyperbola form a_i+b_i s+e_i s⁷, e_i≠0; the affine form is excluded by the weight cap. Cubic evaluation forces all wings of the same type. The hyperbola contradiction involves only the wings, not the central fibre, so applies unchanged: the five vectors e_i d_i and the origin have zero moments through degree three, but three affine lines avoiding the origin give a separator. In the split case the same cubic/quadratic nullspace calculation makes a_i and b_i simultaneously removable by an affine shear. Then all positive z-moments through degree seven of the wings vanish. The central fibre has total weight five with each support weight 1 or 2; it has at least three distinct points and at most five. Choose a nonzero central coordinate z_0, and use z times the product of z−z' over its other distinct central coordinates. This has degree ≤5, zero constant, and isolates z_0 with nonzero weight in F9, contradicting the central positive moments. Hence the concurrent arrangement is impossible.

Therefore every zero direction is of type A or B, exactly as before, without assuming that f is unweighted.

## 6. Final dual contradiction and recovery of the original set

For any normal point of intermediate weight 1≤w_u≤4, the dual line sum Σ_{v through u}t_v=e+w_u≤8 forces a zero line through it (there are ten lines). Type A contains only one positive weight, five, so type B forces w_u∈{2,3} concentrated in a single rich plane. Let n_2,n_3 count normals of weight two/three. If either is positive, both are; a weight-two point has at least 8−e zero lines with distinct weight-three partners, and a weight-three point has at least 7−e zero lines with distinct weight-two partners. Their contributions to D are respectively 24 and 60, as in the unweighted proof. Consequently

    180+9J−36e = D ≥ 24n_2+60n_3 ≥648−84e.

Since J≤2 and e≤4, this is impossible: 648−84e−(198−36e)=450−48e≥258>0. Thus every normal has weight zero or five. Divisibility of W=50+9e by five forces e=0 and exactly ten weight-five points. As before they form a full projective line, and every other dual line is zero. Such a zero direction must be type A. It has no fibre of weight >1, so f is unweighted, and every pair of its 45 distinct points has direction equal to the single nonzero direction dual to the selected projective line. All points would lie on a nine-point affine line, contradiction.

This proves that the original 45-point set H with C and M cannot be line-free in any dimension. If it contains a full affine line, delete that line from the actual original unweighted set. The remainder has size 36=4*9 and retains C and M. By the independently accepted strict half-field theorem (2*4<9), it is a disjoint union of four full lines. Thus H itself is a disjoint union of five full lines, as stated. The contradiction applied to the singleton set proves the lower bound 54 in all dimensions.

## 7. Lean evidence and remaining verification obligations

New [NineProjection41.lean](../sims/NineProjection41.lean) was locally kernel-checked with Lean 4.36.0-rc2: all sixteen printed theorem axiom reports PASS, only propext, Quot.sound and Classical.choice. It checks the projection budget, exceptional defect profiles and line capacities, strict residual budget and degree, weighted partners contradiction and nonzero signed weights. The previous [NineMinimum41.lean](../sims/NineMinimum41.lean) (exact blob `5598ec5d015ddde8c795c6287e95dace7f6bf4b2`) checks ten arithmetic/field declarations, including the quartic collision identity. The upper [TraceNine41.lean](../sims/TraceNine41.lean) (exact blob `d15c6ca79848725f96a8632986371cbaf92f0688`) checks five literal coverage and hole-line reports. No sorry or native_decide in these checked files. The all-dimensional projection geometry, finite-field polynomial interpolation and full zero-direction case analysis are analytic; the Lean files are not an end-to-end formalization of the entire theorem.

The new statement is a full sharp all-dimensional quantitative companion, with exact upper and lower bounds. It is not a second distinct counted original. Independent reviewers should reconstruct the selected-point projection collision bound, weighted full-line removal, exceptional e=5 profiles, and every multiplicity-sensitive case of the original zero-direction argument, then check the source interpretation and A30 upper lift. Scoped priority for this exact minimum remains to be assessed. 
