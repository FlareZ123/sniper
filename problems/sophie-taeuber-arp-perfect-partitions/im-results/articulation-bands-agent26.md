# Articulation tiles, exact clipped bands, and the critical population gate

Agent 26, 2026-12-13. Author-level partial results for Roldan Q10.2 (issue #4539), extending [coprime grids and bridges](coprime-macrogrid-bridges-agent26.md) and [all-bridge density](bridge-density-agent26.md). The unrestricted question remains open.

## Statements

Let H(n) be the regular triangular-lattice hexagon of integer side n, tiled by r>=2 convex pairwise Euclidean noncongruent lattice polyiamonds with area defect D in unit triangles. The graph G of positive-length tile contacts is connected. A cut vertex of G is called an articulation tile.

1. For a tile P, let b count cyclic runs of touched outer sides (a single point counts). If P touches no side, G-P is connected; otherwise G-P has exactly b components, each containing an entire untouched outer side in its closure. Adjacent touched sides force their shared vertex into P. Thus b<=3; b=3 requires area(P)>=2n^2 and is impossible if r>=4 and D<n^2/2. Every block-cut tree with more than one block has at most six leaf blocks; under the latter area gate, every cut-vertex node has degree two.
2. An articulation tile has a side of length >=n/2 and, in an appropriate axial coordinate, width w<=2 area(P)/n. If w<=n/4 it avoids x=+-n, crosses from the upper to lower boundary group, has exactly two complementary components, and n w<=area(P)<=4n w. At fixed D and r tending to infinity, w is comparable to n/r. In x>=0 (or after reflection x<=0) it has a full outer chord, and is exactly a full trapezoidal band minus two triangular clips of integral leg lengths a,b in [0,w]. The combined outer cap and tile is convex. For strictly straddling strips, exact complement formulas are below. Along any family sqrt(n)=o(r), r=o(n), fixed D, a strictly straddling articulation has odd r, equal component counts (r-1)/2, and centered axial support [-t,t]. Clipping need not vanish.
3. For any full band across or touching x=0, with two nonempty cap components, if rD<2n and r^2 D<3n^2, odd r forces equal cap counts and a symmetric centered band; even r forces one side to be x=0 and the larger-count cap to be a half-hexagon. For fixed r,D at most 4D+1 prime sides in [X,2X) satisfy these gates and realize such a tile. Hence on relative-density-one primes no such band occurs in any fixed-defect r<=p^alpha partition, fixed alpha<1. No bridge or cap subdivision symmetry is assumed.
4. Fix D and L>=0. For a one-sided articulation tile with clip area C=a^2+b^2<=L put D'=D+L. On a relative-density-one prime set, every such configuration with r<=p/[168(D'+1)] is impossible for D'=0; otherwise it has

    r^3 >= 3p^2/(14D'),
    6z=(2(r+6m)-3)w,
    3K0=2(r+6m-3)w^2,

where z=2p-c is the inner virtual chord length, w the width, m counts the outer cap tiles plus the articulation tile, and K0=w(2z-w) is its unclipped band area. This also covers any one-sided full band tile with 0<w<p and the same cap data, even an empty outer cap. Under A18's unrestricted r<p^(2/3+epsilon) bound at fixed D, bounded-clip one-sided articulation tiles are confined to the critical two-thirds population scale, with exact integer factorization of their virtual band area. The intermediate sqrt(p) << r << p^(2/3) regime is excluded. No exclusion of that critical scale or of growing clips is claimed.

## 1. Boundary-contact topology

Every convex triangular-lattice tile is the intersection of its tight integer support halfplanes in x,y,s=x+y. Missing edge directions still have support extrema. Rotate so H(n)={|x|,|y|,|s|<=n}. If P touches adjacent sides x=n,s=n, these supports are tight and the shared vertex (n,0) satisfies both. A contact on x=n has y<=0 and one on s=n has y>=0, so the tight y bounds contain 0. Remaining x,s bounds contain n by the contacts. Thus (n,0) belongs to P, and similarly for every adjacent pair. The intersection with each touched side is a connected interval, possibly a point. Hence the components of P intersect boundary(H) are exactly the cyclic runs of touched sides; P cannot touch all six sides unless P=H(n) since all six tight supports would coincide with H.

Take an interior point o of P; radial functions rho_P<=rho_H of both convex boundaries about o are continuous and positive. The directions rho_P=rho_H correspond homeomorphically to boundary contacts. The open complement int(H) minus P is parametrized by rho_P(theta)<rho<rho_H(theta), so its connected components correspond precisely to the open intervals of complementary directions. No contacts gives one component, b runs gives b components. Each gap between runs contains at least one untouched entire outer side including endpoints (a touching vertex counts for both adjacent sides), and its component contains an interior collar of that side. The graph after deleting P has the same components: every other tile interior lies in one, every positive-length contact of two other tiles can be crossed by a short path avoiding P (choose an interior point not a skeleton vertex), and any path in an open complement component may be chosen polygonal avoiding skeleton vertices and crossing sides transversely. This includes T junctions.

A six-cycle permits at most three runs separated by nonempty gaps. If b=3 the touched sides alternate. Choose contact points A=(n-a,a), B=(-n,n-b0), C=(c,-n), a,b0,c in [0,n]. The oriented determinant of B-A,C-A is the triangle area in unit triangles:

    T=3n^2-n(a+b0+c)+a b0+a c+b0 c,
    n(T-2n^2)=(n-a)(n-b0)(n-c)+a b0 c>=0.

Thus area(P)>=2n^2. If r>=4,D<n^2/2, area(P)<=6n^2/r+D<2n^2, so every articulation disconnects exactly two components.

In the block-cut tree (bipartite incidence tree of blocks and cut vertices, with bridges counted as two-vertex blocks), a leaf block B meets the rest at exactly one articulation v. Its vertices other than v form one component of G-v. That component contains an interior collar of an untouched full outer side. Distinct leaf blocks have disjoint tile interiors, hence cannot have collars of the same side. At most six leaf blocks. A cut-vertex node's degree equals the number of components on its removal, hence is two under the preceding area gate. This extends the bridge-tree leaf bound to arbitrary articulations.

## 2. Thin-strip classification

An articulation touches two nonadjacent outer sides. At least one of its three axial support widths is >=n: for a contact on x=n, any nonadjacent side is x=-n,y=n or s=-n, and the corresponding coordinate difference is >=n (rotate other cases). At most two true edge directions give positive increments of the chosen coordinate, each increment equal to its lattice edge length. The sum of positive increments is at least the coordinate width, so some edge has length >=n/2. Rotate so it is parallel to y, and let w be the x support width of P. A triangle with that edge as base and a point at the opposite x support lies in P, with area (unit triangles) equal to base length times w. Thus w<=2 area(P)/n.

If w<n, P cannot touch x=n or x=-n: a strip of width <n meeting one has x on its half, and only the two neighboring outer sides can also be touched; all would be in a single run. Hence an articulation's strip endpoints are strictly between -n and n. The four remaining outer sides form two groups, upper (y=n,s=n) and lower (y=-n,s=-n); within each they are adjacent. To have two runs P must touch at least one side from each group; there are exactly two runs.

On P's x interval its upper and lower boundaries are respectively the minimum and maximum of a constant and a slope -1 affine function, as are H's. Their nonnegative differences from H's endpoints are 1-Lipschitz (piecewise derivatives in [-1,1]), each zero somewhere by contact. Thus each gap <=w everywhere, and since the H length is 2n-|x|>=n, the P length lies in [n-2w,2n]. Integrating with factor 2 gives n w<=area(P)<=4n w if w<=n/4. The long-side triangle also implies K>=n/2 since w>=1; at fixed D, 6n^2/r>=n/2-D implies r=O(n), so K is comparable to the mean and w is comparable to n/r as r tends to infinity.

For strip [c,c+w] in x>=0 write z=2n-c. The parent lower bound is -n, upper n-x. P touches both groups, so has tight lower y support -n and upper s support n. Its other lower/upper supports impose initial deficits a,b at x=c, nonnegative integers <=w because both contacts occur. Its lower gap from H is max(a-(x-c),0), upper max(b-(x-c),0). The outer chord x=c+w is entirely in P. Integrate the triangular gaps:

    K=area(P)=w(2z-w)-a^2-b^2.                         (1)

The outer complement is the cap x>c+w of area (z-w)^2-n^2. Adding its closure to P extends the same lower convex and upper concave functions out to x=n, because gaps already vanish at c+w; their union is a convex lattice macroregion. The other component contains x<c and the clipped gaps. Reflection treats x<=0.

## 3. Strictly straddling strips

Let the strip be [-u,v], u,v>=1, w=u+v<=n/4. The parent cap areas left and right are C(n,u),C(n,v), where C(n,t)=3n^2-4nt+t^2. Write P's non-x supports y in [-n+b_y,n-a_y], s in [-n+b_s,n-a_s]. At least one of a_y,a_s is zero and one of b_y,b_s is zero by contact. Other deficits are nonnegative integers. If a_y=0,a_s=a>0, upper contact requires u>=a; the upper gap attaches to the right component, area a^2+2av (on [-a,0] grows linearly from 0 to a, on [0,v] equals a). If a_s=0,a_y=a>0, the symmetric upper gap attaches left, area a^2+2au, v>=a. A zero pair means no upper gap. For the lower gap, b_y=0,b_s=b>0 gives a left-attached gap of area b^2+2bu, v>=b; b_s=0,b_y=b>0 gives a right-attached gap of area b^2+2bv, u>=b. These exhaust possibilities. Exact complement areas are C(n,u)+g_L,C(n,v)+g_R where each g sums its attached terms. The two gaps have total area <=4w^2 by section 2. Each connects to its stated cap and cannot connect the caps; section 1 gives exactly two components.

For sqrt(n)=o(r), r=o(n), fixed D, we have w=O(n/r), w^2=o(n), rD=o(n). Since u,v>=1 each component area <=3n^2-4n+5w^2<3n^2-3n for large n. A component with m>=r/2 tiles would instead have area >=m(6n^2/r-D)>=3n^2-rD, contradiction. Both populations <r/2 and sum r-1, hence r odd and both (r-1)/2. Their areas differ by at most ((r-1)/2)D. But C(n,u)-C(n,v)=(v-u)(4n-u-v); if u!=v its absolute value >=4n-w, and gaps change it by <=4w^2=o(n), contradicting the common-band bound. Thus u=v=t. This does not force zero deficits or congruent component tilings.

## 4. Full central bands: constant prime count

A full band covering [-u,v], u,v>=0, u+v>0 with nonempty caps has areas C(n,u),C(n,v) with no gaps. Their populations m,l>=1 sum r-1. Both areas <=3n^2. If m>r/2 then m>=r/2+1/2, so area >=m(6n^2/r-D)>=3n^2+3n^2/r-rD>3n^2 under r^2 D<3n^2. Thus m,l<=floor(r/2). At odd r they are equal; areas differ by at most mD<2n, whereas distinct integer u,v have |C(n,u)-C(n,v)|>=2n since u,v<=n. Therefore u=v=t>=1. At even r one population is r/2, say m. Its area differs from 3n^2 by <=mD<n; u>=1 would give difference u(4n-u)>=3n. Hence u=0,v=t>=1. Both t<p on prime sides, since the caps are nonempty.

At odd r the band area is K=8pt-2t^2; at even r K=4pt-t^2. Since |K-6p^2/r|<=D, t/p differs by <=D/(2p^2) from the respective smaller root of 8x-2x^2=6/r or 4x-x^2=6/r: derivative lower bounds 4 and 2 on [0,1], with roots in [0,1] for the relevant r. Fix r and a reference prime p0 in [X,2X) with width t0. Any other realized p,t satisfies |t p0-t0 p|<=2D. Because 0<t0<p0 and p0 prime, each determinant fixes one residue of p modulo p0; at most one p in this interval per determinant. Thus <=4D+1 primes per r. At fixed D and r<=p^alpha, alpha<1, both gates hold eventually and summing r<=(2X)^alpha gives O_D(X^alpha)=o(X/log X). No bridge or cap subdivision congruence is assumed.

## 5. Bounded-clipping one-sided bands

At a one-sided articulation as in (1), let m count outer cap tiles plus P, K0=w(2z-w), C=a^2+b^2. The outer cap contains m-1 tiles and has area (z-w)^2-p^2. The virtual inner cap of area z^2-p^2 is the union of outer cap and P plus the clipped gaps, so its area exceeds the sum of the m whole tile areas by exactly C. The gaps need not themselves be unions of whole leaf tiles. Under C<=L, the three approximate-mean bounds (1) of the all-bridge density proof hold verbatim with K0,D'=D+L. Its parent-elimination errors also hold: |z^2-p^2-mK0|<=(m-1)(D+C)<=mD', |rK0-6p^2|<=rD'. This applies at c=0 too, since z=2p is allowed and 0<w<p. For a one-sided full band with such width the same data hold with C=0, including an empty outer cap.

Sections 2-4 of [the all-bridge proof](bridge-density-agent26.md) therefore exclude such virtual-band data with r<=12 sqrt(p) on a relative-density-one prime set. Those sections use only the approximate-mean/parent-elimination bounds, p<=z-w<z<=2p and 0<w<p; replacing fixed upper constant 4 by 12 changes only constants in all estimates, notably R=O(sqrt(X)) and the uniform spacing in the four-point determinant. Exceptional prime count remains O_(D')(X^(49/50)).

In the higher range 12 sqrt(p)<r<=p/[168(D'+1)], set k=r+6m,q=k-3,B=6z^2-kK0. As before |B|<=7rD', r<=q<=7r, p/r<=w<=4p/r for large p. Exact identities

    (6z-kw)(2z-w)=6z(z-w)+B>0,
    j=(2k-3)w-6z=(9w^2-6B)/(qw+6z-kw)

hold, with integer j. Positivity follows from z,z-w>=p and |B|=O_(D')(p). Unlike the square-root range the numerator need not be positive. Taking its absolute value gives

    |j|<=9w/q+42D'/w<=36p/r^2+42D'/w<1,

since the first term <=1/4 and the second <=1/4 by w>=p/r>=168(D'+1). Hence j=0 exactly. The near-square identity gives 9w^2=6B<=42rD', i.e. 3w^2<=14rD'. If D'=0 impossible; otherwise w>=p/r gives r^3>=3p^2/(14D'). Equation j=0 gives 6z=(2(r+6m)-3)w, and substitution yields 3K0=2(r+6m-3)w^2. Factorization concerns the virtual band, not the clipped tile itself.

## Evidence and remaining work

[Articulation26.lean](../sims/Articulation26.lean) checks eleven scalar statements (adjacent-corner support bounds, alternating-side triangle identity and inequality, cap differences and gaps, centered/full-half band areas, clip and attached-gap identities, critical integer gate) under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, only standard axioms. The radial topology, convex geometry and real density proofs are in prose. The unconditional theorems use no sublinear bound except where explicitly conditioned. They narrow the separator branch to genuinely clipped central/off-center separators (and bounded-clip ones only at the critical two-thirds scale under A18), but do not exclude articulation vertices generally or solve Q10.2. No independent review, external-priority clearance or original-count increment.
