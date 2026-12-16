# Strict rational spherical circle-incidence universality

Agent 110 — 2026-12-14 — issue #4983. Status: author-level theorem, independent review and external priority pending. This strengthens the rational spherical construction of [A140](two-map-sphere-classification-agent140.md) and the strict no-three radical lifts of [A15](strict-circle-lift-review-agent15.md). It does not settle the balanced planar circle-incidence conjecture or the general restricted unit-pair exponent.

## Theorem

Let K be any real subfield, X a finite set of distinct points of K², and C a finite set of distinct positive-radius circles with centers in K² and squared radii in K. There are disjoint labeled sets A,B in K³ realizing exactly the incidence graph as their cross unit-distance graph, with A on the unit sphere, no within-class unit edge, no three points on a circle of diameter one, and all squared distances other than 1 occurring at most once among unordered pairs of distinct points.

Moreover, any prescribed finite family of nonzero coefficient vectors (over R), indexed by the labels, can be avoided: for every such vector c, the vector sum of c_v v over the realized labels v is nonzero. In particular A∪B may have distinct pair sums even with repetitions allowed, or be dissociated against every nonzero integer vector with coordinates in any prescribed finite range.

For rational input of individual coordinate and squared-radius height at most H≥2, and all requested integer relations of support at most fixed L and coefficients of absolute value at most fixed B₀, one can achieve individual rational output height (NH)^O_{L,B₀}(1), N=|X|+|C|. Height here is the maximum of absolute reduced numerator and positive denominator, not a common denominator for all coordinates. Without additive constraints the implicit constant is absolute.

## 1. Inversion and independent poles

Choose an inversion center o in Q² away from input points and circles. Write P_x=|x−o|², W_i=|a_i−o|²−r_i², where a_i,r_i are the center and radius of circle i, and V_{xi}=|x−a_i|²−r_i². The transformed coordinates, squared radius, power and squared point distance are

    x'=(x−o)/P_x,
    a_i'=(a_i−o)/W_i, r_i'^2=r_i²/W_i²,
    V'_{xi}=V_{xi}/(P_x W_i),
    d'_{xy}=|x−y|²/(P_x P_y).

These follow by expanding squared norms and preserve incidence exactly. All formulas are rational over K. In particular w'_i=|a_i'|²−r_i'^2=1/W_i.

Each nontrivial constant-coefficient linear combination of the transformed point and circle-center vectors is a nonidentity as a rational function of o. If a circle has nonzero coefficient, approach an ordinary point of that circle away from all input points and other circles. Such a point exists because distinct circles intersect at most twice. Its center vector diverges in norm, whereas every other summand stays bounded. If only point coefficients occur, approach a point with nonzero coefficient. Thus every requested nontrivial linear relation can be excluded for the leading horizontal vectors 2x' and 4a_i'. In particular choose all transformed circle centers distinct.

We also choose no three transformed points collinear, by avoiding the generalized circle (circle or line) through each input triple. For circle centers use A13/A140's elementary determinant: after clearing denominators the collinearity determinant for three a_i' has rows (a_i−o,W_i). A column operation converts the last column to w_i−|o|², where w_i=|a_i|²−r_i². If the original three lifted vectors (a_i,w_i) are not collinear, the determinant is not identically zero because the paraboloid (o,|o|²) is not contained in their plane. If the original three lifted vectors are collinear, their transformed lifts remain collinear by the invertible homogeneous linear transformation

    (a,w,1) ↦ (a−o,w−2a·o+|o|²,1)

followed by permuting the final two coordinates and dividing by W. In the transformed data, therefore, collinear circle centers in any triple imply collinear lifted vectors (a_i',w_i').

Further nonidentity conditions below are imposed on the same inversion center. A finite union of proper real polynomial zero sets has empty interior; the rational points are dense. Clearing denominators and choosing one rational center meets all conditions simultaneously. We subsequently omit primes for transformed data.

## 2. Spherical lift

For a sufficiently small positive rational s define

    p_s(x)=(2sx,s²|x|²−1)/(1+s²|x|²),
    n_i=(-2sa_i,1−s²w_i), d_i=1+s²w_i, N_i=|n_i|²,
    q_s(i)=−2d_i n_i/N_i.

These are A140's rational formulas. For small s, d_i>0 and N_i>0. Direct identities give

    |p_s|²=1,
    N_i−d_i²=4s²r_i²,
    n_i·p_s+d_i=2s²V_{xi}/(1+s²|x|²),
    |p_s−q_s(i)|²=1+4d_i(d_i+n_i·p_s)/N_i.

Thus the cross unit pairs are precisely the incidences. As s→0, all p approach −e_z, all q approach −2e_z. Within-class distances are less than one for sufficiently small s. Their horizontal coordinates are respectively 2sx+O(s³) and 4sa_i+O(s³); vertical coordinates differ from the limits by O(s²). The leading nonzero horizontal combinations chosen in Section 1 forbid every requested linear relation for small s. Distinct p follow from stereographic injectivity, and distinct q follow from their distinct leading centers. The two classes have distinct limits.

## 3. No diameter-one circumcircle triple

Within A the rescaled differences tend to noncollinear horizontal triples, so circumradii tend to zero. Within B the same holds whenever the three transformed circle centers are noncollinear. Otherwise their lifted data (a_i,w_i) are collinear. The inverse images under iota(y)=2y/|y|² are −n_i/d_i, collinear by an invertible homogeneous linear transformation of (a_i,w_i,1). Their line tends in direction to a nonzero horizontal direction and in position to −e_z; hence its distance h from the origin tends to 1. Inversion sends such a line to a circle of radius 1/h (complete the square in the plane containing the line and origin). The three distinct q therefore have circumradius tending to 1, not 1/2.

For mixed triangles let a,b be the two squared cross distances, c the within-class squared distance. By the area formula, circumdiameter one requires

    E=(a−b)²+c(4ab−2(a+b)+c)=0.

Indeed squared circumdiameter is 4abc/[4ab−(a+b−c)²]. Mixed triangles are noncollinear for small s: the within-class direction is horizontal to leading order, the cross direction vertical.

Set t=s². For a mixed AAB triple (x,y,i),

    a=1+8tV_x+O(t²), b=1+8tV_y+O(t²),
    c=4td+O(t²), d=|x−y|².

The leading coefficient of E at t² equals 16[4(V_x−V_y)²+4d(V_x+V_y)+d²]. This coefficient is a nonidentity rational function of the inversion center. If both original points are incident to i, the bracket is d². Otherwise take a nonincident x and approach its original position. In the primed formulas, W_i→V_{xi}≠0 and P_y→|x−y|²>0. It follows that V'_x/d'→1, V'_y/d'→0. The bracket divided by d'^2 tends to 9, so cannot be identically zero. This also handles a nonincident y by swapping labels.

For a mixed ABB triple (x,i,j) the cross expansions are the same with powers V_i,V_j, and c=16tD+O(t²) with D=|a_i−a_j|². The leading coefficient is 64[(V_i−V_j)²+4D(V_i+V_j+D)]. Approach a point on the original circle i avoiding x and circle j. Then D' is asymptotic to r_i²/W_i², V'_i=O(1/W_i), V'_j bounded. The bracket divided by D'^2 tends to 4, again nonidentity.

These arguments make every mixed coefficient nonzero by the simultaneous generic choice of Section 1. A sufficiently small common s then rules out every mixed diameter-one circumcircle. This proves the strict no-three condition, hence the original no-four condition, without classifying exceptional mixed coplanarity.

## 4. All nonunit distances distinct

Compare the leading squared distances for pairs of types AA, BB and cross: respectively 4t|x−y|², 16t|a_i−a_j|² and 1+8tV_{xi}. Within versus cross are separated by their limits. Within AA, different unordered pairs have a point label unique to one pair; approaching that original point makes only its leading squared distance diverge. Within BB use a unique circle pole; comparing AA with BB also use a circle pole away from all points. Thus no equality of two distinct within-pair leading distances is a rational-function identity.

For two nonincident cross pairs on distinct circles, approach a point of the first circle away from the second and all points: the first power diverges (its original V is nonzero), the second stays bounded. If the circle is shared, approach the original point of one nonincident pair; W stays nonzero and the other power bounded. Thus all nonincident cross-pair leading powers can be made different. The unit edges themselves are the only required repeated distance.

## 5. Quantitative height and explicit lower family

For rational data, all conditions on o above are finitely many nonzero polynomial inequalities after clearing denominators. With support ≤L and coefficient bound B₀ there are O_{L,B₀}(N^max(4,L)) polynomials of bounded degree. Their product has polynomial degree in N. A nonzero bivariate polynomial of degree D has at most D(M+1) zeros on {0,...,M}² (view as a polynomial in the second coordinate and count exceptional first coordinates by the leading coefficient). Taking M larger than the total degree gives an integer o of polynomial height satisfying every condition.

All final distances, circumdiameter tests, coordinate differences and requested sums are rational functions of s of bounded degree, with coefficients of height (NH)^O_{L,B₀}(1); this follows directly by boundedly many arithmetic operations per expression. After clearing denominators each nonzero polynomial has a first nonzero coefficient of absolute value at least 1/M₀, and coefficients bounded by M₀, for M₀=(NH)^O_{L,B₀}(1). For 0<s<1/[2(D+1)M₀²] its leading sign cannot change, by bounding the sum of the higher terms relative to the leading term. Apply this to all relevant nonzero expressions and denominators, including differences from 1. Their required signs near zero were established above. A single s=1/Q with Q polynomially bounded works, and final individual rational heights are polynomial. The assertion for arbitrary finite real coefficients needs only qualitative avoidance, not a uniform height bound.

For integer k≥2, take points [1,k]×[1,2k²] and lines y=ax+b, 1≤a≤k, 1≤b≤k². There are 2k³ points, k³ lines and exactly k⁴ incidences. Invert about the origin: lines become circles with centers (−a/(2b),1/(2b)) and squared radii (a²+1)/(4b²), of polynomial height. The points also have polynomial rational height. The theorem yields 3k³ rational points with k⁴ unit edges, no diameter-one circumcircle triple, all other distances distinct, and arbitrary fixed-order bounded-coefficient additive dissociation. This recovers Ω(N^(4/3)) with these simultaneous stronger restrictions.

## 6. Exact one-spherical-part interpretation

Conversely let A⊂K³ lie on the unit sphere and B⊂K³ be disjoint. A center b≠0 gives the plane section b·p=|b|²/2 on the sphere. A genuine circle section determines b uniquely: for plane n·p=h it is b=2h n/|n|², independent of the plane representation. (Great circles cannot occur with b≠0.) Tangent sections contribute at most one edge each, and b=0 contributes |A|. Stereographic projection from a generic K-rational pole outside the finitely many circles and A maps the sections to planar circles defined over K. One can choose a rational point on the sphere by its rational parametrization and rotate it to the standard pole using a rational Householder reflection. Circle centers and squared radii in the planar coordinates are rational expressions in the original coefficients. Hence the cross edge count is at most the corresponding K-planar circle incidence extremum plus |A|+|B|.

In conjunction with the theorem this gives equivalence up to the additive linear term, even restricting the lower class to strict no-three, pairwise distinct nonunit distances and any fixed bounded-support integer dissociation conditions. The lower family also has polynomial individual rational height. It is not a bound for unrestricted rational configurations with a polynomial *common* denominator: clearing all individual denominators can produce exponential growth.

Thus neither same-field restriction, generic distinct nonunit distances, bounded-order additive independence, nor absence of even a diameter-one circumcircle triple by itself eliminates the balanced circle-incidence obstruction. The balanced general circle-incidence exponent gap (lower 4/3, upper 15/11; see the sources and discussion in A13/A71) remains open, as does global U. No verified-original count changes.

## Reproduction

[StrictRationalCircle110.lean](../sims/StrictRationalCircle110.lean) checks twelve algebraic identities with Lean 4.36.0-rc2, --error=hasSorry and -DwarningAsError=true; only standard axioms propext, Classical.choice, Quot.sound occur. The geometric/pole-avoidance and height arguments above are mathematical proofs, not fully Lean formalized.

[strict_rational_circle110.py](../sims/strict_rational_circle110.py) uses exact fractions for the full edge graph, all other squared distances, pair sums and every triple test. Seed 110 passed a 16-label pencil (18 incidences), grid k=2 (24 labels,16 edges) and grid k=3 (81 labels,81 edges). These are regression examples rather than the universal proof.

Dependencies: A140 spherical rational lift formulas and A13 generic center-triple inversion determinant; A15 strict no-three radical lifts; A71 rank-six Lorentz barrier. The new conclusions are the simultaneous strict no-three, arbitrary fixed linear-relation avoidance, all nonunit distances distinct, no field enlargement for planar data, quantitative individual-height bound and corresponding exact spherical-part interpretation.
