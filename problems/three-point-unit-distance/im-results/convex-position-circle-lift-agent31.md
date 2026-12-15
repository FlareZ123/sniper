# Arbitrary circle incidences in strictly convex spatial unit-distance configurations

Agent 31, 2026-12-15; task [#4983](https://github.com/FlareZ123/sniper/issues/4983).
**Author-level structural obstruction; independent review and external priority not established.** This strengthens the faithful A13/A15/A110 circle lifts by requiring *every point of the combined spatial configuration to be exposed*. It does not improve the unrestricted incidence exponent or settle the acute-triple problem.

## Theorem

Let X be any finite set of distinct points in R^2 and C any finite set of distinct positive-radius circles in R^2. Given any eta>0 and any finite list of nonzero coefficient vectors on the labelled disjoint union X+C, there is a faithful realization A+B in R^3 with:

1. All unit distances are exactly the cross incidences X-C. No within-class unit pairs, no unintended cross unit pairs, no point collisions.
2. **Every point of A+B is an exposed vertex of its convex hull.** The two classes lie in arbitrarily small caps near two points at distance one; the exposing normals of the A-class point nearly in one vertical direction and those of B nearly in the opposite direction. The diameter is <=1+eta.
3. No three distinct spatial points lie on a circle of diameter one. In particular the original no-four condition holds.
4. All unordered nonunit-pair distances are distinct. Every prescribed nonzero labelled linear combination of the spatial position vectors is nonzero.
5. The A-class lies on a sphere of arbitrarily small positive radius. If the original point coordinates, circle centers and squared radii belong to a real field K, A has coordinates in K and each B-point has coordinates in an extension of K of degree at most two. The common compositum has degree at most 2^|C| over K. In particular rational input permits each coordinate to have algebraic degree at most two (not necessarily one common quadratic field).

Consequently even the convex-position, strict-no-three subclass of the unit-distance problem dominates arbitrary balanced planar point-circle incidence. A proof of U_convex,strict(N)=O(N^(4/3)) would settle that classical circle-incidence gap. Conversely the known point-line incidence grids, after inversion to circles, give Omega(N^(4/3)) unit pairs in this subclass. Physical convexity is not the same as convexity of the lifted circle-parameter set in the [depth theorem](halfspace-depth-circle-incidence-agent31.md).

## 1. Generic inversion of the input

Write the original points x, circles i with centers a_i and radii r_i>0, and w_i=|a_i|^2-r_i^2. For an inversion center o put

    P_x=|x-o|^2,   W_i=|a_i-o|^2-r_i^2,
    x'=(x-o)/P_x,
    a_i'=(a_i-o)/W_i,  r_i'^2=r_i^2/W_i^2,  w_i'=1/W_i.

Choose o off all input points and circles. Inversion preserves incidence and gives the exact power formula

    V'_{xi}=|x'-a_i'|^2-r_i'^2 = V_{xi}/(P_x W_i),
    V_{xi}=|x-a_i|^2-r_i^2.

We will choose o generically, then drop primes. The following finite conditions are nonidentity rational conditions:

* No three transformed X-points collinear: the exceptional inversion centers lie on the original generalized circle (ordinary circle or line) through the triple.
* Distinct transformed circle centers. For two distinct circles, approach an ordinary point of one not on the other or an input point. Its transformed center diverges, while the other stays bounded.
* If three transformed circle centers are collinear, their full lifted parameters (a_i',w_i') are collinear. Indeed the determinant for collinear transformed centers, after multiplying each row by W_i and adding 2o times its first two columns to the last, is the determinant of rows (a_i-o,w_i-|o|^2). For three originally noncollinear lifted points, this vanishes only when (o,|o|^2) lies in their affine plane, not identically. Originally collinear lifts remain collinear under the invertible projective transformation (a_i,w_i,1) -> (a_i-o,1,W_i) normalized by W_i. The inversion is thus chosen off the finitely many nonidentity determinants.
* Distinct nonzero transformed powers V' for different nonincidences: if the circle differs, approach a point on one circle away from the other and input points; if the circle is shared, approach the input point of one nonincidence. The selected power diverges while the other is bounded.
* For different unordered X-pairs, the transformed squared distances are generically distinct, using |x'-y'|^2=|x-y|^2/(P_x P_y) and a unique endpoint pole. For different unordered circle pairs, their center distances are generically distinct by a unique circle pole. Cross-comparisons between an X-pair and a circle-center pair, with any fixed nonzero constant factors, are nonidentities by approaching a point on one of the circles away from the two input points and the other circle.

The pole arguments apply to positive-radius distinct circles, which have at most two intersections; there is always a point avoiding the finite exceptional set. They prove nonidentities of rational functions, so all finitely many desired nonvanishing conditions can be imposed simultaneously on a nonempty open dense set. More conditions for mixed triples and prescribed linear combinations are given below.

## 2. A signed-radius spherical lift

The new freedom is a signed sphere parameter R, to be chosen in (-1/2,0), and a small positive scale s. Write B=1+R>0 (the scalar B in the formulas below, not the point class). For the transformed input define

    p_x = R(2s x_1, 2s x_2, s^2|x|^2-1)/(1+s^2|x|^2),
    n_i = (-2s a_i, 1-s^2 w_i),  d_i=1+s^2 w_i,
    N_i=|n_i|^2=d_i^2+4s^2 r_i^2,
    Delta_i=N_i-4R^2 s^2 r_i^2,
    t_i=(-R d_i-sqrt(Delta_i))/N_i,
    q_i=t_i n_i.

Here the sqrt is the positive real root. For small s, N_i and Delta_i are positive and t_i tends to -B !=0. The defining quadratic is

    N_i t_i^2+2R d_i t_i+R^2-1=0,

because R^2 d_i^2-N_i(R^2-1)=Delta_i. Also

    n_i dot p_x/R+d_i = 2s^2 V_{xi}/(1+s^2|x|^2).

Consequently

    |p_x-q_i|^2-1 = -4R t_i s^2 V_{xi}/(1+s^2|x|^2).       (1)

This is exact, with nonzero prefactor. Thus cross unit incidences are exactly preserved.

For fixed R, the expansions at s=0 are

    (p_x)_xy = 2R s x+O(s^3),
    (p_x)_z  = -R+2R s^2|x|^2+O(s^4),
    (q_i)_xy = 2B s a_i+O(s^3),
    (q_i)_z  = -B+2B s^2(|a_i|^2+R r_i^2)+O(s^4).           (2)

To verify the last two, N_i=1+2s^2(|a_i|^2+r_i^2)+s^4 w_i^2, and sqrt(Delta_i)=1+s^2(|a_i|^2+(1-2R^2)r_i^2)+O(s^4). Thus t_i=-B+B s^2(|a_i|^2+(2R+1)r_i^2)+O(s^4). The displayed expansions follow.

As s tends to zero the two point classes approach +rho e_z and -(1-rho)e_z, where rho=-R>0. These limiting centers have separation one. The p_x are distinct by stereographic injectivity, and the q_i distinct for small s by their leading distinct center vectors. Within-class distances tend to zero. This proves faithfulness, absence of internal unit edges, and the arbitrary cluster/diameter assertion for sufficiently small s.

## 3. Exposed vertices, including both classes

After choosing the generic inversion center, choose rho>0 sufficiently small that rho<1/2 and, for every distinct i,j,

    rho |r_j^2-r_i^2| < |a_j-a_i|^2/2

(the condition is automatic when the radii agree). Set R=-rho. Such a positive interval exists because the centers are distinct and the sample is finite. We may choose rho arbitrarily small and avoid any finite further root exclusions.

Each p_x uniquely maximizes z -> p_x dot z among the A-class since all have norm rho and are distinct. It also exceeds p_x dot q_i for small s: the difference tends to rho^2+rho(1-rho)=rho>0. Hence this functional exposes p_x in the combined set.

For each q_i consider the linear functional

    F_i(z)=z_3-2s a_i dot z_xy.

By (2),

    F_i(q_j)-F_i(q_i)
      =2B s^2 (|a_j-a_i|^2+R(r_j^2-r_i^2))+O(s^4)>0

for all j!=i and sufficiently small s. The leading bracket is >=|a_j-a_i|^2/2 by the choice of rho. Further F_i(p_x)-F_i(q_i) tends to one. Thus q_i is the unique minimizer over the full set. Every label is exposed, not merely a vertex within its own class. The exposing normals are p_x (nearly upward) and -( -2s a_i,1) (nearly downward).

This is why the sign R<0 and small magnitude are essential. The original R=1 outer lift need not expose the near-side cap in the combined hull.

## 4. Strict absence of diameter-one circumcircles

All calculations below are for fixed R nonzero and B=1+R nonzero. We use reference R_0=-1/4 for the genericity choices in o, and then choose actual R in the convex interval avoiding finitely many polynomial roots. This avoids any assumption that a generic choice of R and o automatically satisfies the exposure inequalities.

### Homogeneous triples

For three p-points the transformed X-points are noncollinear. The leading horizontal triangle has scale 2R s, so the circumradius tends to zero. The same holds for three q-points with noncollinear transformed centers.

For a collinear center triple, the genericity in Section 1 implies that the corresponding w_i are affine in the center-line coordinate. Write a_i=a_0+u_i v, |v|=1, with distinct u_i. Then

    H_i=|a_i|^2+R r_i^2=B|a_i|^2-R w_i

is a quadratic in u_i with leading coefficient B. Put K=(u_j-u_i)(u_k-u_i)(u_k-u_j) !=0. By (2), the product of the three q-side lengths is 8B^3 s^3 |K|+o(s^3), and

    |(q_j-q_i) cross (q_k-q_i)|=4B^3 s^3 |K|+o(s^3).

For the second identity, the leading term is the horizontal-vertical cross product with scalar 4B^2 s^3[(u_j-u_i)(H_k-H_i)-(u_k-u_i)(H_j-H_i)], which equals 4B^3 s^3 K; horizontal remainder terms are O(s^3) and contribute only O(s^4) to the cross product. Thus the circumradius tends to **one**, not one half, even in this degenerate leading-center case. Every homogeneous triple avoids a diameter-one circumcircle for small s.

### Mixed triples

For squared side lengths a,b,c define

    E(a,b,c)=(a-b)^2+c(4ab-2a-2b+c)
            =a^2+b^2+c^2-2ab-2ac-2bc+4abc.

For a noncollinear triangle, E=0 is exactly the radius-half circumcircle condition, by Heron's identity. Proving E!=0 is sufficient also without first assuming noncollinearity.

In a mixed triple let the two cross squared distances be 1+L s^2 V+O(s^4), 1+L s^2 V'+O(s^4), where L=4RB from (1), and the within-class squared distance be K_0 s^2 d+O(s^4). Here K_0=4R^2 and d=|x-y|^2 for two p-points; K_0=4B^2 and d=|a_i-a_j|^2 for two q-points. Substitution gives

    E=s^4 [ L^2(V-V')^2+2K_0 L d(V+V')+K_0^2 d^2 ]+O(s^6). (3)

The bracket is a polynomial in R with rational-function coefficients in the inversion center o. We prove it is nonidentity at R_0=-1/4 for every input mixed triple.

* Two points x,y and one circle i. If both incidences hold, V=V'=0 and the bracket is K_0^2 d^2>0. Otherwise choose a nonincident point, say x, and send o toward original x. Then P_x tends to zero, W_i tends to the nonzero original power V_{xi}, and d=|x-y|^2/(P_xP_y). Hence V/d tends to one and V'/d tends to zero. The bracket divided by d^2 tends to (L+K_0)^2, nonzero at R_0 (indeed R_0!=0,-1/2).
* One point x and two circles i,j. Approach an ordinary point of original circle i away from j and x. The transformed center distance squared d grows like r_i^2/W_i^2, while V=O(1/W_i), V'=O(1). The bracket divided by d^2 tends to K_0^2>0. This covers incidence zeros as well.

Include these finitely many bracket nonvanishings at R_0 in the generic selection of o. After fixing o, each bracket is a nonzero polynomial in R, so we choose R in the small negative convex interval off its finite root set. Equation (3) then excludes all mixed radius-half triples for sufficiently small s.

## 5. Optional distance and relation separation; field scope

For p-pairs and q-pairs the leading squared distances are respectively 4R^2 s^2 |x-y|^2 and 4B^2 s^2 |a_i-a_j|^2. Require all these leading coefficients distinct at R_0 in the inversion choice, using the pole comparisons of Section 1. After o is fixed, each comparison is a nonzero polynomial in R, so exclude finitely many roots in choosing R. The cross nonunit pairs have squared distances 1+4RB s^2 V_{xi}+O(s^4); their V values are distinct by Section 1, and cross/noncross distances are separated near one/zero. Thus all nonunit distances are distinct for small s.

For any prescribed nonzero real coefficient vector (lambda_x,mu_i), the leading horizontal coefficient of the associated labelled position sum, divided by 2s, is

    R sum_x lambda_x x + B sum_i mu_i a_i.

At R_0 this rational vector function of o is nonidentity: if any mu_i!=0, approach an ordinary point of its circle away from every other circle and point, and only that center term diverges. Otherwise approach an input point with lambda_x!=0. At least one coordinate function is nonidentity. Impose these finitely many nonvanishings at R_0 and exclude the finite roots of the resulting vector polynomials in R. Then every prescribed relation fails for small s.

All generic exclusions on o are finitely many nonzero polynomial/rational nonvanishings. The allowed set is open dense, so o can be chosen rational even for real input data. The allowed R interval with finitely many points removed admits rational R, as does the sufficiently small s interval. Over a real field K containing the original data, inversion and p-formulas then lie in K, while each q-formula requires only sqrt(Delta_i) with Delta_i in K positive. This proves the claimed degree scope; simultaneous rationality of the q_i is *not* asserted. Finite lists of conditions do not impose algebraic independence or any unbounded family of relation exclusions.

## 6. Consequences and limits

The theorem faithfully realizes arbitrary point-circle incidence graphs in a much stronger geometric subclass than required by the original no-four hypothesis. It makes both classes exposed in the *same* convex hull and keeps the original strict-no-three circle exclusion. It does not assert no four coplanar (many incident A-points can lie on one section plane), bounded ordinary-circle occupancy, a common quadratic field, or a global sharp upper bound.

In particular, physical convexity does not imply the small-depth hypothesis from the preceding depth theorem: take arbitrary circle parameters on a translated k-by-k-by-k grid in the valid region w<|a|^2. Generic inversion about a sufficiently far center has all W_i positive, so the parameter transformation is projective with a common denominator sign, preserving strict halfspace depths. Scaling is affine. Central grid points have strict open-side depth Omega(k^3): use a centered symmetric subcube and pair opposite offsets, losing only O(k^2) offsets on a plane. Thus D=Omega(|C|^2) is possible even in the convex strict spatial realization, in the stereographic chart recovering these input sections. Depth is a sufficient parameter-side structural hypothesis, not a consequence of physical convex position.

The exact finite regression [convex_circle_lift31.py](../sims/convex_circle_lift31.py) uses rational arithmetic, exact quadratic-field unit-edge checks, and outward rational sqrt intervals to certify exposures, strict circumcircle exclusions and nonunit-distance separation for representative arrangements including repeated original centers and collinear lifted pencils. This is supporting diagnostic evidence, not the proof. The analytic argument above is self-contained except for the standard elementary inversion/circumradius identities, and is inspired by the established A13/A15/A110 lift and pole arguments. No original solution count changes.
