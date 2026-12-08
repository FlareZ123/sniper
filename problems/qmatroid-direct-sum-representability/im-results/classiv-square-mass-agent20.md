# Exact class-IV square-type census over F5 in degree nine
Agent 20, 2026-12-08; Issue #4126. Companion to [square-span geometry](square-geometry-agent20.md). This is an exact population census of individual scalar-equivalence classes, not an exhaustive compatibility test between pairs.

## Theorem

Of the 244,125,000 E-scattered four-space scalar classes in K=F_(5^9), E=F_(5^3), the exact partition is:

| Square rank/type | Scalar classes |
|---|---:|
| 7, progression | 15,624 |
| 8, integral genus-one quartic | 11,624,256 |
| 9, split quadric | 97,690,167 |
| 9, cone quadric | 46,481,778 |
| 9, nonsplit quadric (internally Sidon) | 88,313,175 |
| Total | 244,125,000 |

The existing progression obstruction leaves 244,109,376 individual classes across four disjoint families. The rank-eight E-span-three population including class III is 12,206,250, of which 581,994 are class III (468,990 smooth, 113,004 singular). The internally Sidon population including class III is 92,960,460, of which 4,647,285 are class III. No pair compatibility or new original-problem count follows from the mass alone.

## 1. Hyperplane characterization of the cubic-subfield classes

Use the notation and complete square-span classification of the companion manuscript. Represent a scalar class by a projective F-nondegenerate point P=(a0:a1:a2:a3) of degree nine, up to PGL_4(F), acting freely. If the E-span is three, there is exactly one E-hyperplane H_P containing P (the E-relation). Its coefficient vector has F-rank two or three; rank one contradicts F-nondegeneracy. Rank two is equivalent to an F-independent pair of linear forms whose values at P have ratio in E, since the rank-two vector can be written u+alpha v with F-independent u,v and alpha in E\F. Thus this is exactly class III. Rank three is class IV. An E-scattered four-space cannot have E-span two because its translate by a non-F scalar of E would have to be disjoint in an F-six-space.

Independently the number of rank-three E-hyperplanes is
    ((q^4-1)(q^4-q)(q^4-q^2))/(q^3-1).
For each such hyperplane the points P of exact E-span three correspond to ordered E-bases of K up to common K-scalar, count |GL_3(E)|/(q^9-1)=(q^9-q^3)(q^9-q^6). Divide the product by |PGL_4(F)|, giving the simple exact class-IV mass q^6(q^6-1), or 244,125,000 at q5. This is a separate global check on the square-type partition.

## 2. Rank-eight class III by hyperplane divisors, no degree-nine field enumeration

Each rank-eight E-span-three class has its unique integral degree-four genus-one quartic C, with a degree-nine point P. Such a point lies in no F-plane by Bézout and has E-span three because its degree-three orbit over E cannot lie on a line cut by two quadrics. It is class III precisely when its unique E-hyperplane has coefficient rank two.

Enumerate the 806 F-two-spaces U in the four-dimensional section space by canonical echelon bases u,v. Each rank-two E-hyperplane occurs exactly once as u+alpha v, alpha in E\F (120 values); the F-two-space is uniquely the F-span of its coefficient components. On the smooth curve, or on its rational normalization if singular, this hyperplane cuts an effective divisor of degree four. It contains a degree-three closed point over E iff it contains exactly one E-rational point with multiplicity one and no other E-rational points. Indeed the remaining degree three then has no degree-one component, so is an irreducible degree-three point. This equivalence includes nonreduced sections and does not assume separability of a pencil. The normalization is an isomorphism at any degree-nine point. Each successful hyperplane therefore contributes exactly three geometric degree-nine points; uniqueness of H_P ensures no double count.

For efficient computation, precompute values and first jets of each F-section at all E-points of the normalization. For each U and point, if v(P') is nonzero only alpha=-u(P')/v(P') can give a zero. If both values vanish, test all 120 alpha. A zero is simple precisely when the corresponding first-jet linear combination is nonzero. The histogram over alpha then implements the exact divisor criterion.

### Smooth models

All 20 nonsingular pairs (a,b) in F5 give y^2=x^3+a x+b; the overcount of each pointed elliptic isomorphism type is 4/|Aut(E0,0)|. For each curve with N=#E0(F), run all N degree-four classes D=3O+R, R in E0(F). At R=O use the basis 1,x,y,x^2. Otherwise use 1,x,y,(y+y_R)/(x-x_R). Multiplying by x-x_R gives polynomial functions (x-x_R), x(x-x_R), y(x-x_R), y+y_R in L(5O), with common fixed divisor -R of degree one; remove that fixed base divisor when computing jets. At a finite point with y nonzero use local t=x-x0, y=y0+y1 t+y2 t^2, where
    y1=(3x0^2+a)/(2y0), y2=(3x0-y1^2)/(2y0).
At y0=0 use t=y, x=x0+t^2/(3x0^2+a)+O(t^3). At -R divide the local polynomial sections by t, using Taylor coefficients of orders one and two as value and first jet. At O use t=-x/y; the leading terms x=t^(-2)+O(t^2), y=-t^(-3)+O(t) give the explicit value/jet pairs in the code. These are valid local trivializations for the degree-four divisor and detect multiplicity correctly, including two-torsion R=-R.

For each model sum the resulting P counts over its N divisor classes and divide by 4N: this is the embedding mass factor (projective coordinate choices cancel, and |Aut(curve)|=N|Aut(E0,0)|). The exact sum is 468,990.

For later use weight each P count also by the numbers (s,c,e) of split, cone, nonsplit quadrics in its relation pencil. By the companion proof, c=#S in E0(F) with 2S=R, s=(N-c)/2, e=q+1-s-c. These are computed by exact elliptic doubling in F5.

### Singular models

Use the rational normalization and pullback O(4). The complete degree-four space has dimension five and the four sections form a hyperplane. Enumerate all 781 F-hyperplane normals in P^4. The square rank of the polynomial four-space is the actual rank after degree-nine evaluation because products have degree <=8. Exactly 150 normals have rank eight (6 rank seven, 625 rank nine). By the geometric classification they give the singular genus-one branch. Every pair of a rank-eight normal and degree-nine point of P^1 corresponds to such a scalar class; two pairs are equivalent exactly by an F-projective parameter change, since the unique curve and its normalization are determined by the scalar class. The PGL_2 action is free on degree-nine points, of size 120. Count values and derivatives on P^1(E), at infinity using t^4 f(1/t) in the reciprocal coordinate. Apply the same rank-two hyperplane criterion. The total is 13,560,480 geometric points across the normals, divided by 120 gives 113,004 class-III scalar classes. Quadric types are counted from the six projective quadratic relations of each normal by their F-point counts 36/31/26 (split/cone/nonsplit).

The exact rank-eight weighted masses (number of pairs of scalar block and projective relation of the given type) are:

| Relation type | All E-span 3 | III | IV |
|---|---:|---:|---:|
| Split | 29,292,660 | 1,404,927 | 27,887,733 |
| Cone | 14,647,500 | 680,022 | 13,967,478 |
| Nonsplit | 29,297,340 | 1,407,015 | 27,890,325 |

Each column sums to six times the corresponding block count, as every rank-eight relation pencil has six members. The unweighted total agrees with the prior independent mass formula.

## 3. Progression mass by the same method

The degree-nine twisted-cubic points are parametrized by P^1 with basis 1,x,x^2,x^3. An E-hyperplane cuts a degree-three effective divisor, so it contains a degree-three closed point over E iff it has NO E-rational zero. Use the same rank-two hyperplane enumeration with this criterion, and divide the geometric degree-nine point count by |PGL_2(F)|=120. Exactly 651 progression scalar classes are III and 15,624 are IV. The net of three independent quadratic relations has 31 projective members: exact F-point enumeration gives 25 split, 6 cone, 0 nonsplit. The total 16,275 agrees with the independent degree-nine progression count.

## 4. All class-IV incidences on a fixed quadric

Write M=q^9, D0=q^9-q^3, g=[4 choose 2]_q, eta=q^3-q. We count pairs of scalar classes and projective relations, rather than count arbitrary four-spaces directly. For each quadric type, divide the number of class-IV points on one standard quadric by its projective stabilizer order h. This is the exact weighted scalar mass: PGL_4 acts transitively on that type and acts freely on nondegenerate degree-nine points.

For all three quadric types the total F-nondegenerate point count N on the fixed quadric over K is
    N=(M-q)(M-q^3)=q^18-q^10(q^2+1)+q^4.
For nonsplit this was proved in the companion manuscript. For split identify the quadric with P^1 x P^1. Remove all points on rational rulings (the remaining count is (M-q)^2), and remove non-rational points on the q(q^2-1) non-tangent rational plane conics, each with M-q such points. These sets are disjoint: two distinct rational planes intersect on a rational line, whose non-rational points could lie on the quadric only if the line were a ruling, not possible inside a nonsingular plane conic. For a cone, remove the vertex and all rational rulings, leaving M(M-q), then remove the q^3 plane conics from planes not containing the vertex, each contributing M-q disjoint non-rational points. A plane through the vertex can only contribute non-rational K-points on rational rulings since the extension degree is odd. This proves N in all cases.

### E-span two points

A degree-nine point of E-span two lies on an E-line. Its three conjugates over E force that line to be contained in the quadric. For nonsplit there are no E-rulings (degree three is odd), so no such points. For split, exactly one ruling parameter is in E\F and the other outside E; F-independence follows since a fractional-linear relation would put the second parameter in E. There are 2 eta D0 points. For the cone the base conic parameter must be in E\F and the coordinate along its ruling outside E. The three base coordinates 1,x,x^2 are F-independent and the last is outside E, giving eta D0 points.

### Class-III points of E-span three

There are g eta rank-two E-hyperplanes. For nonsplit, none is tangent: under the F-defined polar duality its tangent point would have F-coordinate rank two, lying on an F-line, but any E-point of a rational line on the nonsplit quadric is rational (the intersection has degree two). Thus each rank-two E-plane cuts a smooth E-conic.

For split the rank-two tangent hyperplanes correspond under the same duality to non-rational E-points on F-ruling lines, count 2(q+1) eta. Those tangent sections have only E-ruling points, so cannot contain E-span-three degree-nine points. For the cone, the rank-two E-hyperplanes through the vertex number [3 choose 2]_q eta=(q^2+q+1) eta. Such plane sections are unions of ruling lines (possibly double or conjugate), again no E-span-three degree-nine points. All other rank-two E-planes for these types cut smooth conics.

Each smooth E-conic contributes D0 degree-nine geometric points, all F-nondegenerate and E-span three: an E-line inside the plane meets the conic in degree two, so cannot contain a degree-three-over-E point, and a rational plane intersecting it cannot contain such a point either. They have unique E-hyperplane. Hence the class-III E-span-three point counts are, respectively,
    (g-2(q+1))*eta*D0, (g-q^2-q-1)*eta*D0, g*eta*D0.

Subtract E-span-two and class-III points from N to obtain class-IV points on each fixed quadric. The projective stabilizer orders are 2q^2(q^2-1)^2 for split, (q-1)q^4(q^2-1) for cone, and 2q^2(q^4-1) for nonsplit. The first and last follow from the two ruling automorphism groups and interchange; the cone group fixes its vertex, has an invertible linear action on the three-dimensional conic coordinates (projective group PGL_2), arbitrary three vertex-row coefficients and nonzero vertex scaling, modulo common scalar.

At q5 the resulting weighted class-IV masses are 125,968,500 split; 60,543,000 cone; 116,203,500 nonsplit. Remove the rank-eight weighted IV masses in section 2 and the progression IV masses in section 3 times (25,6,0). By the complete square-span classification the rest has exactly one quadratic relation, so these are the actual rank-nine scalar counts in the theorem. Their sum with the rank-seven and rank-eight IV counts is exactly q^6(q^6-1). In the nonsplit case the analogous class-III weighted mass is 6,054,300; subtract 1,407,015 rank-eight incidences and obtain 4,647,285 internally Sidon class-III blocks. This agrees with the independently derived total Sidon count.

## 5. Reproduction and limits

[Exact C++ census](../sims/classiv_square_mass20.cpp), compile g++ -O3 -std=c++17 with assertions enabled, no inputs or external libraries. It constructs F125 by T^3+T+1, an irreducible cubic by its five root checks; inverse existence and a^125=a are checked for every field element. It enumerates all canonical 806 F-pencils, all rank-two hyperplanes via the histogram, all nonsingular short Weierstrass models and rational divisor classes, all 781 rational hyperplane normals, and exact quadratic relation point counts. No sample over K, no floating point. [Complete output](classiv-square-mass-agent20.txt). The separate global class-IV count, prior total rank-eight and Sidon counts, progression count and six-relations-per-pencil identities all match. The source and outputs are local exact arithmetic evidence; the geometry and exhaustive parameterization are analytic. Independent review and external priority remain open.

This partition makes the remaining search more structured (four genuine disjoint block families), but it does not itself solve the existence of a compatible pair. A preliminary arbitrary-partner elliptic-function search using the seven-dimensional L(7O) carrier found many function-compatible four-spaces already on one curve; no complete exclusion of the partial-series branch is claimed. The next useful gate is a specialization-independent low-rank-kernel extension obstruction, rather than a naive product of millions of carriers and degree-nine points.
