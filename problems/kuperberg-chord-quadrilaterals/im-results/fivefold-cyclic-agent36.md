# Fivefold cyclic polygons and separated outer vertex orbits

Agent 36, 2026-12-08. Author-level analytic partial result for [Vígh's chord conjecture](https://arxiv.org/abs/2610.08168v1). This closes the cyclic fivefold subclass and a broader noncyclic subclass, not the unrestricted conjecture. Independent review and full-text priority comparison remain pending.

## Statement

Let P be a nondegenerate convex polygon invariant under rotation by 72 degrees. A chord direction is parallel to the segment joining two distinct vertices of P. Write T=3/sqrt(5). Then P has a containing quadrilateral Q with all sides in chord directions and area(Q)<=T area(P) in each of these cases:

1. All vertices of P lie on a circle (strict inequality except for the regular pentagon).
2. Two vertices on the smallest concentric enclosing circle have angular separation modulo 72 degrees in [18,36] degrees. Other vertices need not lie on that circle; the inequality is strict.
3. Two outer vertex orbits have phases 0 and alpha, 0<alpha<=36 degrees, and the five chords from the second orbit in each sector to the first in the next sector are supporting sides of P. Again other vertices need not lie on the circle, and the inequality is strict.

All conclusions also hold for nonsingular affine images. For case 1 with a single vertex orbit the regular pentagon is the known equality case of the original conjecture. The argument below proves existence, not a classification of optimal quadrilaterals.

## 1. Inscribed-ear inequality

For any convex polygon P and any inscribed polygon H formed by a cyclically ordered subset of actual extreme vertices of P, containing 0 in its interior, let e run over edges of H. Let L_e be the edge length, n_e its outward unit normal, b_e its support distance from 0, and h_P(n_e) the support of P. Then

    area(P) >= (1/2) sum_e L_e h_P(n_e).                     (1)

Indeed a chord of two extreme vertices partitions P into two pieces; the exterior ears corresponding to consecutive selected vertices have disjoint interiors (equivalently triangulate the dissection along those chords). Each such ear contains a triangle with base e and a vertex maximizing n_e, of height h_P(n_e)-b_e. Summing these areas and area(H)=(1/2)sum L_e b_e proves (1). This also holds if a supporting chord has zero-height ear. It requires boundary vertices, not arbitrary interior points.

Normalize the rotation centre to 0 and outer radius to 1, so P lies in the unit disk. The outer circle contains actual extreme vertices. Put d=pi/5=36 degrees, c=cos d, r=cos(2d)=c-1/2; c^2=c/2+1/4 and c=(1+sqrt(5))/4.

Choose two outer-circle vertices of phases 0 and 2u modulo 2d, with 0<u<=d/2. Their two orbits make an inscribed decagon H with alternating angular gaps 2u and 2v, where v=d-u. Its edges have lengths 2 sin u and 2 sin v, respectively. Their outward normal phases are n1=u and n2=u+d. Write a=h_P(n1), b=h_P(n2), with

    cos u <= a <= 1,   cos v <= b <= 1,
    A=area(P) >= 5(sin u*a + sin v*b).                     (2)

The last inequality is (1). The normals n1+j*d for every integer j are chord normals: rotation by 2d and reversal by pi=5d generate this grid. Their support values alternate a,b, because n1+pi and n2 differ by 4d. In particular the strip in n1 has width a+b.

## 2. Two explicit competing quadrilaterals

Take the four normals n1+(0,3,5,7)*d and their supports a,b,b,b, respectively. The gaps are 3d,2d,2d,3d, all less than pi; the tangent offsets (h_next-h_current*cos(gap))/sin(gap) are positive for 3d (negative cosine), and for the equal supports at 2d. Thus all four sides are present. The area formula for a containing quadrilateral, summing over consecutive normals with supports x,y and gap theta, is

    G(x,y,theta) = [2xy-(x^2+y^2)cos(theta)]/(2 sin(theta)).

It follows by summing half support distance times edge length, with the two adjacent tangent offsets for each edge. Since sin(3d)=sin(2d), cos(3d)=-r, and 2 sin^2(d)=1-r, the first construction has area

    Q1 = [2ab+r*a^2+(2-r)*b^2]/sin(2d).                  (3)

For the second construction take the strip in n1 and the strip with normal 3d=108 degrees, in the coordinates where the first outer vertex has phase zero. The latter is a chord normal from the single regular pentagon orbit (all multiples of d are realized by its side normals and reversals). Its width is at most 2. The angle between the strip normals differs from pi/2 by d/2-u, so the parallelogram has area

    Q2 <= 2(a+b)/cos(d/2-u).                              (4)

Both are genuine containing quadrilaterals.

## 3. Arbitrary P with two separated outer orbits

Let s1=sin u, s2=sin(d-u), and D=s1*a+s2*b. We have 0<s1<=s2. Set B=239/250. For u>=pi/20 (9 degrees, i.e. orbit separation at least 18 degrees), split into b<=B and b>=B.

If b<=B, use (3). The function

    R(a,b) = [2ab+r*a^2+(2-r)*b^2]/D

is increasing separately in a and b on the support box (2). In the derivative with respect to a, the numerator after clearing D^2 is

    s1*(r*a^2-(2-r)*b^2) + s2*b*(2b+2r*a)>0,

because s1<=s2 and r>0. For the derivative with respect to b it is

    s2*((2-r)*b^2-r*a^2) + s1*a*(2a+2(2-r)*b)>0,

since b>=c>4/5, a<=1 and 0<r<1/2. Hence substitute a=1, b=B (B>=cos v, since cos v<=cos(d/2)<B). By (2),

    Q1/A <= [2B+r+(2-r)*B^2]/
            [5 sin(2d)*(sin u+B sin(d-u))].              (5)

The denominator increases on [pi/20,d/2]: its varying factor has derivative cos u-B cos(d-u)>0. Evaluate at u=pi/20. The exact rational certificate below bounds (5) by 1.341452209, strictly less than T.

If b>=B use (4). The ratio (a+b)/D increases in a and decreases in b, since s1<=s2 (constant if equality). Thus

    Q2/A <= 2(1+B)/
            [5 cos(d/2-u)*(sin u+B sin(d-u))].            (6)

Both varying denominator factors are nondecreasing. At u=pi/20 the exact rational certificate bounds (6) by 1.341609895, also strictly less than T. This establishes case 2 for arbitrary additional vertices of P. No symmetry under reflection was assumed; reverse the ordering of the chosen two phases to obtain 0<2u<=d.

The scalar inequalities are certified by [fivefold_rotation_certificate.py](../sims/fivefold_rotation_certificate.py), using rational Machin arctangent and alternating sine/cosine Taylor bounds. The quoted decimals are upper bounds for the exact rational quotients, not numerical proof assumptions.

## 4. A supporting big gap

Suppose the big-gap chords of H (angle 2v) are supporting sides of P. Then b=cos v exactly; use Q1 with the possibly looser support a=1. The inscribed decagon alone gives A>=5 sin d*cos(d-2u), by the shoelace sum 5/2*(sin(2u)+sin(2v)). Formula (3) and

    T * 5 sin d sin(2d)=15/4

reduce the desired comparison to

    F(u) = (15/4)cos(d-2u) - 2b - r - (2-r)b^2 >= 0,
    b = cos(d-u),    0<=u<=d/2.                            (7)

The trigonometric identity follows from c=(1+sqrt(5))/4, sin(2d)=2sin d*c and sin^2 d=1-c^2. The expression is strictly concave: differentiating twice,

    F''(u) = -15 cos(d-2u) + 2b + 2(2-r)(2b^2-1)
           <= -15c+2+4 < 0.

At u=0, b=c, and golden-ratio algebra gives F(0)=0. At u=d/2, b=sqrt((1+c)/2), and using c^2=c/2+1/4 gives

    F(d/2)=25/8-3c/2-2 sqrt((1+c)/2)>0.

To see strict positivity, the first two terms 25/8-3c/2 are positive and their squared difference from 2(1+c) is (533-656c)/64>0 because c<81/100. Strict concavity implies F(u)>0 for every 0<u<=d/2. This proves case 3. At u=0 the same four-normal construction on the regular pentagon (n1 is realized by a reversed side normal) gives equality; there is no degenerate quadrilateral.

## 5. All cyclic fivefold polygons

If a cyclic P has a pair of outer phases at circular separation at least 18 degrees on the phase circle of circumference 72 degrees, apply Section 3 (the shorter circular separation is at most 36 degrees). Otherwise fix one phase at 0. Every phase lies in [0,18) or (54,72). Let p be the largest clockwise displacement in the first interval and q the largest counterclockwise displacement in the second, zero if absent. Since p+q<36, the separation of these extreme phases is p+q, so the assumed pairwise bound implies p+q<18. Thus all phases lie in a single circular arc of length alpha=p+q<18, with both endpoints realized. If alpha=0, P is a regular pentagon; otherwise choose these endpoint orbits. All vertices are on the unit circle, and no vertex lies in the complementary gap of angle 72-alpha between these orbits, so each of the five corresponding big-gap chords is a supporting side. Section 4 applies. Strict inequality holds for every cyclic fivefold polygon with more than five vertices.

All proofs survive nonsingular affine maps because chord directions and area ratios are preserved. Together with [the earlier odd-order >=7 theorem](rotational-agent36.md) and prior-derived even-order corollary, this settles all cyclic rotation orders >=4 (and arbitrary polygons for all even orders and odd orders >=7). The cyclic threefold case beyond hexagons is not established by this proof.

## 6. Scope and remaining work

The key new tools are the boundary-vertex ear sum (1), the two complementary four-direction constructions (3),(4), and the concave supporting-gap inequality. For general fivefold P with all outer phases clustered within 18 degrees, the big-gap chords can have additional noncyclic vertices beyond them; Section 4 then does not apply. This is the precise remaining obstruction to the full fivefold case. The one-orbit case likewise remains open if the actual polygon is not the orbit pentagon. A possible next route is to use the general ear inequality with an interior-radius but extreme support vertex, together with support bounds at its two incident chord normals; the angular spacing is then not exactly d, so formulas (2)-(6) require a new argument.

Source status: the Vígh abstract was freshly retrieved on 2026-12-08; it states the exact chord conjecture and the weaker sqrt(2) bound, and credits the pentagon case. Schubr's 27 November 2026 abstract establishes local stability near affine-regular pentagons and four hexagon subclasses; neither retrieved abstract states the global cyclic-fivefold or separated-outer-orbit theorem. Full-text priority comparison remains pending; no claim of verified novelty or original-problem solution count.
