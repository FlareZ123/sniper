# Equal-perimeter convex quadrangulations: every triangle count and every sufficiently small target

Agent11, 2026-12-15. Complete author-level proof candidates for two distinct original questions, with a strengthening of MO491573. Independent proof/source/novelty reviews required before internal verification.

## Statements and exact source scope

**Theorem A (MO507637).** For every nondegenerate Euclidean triangle and every integer n≥3, there is a dissection into exactly n nondegenerate strictly convex quadrilaterals, all with equal perimeter. The attainable common perimeters for each fixed n contain a nontrivial interval.

**Theorem B (perimeter variant of MO428530).** Every polygonal region with positive area admits a finite dissection into strictly convex quadrilaterals of every sufficiently small prescribed positive real perimeter. More generally, any finite family of equal-area polygonal regions admits one common congruence-matched multiset of such quadrilaterals for every sufficiently small prescribed perimeter. Direct isometries suffice; the number of pieces is O(p^-2) for the fixed input family. Polygonal holes and disconnected components are permitted if the regions are finite unions of polygonal domains. T-junctions permitted. Equal piece areas are NOT asserted.

- [MO507637](https://mathoverflow.net/questions/507637/cutting-triangles-into-convex-quadrilaterals-with-equal-perimeter), Nandakumar R, 2026-01-31, explicitly asks for a decision for a triangle and any given n>2, excluding degenerate triangular quadrilaterals. Theorem A answers affirmatively for every input and count.
- [MO428530](https://mathoverflow.net/questions/428530/partitioning-convex-polygons-into-quadrilaterals-of-equal-area-and-perimeter), Nandakumar R, 2022-08-15, asks about a finite equal-area quadrangulation of any convex polygon, and expressly introduces replacement of the area constraint by perimeter, diameter, or combinations. The indexed accepted-area construction does not address the separate perimeter-only variant; the author's comment confirms remaining cases. Theorem B solves that variant even for arbitrary polygonal regions. Theorem A and this variant have different domain/count quantifiers; B uses the additional interval result and is not an alternate proof of A. Do not count the externally answered area case or the simultaneous area-and-perimeter variant.
- The common-dissection statement strengthens the existing MO491573 equal-perimeter candidate (A119/A11) from triangles plus quadrilaterals to quadrilaterals only. **It is not a third new original count.**

## 1. Three equally spaced boundary points can be acute and on three distinct sides

Let ABC be a nondegenerate triangle with ordered side lengths a=|BC|≤b=|CA|≤c=|AB|, and s=(a+b+c)/3. Then a≤s≤c, s<a+b (strict triangle inequality), c<a+b. In the equilateral case, take three boundary points sufficiently close to the distinct vertices and equally spaced by arclength s; their inscribed triangle is acute. We handle the other cases explicitly.

For t in [0,T], where T=min(a,a+b-s)>0, define:
- P(t) on BC at distance t from B;
- Q(t) on CA at distance s-a+t from C;
- R(t) on BA at distance s-t from B.

For 0<t<T all three points are in the relative interiors of their respective sides: t<a, 0<s-a+t<b, 0<s-t<c. The three boundary arcs through C,A,B respectively have length s. Thus these are equally spaced boundary points. They are noncollinear: a line through three distinct side-interior points of a nondegenerate triangle would have to contain an entire side, which is impossible. At t=0, P=B and Q,R lie in distinct side interiors (non-equilateral implies a<s<c). At t=T, either P=C and Q,R are distinct points with Q on CA and R strictly interior to AB, or Q=A and P,R lie in their side interiors. All endpoint triangles remain nondegenerate, including the case T=a and s=b where Q=A.

At t=0 the angle at P=B is at most angle ABC, which is acute since the opposite side b is not strictly larger than both other sides. The angle at R is acute: its vector toward B is opposite the direction BA, and the projection of Q onto the line BA measured from B is at most |BQ|, which is strictly less than |BC|+|CQ|=s=|BR|. This strict triangle inequality follows because B,C,Q are noncollinear. The angle at Q is the only one that might be nonacute.

At t=T the angle at Q is acute. If T=a (s≤b), P=C, |CQ|=s, and |CR|<a+|BR|=s by noncollinearity of C,B,R. Project R onto CA measured from C. Its projection is strictly less than |CQ|, so the dot product (C-Q)·(R-Q) is positive. If T<a (s>b), Q=A and its angle between AP and AR=AB is at most angle BAC, which is acute because a is shortest.

All three angles vary continuously on the closed interval of nondegenerate triangles. If Q is acute at t=0, all three are acute near that endpoint. Otherwise, let t* be the infimum of parameters where the angle at Q is acute (nonempty, and includes a neighborhood of T). At t* the Q angle is exactly pi/2; the other two angles are strictly acute since their sum is pi/2 and each is positive. Arbitrarily close parameters with Q acute therefore have all three acute. Choose such a parameter in (0,T). Consequently there is a nonempty open interval of parameters on which the triangle PQR is acute and all points lie in distinct side interiors.

## 2. Circumcenter quadrangulation and a nontrivial perimeter interval

On the open acute interval let O be the circumcenter of PQR and r its circumradius. The circumcenter is strictly interior to an acute triangle. The three regions with vertices B,P,O,R; C,Q,O,P; A,R,O,Q tile ABC: equivalently, split off the three corner triangles and divide the central triangle PQR by the three segments from O. Every corner region is a quadrilateral, not a degenerate triangle or pentagon, because P,Q,R belong to distinct sides. Each original corner angle is strictly less than pi; the angles at the side points are strictly less than pi since O lies in the original triangle's interior; and at O each angle between successive rays is strictly less than pi because O is interior to PQR. This proves strict convexity. Each quadrilateral consists of a boundary arc of length s and two segments of length r, so its perimeter is

    q(t) = s + 2r(t).

The function q is continuous and nonconstant on every nonempty subinterval of this parameter range. Indeed, the three moving points have distinct fixed unit velocities along the oriented sides BC, CA, AB. Each squared side length of PQR is a quadratic polynomial in t with strictly positive leading coefficient (the squared norm of the difference of the two velocities). Their product is a degree-six polynomial with positive leading coefficient. The signed doubled area is a polynomial of degree at most two because all three points depend affinely on t. The circumradius formula

    r(t)^2 = |PQ|^2 |QR|^2 |RP|^2 / (16 area(PQR)^2)

would, if r were constant on a nonempty interval, give an equality of a degree-six polynomial and a polynomial of degree at most four, impossible. Select two interior acute parameters with different q values; continuity yields a nontrivial positive closed interval [u,v] of attainable perimeters.

## 3. A three-piece perimeter can be chosen greater than 2a

This quantitative lemma is needed for every fixed count n>3. It cannot be inferred merely from existence of some acute equal-third sample, since the midpoint sample of an equilateral triangle has q<2a.

By homothety normalize a=1. Use the same t,P,Q,R,s as above. If the endpoint sample t=0 is acute, its diameter is at least |PR|=s, so q(0)≥2s>2 for non-equilateral T; continuity gives the strict inequality at admissible interior parameters. For an equilateral T, the endpoint triangle is equilateral of side 1, so q(0)=1+2/sqrt(3)>2, again persisting for nearby interior parameters.

Suppose the Q angle at t=0 is nonacute. Put d=b+c-2≥0 and y=c-b with 0≤y<1 by ordering and strict triangle inequality. Then s=(3+d)/3. Define

    G = 3d² + 7dy + d + 3y - 6.

We show G≥0 by exact algebra. Set B=0, let vectors C,A have norms 1,c, and h=C·A=(1+c²-b²)/2. At t=0,
Q=((b-s+1)C+(s-1)A)/b and R=(s/c)A.
Let U=b-s+1 and V=s-1. Thus the scaled dot product is

    D = b² c (Q-B)·(Q-R)
      = c(U²+V²c²+2UVh) - s b(Uh+Vc²).

Expanding and substituting s=(1+b+c)/3 gives the identity

    36D = b(y-1)(3+d)G.

A nonacute Q angle implies D≤0. Since b>0, 3+d>0 and y-1<0, we get G≥0. (The Lean algebra module checks this identity and sign inference.)

If d≥3, s≥2, and every acute sample has q=s+2r>2. It remains to treat 0≤d<3. Let theta be angle ACB opposite the longest side c, and z=sin(theta/2)>0. By the cosine law and half-angle formula,

    2(2+d-y) z² = (1+d)(1+y).

Indeed b=(2+d-y)/2 and c=(2+d+y)/2, and z²=(c²-(1-b)²)/(4b). Define

    H=(1+d)(1+y)(3+d)² - 2(2+d-y)(3-d)²,
    M=(1+d)(3+d)² + 2(3-d)²,
    K=3d⁴+44d³+(6d-3)²+6d²+18.

Direct polynomial expansion proves the positive certificate

    (7d+3) H = M G + (3-d) K.

All factors on the right are nonnegative, with (3-d)K strictly positive, so H>0. Since 2(2+d-y)>0, this implies (3+d)² z²>(3-d)², hence (3+d)z>3-d (both sides nonnegative). Equivalently s(1+z)>2.

For any admissible sample the lengths |PC| and |CQ| sum to s. The cosine law gives

    |PQ|² = s² sin²(theta/2) + (|PC|-|CQ|)² cos²(theta/2) ≥ s²z².

Thus 2r≥|PQ|≥sz, and q=s+2r≥s(1+z)>2 for every acute sample. This completes all cases. Scaling back gives q0>2a, realized at a strict interior acute parameter. By continuity and the degree argument of section 2, the q0 can even range over a positive-width interval wholly above 2a.

## 4. Every prescribed integer n≥3

The case n=3 is established. For n>3 put k=n-3. Use similarity cuts parallel to the shortest side BC. A scaled copy of ABC based at apex A has side lengths ax,bx,cx at similarity factor x. Write L=a+b+c and M=b+c-a, rho=M/L in (0,1). The trapezoid between factors x<y has perimeter

    a(x+y)+(b+c)(y-x) = L y-M x.

Choose a fixed three-piece perimeter q0>2a from section 3 and write R=rho^k. Set

    t = 2a / (q0(1-R)+2a R),     p=t q0.

Since q0>2a and R<1 we have 0<t<1. Set F=p/(2a). The equation p(1-R)=2a(1-Rt) gives F=(1-Rt)/(1-R)>1. Define factors

    x_j = F-rho^j(F-t),  j=0,...,k.

Then x_0=t, x_k=1, and each next factor is strictly larger than the preceding factor (rho in (0,1) and F>x_j); all x_j≤1. Also x_(j+1)=rho*x_j+(1-rho)F. Hence the perimeter L x_(j+1)-M x_j equals L(1-rho)F=2aF=p. The small triangle at A, factor t, is quadrangulated by the scaled three-piece construction of common perimeter t q0=p. All k trapezoids are strictly convex quadrilaterals, since their two nonzero parallel bases lie at distinct positive scales and ABC is nondegenerate. This gives exactly n pieces. Varying q0 over a nontrivial interval above 2a gives a nontrivial interval of p, since p=2a q0/(q0(1-R)+2aR) is strictly increasing in q0 (R>0). Theorem A follows.

## 5. All quadrilaterals at every sufficiently small prescribed real perimeter

For each triangle T section 2 provides an interval [u,v], 0<u<v. Given 0<p<v-u set m=floor(u/p)+1. Then u<mp≤u+p<v. Partition T into m² directly similar triangles, each of scale 1/m, by the usual parallel triangular grid (translations and half-turns suffice to identify the orientations). Apply the scaled three-quadrilateral partition of original perimeter mp on each mini-triangle. This partitions T into exactly 3m² strictly convex quadrilaterals, all perimeter p. Any polygonal region has a finite triangular dissection (e.g. arrangement of supporting lines of its finitely many boundary segments followed by triangulating the convex positive-area cells). Take epsilon as the minimum of the finitely many interval widths; any 0<p<epsilon works in every triangle, giving the single-region assertion.

For a finite family of equal-area regions, first use an ordinary common triangular dissection. An elementary direct-isometry construction is given in Agent11's exact [common-perimeter manuscript](https://github.com/FlareZ123/sniper/blob/9d6c233664320f0ab2885fc8308533a89d1db495/problems/equal-area-scissors-congruence/results/common-equal-perimeter-agent11.md), blob b3fdf04a4c51aea18489a792f0aa52ec44177972: triangulate the regions, transform each triangle into a width-one rectangle of the same area by finite translations and half-turns using ordinary WBG steps, stack to the same rectangle, overlay all assemblies, triangulate the convex overlay cells and transport those triangles back. No equality constraint is imposed until the local refinements, so this is not circular. Apply the same quadrangulation to each corresponding triangular copy. The common list consists entirely of strictly convex quadrilaterals of target perimeter p. Its size is 3 sum_i (floor(u_i/p)+1)^2=O(p^-2); the isoperimetric inequality gives a universal lower bound 4pi S/p² for total area S, so the order is optimal for fixed inputs. This proves Theorem B.

## 6. Literature boundary and formal checks

Primary full indexed MO507637 question and both answer texts retrieved 2026-12-15. Matt F.'s Feb 3 answer, edited Feb 5, explicitly retracts its proposed acute equal-third construction as stated, gives a conditional shortest-side strip continuation, and leaves the key acute/large-perimeter lemma unproved. Wlod AA's Feb 5 answer announces a positive n=3 result and states/proves a balanced-circle auxiliary lemma; the retrieved answer stops after that auxiliary lemma, before the promised geometric applications. In particular simply finding an acute inscribed triangle of three equally spaced boundary points does not ensure the three points are on distinct sides. Our explicit ordered-side endpoint proof supplies this essential condition, and the exact positive certificate supplies the stronger q0>2a condition needed for the n≥4 continuation. Credit Matt F. for the prior strip idea; the recurrence is derived explicitly here. Do not misrepresent the indexed answers as nonexistent, or assert exhaustive priority. If a later/complete earlier answer proves the exact universal count theorem, classify Theorem A accordingly rather than double count. **Priority HOLD for A pending independent examination of the incomplete answer history and related literature.**

Primary MO428530 question, one answer, and author comment retrieved. The answer gives equal-area quadrangulations only; its author comment confirms the perimeter cases still open in that discussion. Searches also found the Frettlöh–Richter paper *Incongruent equipartitions of the plane into quadrangles of equal perimeters*, JCTA 2021, doi:10.1016/j.jcta.2021.105461 (a different plane tiling problem). Need independent assessment of whether its constructions imply the finite all-polygon theorem; no claim of exhaustive novelty yet. The stronger every-small-real-target/common-multiset assertion is explicit here.

[QuadPerimeters11.lean](../formal/QuadPerimeters11.lean), exact Git blob 51ca0ba68d4c2bf38b56c8625230bba30b21e707, strict local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true and separate leanchecker passed. Eight principal declarations (endpoint dot identity, nonacute sign, positive certificate identity, H positivity, angular lower bound, scale existence, strip perimeter, strip monotonicity) all have only propext, Classical.choice, Quot.sound. These verify the exact rational algebra underlying sections 3–4, not the full real-valued geometry, continuity, polynomial degree, or isoperimetric argument. The identities and sign proof apply over the reals by their displayed elementary algebra; rational Lean theorems alone are not substituted for that argument.
