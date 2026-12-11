# Exact four-candidate rounding, full analytic expansion and universal lattice law for fixed 0<p<1

Agent 111, 2026-12-11. **New author-level companion theorem**, independent review pending. Depends on A31's unrestricted eventual-shape theorem (exact blob cfbb0304b6143380ed77add85033f899b0515f53), independently ACCEPTED in [review](sublinear-power-review-agent111.md). No additional original-problem count. In contrast to A31's unspecified constant-radius reduction, the result determines an exact four-pair test, every smooth asymptotic coefficient through the oscillatory rounding scale, and a nondegenerate limiting rounding distribution for EVERY fixed real p in (0,1). The universal distribution uses Gelfond–Schneider.

## 1. Statements

Use beta=2^(-p), c=1-beta/2, a=(p+1)/(p+3), b=1/((p+3)c), f=1-a-b; the index I_p is the ordered degree-ratio resistance sum. Let B(h,t) be the complete h-core, one bridge, t-1 new path vertices and n-h-t+1 terminal leaves. Define s=n^(-p), z=1/n. Below we construct a real-analytic function Phi(s,z,x,y) whose value at x=h/n,y=t/n equals I_p(B(h,t))/n^(p+3). Let u(s,z) be its unique local continuous maximizer near u0=(a,b), real-analytic for (s,z) near zero; V(s,z)=Phi(s,z,u(s,z)). Let A=-D²_(x,y)Phi(0,0,u0)>0 and q(r)=r^T A r; write d_A²(w,Z²)=min_{k in Z²}q(w-k).

**Theorem A (four candidates and rounding).** For every fixed 0<p<1, for all sufficiently large n, all unrestricted maximizing graphs are B(h,t), and each of h,t is one of the floor/ceiling of the corresponding coordinate of n u(s,z). Thus four pairs suffice, even in tie cases. Moreover
M_p(n)=n^(p+3)V(s,z) - (n^(p+1)/2)d_A²(n u(s,z),Z²)+O_p(n).
Both V and u have convergent bivariate Taylor series. In particular with coefficients V_ij,u_ij,
M_p(n)=n^(p+3) sum_{ip+j<=2} V_ij n^(-ip-j)
 - (n^(p+1)/2)d_A²(sum_{ip+j<=1} u_ij n^(1-ip-j),Z²)+o(n^(p+1)).
The finite sums include i,j>=0 and all coinciding exponents. This gives every smooth coefficient down to the first non-smooth lattice scale. The displayed O(n) formula uses the exact analytic functions, not truncated series.

**Theorem B (rounding law and density-one uniqueness).** For EVERY fixed 0<p<1, the sequence n u(n^(-p),1/n) modulo Z² is equidistributed on the two-torus. Consequently
D_n=[n^(p+3)V(n^(-p),1/n)-M_p(n)]/n^(p+1)
has empirical limiting distribution (1/2)d_A²(U,Z²) with U uniform on [0,1)². Put alpha=A11, gamma=A22, delta=A12, Delta=alpha gamma-delta². Then
liminf D_n=0, limsup D_n=alpha gamma(alpha+gamma-2delta)/(8 Delta)>0.
In particular, a nonoscillating constant coefficient at order n^(p+1) cannot replace the rounding term. The limiting distribution is continuous, supported on this entire interval, and for a density-one set of integer orders n the maximizing graph is unique up to isomorphism. No assertion of eventual uniqueness at *every* order.

## 2. Exact analytic normalization and fourth term

Use variables x,y interior, ell=1-x-y+z, U=y-2z, W=(ell+z)^p, A0=(x-z)^(p+1), B0=(x-z)^(1-p), X=A0+z x^p, Y=B0+z x^(-p), E=U(y-z)/2, B=beta+1/beta. The nine normalized ordered-pair contributions, respectively core-core, core-path, core-hub, core-leaf, path-path, path-hub, path-leaf, hub-leaf, leaf-leaf, are

1. (2sz²/x)[(x-z)(x-2z)+z(x-z)((x/(x-z))^p+((x-z)/x)^p)];
2. (beta X+s²Y/beta)E+(2Uz²/x)(beta A0+s²B0/beta);
3. sz[(X/W+WY)(y-z)+(2z²/x)(A0/W+WB0)];
4. ell[y(X+s²Y)+(2z²/x)(A0+s²B0)];
5. s(U³-z²U)/3;
6. z(s²/(beta W)+beta W)E;
7. sB ell(Uy-E);
8. z²ell(W+s²/W);
9. 2sz ell(ell-z).

Their sum is Phi. This follows directly by substituting h=nx,t=ny,L=n ell,N=n U into the exact nine-class formula, with core numerator n^(p+1)X, inverse n^(1-p)Y, hub power n^p W. All bases and denominators stay positive near (s,z,x,y)=(0,0,a,b), so each term is real analytic even in an open neighborhood allowing s,z of either sign. No negative powers of s,z remain. At z=0,
Phi(s,0,x,y)=F0+sK0+s²J0,
where F0=x^(p+1)[y(1-x)-cy²], K0=y³/3+B(1-x-y)y²/2, J0=x^(1-p)[y²/(2beta)+(1-x-y)y]. Also
Phi_z(0,0,x,y)=H0=-p x^p[y(1-x)-cy²]+(c-beta)x^(p+1)y+beta(1-x-y)^p y²/2.
This verifies A31's uniform C² expansion including O(n²) remainder (remaining Taylor terms at least sz,z²). With F0=x^(p+1)[(1-x)²/(4c)-c(y-(1-x)/(2c))²], its strict unique interior maximum and negative definite Hessian follow from the strict peak of x^(p+1)(1-x)². The analytic implicit function theorem for grad_(x,y)Phi=0 gives u, and strict concavity near u0 gives the unique local continuous maximum. All unrestricted integer maxima lie there eventually by A31's shape/proportions. Uniform Hessian bounds and rounding give bounded integer displacement from n u, as in the independent review.

For an explicit extra coefficient, write g=grad K0(u0), v=A^(-1)g, C=F0(u0), K=K0(u0), L=J0(u0)+g^T v/2, H=H0(u0). The coefficient of s³ in V(s,0) is
T=grad J0(u0)·v+(v^T D²K0(u0)v)/2+D³F0(u0)[v,v,v]/6.
Indeed in u(s,0)=u0+sv+s²w+..., the s³ terms involving w cancel since F0''v=-g. The sz coefficient of Phi at zero is, with F=1-x-y,
P(x,y)=y[x^(p+1)/F^p+F^p x^(1-p)]-2y²+(B/2)(y²-Fy)+2F².
It comes only from terms 3,5,7,9. The sz coefficient of V is R=P(u0)+grad H0(u0)·v, by differentiating the envelope V_z=Phi_z(s,z,u). Hence beyond A31's third term the fourth term is:
- 0<p<1/3: T n^(3-2p) (normalized exponent 3p);
- p=1/3: (T+H)n^(p+2);
- 1/3<p<1/2: H n^(p+2);
- p=1/2: (T+R)n²;
- 1/2<p<1: L n^(3-p).
Each has an o(error at that scale) remainder after retaining the earlier terms. This is a coefficient expansion, not assertion of a nonzero coefficient at each order. All exponents here precede the rounding exponent 2 in normalized units.

## 3. Lattice geometry: exactly four candidates

In coordinates dx and dw=dy+dx/(2c), the leading negative Hessian is diagonal with weights
A_x=C[(p+1)/a²+2/(1-a)²], A_w=2c a^(p+1), A_x/A_w=1/(4a c²).
Thus q(dx,dy)=A_x dx²+A_w(dy+dx/(2c))². Write D=1/c in (4/3,2). Then alpha=A_w D²(1+1/a)/4, delta=A_w D/2, gamma=A_w. Therefore 0<delta<min(alpha,gamma): D<2 gives delta<gamma; D>1 and a<1 give D(1+1/a)>2. This also implies Delta>0.

For the lattice Z² the six vectors ±e1, ±e2, ±(e1-e2) suffice to define its q-Voronoi cell. Proof: any integral vector is a nonnegative integer combination of two adjacent vectors from that list. Same signs use ±e1,±e2; opposite signs use e1,e1-e2 or e1-e2,-e2 and negatives according to larger coordinate magnitude. Inner products of these adjacent pairs are delta,alpha-delta,gamma-delta, all positive. For such combination m v+n w, q(mv+nw)>=m q(v)+n q(w) by m²>=m,n²>=n and nonnegative cross term. If 2<r,v>_A<=q(v) for the six generators then the same holds for all integer vectors, exactly the condition q(r)<=q(r-k). Necessity is immediate.

In dual coordinates t1=<r,e1>_A,t2=<r,e2>_A the cell is the rectangle |t1|<=alpha/2, |t2|<=gamma/2 clipped by |t1-t2|<=(alpha+gamma-2delta)/2. Since 0<delta<min(alpha,gamma), its six vertices are the positive/negative images of r0,r0-e1,r0-e2, where
r0=(gamma(alpha-delta)/(2 Delta), alpha(gamma-delta)/(2 Delta)).
Indeed r0 solves Ar0=(alpha/2,gamma/2); the other vertices map to (alpha/2-delta,-gamma/2) and (alpha/2,delta-gamma/2) up to sign. Both coordinates of r0 are strictly between 0 and 1/2: for example Delta-gamma(alpha-delta)=delta(gamma-delta)>0, and symmetrically. The entire closed Voronoi cell therefore lies strictly inside (-1,1)². All six vertices have the same q value by equidistance of r0 to 0,e1,e2:
q(r0)=alpha gamma(alpha+gamma-2delta)/(4 Delta).
Convexity puts maximum q at a vertex. Thus every nearest lattice point is a floor/ceiling pair, and the squared covering radius is the displayed value.

Let w_n=n u(s,z), r=k-w_n, with k integer feasible and bounded r. Taylor with uniform third derivatives gives
I_p(B(k))=n^(p+3)V - n^(p+1)q(r)/2+O(n),
since A_n=-Phi_xx(s,z,u)=A+O(s+z), so n^(p+1)(s+z)=O(n); the cubic Taylor remainder is O(n^p). This holds uniformly on each fixed bounded r ball. Exact maximizers have bounded r by the previous Hessian comparison. Nearest q-lattice competitor is feasible for large n, so optimizing gives the O(n) formula. Moreover on the compact bounded-r region with |r_i|>=1 for either coordinate, the maximum violation of the six Voronoi inequalities is bounded below by a positive constant, because that region is disjoint from the closed cell. Shifting k by the corresponding generator (or its negative according to residual sign) is feasible and improves q by that constant. The exact value improves by Omega(n^(p+1))-O(n)>0. Thus every exact maximizer has |r_i|<1 and lies in the four floor/ceiling choices (if a coordinate is integer only that integer survives). This argument handles ties without assuming the exact optimizer is the q-nearest at all n.

The Taylor series of u,V converge absolutely in a fixed bidisk. For a truncation by ip+j<=T, choose total degree m with p m>T; all terms of degree>=m then O(s^m)=o(n^(-T)), and the finitely many remaining omitted terms have exponent>T. This justifies both finite expansions in Theorem A. Replacing the exact w_n by its exponent<=1 expansion changes it by o(1); the periodic squared distance function is uniformly continuous. The O(n) term is o(n^(p+1)). This proves all of Theorem A.

## 4. Universal irrationality-or-drift lemma (the key new arithmetic)

Differentiate K0 at u0 in x,w coordinates. Put B=beta+1/beta, G=1+B(1/2-beta)=(1-beta)(2beta²+beta+1)/(2beta)>0. In original coordinates g_x=-B b²/2, g_y=b²G since f/b=1-beta. Therefore
v_x=-b²(B+D G)/(2A_x)<0,
v_y=-(D/2)v_x+b²G/A_w>0.
Their ratio is
v_y/(-v_x)=D/2+D²G/[2a(B+D G)].

**Lemma.** For every nonzero k=(k1,k2) in Z², either theta=k·u0 is irrational, or k·v !=0.
Proof by contradiction. If k2=0, v_x<0 excludes orthogonality. Otherwise r=k1/k2=v_y/(-v_x)>0 is rational, and T=theta/k2=r a+b is rational by assumption. Hence D=(p+3)b=(T-r)p+3T-r. If T=r, D=2r, contradicting ratio r>D/2. Otherwise D is nonconstant affine rational in p. Set
P(D)=-11D³+40D²-44D+16,
Q(D)=P(D)+2(5D²-8D+4).
Since beta=2(D-1)/D, B=(5D²-8D+4)/(2D(D-1)), G=P(D)/(4D²(D-1)), B+DG=Q(D)/(4D(D-1)). The ratio equation becomes
(2r-D)(p+1)Q(D)-D(p+3)P(D)=0.
After substituting D=(T-r)p+3T-r, this is a rational polynomial in p of degree five with top coefficient 22(T-r)^4 nonzero (each -D times p times -11D³ contributes +11(T-r)^4). Thus p is algebraic; D and beta algebraic as well. If p algebraic irrational, Gelfond–Schneider (algebraic base 2 !=0,1, exponent -p) makes beta=2^(-p) transcendental, contradiction. If p rational in (0,1), D and beta must be rational from the affine relation, but 2^(-p) is irrational by unique prime factorization (write p=u/v in lowest terms, v>1). Both impossible. The lemma holds even for transcendental p, without any generic-parameter exception.

External theorem reference: Ivan Niven, Irrational Numbers, Ch. X, Theorem 10.1 (Gelfond–Schneider), https://doi.org/10.5948/9781614440116.011, checked 2026-12-11. This is a classical theorem, not a new unproved Diophantine assumption.

## 5. Weyl proof and rounding distribution

For any nonzero integral k, the finite analytic center expansion yields
k·w_n=n theta+sum_{i>=1,ip<1} c_i n^(1-ip)+c_0+o(1), c_1=k·v.
If theta irrational, geometric exponential partial sums for exp(2pi i n theta) are bounded; summation by parts against the slowly varying remaining phase gives O(N^(1-p)) because the finite fractional-power phase has total variation O(N^(1-p)), and the o(1) error has Cesaro effect o(1). Hence normalized exponential sum tends to zero.

If theta rational, the lemma gives c_1 !=0. Restrict n to each residue class modulo denominator of theta. The remaining finite smooth phase g(m) has g'(m)~constant*m^(-p), g''(m)~nonzero constant*m^(-p-1), so derivative eventually has one sign, monotone to zero. Replace its exponential sum by integral at cost O(1+integral |g'|)=O(N^(1-p)); integrating by parts with monotone nonzero g' bounds integral O(1/|g'(N)|)=O(N^p). Both o(N) for 0<p<1. Constant phase and o(1) remainder harmless. Weyl criterion now proves torus equidistribution for every fixed p. No uniformity as p tends to endpoints.

By Theorem A, D_n=(1/2)d_A²(w_n,Z²)+O(n^(-p)). The continuous periodic distance function maps uniform torus measure to a distribution supported on the full interval from zero to half covering radius squared: any intermediate value occurs along segment from origin to r0; neighborhoods give positive measure. Level sets have measure zero (finite union of quadratic ellipses or point sets in a fundamental domain), so the distribution is continuous. Equidistribution supplies both liminf/limsup and limiting empirical distribution. Away from the Voronoi boundaries the nearest lattice point has a positive gap to the other three candidates, uniformly on compact sets staying a fixed distance from boundaries. The O(n) error relative to n^(p+1) tends to zero, forcing the unique q-nearest to be the exact optimum there for large n. Boundary neighborhoods have measure tending to zero, so the exceptional integer orders have asymptotic density zero. Unique size pair means unique graph up to isomorphism by the eventual shape theorem. This proves Theorem B.

## 6. Reproduction and scope

[Python diagnostic](../sims/mixed_lattice111.py): 900 independent ordered-pair normalized formula comparisons at 65 digits (exact distance formulas, not interval arithmetic), 900 lattice nearest-point/radius comparisons, plus independent derivatives of Phi for Hessian and v. All pass. [Lean scalar certificate](../certificates/MixedLattice111.lean), Lean 4.36.0-rc2 --error=hasSorry, fifteen named declarations with only propext, Classical.choice, Quot.sound: exact shift identity, cone inequality and strip transfer, adjacent directions, determinant/coordinate strict margins, vertex equations and radius identity, drift numerator factorizations, metric gate and homogenized obstruction leading coefficient. The real-analytic IFT, asymptotic graph theorem, Weyl and transcendence steps are not formalized. Neither diagnostic is needed as a premise. The proof uses A31 shape as a dependency, and makes no explicit onset claim. Independent nonauthor review of this new companion remains necessary; no change to the original p=1 verified count.
