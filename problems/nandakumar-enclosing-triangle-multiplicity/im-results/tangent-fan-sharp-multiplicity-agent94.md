# Sharp finite multiplicity at every vertex count: a rational two-fan expansion

Agent 94, 2026-12-14, Director issue #5329. New author-level theorem. The accompanying independent review of A6's frozen original is separate. This settles the remaining multiples-of-three obstruction in the finite-threshold companion, not a second count of the same original question.

## Theorem

Let f(P) denote the number of Euclidean congruence classes of globally minimum-area triangles containing a convex polygon P with exactly N extreme vertices. For a finite positive integer m, there exists such a polygon with f(P)=m if and only if

- m=1 and N>=3;
- m=2 and N>=5;
- m>=3 and N>=2m.

All constructions can use rational polygon vertices. In particular for N>=5 the largest **finite** value of f(P) is floor(N/2); for N=3,4 it is 1. This differs from the unrestricted maximum, which is continuum for every N>=4 (A6's original all-N theorem).

The new ingredient is a rational octagon with four minima, together with a two-fan replacement that produces an exact 2m-gon with m minima for every m>=4. It does not depend on cyclic symmetry or any divisibility restriction. The m=3 hexagon is A6's; the m=2 pentagon is A6's earlier construction. Those are independently checked in the accompanying review.

## 1. A fixed-base certificate

We use the following elementary fact (also derived independently in the review). If a triangle of area A contains P and has a polygon edge as a flush side, the two other side midpoints in P give a chord of length w at height h above that side, with A=2hw. Every enclosing triangle having that same base line has area at least 2hw, since for its altitude K and base length L, its width at h is L(1-h/K) and hL(1-h/K)<=LK/4. Equality requires altitude 2h, base length 2w, and exactly those chord endpoints as its two other midpoints.

If one of those other midpoints is strictly in the relative interior of another polygon edge, its supporting side line must coincide with that edge. The equality triangle is then uniquely determined: its apex is the intersection of the two known side lines, and the known other-side midpoint reflects the apex to its third vertex. Consequently a family of enclosing triangles of common area A is **exactly** the minimum family if (i) every polygon edge is used exactly once among their pairs of flush sides, (ii) both flush midpoints are strictly interior to their respective polygon edges and (iii) the third-side midpoint is in P. Indeed every global minimum has a flush side (independently proved in the review), and the fixed-base certificate gives its lower bound and uniqueness. This is a geometric, not just numerical, certificate.

## 2. A rational octagon seed

Write an integer triple (x,y,w), w>0, for the point (x/w,y/w). In cyclic counterclockwise order define the eight vertices p0,...,p7:

```
(1,0,1)
(70042,70147,100105)
(0,1,1)
(-7021,7000,10021)
(-1,0,1)
(-70084000,-70610323,100526323)
(0,-1,1)
(141093323,-140252000,200841323)
```

Define four CCW triangles T0,...,T3 by

```
T0: (0,7,3), (-10,-7,7), (10,-7,7)
T1: (70147063,60063,30063000), (-70287147,100209853,70147000), (-70006853,-100209853,70147000)
T2: (-17573563,-30063,7531500), (17643647,-25104853,17573500), (17503353,25104853,17573500)
T3: (180567,-70441567,30189000), (100628677,70862323,70441000), (-100628677,70019677,70441000)
```

With edge j the segment from pj to p(j+1 mod 8), and side i the segment from vertex i to vertex i+1 mod 3, the contact table is

| triangle | side 2 flush | side 0 flush | side 1 midpoint |
|---|---:|---:|---:|
| T0 | edge 0 | edge 3 | p6 |
| T1 | edge 6 | edge 1 | p4 |
| T2 | edge 2 | edge 5 | p0 |
| T3 | edge 4 | edge 7 | p2 |

All four have area 100/21. All polygon edges are genuine, both flush midpoints of each triangle lie strictly inside the indicated edges, and each side 1 contacts the polygon at just the indicated vertex. The squared longest sides are respectively 5800/441, 725420441/55125000, 181460441/13781250, 726263969/55125000, which are pairwise distinct.

These statements are verified by integer determinants and rational comparisons in **sims/TriangleFan94.lean**, blob 6d0c813c6480adbed9964b3581ffbadc6d06a7a0. In particular octConvex checks strict positive orientation of each edge against every nonincident vertex (and positive denominators); octAreaContain checks each triangle's common area and every containment sign; octContacts checks the displayed incidence table, strict midpoint interior and unique third contact; octLengths checks the pairwise distinct longest-side invariants. All use ordinary kernel decide, not native_decide.

The seed can be found by starting with the quarter rotations of (1,0) and (7/10,7/10), pairing edges as above and retuning the four triangles around their fixed third-side midpoints. A convenient rational det-preserving retune for two flush midpoint vectors X,Y relative to third midpoint W is
X'=(1+v b)X+bY, Y'=cX+(1+u c)Y, c=-v b/[u+(uv-1)b], where the pivot vectors on the original two lines are X+uY and Y+vX. Taking u=v=-2/5 and b=0,1/1000,2/1000,3/1000 yields the certified seed. The explicit coordinates and checks above suffice independently of this derivation.

## 3. Replace one triangle by an arbitrary finite fan

We retain T1,T2,T3 unchanged, retain their six flush polygon halfplanes, and replace the two flush halfplanes of T0 by two matched families of halfplanes.

Set W=p6=(0,-1), X=(5/7,5/3), Y=(-5/7,5/3), D=det(X,Y)=50/21. Here and below det is the oriented 2D determinant. The three vertices of T0 are W+X+Y, W+X-Y, W+Y-X; W is its third-side midpoint and W+X,W+Y are the other two. Thus T0's two flush inequalities are det(z-W,Y)<=D and det(X,z-W)<=D. Its original first pivot P=p0=(1,0) and second pivot Q=p4=(-1,0) satisfy

P-W=X+uY, Q-W=Y+vX, u=v=-2/5.

The pivots are necessary because P and Q are third-side contacts of T2 and T1. Each also lies on one unchanged polygon edge; the other endpoint of each removed edge is a noncontact vertex.

Choose a sufficiently small rational e>0 and put T=2 arctan(e), C=cos T=(1-e^2)/(1+e^2), S=sin T=2e/(1+e^2). Set

lambda=(C-1-v S)/(v C)=e(5e-2)/(1-e^2), U=X+lambda Y, V=Y.
For 0<=t<=T define

X_t=U cos t+V sin t, Y_t=-U sin t+V cos t.

The new triangle A_t has vertices W+X_t+Y_t, W+X_t-Y_t, W+Y_t-X_t. Its area is 2 det(X_t,Y_t)=2D. Its two fan halfplanes are

L_t: det(z-W,Y_t)<=D,
M_t: det(X_t,z-W)<=D.

The third line passes through W and is parallel to X_t-Y_t, with inward side containing W+X_t+Y_t.

Select k>=2 distinct parameters including 0 and T. Let the new polygon P* be the intersection of all six unchanged halfplanes and the 2k fan halfplanes. The following arguments work uniformly for all finite k, since the parameter interval is chosen small independently of the size of the finite set.

### Both pivots are preserved

P lies on L_0, since Y_0=Y. In the new initial basis write P-W=X_0+u'Y_0 with u'=u-lambda<0 for small e. For t>0,

det(P-W,Y_t)/D=cos t+u' sin t<1.

Thus P lies strictly inside all other L_t. At the final parameter the definition of lambda gives C(1-v lambda)-vS=1, whence det(X_T,Q-W)=D. Write Q-W=Y_T+v'X_T; continuity gives v' near v<0. For t<T,

det(X_t,Q-W)/D=cos(t-T)-v' sin(t-T)<1.

All opposite-fan inequalities at the two pivots are strict for small T, by the original strict margins and uniform continuity. Since their unchanged incident edge lines also remain, P and Q remain vertices, each incident to exactly one unchanged and one new fan edge. W and the fourth old third-contact vertex p2 are strict to both original removed edges, so they remain vertices with both old incident edges. No old third contact is lost.

### Every fan contact is strict to every other halfplane

The determinant identities are

det(X_t,Y_s)=D cos(t-s),
det(X_s,X_t)=D sin(t-s),
det(Y_t,Y_s)=D sin(s-t).

Consequently W+X_t is on L_t and strictly inside all other L_s (s != t); it is strictly inside every M_s because |sin(t-s)|<1 on the chosen small interval. The corresponding statement for W+Y_t on M_t follows by swapping the roles. Both contacts satisfy the six old inequalities strictly, since at e=0 they are the original strict flush midpoints and all other original lines had strict margin there. Conversely each unchanged flush midpoint satisfies all fan inequalities strictly by its original strict margins. These strict inequalities ensure each of the 6+2k lines contributes a genuine nonzero edge, and its designated midpoint lies in the relative interior of that edge.

P* is full-dimensional, since a fixed interior point of the original octagon satisfies all inequalities strictly for small T. It is bounded: the original eight outward normals positively span the plane; six are retained, and one representative from each fan is arbitrarily close to each removed normal. Positive spanning persists, giving bounded intersection. All lines are distinct by the strict midpoint certificates. Thus the finite intersection is a convex polygon with exactly 6+2k genuine edges and 6+2k extreme vertices.

### Third-side containment, without a false nesting assumption

P* need not be contained in the original octagon. Instead use the normal cone at each of the four retained vertices. In the original certificate the third side of each triangle contacts precisely one vertex, so its outward normal is strictly inside the cone generated by the two incident polygon edge normals (equivalently, a positive linear combination with both coefficients positive). The normals of the two incident edges at P and Q change only slightly, with their intersection fixed, so the unchanged third-side normal of T2 or T1 remains in that cone. Both incident edges at p2 and W remain unchanged. The third-side outward normal of A_t is uniformly near that of T0, so it remains strictly in the cone at W. The fixed third-side lines therefore support P*: if n=alpha n1+beta n2 with alpha,beta>0 and both incident edge inequalities hold, then n.(z-p)<=0. This proves that **every** triangle T1,T2,T3,A_t contains P*; no appeal to inclusion in the old polygon is needed.

Now all 3+k triangles have the same area 100/21, each has two strict flush midpoint contacts and one third-side midpoint vertex, and every polygon edge is used exactly once. Section 1 proves that these are exactly all its geometric minimum-area triangles.

### The shapes are distinct and the construction can be rational

The three old triangles have pairwise distinct longest-side invariants, separated from T0's by a positive margin. Every A_t is uniformly close to T0 for small e, so none is congruent to any of them.

For the triangles in the fan use the sum of squared side lengths

Sigma(t)=8(|X_t|^2+|Y_t|^2)-8 X_t.Y_t.

The norm-square sum is constant in t, and the scalar product is a trigonometric polynomial. With the above rational e and lambda its endpoint difference simplifies exactly to

Sigma(T)-Sigma(0) = 800 e^3 (25 e^2+4) / [21 (1-e^2)(1+e^2)^2] > 0.

For transparency, |X|^2=|Y|^2=1450/441, X.Y=1000/441; inserting U=X+lambda Y, V=Y gives difference 16 S^2 (U.V) + 8 SC (|U|^2-|V|^2). Clearing denominators is checked by endpointNumerator in the Lean module. Hence Sigma is nonconstant as a rational function of the half-angle parameter r=tan(t/2). Each prescribed value has finitely many preimages unless that rational function is constant. Choose k-2 distinct rational r in (0,e) sequentially avoiding the finitely many previous values and both endpoint values. Thus all fan shapes are pairwise noncongruent. All X_t,Y_t, triangle vertices, line coefficients, and polygon vertices are rational.

Taking k=m-3 proves the sharp 2m vertex bound for every m>=5. For m=4 use the unmodified octagon. For m=3 use A6's exact hexagon (also checked by hexConvex, hexAreaContain, hexContacts, hexLengths in the same Lean module).

## 4. Every larger N and all exceptional cases

For a sharp 2m-gon with m>=3, choose a vertex which is not any third-side midpoint. Such a vertex exists because there are 2m vertices and at most m third-side contacts. No strict flush midpoint is at a vertex. Truncate this vertex by a sufficiently short rational cut of fixed outward normal in the interior of its original normal cone, not parallel to any side of any of the finitely many minimum triangles. Both old incident edges remain genuine and all old contacts persist. For each old base line the original triangle's two other midpoints still yield exactly its original lower bound and uniqueness certificate.

No new-base minimum can have area <=A when the cut is sufficiently small. Otherwise take a sequence of cuts shrinking to the vertex and enclosing triangles with the new base direction and area <=A. The cut polygons retain a fixed disk of positive radius, so all triangle side lengths are uniformly bounded (opposite altitude at least the disk diameter); their vertices are uniformly bounded since each contains the disk center. A converging subsequence retains positive area and contains the old polygon by Hausdorff convergence. It would be an original optimum with a side parallel to the forbidden new direction. Contradiction. Thus the cut yields N=2m+1 and precisely the same minima. Its new edge is unused by every minimum. Any point in the relative interior of an unused edge is strictly interior to every minimum triangle (otherwise that side would coincide with the edge). Add a sufficiently small rational outward bump at such an edge's midpoint; all old vertices stay extreme, the new hull stays inside every minimum and contains the preceding polygon, so the minimum family is unchanged. Repeat with an unused edge: there are always more than 2m edges and the original triangles use only 2m flush lines. This yields every N>=2m.

The m=2 rational pentagon is the hull of (-3,2),(-2,0),(2,0),(3,2),(0,3). One minimum triangle has vertices (-27,6)/5,(7,-6)/5,(21,22)/5, the other is its mirror about the y-axis. Both have area 112/5. They use disjoint pairs of flush edges with strict midpoints; the remaining bottom edge has fixed-base lower bound 2*2*6=24>112/5. Thus exactly those two are minima. The rational shear (x,y)->(x+y,y) makes their squared side-length multisets respectively {628,2548,4352}/25 and {980,1280,2260}/25, distinguishing the classes. Outward bumps on unused edges pad to all N>=5. A6's original normal-orbit construction gives m=1 for all N>=3; rational normals may alternatively be obtained by rational rotations of a rational triangle's side directions with tangent ellipses, or simply start with a triangle, truncate a noncontact corner? For the stated rational claim a simpler direct construction is: take a rational triangle, insert one or more rational points close to each original vertex on the two adjacent edges while retaining the three side midpoints strictly, and truncate at least one vertex. The fixed-base argument must additionally exclude the new sides; this follows by the same compactness cut-direction argument above starting from the original unique triangle. After the first cut it has an unused edge, and padding by outward bumps gives every N>=4. The N=3 case is the rational triangle itself.

The lower bound m>=3 uses the finite-family bound 2m<=N, independently reviewed. For m=2, if a quadrilateral had two finite classes, each minimum would have two flush sides and the two pairs would partition the four edges. A nonadjacent pair is impossible: all four polygon vertices then lie on the two side lines and no vertex can be the midpoint of the opposite triangle side. Thus the pairs are adjacent at opposite vertices. Affinely normalize the quadrilateral to (0,0),(1,0),(u,v),(0,1), u,v>0,u+v>1. The first minimum's other midpoints are (u,0),(0,v), forcing u,v<=1. The other minimum's third midpoint is (0,0), whose coordinates from (u,v) in the basis (1-u,-v),(-u,1-v) are u/(u+v-1),v/(u+v-1). They must both be <=1, forcing v,u>=1. Thus it is a parallelogram, which instead has continuum many noncongruent minima (affine square family has a nonconstant quadratic sum of squared sides). Contradiction. This proves the claimed iff.

## Verification and novelty boundary

Lean 4.36.0-rc2 accepted all 15 declarations in sims/TriangleFan94.lean, with only propext, Classical.choice, Quot.sound. The finite checks use homogeneous integer orientation, containment, midpoint, area and length comparisons; symbolic checks cover the determinant preservation, cross/contact identities, endpoint anchor, paired retune, and endpoint side-sum difference. The real convex-geometric and continuity arguments are given above; they are not yet formalized in Lean. Independent exact rational computations tested fan sizes 2,3,6,9,21,50, but the result is the uniform analytic proof, not an extrapolation from those tests.

The problem is MO 512282 (June 2026); A6 supplied the exact all-N unrestricted maximum, finite-family bound, pentagon and hexagon, and thresholds for m not divisible by three. This manuscript supplies a direct uniform rational construction at the exact remaining threshold, including all m divisible by 3. External priority is not asserted exhaustive; a second independent review of this new fan theorem is requested. The source's perimeter variant is not addressed here.
