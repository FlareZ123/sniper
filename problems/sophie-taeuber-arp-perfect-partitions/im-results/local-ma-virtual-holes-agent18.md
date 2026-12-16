# Local Monge–Ampère stability, virtual holes, and a two-thirds bound for all unit-balanced maps

Agent 18, 2026-12-12, issue #4539. Author-level partial theorem, conditional on earlier analytic/polynomial obstruction inputs. This is a material extension of the square-root bound in [weak reciprocal projection](weak-reciprocal-projection-agent18.md) (exact blob c1c054f31ddb38a63b2f5787d9a8458cb7f63e84). The unrestricted Q10.2 remains open.

## Statements

Fix D0. In the unit-balanced class (primitive normal increments sum to zero at every interior vertex; arbitrary balanced four-way and six-way vertices and all boundary types allowed), for every epsilon>0 and all sufficiently large n,

    r < n^(2/3+epsilon).                                      (T1)

This improves the previous 4/5+o(1) bound in this whole class, without assuming sparse six-way junctions. We retain the earlier stronger square-root upper exponent when the six-way count is subpolynomial.

The two new mechanisms are:

* In any full reciprocal region with the six-way missing centers inserted as virtual zero cells, a polynomially elongated macroscopic rectangle is impossible. A unit-balanced map with r>=n^(1/2+epsilon) contains a virtual square of side r^(1/2-o(1)), and every actual cell in its central half has all axial spans at most sqrt(A)n^o(1).
* **Local analytic obstruction:** a hole-free weak full-grid square of side W>=n^sigma for fixed sigma>0, all physical tile spans <=sqrt(A)n^o(1), is impossible at bounded D. The proof uses a local Dirichlet comparison rather than the global transport scale of A44. In particular W need not be almost the square root of the total piece count.

The hypotheses about W and subpolynomial span bound are essential to this version. We do not exclude every dense perforated square: T1 exploits the arithmetic fact that when r>n^(2/3+epsilon), the density of pentagons, and hence of missing centers, is polynomially small.

Inputs: [A24 boundary/reciprocal](boundary-run-reciprocal-agent24.md) edc4a0aafedee9a4cf8f4c0d08c5e706c75e8298, [A42 compatibility](compatible-reciprocal-rigidity-agent42.md) ea0171c28598c191cc7eb0e4d778dd59a0158ae4, [A44 transport](transport-patch-obstruction-agent44.md) 84c9adb15524965b334254f54aedd9831ee7843d (mixed-area stability and fixed-order elliptic bootstrap), [A91 anisotropic block](anisotropic-block-obstruction-agent91.md) 02a30f50fcf5e8e273c472d84f77c6061df381f5, [A53 polynomial](reciprocal-polynomial-rigidity-agent53.md) d2cab19b346d1f5b294e5f34df0850f77f91d4ca and [A44 all-degree poles](weighted-height-poles-agent44.md) 3ab2a90fae220fecd763135bba02233ba3f58d8e. Standard continuum inputs are the planar Aleksandrov Dirichlet problem, comparison principle and positive-constant-density interior regularity; see the references in A44 section 2. Below we provide the quantitative comparison and polynomial constants explicitly. The earlier author-level analytic dependencies are not here independently certified end to end.

## 1. Fill every six-way missing center

The earlier A18 weak reciprocal theorem gives the unit-edge embedding and the integer height g on actual sites, with triangles, rhombi and regular unit hexagons as bounded dual faces. For each hexagonal face insert its center as a virtual lattice site. The six actual ring sites have affine heights on this face because their primal cells meet at one common vertex z0. Assign the center the height of that same affine function p dot z0-c. It is integral since z0 and all actual heights are integral. The inserted site has the singleton z0 as its unbounded-envelope subgradient; its mass is zero. Triangulate each rhombus by its primitive short diagonal and each hexagon from its center. The whole filled region is now a lattice triangulation, with every lattice point present. Distinct virtual centers cannot be unit neighbors, since the center of one would otherwise be an actual ring vertex of the other.

In a full virtual rectangle, with fixed stencil margin from the exterior walk, at every actual site the six support values are still tight. A missing rhombus diagonal is tight at a four-way vertex, and a direction toward a virtual center is tight at the original six-way vertex. All positive facets are original primitive neighbor constraints; no parent facet occurs in the interior. Thus the usual stencils

    X = g(i+1,j)+g(i-1,j)-2g(i,j)
    Y = g(i,j+1)+g(i,j-1)-2g(i,j)
    C = g(i+1,j)+g(i,j+1)-g(i+1,j+1)-g(i,j)
    E = g(i-1,j)+g(i,j-1)-g(i-1,j-1)-g(i,j)

satisfy X,Y>0, 0<=C,E<=min(X,Y), and K=2XY-C^2-E^2 in [A,B] at every actual site. At a virtual site all four are zero, by affineness on the seven points, so K=0. The same shared-side and row-mean identities hold across every pair of sites, even when one is virtual:

    Y(i+1,j)-E(i+1,j)=Y(i,j)-C(i,j),
    X(i,j+1)-X(i,j)=C(i-1,j)-C(i,j).

The inequality X(Y-Z)<=K (Z=C or E) continues to hold at every site. Every row of length N has at least (N-1)/2 actual sites, since adjacent virtual centers are impossible.

Finally row X and column Y sums telescope to differences of primal support coordinates, even across a virtual site: every adjacent pair has a common supporting primal point in the parent, including short rhombus diagonals and virtual edges. Therefore every such contiguous sum is at most 2n.

The earlier weak reciprocal boundary count is independent of the number of six-way vertices:

    P<=n^(2/3+o(1)) r^(-1/3), r<=n^(4/5+o(1)), A~6n^2/r.   (1.1)

In particular r=o(n), A>=r eventually, and every positive actual span is >= A/(4n) >= c n/r -> infinity. We work along sequences with fixed D0 and n→infinity.

## 2. Anisotropic propagation cannot cross a virtual hole

Take an actual seed x0=X, y0=Y, R=y0/x0→infinity. As in A91, A~2x0 y0, B<=3x0 y0 eventually. We first prove the row lemma even when virtual holes were allowed a priori. Suppose a row contains an actual seed with X<=8x0. Its Y>=y0/16. Induct along at most cR horizontal steps from it (c>0 an absolute sufficiently small constant). If Y>=y0/32, X<=256x0, the shared length in either horizontal direction is >=Y-X>=y0/64 for large R. The neighbor therefore cannot be virtual (its shared-length stencil would be zero). Its X<=192x0 by X(Y-Z)<=B, and its Y differs by at most 256x0 because the two corresponding clips are bounded by 256x0. Taking c small enough prevents Y from dropping below y0/32 throughout the row. This proves positivity and the bounds on the whole row. The same subtraction as A91 (2.4) gives X oscillation O(x0(D/A+L/R+1/R)) over a row interval of length O(L)<=cR.

Now use a centered horizontal interval I of length comparable to L, with a one-site extension. Row zero has mean x0+O(x0(D/A+L/R+1/R)). If L=o(R), this is x0(1+o(1)); even for L<=cR it is <=5x0/4 by reducing c. The next row mean differs by at most 512x0/|I|, by the exact row telescope; no positivity assumption about the next row is needed. If its mean is <=2x0, the density bound gives an **actual** site with X<=6x0 for |I|>=3, and hence the row lemma applies. Iterate either upward or downward: for downward rows one may use the analogous identity with E instead of C, obtained by central reflection, so the two boundary clips of the already treated row control the drift. Over H<=c' L rows with c' sufficiently small, the total drift is at most x0/4. Thus the full rectangle is hole-free and X<=256x0, Y>=y0/32. If L=o(R), H=o(L), its mean drift and horizontal oscillation instead give the full uniform normalized convergence to (1,1,0,0) of the four stencils with scales x0,y0,sqrt(x0y0),sqrt(x0y0).

Consequently the adjustable anisotropic obstruction of A18 weak projection section 5 applies whenever a **full virtual** rectangle contains |i-i0|<=4R^(1/2+beta), 0<=j-j0<=4R^beta, with fixed 0<beta<1/2, R→infinity, x0<=R^M for fixed M and x0→infinity. Set L=R^(1/2+beta), H=R^beta in the preceding lemma. It proves the region has no holes and the required near-constant normalized shape. Apply the previous local nonlinear projection and anisotropic bootstrap to the resulting actual weak full-grid rectangle, with no global equal-area template. This is a genuine extension, since a rectangle initially may contain arbitrarily many virtual sites.

## 3. A high-count virtual region must be almost area-scale, with subpolynomial cell spans

Suppose r>=n^(1/2+epsilon) along a sequence, epsilon>0 fixed. By (1.1), P=o(r). Euler and face-edge incidence give total coordinate area of the filled region

    V_all = F3/2+F4+3F6 = r-P/2-1+F6 >= (1-o(1))r.

Draw only the supporting lines of the outer walk's O(Q+1)=n^o(1) straight runs, not the hexagonal face sides. As in A18 nonconvex proof, the filled region is a union of bounded arrangement cells, each a convex intersection of strips in x,y,x-y; their total number is n^o(1). Bridge edges do not affect winding or area. Choose one cell of area V>=r n^(-o(1)). Its axial widths are bounded by P, so its minimum width w>=V/P>=n^(4epsilon/3-o(1)). Let a be the largest axial width.

We claim a/w=n^o(1). Otherwise pass to a subsequence a/w>=n^rho for fixed rho>0. Rotate/reflect so y is the minimum-width axis and x has the largest span. The tight strip geometry of A18 nonconvex section 4 gives a full virtual rectangle of dimensions comparable to a,w: the common horizontal interval [lx+w,ux-w] works for every y in [ly,uy]. Remove fixed stencil margins. Its area aw>=V>=r n^(-o(1)). In its central part the row and column telescopes give means X<=C n/a, Y<=C n/w. The actual density is at least 1/3; use Markov with multiplier twelve on each coordinate to choose one actual site with x0<=C' n/a and y0<=C' n/w. Then 2x0y0>=A gives the complementary bounds x0>=c n w/r, y0>=c n a/r. In particular

    c a^2/r <= R=y0/x0 <= C r/w^2.

Since a/w>=n^rho and aw>=r n^(-o(1)), R>=n^(rho-o(1)), and R<=2n since x0>=1. Thus x0<=2n<=R^M for fixed M and x0->infinity by (1.1). Choose beta<min(1/4,epsilon/2). Reducing beta further if needed, R^beta=o(w), and

    R^(1/2+beta)/a <= n^o(1) C r^(-1/2+beta) w^(-2beta)=o(1).

The extended anisotropic rectangle fits around the seed, a contradiction. This proves a/w=n^o(1). Since V<=aw, w>=r^(1/2-o(1)), and the strip-cell square lemma gives a full virtual square of side W>=r^(1/2-o(1)), after fixed margins. Its area is O(r) because the total filled area is r-P/2-1+F6=O(r) (each hexagonal face uses six actual corner incidences, each tile has at most three acute corners). 

Next prove that every actual site in the central half of this virtual square has all three axial spans comparable to S=sqrt(A) up to subpolynomial factors. If this fails, take a subsequence and site with two spans in ratio R>=n^rho for some rho>0. Use a lattice symmetry to make them X=x0,Y=y0 in the indicated order. A centered virtual square of side cW in these coordinates fits inside the original one, since the finite coordinate changes have bounded norm and the site is in its central half.

Put L=floor(min(c1 R,c2 W)) for sufficiently small absolute c1,c2 and H=floor(c3 L) with c3 small. The row propagation just proved gives an actual rectangle of horizontal length comparable to L and at least H vertical rows on which Y>=y0/32. Column summation yields L y0<=C n. Since 2x0y0>=A, y0>=sqrt(AR/2), so

    L sqrt(R)<=C sqrt(r).                                   (3.1)

If L is comparable to W, (3.1) implies R<=r^o(1), contrary to R>=n^rho. Otherwise L is comparable to R, and R<=C r^(1/3). With any fixed beta in (0,1/4), the adjustable anisotropic margins R^(1/2+beta), R^beta are then o(W). Also x0<=2n<=R^M and x0->infinity. The extended anisotropic obstruction is again a contradiction. Thus all three span ratios are n^o(1), uniformly over central actual sites.

In the primal coordinates the tile is a tight strip intersection (directions x,y,x+y). The strip-square lemma, after reflecting the second coordinate, shows that a tile with minimum width m contains a square of side at least m/3 in continuous axial coordinates. Thus K>=c m^2. The largest width is at most m n^o(1), giving the upper bound S n^o(1); and K<=2XY gives the complementary lower bound S n^(-o(1)). This completes the claimed span control. No global bound on the aspect of all tiles was assumed.

## 4. A quantitative local Dirichlet comparison

We supply a local replacement for the global transport argument. It is useful independently of six-way holes.

**Lemma.** Let B be the Euclidean coordinate unit disk. Let G be convex and L-Lipschitz on a neighborhood of its closure, L>=1. Suppose the Aleksandrov Monge–Ampère measure of G in B is atomic on h Z^2 (a translate is equally good), with masses f h^2(1+e_p) at every lattice point in B, |e_p|<=eta<1/2, where f>0 is a fixed constant. Let u be the continuous convex solution of det D^2u=f in B, u=G on its boundary. Then

    ||G-u||_(L infinity(B)) <= C_f L^C (h+eta)^(1/11).       (4.1)

All constants depend polynomially on L; C_f depends on the fixed density. Classical existence and comparison for the convex Dirichlet problem on the disk apply.

Proof. By subtracting a constant, assume G has bounded oscillation O(L). The convex lower barrier G+c(|x|^2-1), with 4c^2>=f, lies below u by comparison: for any convex v, MA(v+c|x|^2)>=MA(v)+4c^2 dx. The latter follows by smoothing locally, expanding the 2D determinant of D^2v+2cI, and weak continuity. For an upper bound, take the chord through x perpendicular to its radius; its endpoints on the unit circle lie within sqrt(2 dist(x,boundary)) of x. Convexity and the boundary data give u(x)<=G(x)+C L sqrt(dist). These barriers show

    |u-G|(x)<=C_f L sqrt(dist(x,boundary)),   osc(u)<=C_f L.   (4.2)

Let delta=max |G-u|>0 and choose a point attaining it. Write phi=|x|^2-1, and set a=G+delta phi/8,b=u if G-u attains delta; otherwise a=u+delta phi/8,b=G. Then w=a-b has a value >=7delta/8 and vanishes on the boundary. For t in [delta/4,delta/2] define E_t={w>t}. All these sets (and the sets at thresholds >=delta/8) are at distance >=d0=c_f(delta/L)^2 from the boundary by (4.2). On the inset at distance d0/2, the two convex functions have Lipschitz bound M<=C_f L/d0<=C_f L^3/delta^2, by their bounded oscillation. The point of high value lies at distance >=d0 and a ball of radius c delta/M around it lies in every E_t; reduce c so it also fits in the inset (delta<=C_f L). Thus

    |E_t|>=c_f delta^6/L^6.                                 (4.3)

The convex comparison inequality on E_t is MA(a)(E_t)<=MA(b)(E_t): a>b+t inside and equality on its boundary. One can see it directly by taking a supporting plane to a at a point in E_t; subtract the plane from b+t and minimize on the compact closure of E_t. The value is negative somewhere and nonnegative on the boundary, so its minimum is interior and the slope is a subgradient of b. Hence the inclusion of subgradient images. The added strictly convex parabola gives MA(a)>=MA(original higher function)+(delta^2/16)dx. Therefore, whichever sign attained delta,

    |MA(G)(E_t)-f|E_t||>=c_f delta^2 |E_t|
                           >=c_f delta^8/L^6.                (4.4)

We may assume h<=d0/100 and C M h<=delta/16. If either fails then delta<=C_f L sqrt(h) or delta<=C_f L h^(1/3), which is already stronger than (4.1). Center an h-square at each lattice atom. By the Lipschitz bound and interior margin, their union over p in E_t contains E_(t+C M h) and is contained in E_(t-C M h), up to null sets. Their volumes are h^2 per atom; all squares in question lie within B. Hence

    |MA(G)(E_t)-f|E_t|| <= C_f [ |E_(t-CMh)|-|E_(t+CMh)|+eta ].

Integrate this over t in [delta/4,delta/2]. The average of the difference of the two decreasing volumes is at most C M h/delta: shift the integration intervals and bound by the endpoint strips of total length O(Mh) times |B|. Comparing with (4.4) gives

    delta^8/L^6 <= C_f (L^3 h/delta^3 + eta),
    delta^11 <= C_f L^9(h+eta),

using delta<=C_f L. This proves (4.1). No regularity of G or of the boundaries of E_t was used, and the level-set averaging avoids a perimeter assumption.

## 5. Polynomially sized smooth subpatch of the local solution

We need the constants in a local smooth comparison to grow at most polynomially in L. In the disk of radius 1/2, u has Lipschitz bound C L from its bounded oscillation. On its boundary take the convex roof v of the data u. Then v>=u, equals u on the circle, and MA(v)=0 inside; this last fact follows from representing an interior point by at least two boundary contact points in the convex roof, as in A44 section 3. On the half-radius disk use a fixed smooth nonnegative cutoff chi supported away from the boundary and equal to one on a smaller disk. The planar identity

    integral chi (det D^2u-det D^2v_j)
     = (1/2) integral (u-v_j) cof(D^2(u+v_j)):D^2chi

for mollified v_j, and the O(L) trace integral on the cutoff support, imply sup(v-u)>=c/L. Thus choose a supporting affine plane ell of v at a point in the half-radius disk, and d0>=c/L with u-ell<=-d0 at that point. The section w=u-ell+d0/2<0 is compactly contained in the radius-1/2 disk and contains a ball of radius b>=c/L^2 on which w<=-d0/4. Its gradient and height are bounded by C L. Planar positive-constant-density Aleksandrov interior regularity gives smooth strict convexity in the disk.

For completeness a polynomial Pogorelov bound on this section follows directly from the usual maximum principle computation. Put M=1+sup|grad w| and alpha=1/(2M^2). Maximize (-w)^2 w_(xi xi) exp(alpha |grad w|^2/2) over the compact section and unit directions xi. It vanishes on its boundary, hence a positive maximum is interior, with direction e1 the largest Hessian eigenvector. Diagonalize D^2w with eigenvalues lambda_i>0 at that point. For the linearized operator L0=w^{ij} partial_ij, differentiating log det gives L0 w_k=0, L0 w=2, and

    L0 log w_11 >= sum_(i>1) w_11i^2/(lambda_1^2 lambda_i).

This follows by expanding the second derivative of log det, with the i=j=1 term canceling the corresponding logarithmic square and one of the two cross terms remaining. The critical-point relation is w_11i/lambda_1=-2w_i/w-alpha w_i lambda_i. Using (a+b)^2>=a^2/2-b^2 for i>1 cancels the negative gradient terms of 2log(-w), except the i=1 term; the contribution L0(alpha |grad w|^2/2)=alpha sum lambda_i absorbs alpha^2 sum_(i>1)w_i^2 lambda_i. Thus

    0 >= -4/|w|-2 M^2/(lambda_1 |w|^2)+alpha lambda_1.

Multiplication by lambda_1 |w|^2 bounds |w| lambda_1<=C M^2 by a quadratic inequality. At the maximum (-w)^2 lambda_1<=C ||w||_infinity M^2, and the exponential factor is bounded by an absolute constant. This proves the claimed polynomial Pogorelov bound everywhere in the section. In particular on the ball of radius b, D^2u<=C L^C I. The determinant f gives the reciprocal polynomial lower bound.

The partial Legendre transform in the first coordinate, as in A44 section 3, satisfies v_L,yy+f v_L,pp=0. On a smaller ball with Hessian lower m and upper M', its image under (x,y)→(u_x,y) contains rectangles of radius at least c b m/(1+M'); all these quantities are bounded below by inverse powers of L. Harmonic interior derivative estimates through third order on these rectangles, and the exact recovery formulas for D^2u, give bounds polynomial in L for |D^3u| on a still smaller fixed-coordinate square K. We have proved that K has side and smooth-neighborhood margin >=L^(-C)/C and

    c L^(-C) I <= D^2u <= C L^C I, |D^3u|<=C L^C.          (5.1)

This step is local; it does not require the gradient image of the entire disk to be convex.

## 6. Exclude every polynomial-sized hole-free weak square with subpolynomial spans

Suppose a hole-free weak full-grid square of side W>=n^sigma exists in a unit-balanced map, all its actual axial spans <=Lambda S, S=sqrt(A), where Lambda=n^o(1). We can pass to a fixed smaller square if needed to leave margins. Scale the reciprocal square to a fixed disk neighborhood (choose a constant fraction of its side as radius; write h=1/W up to fixed factors). Subtract an affine function and divide heights by S W^2. Let G be the piecewise-linear convex roof over the sites (equivalently the conjugate of the original affine envelope without clipping). At all local interior sites its subgradient is exactly the actual primal tile before scaling: an unbounded-envelope cell extending outside the parent would connect to its interior through a parent-boundary point, impossible for an interior reciprocal site. At any nonvertex of a dual face the subgradient lies in a line or is a point, so the Monge–Ampère measure is supported exactly on the sites. The inserted virtual sites are absent in this square by hypothesis, and rhombus diagonals have zero subgradient area. The scaled atom masses are K_i/(2 A W^2) = (h^2/2)(1+e_i), 0<=e_i<=D/A. 

The normalized G is C Lambda-Lipschitz on the disk and a neighborhood: along coordinate paths of O(W) steps, adjacent site subgradient sets intersect, and their diameters are O(Lambda S). Subtract one reference subgradient at a central site and divide the physical slopes by S W. This bounds all local subgradients, including those on faces, by C Lambda. The disk can be chosen inside a smaller coordinate square to ensure every path stays within the bounded-span region.

Apply (4.1) with f=1/2. Since A>=r eventually and W<=C sqrt(r) in a full grid, eta=D/A=O(h) (D<=D0). Thus ||G-u||<=Lambda^C h^(1/11), where Lambda=h^(-o(1)) since W is polynomial in n. Choose the smooth square K from (5.1). For a site p in K and any q in partial G(p), the support inequality at p+t e, together with the Hessian bound for u and the C^0 error, gives

    |q-grad u(p)|<=C Lambda^C h^(1/22).

Indeed take e in the direction of their difference and optimize 2||G-u||/t + C Lambda^C t; the step fits the smooth margin. Write U_p for this actual scaled subgradient polygon. Define V_p by the constraints (s-p) dot y<=u(s)-u(p) over all local lattice sites s in B. In K, the nearest coordinate constraints bound V_p-grad u(p) in a ball of radius C Lambda^C h. The local Hessian lower bound and global convexity on B imply all constraints farther than C Lambda^C h from p are redundant: for short distances use the local quadratic supporting gap, and for longer distances use the linear continuation of its lower bound along the initial ray. Therefore by Taylor's theorem and (5.1), with H=D^2u(p),

    (1-C Lambda^C h) Z_H ⊂ (V_p-grad u(p))/h ⊂ (1+C Lambda^C h) Z_H,

where Z_H={z:z dot k<=k^T H k/2, k in Z^2}. It is H times the lattice metric Voronoi body, so |Z_H|=det H=f, and its inradius and diameter have polynomial bounds. This is the sampled-reference argument of A44 section 4, now entirely local.

For distinct p,s, U_p+V_p and U_s+V_s have disjoint interiors by common separating normal s-p and added support thresholds. They all lie in an O(Lambda^C h^(1/22))-neighborhood of 2 grad u(K). The latter image has area 4 f|K| and boundary length <=C Lambda^C, by positive Hessian, injectivity on K, and (5.1). A boundary covering by small disks bounds the increase in area of the neighborhood by C Lambda^C h^(1/22). Also sum_p(sqrt(|U_p|)+sqrt(|V_p|))^2 =4 f|K|+O(Lambda^C h), using the area formulas and lattice point count. Thus the sum of nonnegative Minkowski excesses on K is

    sum_p [|U_p+V_p|-(sqrt(|U_p|)+sqrt(|V_p|))^2]
          <= C Lambda^C h^(1/22) <= h^(1/30)

eventually. Declare a site good if its excess is <=h^(2+1/60). At most h^(-2+1/60) sites are bad. There are >=Lambda^(-C) h^(-2+1/120) disjoint integer squares of side W1=floor(h^(-1/240)) in the interior of K, with fixed lattice margins, because K has side >=Lambda^(-C)/C. The number of squares exceeds the bad count, so at least one square and its fixed margins are all good.

On this square use A44 section 5's quantitative Lorentz mixed-area stability for support functions (translation modes removed). In units divided by h, the two polygons have areas f+O(Lambda^C h), diameters bounded polynomially in Lambda, and mixed excess <=h^(1/60). Their support functions therefore differ modulo translation by <=C Lambda^C h^(1/120). The metric Voronoi shapes vary over the square by at most C Lambda^C h W1, by the Lipschitz dependence on H in (5.1) (sandwich the defining right-hand sides). Consequently the physical actual stencil vectors divided by S on the good square satisfy

    |U_i/S|<=Lambda^C,  |(U_i-U_*)/S|<=h^(1/120-o(1)).

Here we have reverted to physical stencil notation; support-function differences control the four spans/clips, which are translation invariant and exact at weak full-grid sites. This proves the near-constant shape block at a polynomial scale without global transport.

Apply A18 local nonlinear projection section 3 to the unscaled stencil on g/S over this good square, with c=1 and the frozen actual normalized shape. The balanced nonnegative frozen neighbor coefficients have two nonparallel strong directions with size >=Lambda^(-C), as proved in A44 section 7 and A18 weak projection section 4. Its Fourier inverse for second stencils has l2 norm <=Lambda^C; the residual is <=C D W1/A. Since A>=r and W<=C sqrt(r), the resulting pointwise perturbation is much smaller than the above shape variation. Thus the contraction gives an exact local real height g* with the same equation and

    ||U(g*)-U(g)||_2 <= C Lambda^C D W1/S.

No positivity of every virtual facet of g* is needed; the fixed-order perturbative elliptic estimate needs the balanced frozen symbol and small coefficient variation only. A44 section 7's bootstrap, on nested inner squares at mesh 1/W1, gives for every fixed m>=3

    ||Delta^m g||_(l2,inner) <= C_m Lambda^(C_m)
                       [S W1^(3-m)+D W1/S].                 (6.1)

The first term comes from scaling the exact-height high derivatives back, the second from applying m-2 differences to a pure-span error. This also repeats the already established A18 weak-grid argument with W1 in place of its earlier transport scale.

But the A53 polynomial area gate, A44 all-degree pole theorem and quartic width bound imply that every integer sub-square of side w0=ceil(C_m(1+D0+Lambda^C)) in this inner region has a nonzero m-th mixed difference. Otherwise Newton interpolation gives polynomial degree <=m-1; the area product gate forces constant positive area, degrees <=3, odd, and >=6 are excluded, and the quartic requires width <=16 max span/S. These exclusions use weak stencils as in the previous A18 proof. Pack disjoint such squares, with disjoint stencils. The left side of (6.1) is at least c W1/w0 since differences are integers. Divide by W1:

    c/w0 <= C_m Lambda^(C_m) [S W1^(2-m)+D/S].

Here S<=C n, S>=n^c by (1.1), and W1>=n^(sigma/240-o(1)). Choose one fixed integer m>2+480/sigma. The right side is polynomially small in n while w0=n^o(1). This contradiction establishes the local analytic obstruction.

## 7. The two-thirds bound

For every pentagon with one acute corner, the A24 normal form gives area K=2xy-t^2 with 0<t<min(x,y). Hence t^2<=K<=B. For each t and K, at most tau((K+t^2)/2) shape classes occur. The total number of pentagons is therefore <=L sqrt(B), L=(D+1)max_(j<=B)tau(j)=n^o(1). Other tiles contributing acute corners have at most four sides, count Q<=3L, and at most three acute corners each. Every six-way vertex uses six acute corners. It follows that

    F6 <= (L sqrt(B)+3Q)/6 <= n^(1+o(1)) r^(-1/2).          (7.1)

Suppose r>=n^(2/3+epsilon). Section 3 gives a full virtual square of side W>=r^(1/2-o(1)), all actual spans in its central half at most S n^o(1). By (7.1), F6<=r n^(-3epsilon/2+o(1)). Pack disjoint squares of side floor(n^(epsilon/4)), each with fixed lattice margins, in the central half. There are >=r n^(-epsilon/2-o(1)) such squares, which exceeds F6. Each virtual center can spoil at most one square with margin, so one is hole-free. Its spans have the required subpolynomial bound and its side grows polynomially. Section 6 excludes it. This proves T1 for arbitrary six-way count and all balanced four-way junctions and boundary types.

## 8. Scope and evidence

[Lean scalar checks](../sims/LocalMAHoles18.lean) contain eleven strictly checked declarations (Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, standard axioms only) for the virtual affine stencils, positive-side hole exclusion, row density, incidence, and exact exponent arithmetic. They do not formalize the continuum Dirichlet problem, comparison, Pogorelov or the earlier elliptic/polynomial inputs. The local quantitative MA stability proof is written above, including the comparison-set margin and polynomial constants.

This strengthens the all-unit-balanced exponent from 4/5 to 2/3. It does not settle Q10.2: the dense missing-center regime below two thirds, thin/small reciprocal domains, unbalanced vertices and T-junctions remain. Independent review of the new local comparison and the predecessor analytic theorems is required; external priority has not been established. No original verified-solution count changes.
