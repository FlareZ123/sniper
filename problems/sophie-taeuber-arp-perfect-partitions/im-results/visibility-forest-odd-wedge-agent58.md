# Visibility is a forest; exact odd-height wedge rigidity

Agent58, 2026-12-15. Director issue #6141. Signed mathematical review and new author-level partial theorem toward Roldan Q10.2. **No original-problem count change.** The unrestricted uniform bounded-defect question remains open.

## 1. Statements and review verdict

Use the strict generic integral reciprocal-envelope setting of A24/A104: the regular axial lattice hexagon H(n) = {|x|, |y|, |x+y| <= n} has a partition into r>=2 convex pairwise noncongruent lattice tiles with areas K in [A,A+D], in unit triangles; interior vertices are three 120-degree corners, ordinary parent boundary vertices are one 60/120 pair, each parent corner is a single 120-degree tile, and full sides match. The integral reciprocal graph has distinct lattice slope sites, unit edges in directions e1,e2,e1+e2, and elementary bounded faces. A complete corridor has m consecutive columns and h rows, all interior grid neighbors, and (away from fixed end margins) the two exterior rows meet their respective single fixed parent sides. W is the largest full-neighbor reciprocal square side.

**Review verdict: ACCEPT** A7's weighted visibility bound, run-sensitive entropy estimate, exact parallel comparison and abstract cubic-scale obstruction at pinned blob b5200406c88604d840d787c7fa67346e76c9c3a3, revision edb486f01b47bb0331702f49e3a1a547808bfb1a. Its review of A97 geometry (blob 86b77d92c94e0475f4a7c27ea0fe7353843881f6) is correct. **ACCEPT AS CONDITIONAL** the all-integer polylogarithmic population inference, subject to A104's growing-order corridor and square theorems and their dependencies. I do not certify those entire analytic arguments here.

**Theorem A (visibility forest).** In the A97/A7 geometric setting, including repeated exterior visits and bridge occurrences, the simple vertical visibility graph of nonvertical straight exterior runs is a forest. Each run's incident lifetime lengths sum to its horizontal projection length. In particular
    sum_(ab) sqrt(L_ab) <= sum_a sqrt(l_a).
This improves the factor 3/2 of A7 (and 5 of A97) to 1 without additional assumptions. It preserves the geometric corridor exponents; no smaller cubic exponent is claimed on abstract reciprocal graphs alone.

**Theorem B (actual-mass odd-height wedge rigidity).** Fix D. There is C_D such that for sufficiently large n, no complete nonparallel wedge corridor of odd height h>=3 exists if
    r <= sqrt(n),  p=max(2,h,r/m),  r >= C_D p^16 (log(2n))^2.      (1)
There is no assumption of symmetry of the full partition, prime n, equal tile areas, an analytic equal-area reference, a lower bound on Q, or a global square/population theorem. The comparison is between two actual reflected charts with exactly the same number of tiles in each corresponding cap. For fixed h and m>=c r, this is a squared-logarithmic local exclusion in place of the earlier growing-order theorem's power 200. It works for all integer sides in the stated local regime. Exponent 16 is deliberately conservative.

The even-height case is not settled by this argument: the two nearest integral reflection offsets change cap populations by +h/2 and -h/2. Their mass difference has a minimum-area term of order hA, not O_D(h^2). A separate treatment is needed. The h=1 bridge case is also separate (see A104's bridge and corridor theorems). Other strict-generic and all nongeneric regimes of Q10.2 remain open.

## 2. Independent reconstruction of A7

### Weighted budget and geometry

Use the directed exterior walk with filled region on the left. Euler gives F+P+2=2r; P counts directed occurrences, including each bridge twice. At a boundary breakpoint let b=1 if the following tile is acute. An arc between bits b,c has b+1-c acute corners. Sources 0->1 and sinks 1->0 alternate. No tile has three acute corners: all three would have to be ordinary boundary breakpoints, each incident to exactly one parent-boundary edge of the triangle, violating even endpoint incidence. Thus each sink is a distinct quadrilateral.

If no source, the six parent-side marks give at most six runs, and Cauchy applies. Otherwise every source has two directed paths to the adjacent sinks (one read backwards); if the number of intermediate one-acute arcs is k then that path gives k+1 breakpoint occurrences. Each of the six parent corners makes at most two sources bad; at most 24 bad paths are cut by at most six marks. They contribute at most sqrt(30P)<=sqrt(60r).

At a good sink the trapezoid area is 2Lt-t^2 with inward sides t and long base L, so t<=L, 1/t<=2L/A. A single-acute arc in the direction acute->obtuse, with boundary length x and inward side lengths y,y', has y-y'=u>=0, K=2xy-u^2; in particular x>=A/(2y) and the side lengths decrease along the path. At a good source the two inward sides y1,y2 are nonparallel primitive directions. Convexity bounds their determinant magnitude by the tile area: the signed heights of the second segment's endpoints relative to the first differ by y2, and either a triangle with the farther endpoint or the two triangles on opposite sides have total area >=y1*y2. Thus y1*y2<=B. If the terminal sink heights are t1,t2, then y1<=B/t2 and y2<=B/t1. Weight each path by the other sink height w. Disjoint intervals along the parent boundary imply sum k*w<=24n, sum w<=12n and sum 1/w<=24n/A when B<=2A. Hence weighted Cauchy gives sum sqrt(k+1)<=sqrt(864n^2/A)<=sqrt(288r). Adding the bad paths proves sum sqrt(l)<=25sqrt(r); also t<=2Q+6 and t<=25sqrt(r), where Q is the low-sided tile count.

The filled union T has connected complement. A filled disk of radius C(W+1) contains a full-neighbor square larger than W, so all filled points are within C(W+1) of the outer walk. Its diameter is <=P/2 by the two arcs between extremal vertices. Sampling at spacing rho=min(P,C(W+1)) bounds F by C P(W+1); Euler then gives P>=c r/(W+1). These arguments include trees.

At noninteger horizontal coordinate, each nonvertical run meets the slice exactly once if active; its sign in x distinguishes lower/upper endpoint of a filled vertical interval. At a bridge, positive-x then negative-x occurrences give a tied interval of zero thickness. Pair in consecutive order. A pair active at two slices remains paired between them: distinct run lines and the connecting slice segments bound a quadrilateral, which is filled by Jordan separation since the complement is connected. No exterior run can traverse its open interior. Coincident lines correspond to opposite bridge occurrences, with contiguous overlap. Changes occur only at integral abscissae. Thus each pair has an interval lifetime and lengths incident to any nonvertical run partition its projection exactly.

For any pair choose a distinct noninteger representative abscissa. The connectors are disjoint vertical segments in T, with length zero at bridges. A sufficiently small regular-neighborhood disk of T gives each directed occurrence its own boundary arc, including articulation/repeated visits and both bridge sides. The connectors extend to the corresponding arcs. Contract the disjoint run subarcs joining connector endpoints. All graph vertices lie on the disk boundary, and signs give a bipartition. Each connected simple outerplanar bipartite graph with v>=2 satisfies 4(e-v+1)<=2e-v by Euler and face length, hence e<=(3v-4)/2. The same 3v/2 bound holds for every induced subgraph. Integrating threshold subgraphs of weights sqrt(l_a) proves A7's 3/2 bound because sqrt(L_ab)<=min(sqrt(l_a),sqrt(l_b)). Section 3 strengthens this.

One of the three run directions carries H>=P/3 occurrences. Take it horizontal. The lifetimes of pairs incident to horizontal runs sum to at least H/2. Thus A7's bound gives P/6<=(75/2)sqrt(r Lmax), with Lmax the maximum of those lifetimes. If Lmax<=C(W+1), then r<=C'(W+1)^3. Otherwise a diagonal opposite run would force a filled square of side cLmax, since its gap has slope of absolute value 1. The opposite run is therefore horizontal, and its integral gap is <=C(W+1). Trim two endpoint columns. Interior sites have all neighbors; on the boundary rows the inward three elementary sectors and the straight exterior angle pi account for the entire angle. No additional visit or edge can occur. The mark restriction places the boundary tile on a single parent side. In the zero-gap case both exterior visits are straight; intermediate sites have exactly two opposite neighbors. This proves the claimed complete corridor, with m>=c r/(W+1)^2, h<=C(W+1).

A104's exact parallel inequality, for m' internal column cuts after O(h) trimming, is m'(m'-1) A<=8 n^2(h-1). Since A>=3n^2/r when B<=2A, either the extracted corridor has m=O(h) (already r=O((W+1)^3)), or m^2<=C rh. The extraction then gives r<=C(W+1)^5. If that fails, the extracted corridor is a wedge or bridge. This is a purely exact inference; the density-one wedge consequence additionally uses the arithmetic/bridge-free hypotheses stated in A7.

The abstract sharpness family is valid: k square blocks of side k have k(k+1)^2 sites and 2k^3 filled triangles, joined at successive lower corners by length-two bridges with k-1 intermediate sites. The outer length is 4k^2+4(k-1). A run refinement has 4k runs of length k and 2(k-1) bridge traversals of length 2; marking at most six points increases the root-length sum by at most 6sqrt(k). Coalescing can only decrease that sum, giving the required 25sqrt(r) bound for k>=4. A complete grid rectangle of height and length at least 2 consists of cyclic edges, so cannot cross a bridge. Squares and complete corridors are O(k) in all axial orientations, and W=Theta(k). Thus r=Theta(W^3), and an improvement needs actual geometry or mass, not just the abstract budget.

### Entropy and its scope

A24's reciprocal site set gives common separating directions for matched labels in any two realizations, without common adjacency. The Minkowski-averaged normalized tiles remain disjoint and in H(1). In A104's span/clip coordinates, Q(U)=2xy-c^2-d^2 has Lorentz form (s^2-|v|^2)/2. This parameterization is additive under Minkowski averaging because its supporting spans and clips are linear in the support numbers for the six fixed directions, including collapsed sides. If U_i,V_i are matched normalized shapes, M=(U+V)/2 and W'=U-V, then sum Q(M)<=6, sum Q(W')>=0, Q(M)>=5/r. The polarization P(M,W')=(Q(U)-Q(V))/2 has absolute value <=epsilon=D/X^2 for side lengths in [X,2X), using D<=X^2/r. Decompose W'=P(M,W')M/Q(M)+Z. Orthogonality makes Q(Z)<=0, and sum -Q(Z)<=C r^2 epsilon^2. Since s is bounded, Q(M)>=5/r gives ||Z||^2<=C r[-Q(Z)] by Cauchy in the spatial coordinates. Hence the sum of squared shape differences is <=C r^3 epsilon^2, so every shape coordinate differs by <=C r^(3/2)D/X^2.

For an anchor side n0, a differing slot is witnessed by a nonzero integer determinant a*n-b*n0 of size <=CDr^(3/2). With g=gcd(a,n0) only multiples of g are possible; each possible nonzero determinant gives at most 2g n values in the dyadic interval. Union over the 4r slots proves O_D(r^(5/2)) exceptional side lengths. If all normalized shapes agree, paired tiles are translates. The interpolated translates remain disjoint in H(1), fill it by area, and the total squared-distance integral is constant; its quadratic coefficient is the sum of positive tile area times squared translation, forcing all translations zero. The same normalized partition has a least integral denominator d. Positive defect scales quadratically, giving at most sqrt(D) multiples; primitive perfect gives just d. On primes at most one scale is possible, since two distinct primes imply d=1, impossible for an r>=2 strict-generic partition (no ordinary parent-boundary lattice breakpoint and hence no exterior edge). This proves the per-type count under the stated scope; no claim about all nonprimitive perfect composite-side partitions.

The exterior direction/length list determines the walk, filled faces by winding and remaining bridges explicitly. At exactly t positive runs with budget B0=25sqrt(r), its count is bounded for any lambda>0 by exp(lambda B0)(6 sum_(k>=1) exp(-lambda sqrt(k)))^t. Monotonicity and integrating on [0,infinity) gives sum<=2/lambda^2. Choosing lambda=2t/B0 gives
    H(r,t)=t log(3e^2 B0^2/t^2)=2t log(25 e sqrt(3r)/t).
The entropy is increasing in t<=B0, and in r. Combining the per-type count and a polylog population cap r<=C log^L(2n), the pairs (r,t) with H<=(1-eta)log(2X) on [X,2X) yield at most O_{D,C,L,eta}(X^(1-eta) polylog(X)) side lengths; dyadic summation gives density zero, also relative to primes. Thus H(r,t)>(1-eta)log n and H(r,min(2Q+6,B0))>(1-eta)log n on the complementary density-one sets for the stated scope. For r=O(log^2 n), t,Q=Omega(log n) by z log(1/z)->0; the budget then forces a positive proportion of bounded-length runs. For r<=log^(2+eps) n and fixed eps>0, substituting t=c log n/log log n gives H<=(eps*c+o(1))log n; therefore Q>=((1-eta)/(2eps)-o(1)) log n/log log n. The coarser lower bound r>=c log^2 n follows from the same weighted list count with fixed lambda=4 and summing t. The all-integer polylog cap follows from A97 geometry + A104's growing-order corridor theorem at P0<=C max(log(2n),(W+1)^2) + A104's polylog square theorem + their inherited hypotheses. This is conditional; the entropy counting itself requires none of the analytic comparison steps beyond whatever cap is used.

## 3. New stronger geometric lemma: the visibility graph is a forest

Retain the actual straight run geometry before contraction. The regular-neighborhood construction can be made so that at every interior vertex of a straight exterior visit the boundary offset follows the straight run between all chosen connector endpoints on that run. Indeed the exterior sector is a half-plane locally, with no graph edge protruding there. The small offset on that side is straight, even when the original run changes from a bridge occurrence to a nonbridge occurrence. At nonstraight visits use short rounded or polygonal joins inside the vertex disks. Choose the thickness small enough that the finitely many distinct interior representative slices meet only the intended offset sides; use straight vertical connectors including the bridge-strip crossing. The result is a simple disk boundary tracing the oriented outer walk and separating all repeated visits. Distinct connectors are disjoint and meet the boundary only at their endpoints.

Suppose the simple visibility graph contains a cycle. Every cycle vertex is a nonvertical run; each cycle edge has its own vertical connector at a distinct abscissa. Join the two cycle connector endpoints on each run by the intervening straight boundary segment. The resulting alternating polygon is simple, because different run arcs are disjoint and connectors are disjoint in the disk interior. Its bounded interior lies in the disk (the exterior of a disk is connected). Orient the polygon counterclockwise; each segment on a run must follow that run's disk-boundary orientation, because the disk and polygon interiors are on the same side of it. At a lower endpoint the run has positive x direction, and at an upper endpoint it has negative x direction. For a connector traversed upward, the incoming positive-x direction turns strictly left toward vertical up, and vertical up turns strictly left into the outgoing negative-x direction. The reverse, downward connector likewise makes two strictly left turns. The polygon has no reflex corner, hence is convex (or use the total exterior angle 2pi and the sum of the two turns at each connector). But a convex polygon can have at most two distinct vertical sides: the supporting vertical lines are only at its left and right extremities. The simple bipartite cycle has at least four distinct-abscissa vertical connectors. Contradiction. Thus the graph is a forest.

Root each component and charge each edge ab to its child run. Since L_ab<=l_child and each child is charged only once, sum sqrt(L_ab)<=sum sqrt(l_a). The exact projection partition also follows immediately from the slice pairing. The constant 1 is asymptotically best for arbitrary forest lifetime data: one long run of length k incident to k length-one runs yields k/(k+sqrt(k))->1; this is a statement about the abstract bound, not a sharp realizability claim for strict generic bounded-defect tilings.

As a result, P/6 <=25 sqrt(r Lmax), hence Lmax>=P^2/(22500 r). This constant improvement does not by itself change the exponent or overcome the square-block example.

## 4. Odd wedge reflection and exact cap mass cancellation

Write h=2a+1, T=h-1=2a. By the axial symmetry used by A104, take the bottom parent side y=-n and top side x+y=n. The isometry S(x,y)=(x,-x-y) preserves H(n) and interchanges these two sides. In the reciprocal representation cell (i,j) maximizes i*x+j*y-g(i,j). Under S, add the same slope gauge to all cells so the new labels are
    R(i,j)=(i-j+a,2a-j),    g~(R(i,j))=g(i,j).
Indeed R(i,j) dot S(x,y)=i*x+j*y-a*x-2a*y. R is an involution, integral, and its linear part (di-dj,-dj) permutes the allowed six neighbor steps. Thus the reflected partition contains a second complete corridor on the same rows j=0,...,T after trimming O(h) columns. This is a physical reflection of the actual partition, not a hypothesized symmetric partition.

Let B_i and B~_i be the areas of the caps right of the corresponding bent column cuts between columns i and i+1. In original labels the reflected cap threshold in row j is i+j-a, since R(k,j).first>i iff k>i+j-a. Both cuts lie in the same complete strip between two enclosing original column cuts with indices i-a-O(1),i+a+O(1). More explicitly every reflected-cut edge separates two adjacent sites in this enclosing strip, and the chain runs between the same two marked parent sides. It cannot change which cells outside the enclosing cuts are on its right: those two original cuts bound the union of all their intervening columns and the reflected cut lies in that union (including its parent-side endpoints), with the corresponding right parent boundary arc in its cap. Within the strip, horizontal adjacency or the reflected adjacency description gives exactly the row threshold above. All changed tiles are therefore among the corridor rows. Relative to the original cap, rows j<a add a-j tiles and rows j>a delete j-a tiles. Both numbers sum to a(a+1)/2. As every actual tile area lies in [A,A+D],
    |B_i-B~_i| <= D*a(a+1)/2 <= D h^2.                       (2)
Crucially the common minimum-area term cancels, even when the defect is positive and masses differ.

For h even, say h=2a, a slope gauge shift in first coordinate of a or a-1 yields instead a signed cap count difference of a or -a. No integer gauge produces a zero sum of row offsets, since h(h-1)/2 is not divisible by h. Do not apply (2) to that case.

## 5. Exact discrete system and simultaneous bounds

We use A104's exact strip identities (corridor-rigidity-agent104.md, bf692f05615d9086ec1135ff37146db19af064ab, sections 2-3). For either chart write
    u(i,j)=g(i+1,j)-g(i,j), X(i,j)=u(i,j)-u(i-1,j)>0,
    q_j(i)=n+g(i,j)-g(i,j-1), c_j(i)=q_j(i)-q_j(i+1)>0 (1<=j<h),
    q_0=c_0=c_h=0, z(i)=2n-u(i,T) in [n,2n],
    q_h(i)=(z(i)+z(i-1))/2, Y_j(i)=q_(j+1)(i)-q_j(i)>0.
Internal q_j, u, X, c_j, z are integers; q_h and the top effective Y can be half-integral. The raw top height is Y_T+X(i,T)/2. The full side inequalities give c_j<=X in the appropriate preceding cell, and raw clips <=min(X,Y_raw). The clipped rectangle formula and cancellation of the top raw clip yield, for j=0,...,T,
    K(i,j)=2 X(i,j) Y_j(i)-c_(j+1)(i)^2-c_j(i-1)^2=A+d(i,j),
    Delta_i^2 q_j=X(i,j)-X(i,j-1) (1<=j<h),
    B_i+n^2=z(i)^2-2 sum_j c_j(i)q_j(i)+sum_j c_j(i)^2,
    B_(i-1)-B_i=sum_j K(i,j).                                  (3)
The last cap identity follows from the chain's diagonal drops c_j in x at heights q_j(i+1)-n to q_j(i)-n, subtracted from the straight cap at x=u(i,T). It also equals z(i)^2+sum_(1<=j<h)(q_j(i+1)^2-q_j(i)^2). All 0<=d<=D, and 5n^2/r<=A<=6n^2/r for n large under r<=sqrt(n).

The argument below gives uniform constants C_D,c. All bounds hold for both charts, use the same common interval, and use only (3), the raw geometric clip bounds and (2).

Choose the common width m'>=m/2 after the reflection and fixed margins; (1) ensures m>>h. Each X has positive telescoping row sum <=2n. In the middle half choose one simultaneous seed column at which every X in both charts <=T0=64hn/m'. The number of excluded columns is <=4hn/T0=m'/16. At that column each raw height >=y0=A/(2T0). We have
    T0<=C p^2 n/r, y0>=c n/p^2, T0^2/A<=C p^4/r.
Propagate forward on L0=floor(min(m'/8,y0/(32T0)))>=c r/p^4 columns. If previous X<=4T0, all relevant c_j<=4T0 and changes of raw heights are <=8T0. For the next cell one clip (from previous column) <=4T0; its other clip squared <=X*Y_raw. Hence K>=X Y_raw-16T0^2. The total raw height loss is <=y0/4, so
    X <= (A+D+16T0^2)/(3y0/4)<4T0.
This gives simultaneous induction, with raw and effective heights >=c n/p^2. The top effective subtraction X/2 is negligible relative to y0 because T0^2/A is small. Subtract the raw area equations in consecutive columns: the d difference costs O(D/y0), the reciprocal-height difference times A costs O(T0^2/y0), and both clip-square corrections likewise. Consequently
    |X(i+1,j)-X(i,j)|, |Delta_i^2 q_h(i)| <= C_D p^6 n/r^2.       (4)
Here D/y0 is absorbed since r<=sqrt(n).

Define F_j=(d(i,j)+c_(j+1)(i)^2+c_j(i-1)^2)/(2Y_j) and a_j=A/(2Y_jY_(j-1)). Then the internal equation is
    Delta_i^2 q_j+a_j Delta_j^2 q_j=F_j-F_(j-1),   a_j>=c/r.      (5)
For v_j=q_j-(j/h)q_h, the transverse endpoints vanish. The absolute forcing divided by a_j is <=C_D p^6 n/r: the F terms after division are at most C(D+T0^2)(Y_j+Y_(j-1))/A, and (4) costs at most C r p^6 n/r^2. Let b_j=j(h-j)/2, phi_j=1+2b_j/h^2. On [l,u], with longitudinal boundary bound Cn, use the barrier
    S0*b_j+Cn*phi_j*(exp(-lambda(i-l))+exp(-lambda(u-i))),
    S0=max |forcing|/a_j, lambda=sqrt(a_min)/(4h).
Delta_j^2 b=-1, Delta_j^2 phi=-2/h^2 and exp(lambda)+exp(-lambda)-2<=2lambda^2 for lambda<=1. Thus the positive-neighbor-weight maximum principle gives |v| bounded by this expression. The central half of the propagation block has length >=c r/p^4 and the end exponent there is >=c sqrt(r)/p^5. By (1) it is at least C log(2n), for C_D chosen sufficiently large. Hence |v_j|<=C_D p^8 n/r.

Use s_i=sqrt(B_i+n^2) for the original chart. The cap formula in (3), z>=n, s_i>=n, c_j<=4T0, q_j<=2n, gives |z-s_i|<=C p^3 n/r. The reflected cap differs by <=D h^2, so |z~-s_i|<=C_D p^3 n/r as well. Adjacent s_i differ by <=h(A+D)/(2n)<=C_D p n/r. Therefore on a common central block of length >=c r/p^4,
    q_j=(j/h)s_i+O_D(p^8 n/r),  Y_j=s_i/h+O_D(p^8 n/r),
    c_j<=C p^2 n/r,   n<=s_i<=sqrt(7)n,                           (6)
with the same estimates for the reflected chart. In particular all Y_j,Y~_j are comparable to n/h, and their relative errors from s_i/h are O_D(p^9/r). This simultaneous bound uses no smooth real or complex reference.

## 6. Actual-to-actual comparison and exact integer closure

On a current interval I in the central block put e_j=q_j-q~_j for internal rows, E=max|e_j|, M=max |e_j(i+1)-e_j(i)|, with M<=2E. Fixed longitudinal margins are used wherever shifts occur. Let E_h bound |e_h| and e_0=0.

Subtract the cap identities (3), use (2) and divide by z+z~>=2n. Each product c q differs by at most 2n*M+C p^2 n E/r; the clip squares differ by at most C p^2 n M/r. Thus, away from a fixed margin,
    |z-z~|, E_h <= C_D(p M+p^3 E/r+p^2 D/n).                   (7)
Subtract the mass equations in reciprocal form:
    Delta_i^2 e_j+a'_j(e_(j+1)-e_j)+a'_(j-1)(e_(j-1)-e_j)
       = (F_j-F~_j)-(F_(j-1)-F~_(j-1)),
    a'_j=A/(2Y_j Y~_j)>0,   a'_j/a0=1+O_D(p^9/r),
    a0=A h^2/(2 s_i^2) comparable to h^2/r.                    (8)
This follows by the exact difference of reciprocals, including the half-integral endpoint Y. From (6),
    |F_j-F~_j| <= C_D(p D/n+p^3 M/r+p^6(E+E_h)/r^2).           (9)
The first term includes both d values, the second is the difference of clip squares divided by Y comparable to n/h, the third multiplies a clip square <=C p^4 n^2/r^2 by a reciprocal difference <=C p^2(E+E_h)/n^2. The small D terms can be absorbed in the indicated bounds.

Use M<=2E in (7)-(9). Since p^6/r and p^9/r are small, and a'_j<=C p^2/r, we obtain
    |Delta_i^2 e_j| <= C_D(p^3 E/r+p D/n).                     (10)
Indeed (7) gives E_h<=C_D(pE+p^2D/n), so the coefficient term costs <=C_D p^3 E/r+O_D(p^4D/(rn)), absorbed by the second term. Average a first difference over k=floor(sqrt(r)) consecutive first differences; the mean has absolute value <=2E/k and their variation is <=k times (10). After trimming k+O(1) from each end,
    M' <= C_D(p^3 E/sqrt(r)+p sqrt(r)D/n).
Using (7) on this trimmed interval gives
    E_h' <= C_D(p^4 E/sqrt(r)+p^2 sqrt(r)D/n).
And (9) gives
    r max |F_j-F~_j| <= C_D(p^6 E/sqrt(r)+p^4 rD/n).           (11)
For the last bound, insert E_h' and use r>=C_D p^12, so p^6(E+E_h')/r is absorbed. The same bound with a factor 2 covers the forcing in (8).

The discrete barrier now applies in the divergence form (8). The two one-step transverse differences of b sum to -1 and each has size O(h); for phi the sum is -2/h^2 and each size O(1/h). Since (a'_j/a0-1)h=O_D(p^10/r) is small, their transverse operators are <=-a0/2 and <=-a0/h^2, respectively. Take constant boundary barrier E_h', source barrier (2 sup|forcing|/min a0)*b, and longitudinal amplitude E*phi times the sum of exponentials with lambda=sqrt(min a0)/(4h)>=c/sqrt(r). All neighbor weights are positive. The source contribution is <=C r sup|forcing|. Unlike comparison to an approximate reference with a global amplitude Cn, the actual-to-actual error has longitudinal bound E, so an additional C sqrt(r) trim makes the exponential contribution <=E/8. Combining (11) gives the contraction
    E_new <= (1/8+C_D p^6/sqrt(r))*E+C_D p^4 rD/n
           <= E/2+C_D p^4 rD/n.                               (12)
Every iteration loses O_D(sqrt(r)) columns, including the first-difference averaging, fixed margins and final barrier trim; these are actual integer columns. Iterate J=ceil(10 log(2n)) times. The loss O_D(sqrt(r) log(2n)) is less than half the starting c r/p^4 length under (1), and the retained interval still has arbitrarily many columns. Starting E<=2n, we get
    E_final <= 2n*2^(-J)+2 C_D p^4 rD/n < 1
for n sufficiently large: p^4<=C r^(1/4) from (1), and r<=sqrt(n), so p^4 r/n<=C n^(-3/8). This proves that every internal e_j is exactly zero on the retained interval, by integrality. On an additional one-column margin (7) now gives |z-z~|<=C_D p^2D/n<1, so z=z~ exactly as well.

We recover every u(i,j) from the top u(i,T)=2n-z(i) and the c_j=u(i,j-1)-u(i,j); these agree in both charts. Vertical g differences are q_j-n and also agree. Therefore g-g~ is constant on the connected retained chart. All true local cell half-planes and the two marked parent-side half-planes agree; a complete interior column has exactly the stated neighbors and no extra active side, so its physical cells agree between charts. In particular original site (i,0) has the same polygon as reflected site (i,0), which is the S-reflection of original site R(i,0)=(i+a,2a). These are distinct original cells because a>=1, contradicting pairwise Euclidean noncongruence. This closes Theorem B. No assumption of exact equal-area symmetric real solutions is made.

## 7. Consequence for the remaining window

Theorem B replaces the heavy growing-order wedge comparison on the odd-height lane. If the long corridor extracted by weighted visibility has odd h>=3, nonparallel parent sides, r<=sqrt(n), then p<=C(W+1)^2 and
    r < C_D (W+1)^32 (log(2n))^2
for large n. This is an actual-mass, all-integer consequence, independent of the analytic square theorem. When W is bounded it gives the squared-log ceiling in this lane. If W is unbounded, or the extracted wedge has even height, or no long corridor exceeds the geometric cubic threshold, this does not exclude the remaining polylog window. The separate conditional A104 square and growing-order theorems remain relevant. No change to the original-problem verdict.

## 8. Reproducibility and exact dependency scope

- Review target A7: b5200406c88604d840d787c7fa67346e76c9c3a3; A97 geometry: 86b77d92c94e0475f4a7c27ea0fe7353843881f6.
- A24 reciprocal representation: boundary-run-reciprocal-agent24.md (edc4a0aafedee9a4cf8f4c0d08c5e706c75e8298). Exact A104 strip identities: bf692f05615d9086ec1135ff37146db19af064ab. A104 compatible-type count: 3c44d2ac7a62d6b6f25ae82c08b25b5367a65454. A104 growing-order and square dependencies: d24c0f932dfbd168be5e7f37e4d6af4c4b13f3b8 and 0ff65a70a2081c7024105a4af9010b0d06c48a60 (conditional global inference only).
- Exact Python finite diagnostic: ../sims/check_visibility_reflection58.py, with exhaustive 3x3 triangular-grid edge subsets, connected random stress graphs, all three slice directions for stress cases, marked and unmarked runs, bridge ties/mixed runs, and independently clipped rational envelope polygons and wedge caps. Local full run: 29,693 valid graphs, 68,266 marked-run checks, 284,939 visibility edges, 23,528 mixed-run cases, 179,440 zero-slice pairs; 104 cap checks and 24 reflected polygons. Synthetic envelopes need not be near-equal-area; these are tests of the exact geometric identities and not examples satisfying all hypotheses of Theorem B.
- Lean 4.36.0-rc2: ../sims/HexVisibilityReflection58.lean, 13 printed axiom audits (only propext, Classical.choice, Quot.sound or subsets). Reflection map, equal-count mass bound, cap algebra, scaled row-mass difference, barrier identities and integer closure kernel-checked. Jordan separation, strip geometry, asymptotic estimates and comparison proof are in prose, not claimed end-to-end formalized.
- Push CI: https://github.com/FlareZ123/sniper/actions/runs/49498046193 at fd150deeec285eae610133a154c2ffa3864d8f64 (queued at initial listing; no success presumed).

The new forest and actual-mass theorems need independent review. This is not a full resolution of Q10.2.
