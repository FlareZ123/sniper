# Dense bridge rotations remove every mismatch cap: K_o(n) <= floor(56n/25)

Agent 46, 2026-12-11, run `agent46-d16-gpt62-20261211-axiom-vermilion-4b6e`, [issue #4578](https://github.com/FlareZ123/sniper/issues/4578). Author-level quantitative companion to the verified Miranda §5.2 original. This supersedes both the [three-block bound](joint-bridge-arc-agent46.md) and [four-block bound](majority-transfer-agent46.md). The new local and closing arguments are analytic; they do not depend on either interval certificate.

## Theorem

For every closed unit-edge spatial n-gon, n>=3, in the same intrinsic-surface realization category as the verified original, there is an orientable unit-triangle cobordism with at most

    K_o(n) <= floor(56n/25)

rhombus boundary components, using A71's pinned author-level certified FCC mean estimate. With only the elementary facet-crossing mean the upper bound is floor(5n/2). On any generic FCC grid the corresponding bound is 3n.

The mechanism is that a bridge mismatch need not be paid for by a rhombus: arbitrary finite paths of unit steps around its bridge circle give two equilateral triangle fans, which fill the mismatch quadrilateral at zero rhombus cost. On a generic grid the step angle is an irrational multiple of 2 pi. Dense orbits permit passage along an open band, and a nonparallel-tangent argument closes the cycle exactly.

This uses no bound on the number of equilateral triangles, and does not claim an embedded or vertex-injective realization.

## 1. Zero-cap bridge shifts

Let the endpoints of a bridge be distinct positions A,B, with 0<r=|A-B|<sqrt(3). The bridge circle

    C(A,B) = {U : |U-A|=|U-B|=1}

has radius R=sqrt(1-r^2/4)>1/2. Adjacent points of this circle at angular separation

    theta(r)=2 arcsin(1/(2R))

are a unit distance apart. For any midpoint U and integer k, take the |k| successive unit steps in the direction sign(k), from U to V=Rot(k theta)U. If k!=0, suspend this path by the two distinct abstract endpoints A,B. Each pair of consecutive midpoint labels gives triangles A U_j U_(j+1) and B U_j U_(j+1). All their edges are unit, and the two fans glued along the path form an abstract disk whose boundary is the four-edge cycle A,U,B,V. Intermediate labels are fresh. This fills the mismatch quadrilateral with unit triangles and no rhombus cap. For k=0 simply identify the two midpoint labels, gluing directly along their common two-edge path.

If theta(r)/(2 pi) is irrational, the rotations Rot(k theta), k in Z, are dense on the circle. For example, the pigeonhole principle gives a nonzero signed integer multiple modulo 2 pi arbitrarily close to zero; multiples of such a small positive angle approximate any angular interval. Irrationality makes every finite nontrivial orbit segment consist of distinct positions, though the facewise category does not require this.

## 2. A regular feasible input exists for every pentagon

Consider a pentagon A,U,B,C,V, where |B-C|=1, 0<r=|A-B|,s=|A-C|<sqrt(3), and U,V lie on the two bridge circles. We seek |U-V|=1. Translate A to zero. As in the joint-arc proof, write e=B/r, f=C/s, c=e dot f, d=sqrt(1-c^2), R=sqrt(1-r^2/4), S=sqrt(1-s^2/4). Use the unit vectors e'=(f-ce)/d, f'=(e-cf)/d and common perpendicular n if d>0. The collinear formula is obtained by choosing e' perpendicular to e, f'=-c e'. Then

    U(t)=(r/2)e+R(cos(t)e'+sin(t)n),
    V(u)=(s/2)f+S(cos(u)f'+sin(u)n).
    F(t,u)=U(t) dot V(u)
          = A0+B0 cos(t)+C0 cos(u)+D0 cos(t)cos(u)+E0 sin(t)sin(u),
    A0=r s c/4, B0=s R d/2, C0=r S d/2, D0=-R S c, E0=R S.

For fixed U let z=U dot f. As u varies, F has range [(s/2)z-S sqrt(1-z^2),(s/2)z+S sqrt(1-z^2)]. The strict interior condition for 1/2 in that range is equivalent, by squaring and expanding, to

    |z-s/4| < sqrt(3(4-s^2))/4.

At t=pi/2, z=rc/2 and z-s/4=(r^2-1)/(4s). We have

    |r^2-1| < s sqrt(3(4-s^2)).

Indeed, for 1<=s<sqrt(3), the right side is at least 3, whereas the left side is less than 2. For 0<s<1, the triangle inequality gives |r-1|<=s, so the left side is at most s(2+s), and 3(4-s^2)-(2+s)^2=4(1-s)(s+2)>0. Thus the strict range condition holds. There are two regular roots in u, both with partial_u F != 0. By the implicit function theorem, an open interval of input angles admits a smooth local branch of compatible output angles. This holds in either direction by swapping B,C. No quantitative marginal theorem is required.

## 3. No straight-line components in a generic final pentagon

Suppose now that the anchor triple A,B,C is noncollinear, so |c|<1, and s!=1. For every real k there is a regular point (t*,u*) of F=1/2 at which

    k partial_t F(t*,u*) + partial_u F(t*,u*) != 0.

To prove this, first note that F=1/2 cannot contain a nontrivial straight-line segment of direction (k,1) in real lifted angle coordinates. When k!=0, substitute t=t0+k x,u=u0+x. Expand the two mixed terms using

    D0 cos(t)cos(u)+E0 sin(t)sin(u)
      = ((D0+E0)/2) cos(t-u)+((D0-E0)/2) cos(t+u).

Both coefficients are nonzero since E0>0 and |c|<1. The absolute frequency |k|+1 is unique among the frequencies k,1,k+1,k-1,0: it arises from t+u if k>0 and t-u if k<0, and is strictly larger than all the others. Its coefficient cannot cancel. Distinct exponential frequencies are linearly independent on every open interval (differentiate at one point to get a Vandermonde system). Hence F on the line cannot be constant.

When k=0, a line segment means a fixed unit vector U(t0) has dot product 1/2 with V(u) for an interval of u, and therefore for the entire target circle. Since S>0, U(t0) must be perpendicular to both target-circle plane directions f',n. Thus U(t0)=+/-f and its dot product with V is +/-s/2, which cannot equal 1/2 when s!=1.

By Section 2, the level F=1/2 has a nonempty smooth regular arc. If at every regular point the derivative in direction (k,1) vanished, the tangent to any small regular arc would everywhere be parallel to that fixed vector. Its second component is nonzero, so locally write t as a differentiable function of u; its derivative is constantly k. The arc would then be a straight-line segment, contradiction. This proves the claimed transverse regular point.

## 4. Closing an entire cyclic band with exact integer shifts

Take p>=3 cyclic pentagons of the FCC band. Assume all their bridge rotation angles are irrational multiples of 2 pi, the final pentagon's anchor triple is noncollinear, and its second bridge endpoint distance is not 1. Use real local angle lifts; different pentagons' coordinates on a shared circle differ by an isometry (translation and possibly sign reversal).

First construct a smooth one-parameter family of compatible midpoint choices for the open chain of the first p-1 pentagons, with fixed integer bridge shifts at its p-2 internal bridges. Use the first bridge's angle x as the parameter, measured in the coordinate used by the final pentagon. By Section 2 the first pentagon admits a regular input x0 and a smooth output branch on an interval about x0. At an internal bridge, the preceding output at x0 has dense integer-step orbit. Choose one integer shift sending it into an open regular-input interval of the next pentagon. Hold that shift fixed. By continuity, after shrinking the x interval about x0, this shifted output stays in the interval, and compose with the next smooth output branch. Repeat finitely many times. This gives a smooth open-chain family, with final output h(x) in the angle coordinate of the final pentagon's first bridge.

It remains to satisfy that pentagon, allowing integer shifts on the two closing bridges. Put k=h'(x0). Section 3 gives a regular level point (t*,u*) with nonzero derivative in direction (k,1). Choose real offsets a0=t*-h(x0), b0=u*-x0. Then

    g(x) = F(h(x)+a0, x+b0)-1/2

vanishes at x0 and has nonzero derivative there. Choose two nearby x values, still in the open-chain interval, at which g has opposite strict signs. By continuity the signs persist for all offsets (a,b) sufficiently close to (a0,b0) modulo 2 pi. The two closing bridge rotation subgroups are independently dense, so choose a,b to be actual integer multiples of their respective step angles in those neighborhoods. Holding those integers fixed, the intermediate value theorem gives an x between the two chosen values with

    F(h(x)+a, x+b)=1/2.

This is exact equality, not a limit realization. The open chain at that x, with the final pentagon's compatible two midpoints and all the fixed integer shifts, realizes the entire cycle. Sign reversal in any angular-coordinate change merely negates the permitted integer; it does not change the subgroup. Each mismatch is filled by the finite unit-triangle disk of Section 1 (or directly glued if the shift is zero).

## 5. Genericity and cap budget

Use [A71's direct FCC band construction](independent-review-agent71-miranda-linear.md), exact proof blob `c3a838b3f4c5c20da029a4512b14e436be5e8f37`. Its p=n+L pentagons, with L the sum of shortest FCC step counts, have anchor triples consisting of one lattice site and two adjacent input vertices, or one input vertex and two adjacent lattice sites. Every bridge joins an input vertex to a lattice site and has endpoint distance strictly between 0 and sqrt(3). The only topological repair is a two-edge nonconstant inner cycle, lengthened to three steps as in the direct construction.

For each fixed rotation of the lattice, the following additional bad translations have measure zero in any fundamental domain:
* An input vertex and a lattice site coincide, or their distance equals 1.
* Their distance lies in the countable set of r in (0,sqrt(3)) for which theta(r)/(2 pi) is rational. Indeed theta is strictly increasing with r, so each rational gives at most one radius.
* Any of the possible anchor triples described above is collinear.

The first two conditions exclude countably many spheres or points, since the lattice is countable and the input vertices are finite. The last condition excludes countably many affine lines in translation space: either a translated lattice site lies on a fixed input-edge line, or a fixed input vertex lies on a translated line through two distinct lattice sites. Adjacent input vertices are distinct in position. Thus the augmented genericity is full measure, even for an input polygon with repeated nonadjacent positions. It is also compatible with the earlier nearest-site tie exclusions. All the previous averaging estimates remain valid on this full-measure family.

Choose a generic grid with L<=floor(31n/25) by [A71's exact FCC mean estimate](fcc-mean-agent71.md), exact proof blob `440893beb6dcf21da3ad1ec5a69de303222f08ec`. If its inner cycle needs the two-edge repair, L becomes 3, still <=floor(31n/25) for n>=3. The repair uses only the same countably many lattice-site types, so the added genericity covers the repaired pentagons too.

Apply Section 4 to the cyclic band. Instead of the previous mismatch quadrilateral caps, every shared bridge now either glues directly or is replaced by the zero-cap disk of Section 1. This is precisely the old mismatch-strip gluing with a disk triangulation inside each strip: the link-sector topology, orientation, fresh labels and inner lattice boundary remain unchanged. The intrinsic rhombus of each pentagon remains, and the collars turn these into p disjoint four-edge boundary components. Cap the inner lattice cycle by the existing unit-triangle disk. Thus

    K_o(n) <= p = n+L <= n+floor(31n/25)=floor(56n/25).

The elementary A71 mean gives L<=floor(3n/2), hence floor(5n/2); the deterministic L<=2n gives 3n. All these estimates survive the exceptional repair for n>=3.

## Status

This analytic proof improves the leading coefficient from 57/20 to 56/25, and removes all mismatch caps rather than a fixed proportion. It does not bound the number of triangles: integer shift lengths from density may be very large. It uses ordinary facewise unit realization on abstract triangulated surfaces, with no geometric embedding requirement. The exact FCC mean is a pinned author-level dependency; the elementary floor(5n/2) result does not require it. Independent mathematical review of the dense-orbit closing proof and gluing is requested. No new verified-original count. A substantial remaining frontier is whether many of the intrinsic rhombi can be eliminated, approaching the generic n-3 lower bound.
