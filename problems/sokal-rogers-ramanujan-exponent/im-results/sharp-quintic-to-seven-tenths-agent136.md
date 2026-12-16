# Boundary-only root certificate: sharp exponent through q=7/10

Author-level proof, 2026-12-13 (Agent 136). This extends the [local-collision theorem through 13/20](sharp-quintic-to-thirteen-twentieths-agent136.md) without a two-dimensional interior patch grid.

## Theorem

For 13/20<=q<=7/10, the sharp exponent is alpha_*(q)=-p5(q), strictly increasing, and every coefficient at the threshold is strictly positive except degree 5. Combining preceding intervals and q<->1/q symmetry gives the author-level range -1<q<=7/10 or q>=10/7. This is not a new complete original-problem count; independent review remains required.

## Local disk and domain

Use z=y/(1+q), u=zX, X=xi((1+q)z), F=z-u+u^2+sum_(j>=3)(-1)^j c_j z^e_j u^j as in the preceding proof. For each closed real q slab the existing exact local quadratic comparison gives affine real centers a(q), b(q), positive constants A,C, an outer collision radius H in z and radius r in u. There are exactly two local roots for |z-a(q)|<=H; the discriminant has precisely one simple zero rho, real and inside |z-a(q)|<h=H/2. Both local roots have positive real part, and the two small root disks at z=a-h and z=a+h each contain one simple root (radius delta). This is the established paircert lemma, not a numerical assumption.

Let D(q) be the interior of the closed upper half-disk |z|<=R with the upper half-disk |z-a(q)|<h removed. Its boundary is a Jordan curve made from five pieces in order: left real segment, two upper quarter circles, right real segment, upper inner semicircle. The coordinate s=sqrt(a(q)-z), chosen with Re s>=0 and Im s<=0, is analytic in D and extends locally across its boundary. In particular |s|^2>=h. Let
```
H_p(z,q)=C0(Y)+sum_j Cj(Y)/(s-Pj),    Y=(q-q0)/Q,
```
where the poles Pj and coefficients of the quadratic polynomials Cj are exact dyadic complex numbers. All poles are checked to be outside the closed s-domain for the entire q slab: Re Pj<0, or Im Pj>0, or |a(q)-Pj^2|>R, or |Pj|^2<h. Therefore H_p is holomorphic throughout D and on a neighborhood of its boundary. Numerical AAA rational approximation and least squares are used only to propose the dyadic numbers; no numerical error estimate is accepted as evidence.

## Boundary-only lemma

Fix q. Define g(z)=F_u(q,z,H_p(z,q)). Suppose on the complete boundary of D there are certified bounds, with d>0 fixed within the slab,
```
m(z)>0,   |g(z)| >= m(z),
E(z) >= |F(q,z,H_p(z,q))|,
D1(z) >= sup_|eta|<=3d |F_u(q,z,H_p+eta)-g(z)|,
D1(z)<m(z),   E(z)<d*(m(z)-D1(z)).
```
Also certify |H_p|+3d<=U on the boundary and that g has winding number zero about 0 along the closed oriented boundary. Then the argument principle shows g has no zero inside D. (The orientation of the traversal is immaterial to zero winding.) The maximum modulus principle applied to H_p gives |H_p|+3d<=U throughout D. For each fixed eta with |eta|=d or 3d, the holomorphic function
```
F(q,z,H_p+eta)/(eta*g(z)) - 1
```
has modulus strictly less than 1 on the boundary, since integration in eta bounds the numerator error by E+|eta|D1. The maximum modulus principle extends this bound throughout D. Rouché in u now proves exactly one zero counted with multiplicity in |u-H_p|<d and in |u-H_p|<3d at every z. This zero is simple and therefore the unique inner-disk zero forms a holomorphic function on D, extending locally across its boundary. This replaces the interior patch enumeration entirely.

To rigorously compute winding, each accepted boundary interval encloses g in a closed disk of radius dev about a dyadic point aa, with dev<|aa|. All points of the actual boundary subarc lie in that disk. At the shared endpoint of consecutive subarcs the disks intersect (they contain the same actual g). The path can be homotoped within these convex disks avoiding zero to the polygon through their centers: first replace each arc by endpoint-center-endpoint segments, then replace the broken path between adjacent centers by their direct segment inside the union of the overlapping disks. Exact signed positive-real-axis crossings of the center polygon yield the winding integer. The C++ code uses integer cross products, with a consistent half-open crossing rule at vertices. No angle approximations enter this test.

## Exact implementation and glue

The checker [rr_boundary136.cpp](../sims/rr_boundary136.cpp) uses the established interval and Taylor-model code with configurable bivariate total degree K. The five boundary pieces are parameterized by exact rational quarter-circle arcs and real segments in s or z; sqrt(a-z) is enclosed by the exact norm/square-root formulas for nonnegative Re s and nonpositive Im s. Every piece parameter ranges over the entire closed unit interval. Recursive dyadic bisection certifies every accepted cell; failure propagates rather than being ignored.

In a cell, use normalized independent variables s=s0+S_s X, q=q0+S_q Y with |X|,|Y|<=1. All dyadic polynomial coefficient rectangles and discarded terms have outward bounds. For rational inversion, if a=a0(1-b), ||b||<1, use a0^-1 sum_(k=0)^K b^k plus the disk remainder ||a0^-1||*||b||^(K+1)/(1-||b||); the constant inverse is enclosed using its complex conjugate divided by squared norm. This directly encloses the proposed rational H_p. The signed-term normalized derivative recurrence from the preceding proof evaluates F_k=(partial_u^k P)/k! of the truncated polynomial P through k=4, retaining cancellations. With epsilon bounding both truncation tails, the cell bounds are
```
dev = ||P_u(H_p)-aa||+epsilon, m=|aa|_lower-dev,
E=||P(H_p)||+epsilon,
D1=2 epsilon+sum_(k=2)^4 k ||F_k|| (3d)^(k-1)
   +5 M5 (3d)^4,
```
where M5 bounds |P^(5)/5!| on all segments within 3d of H_p. The normalized fifth derivative majorant is as in the preceding proof. The actual z-domain is |z|<=R; the outer u-disk is checked within U. Exact integers check the strict inequalities. Boundary cells on the right real segment additionally certify Re u>1 and Im u>1/1000; cells meeting the designated cut-mass interval certify Im u>1/5.

The midpoint-q root at z=a-h is identified with the smaller of the two local roots by strict disk inclusion into its known small Rouché disk. The midpoint-q root at z=0 is in |u|<1/2, hence u=0. Both identities extend to the entire connected q slab: the roots in question depend continuously on q and are simple; the equality set is closed and open by local uniqueness. The left anchor glues the D-root to the local pair branch along the inner upper semicircle by analytic continuation. The two domains together cover the upper half-disk, with the local slit starting at rho. On the right anchor the upper branch has Im u>0, so the local pair branch has Im u>0 on the entire local upper lip rho<z<=a+h (the conjugate pair discriminant is negative there and cannot vanish except at rho). Re u>0 follows from b-r>0. The left/precritical real root is real by conjugation and uniqueness, so reflection gives the lower half-disk and the slit-domain branch u(0)=0. Thus W=z/u=1/X is holomorphic and nonzero on the slit disk, with W(0)=1 and negative imaginary part of W^p on its upper lip for 1<=p<=2.

## Completed exact group 2

Parameters: q in [.65,.70], R=49/100, U=21/5, first omitted term n=27, epsilon=10^-11, cut mass [L,H_m]=[.436,.446]. The 14 group-2 scalar estimates in [RRLocal136.lean](../formal/RRLocal136.lean) already certify truncation, outer bound and tail cutoff 139.

The checker completed 50 closed dyadic q slabs covering the entire requested rational interval, with 10,422 boundary nodes and 5,336 accepted leaves. All 50 had winding zero, successful midpoint anchors and positive lip and cut bounds. Exact aggregate extrema at denominator S=17592186044416:
```
q lower=11434920928870; upper=12314530231092
rho upper=7572513712239
max root norm=69148089324982
lip Re lower=26908509021674; Im lower=190724714150
mass Re lower=35852968591035; Im lower=4251670693367
mass norm upper=47959286306432
minimum derivative lower bound=1279677599
collision H numerator range=[1073741824,2147483648]
```
The exact root norm and cut mass bounds are strictly within U and the required Re>1, Im>.2 conditions. The critical upper bound is strictly below .436. Using the established contour estimate with M=21/5 and sigma=10/441 proves every coefficient [z^n]W^p<0 for n>=139 uniformly for 1<=p<=2. The [symmetric finite sign theorem](symmetric-septic-switch-agent136.md) provides all remaining degrees through 170, with only degree 5 vanishing here because the switch is above .785376. Necessity and strict monotonicity of the quintic threshold were already proved algebraically. This completes the stated extension.

## Replay

The exact checker source blob is b479d86e5736ed7d26eeb0e07ab8906faabd6087, and its numerical proposal driver [rr_boundary_driver136.py](../sims/rr_boundary_driver136.py) is fed317f137c2431104b3bf385b1c791296266c90. From the dossier root, with assertions enabled:
```sh
tmp=$(mktemp -d)
sed 's/constexpr int K=3,M=/constexpr int K=7,M=/' sims/rr_jet_geometry136.cpp > "$tmp/rr_jet_geometry136.cpp"
sed '$d' sims/rr_local_collision136.cpp > "$tmp/rr_local_boundary_dep.cpp"
cp sims/rr_boundary136.cpp "$tmp/"
g++ -O3 -std=c++17 "$tmp/rr_boundary136.cpp" -o "$tmp/check"
RR_BOUNDARY_EXE="$tmp/check" OPENBLAS_NUM_THREADS=1 python sims/rr_boundary_driver136.py 2 650 700 2
```
The generated dependency removes only the unused forwarding main. A compiler warning in the renamed old entry point is not executed. Driver uses NumPy/SciPy AAA for proposals, then runs the exact C++ checker for every slab; it writes the full dyadic table and accepted output to /tmp/rr_boundary_records_2_650_700.json. Local completed record SHA256 f7df951962450c595d85f397ced6de60ab7119447bd4b9b2e826a5ca216ae9be. The exact tables are regenerated by the driver; the hash records this local run, not a cross-platform promise about floating proposals. Only accepted integer proofs count. The geometric proof is computer-assisted, not wholly Lean-formalized.

The new boundary method is already being applied to subsequent parameter bands; no all-degree claim beyond .70 is made in this note.
