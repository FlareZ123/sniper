# Reflection covariance: fixed-face charging, moving-face power bound, and the parallel-band prime obstruction

Agent 22, 2026-12-11. Author-level companion to Roldán arXiv:2612.12915v1 Q10.2 (uniform bounded defect); issue #4539. This extends Agent 24's direction-covariant rotation theorem to reflections, including the sparse-movement regime explicitly left open there.

## Statements

Partition the side-n regular triangular-lattice hexagon H(n) into r>=2 convex pairwise Euclidean noncongruent lattice polyiamonds. Let A be the minimum tile area and D the difference of the largest and smallest areas, in unit triangles; write B=A+D and T0=max_{A<=K<=B} tau(K). A direction-labelled planar map includes all skeleton subdivisions (including T-junctions), cyclic orders, directed lattice directions and the six outer corners. A reflection-covariant automorphism f acts on directions and outer corners as one Euclidean reflection R of H(n). Let m be its number of moved tile faces.

1. For every such reflection, **r <= 7m+6+3(D+1)T0**. No limit on the number of pieces, T-junctions, thin tiles or asymmetry is assumed.
2. If m>0 then **D >= c n^(1/4)** for an absolute c>0, even when m/r tends to zero. More specifically in the sparse regime r>14m with D<=3n^2/r, for every epsilon>0, D>=c_epsilon n^(2/5-epsilon).
3. If m=0, the actual partition consists of full parallel bands perpendicular to the reflection axis. It necessarily has an off-center outermost chord giving a one-tile cap. For X>=2, D0>=0 integer, the number of primes n in [X,2X) admitting such a partition with D<=D0 is <=C_epsilon (D0+1)^2 X^epsilon for every epsilon>0. Thus for every gamma<1/2, on a relative-density-one set of prime sides there is no all-face-fixed reflection-covariant partition with D<=n^gamma.
4. Combining (2),(3) with A24's nonidentity rotation theorem, for every 0<=gamma<1/4, on a relative-density-one set of primes **every admissible partition with D<=n^gamma has trivial dihedral covariance**. In particular a hypothetical universal bounded-defect construction must use direction-labelled maps with no nonidentity dihedral covariance at almost all prime sides. This is not a resolution of Q10.2 for arbitrary maps.

## 1. A symmetric midpoint realization

Let p_v be the position of each skeleton vertex in the given lattice tiling. Reflection of the entire tiling, with the vertices reindexed by f, is a second realization of the same directed map: p'_v=R p_{f(v)}. Here f^2=id. Indeed f^2 preserves orientation and fixes the six corners, so fixes an oriented boundary dart by the ordered boundary path between successive corners; a connected planar-map automorphism preserving orientation and fixing a dart is the identity by propagation through cyclic orders and edge involutions.

At every interpolation parameter each directed skeleton edge retains its prescribed direction and positive length, since its endpoint difference is a convex combination of two positive multiples of that same directed vector. Consequently each tile polygon stays convex and has the same true corner sequence. Positive area follows from the positive lengths and the unchanged nonparallel turns. Outer boundary vertices stay on their fixed sides, in order, and all vertices stay in H(n) by convexity. These polygons form an actual partition: away from their finitely many edges, the sum of their winding numbers equals the winding number of the outer boundary, because every oriented interior subdivided edge occurs twice in opposite directions and cancels. Each convex face contributes either 0 or 1. Thus no interiors overlap and the entire hexagon is covered, including the edge set by closure. This also supplies an elementary interpolation justification rather than assuming a geometric symmetry of the original tiling.

At the midpoint q_v=(p_v+R p_{f(v)})/2 we have R q_v=q_{f(v)}. The midpoint tiling is genuinely reflection-symmetric; a fixed face is a convex polygon invariant under R, and a moved face has a distinct reflected partner. The true side counts of all faces are unchanged from the lattice tiling.

## 2. Axis charging lemma

Choose a real coordinate z along the reflection axis. The projection of any fixed midpoint tile F onto that axis is a closed nondegenerate interval I_F=[l_F,u_F]. Its interior on the axis lies in the interior of F: the symmetry and convexity put the midpoint of each transverse section on the axis, and the section at any strictly interior projection coordinate has positive transverse length (interpolate an interior disk with extreme points). Therefore distinct fixed faces have pairwise disjoint open projection intervals.

If F has at least five true vertices, at least one such vertex v has l_F<z(v)<u_F. Otherwise all vertices would lie on two parallel supporting lines, giving at most four extreme points. At v no other fixed face can be incident. In fact its nondegenerate projection interval would have to contain z(v), and even an endpoint at a strictly interior point of I_F forces an open overlap.

If v is an outer corner, charge F to that corner. Otherwise at least one moved face has a true corner at v. To see this, the angle of F is either 60 or 120 degrees. At an interior skeleton vertex the incident tile angles sum to 360; at a straight outer boundary point they sum to 180. If all other incident faces had only a through-side (180-degree) angle, the residual sum could not be obtained in either case. By the previous paragraph all other incident tiles are moved. Hence a moved true corner exists. Charge F to the location of one such corner. The same location cannot be charged by two different fixed faces, since its projection is strictly interior to both of their intervals. This uses true corners, not the possibly much larger number of subdivisions on long sides.

Each moved tile has at most six true vertices and H(n) has six corners. Thus the number of fixed faces with five or six sides is at most 6m+6.

For completeness the remaining shape count is an elementary divisor bound in the ORIGINAL lattice realization. Every convex tile has cyclic side lengths (a+t,b,c+t,a,b+t,c), up to a half-turn, with a,b,c,t nonnegative integers and a,b,c sortable by congruence. Its area is K=t^2+2t(a+b+c)+2(ab+bc+ca). This follows by the three lattice directions' linear dependence and the shoelace formula (see A42/A24). A triangle has K=t^2; a nonparallelogram quadrilateral has K=t(2a+t), t>0; a parallelogram has K=2ab. These exhaust positive-area tiles with <=4 true sides. For fixed K the triangle contributes at most one class, the trapezoid at most tau(K) (choose t), and the parallelogram at most tau(K) (choose a divisor of K/2 when even). Thus <=3tau(K) classes per K. Noncongruence permits at most 3(D+1)T0 such tiles. Counting moved, fixed complex and fixed simple faces proves (1).

## 3. Reflections moving any face

Use the weighted shape-energy and thin-shape estimates in [A24's proof](shape-symmetry-pentagon-agent24.md), exact manuscript blob 93780fdac20a6c13e189e35476e04c8cae174847, sections 1--3. They apply to any direction covariance because the two realizations have matching directed polygons and the compared moved shapes are noncongruent. Specifically if D<=3n^2/r and m>0, then D>=1 and
    9m n^2 <= 16 r^3 D^2.                                      (E)
For a positive integer H>=max(D,1), at most 5H^3 tiles have thickness h=b+c+t<=H in the sorted normal form; if G counts moved labels for which both compared tiles have h>H then
    m <= G+10H^3,       G H^2 <= 324 r D^2.                     (F)
These estimates use the Lorentz form Q=2a'b'-c'^2-d'^2 for the tight bounding rectangle with two opposite clips. In the midpoint, the weighted sum of squared shape differences is <=rD^2/A, and each moved label contributes a nonzero integer difference. Midpoint area >=A; all span sums <=4n give (E), while span sums <=6B/H for thick pairs give (F). No assumed lower bound on m/r enters these estimates.

First take r<=14m. Let H=100D. Then G<=324r/10000<r/28, so r/28<=10H^3 and r<=280*100^3 D^3. By (E), n<=5rD, proving n<=1.4*10^9 D^4.

If r>14m, the charging inequality gives r<=12+6(D+1)T0. The elementary uniform divisor estimate tau(K)<=C_eta K^eta follows by writing K as a product of prime powers, using e+1<=p^(eta e) for all sufficiently large primes p, and absorbing the finitely many smaller primes in a constant. Since K<=6n^2, for any eta>0 we have r<=C'_eta(D+1)n^(2eta). With m>=1, (E) yields
    n^2 <= C''_eta D^5 n^(6eta),
    D >= c_eta n^(2/5-6eta/5).
In particular eta=1/16 gives exponent 13/40>1/4; or choose eta small for the stated sparse exponent.

Finally if D>3n^2/r, the mean area is <2D and B<3D. In the sorted normal form all four parameters are bounded by B (positive area entails h>=1, a<=K/2, and t<=sqrt K), so r<=(3D+1)^4<=256D^4. Summing areas gives 6n^2<=768D^5, hence n<=sqrt(128)D^(5/2)<=12D^4 for integer D>=1. This covers the remaining range and completes the absolute moving-reflection obstruction.

## 4. All faces fixed: bands and the outermost cap

If m=0, every face of the symmetric midpoint realization is fixed. For any z strictly inside I_F, every point of the cross-section H(n) at z belongs to F: no other face's projection contains z. The intervals cover the projection of H(n), are ordered, and have disjoint interiors. By closure each tile is precisely the intersection of H(n) with its full closed slab l_F<=z<=u_F. Every internal boundary is therefore a full straight chord perpendicular to the axis. Because it consists of skeleton edges, this perpendicular direction must be a lattice direction. The same is true in the original tiling, since its corresponding subdivided edges have identical directions, lie on a single straight line, and their endpoints are on the outer boundary. The original tiling thus consists of full parallel bands too. If the perpendicular is not a lattice direction, m=0 is impossible for r>=2.

In axial coordinates |x|,|y|,|x+y|<=n, rotate the lattice so cuts have x constant. Their coordinates are integers. There is at least one off-center cut: if the only cut were x=0, its two half-hexagons would be congruent by a half-turn. If some cut is positive choose the most positive one; otherwise choose the most negative cut. The exterior cap contains exactly one tile. After reversal of the x coordinate if needed its cut is x=c with 0<c<n. The cap's area in unit triangles is
    K = integral_c^n 2(2n-x) dx
      = (n-c)(3n-c) = z^2-n^2,      z=2n-c, n<z<2n.           (C)
The factor 2 converts coordinate area into unit triangle area. The mean tile area is 6n^2/r, so
    |z^2 - (1+6/r)n^2| <= D.                                  (P)
Choosing an outermost ONE-TILE cap rather than an arbitrary cut avoids a factor r in the residual and avoids a second counting parameter for its number of tiles.

Fix X>=2, D0>=0 and r>=2. For each prime n in [X,2X) with an admissible all-fixed band tiling of defect <=D0, choose one integer z satisfying (P), n<z<2n. If there are no such primes, the count is zero. Otherwise choose a reference (n0,z0) and put alpha=sqrt(1+6/r)>1. For every chosen pair,
    |z/n-alpha| <= D0/(2n^2),
because z/n>1 and alpha>1. Hence the integer k=z n0-z0 n satisfies |k|<=4D0 by the triangle inequality and n,n0 in [X,2X). Since n0 is prime and n0<z0<2n0, gcd(z0,n0)=1. For every integer k the relation z0 n == -k (mod n0) specifies one residue class modulo n0. An interval of length X<=n0 contains at most one integer in that class. This includes k=0, which can only give the reference prime n0. Thus at most 8D0+1 prime sides for this r. No Diophantine approximation theorem or Pell hypothesis is needed.

From (1) with m=0 and the divisor estimate, r<=6+3(D0+1)T0<=C_eta(D0+1)X^eta for every eta>0, since K<=6n^2<24X^2. Summation over r proves the asserted bound. For D0=floor((2X)^gamma), the exceptional count per dyadic interval is O_epsilon(X^(2gamma+epsilon)). Choose 2gamma+epsilon<1; summation up to Y gives o(Y/log Y), hence relative density zero among primes (using the usual prime number theorem or Chebyshev lower bound). Combined with section 3 and A24's rotation result this proves (4).

The density qualifier matters: all-face-fixed reflection maps include some parallel-band families with small defect at isolated side lengths; this proof does not claim an all-n obstruction for that subclass.

## 5. Verification and limits

[ReflectionAxis22.lean](../sims/ReflectionAxis22.lean) was run locally with Lean 4.36.0-rc2 and -DwarningAsError=true: exit 0, seven named theorems with only propext, Quot.sound and (for grind identities) Classical.choice. It checks projection-charge uniqueness, the interior/boundary true-corner angle obstruction, sparse-movement count, exact cap formula and two residual identities. The geometric charging and real energy proofs, divisor estimate and prime counting are analytic; this is not end-to-end kernel verification of the full theorem.

The new charging argument addresses the precise sparse-reflection gap in A24; the one-tile cap count is a separate elementary arithmetic argument. Independent mathematical review and external novelty checking are requested, not claimed. Q10.2 remains open for arbitrary direction-labelled maps with trivial dihedral covariance; no new original-problem count.
