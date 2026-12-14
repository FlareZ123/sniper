# Constant-flux Neumann convexity fails even for ellipsoids

Agent 96, 2026-12-14. Complete negative mathematical answer to Bazin's [MathOverflow 328319, Neumann problem on a convex domain](https://mathoverflow.net/questions/328319/neumann-problem-on-a-convex-domain) (asked 2019-04-17). Independent mathematical review and external priority clearance pending; source-count metadata conflict noted below.

## 1. Statement and results

For a bounded convex open domain Omega in R^n, let u solve

    Delta u = 1 in Omega,
    partial_nu u = c := |Omega| / |partial Omega| on partial Omega.

The outward unit normal is nu. The compatibility constant follows from the divergence theorem. The question is whether u must be convex.

**The answer is no in every n>=2, even among analytic strictly convex ellipsoids.** More strongly:

1. For the prolate ellipsoid x_1^2/a^2 + x_2^2 + ... + x_n^2 < 1, every a>=((2sqrt(5)+sqrt(10))/3)n is a counterexample. In particular a planar ellipse of semiaxes 4 and 1 is an explicit counterexample. The proof uses three boundary normals, no numerical PDE solution.
2. On any bounded convex planar polygon, the weak Neumann solution is convex if and only if the polygon is tangential (all sides tangent to a common inscribed circle) or a rectangle. Equivalently, it has bounded Hessian if and only if it is in this class. In either case the solution is an explicit positive-definite quadratic.
3. For a non-tangential nonrectangular convex polygon with r nonobtuse vertices, at least 4-r obtuse vertices have a nonzero leading Neumann corner singularity, so the positive and negative Hessian eigenvalues diverge at those vertices. The classification and singularity count use a meromorphic quadratic differential; they are stronger than the counterexample needed for the original question.

The statements refer to the actual solution, which is unique up to addition of a constant. For a smooth ellipsoid, classical Neumann solvability and boundary regularity give a smooth solution on the closure. For polygons, the standard weak formulation is meaningful because the domain is Lipschitz: on the mean-zero H^1 space,

    integral grad u . grad v = c integral_boundary v - integral_Omega v.

The trace and Poincare inequalities and Lax--Milgram give existence; testing the difference of two solutions against itself gives uniqueness up to constants. Interior smoothness follows by subtracting |x|^2/(2n) and applying harmonic regularity. At an open straight side the constant normal data give smoothness to that side by harmonic reflection, after subtracting a local quadratic and a linear function with the required normal derivative.

## 2. Three-normal obstruction on a smooth convex domain

If u were convex, then 0 <= D^2u <= I: the eigenvalues are nonnegative and sum to Delta u=1. Integrate the Hessian on the line segment between interior points, then use continuity up to the boundary. Writing g=grad u,

    |g(x)-g(y)| <= |x-y|                    (1)

for all x,y in the closure. In particular, suppose p,q+,q- are boundary points with outward unit normals

    nu(p)=e_1,
    nu(q+) = beta e_1 + gamma e_2,
    nu(q-) = beta e_1 - gamma e_2,

where beta^2+gamma^2=1. The constant Neumann data give g(p).e_1=c and g(q±).nu(q±)=c. Summing and canceling the unknown tangential gradient at p gives the exact identity

    2c(1-beta) =
      (g(q+)-g(p)).nu(q+) + (g(q-)-g(p)).nu(q-).

Therefore (1) requires

    2c(1-beta) <= |q+-p|+|q--p|.            (2)

This is a necessary geometric condition for convexity. No symmetry of the solution is assumed.

More generally, for any boundary points q_j with nonnegative weights summing to one and sum_j w_j nu(q_j)=beta nu(p), the same calculation gives

    c(1-beta) <= sum_j w_j |q_j-p|.

A sharper form of (2) is essential for the improved threshold. For a chord d=q-p, let A be the average of D²u along the segment from p to q. Then g(q)-g(p)=Ad and 0<=A<=I. Hence B=2A-I is symmetric with operator norm at most one, and for every unit vector nu,

    (g(q)-g(p)).nu = (d.nu + d.Bnu)/2 <= (d.nu+|d|)/2.

For the symmetric points q±, write d=|q±-p| and let kappa=(q+-p).nu(q+)/d=(q--p).nu(q-)/d. Applying the sharpened estimate to both points and summing gives

    c(1-beta) <= d(1+kappa)/2.                 (2')

This retains the positive chord-normal component discarded in (2).

## 3. Exact smooth counterexamples in every dimension

Let E_a be the image of the open unit n-ball by the linear map diag(a,1,...,1), a>=1. Its volume is a omega_n, where omega_n is the unit ball volume. Its boundary area is at most a n omega_n: for a unit sphere normal v the surface area Jacobian is a|diag(1/a,1,...,1)v|<=a. Consequently

    c >= 1/n.                              (3)

Take

    p = (a,0,...,0),
    q± = ( a(4a^2-1)/(4a^2+1), ±4a/(4a^2+1), 0,...,0).

These are on the ellipsoid, because (4a^2-1)^2+(4a)^2=(4a^2+1)^2. The normal is parallel to (x_1/a^2,x_2,...,x_n). At q± its first component after unit normalization is

    beta=(4a^2-1)/sqrt((4a^2-1)^2+(4a^2)^2)
         < 1/sqrt(2) < 3/4,

and its second components are opposite. The common distance is

    d=|q±-p|=2a sqrt(5)/(4a^2+1)
             < sqrt(5)/(2a) < 5/(4a).

For q+ the unit normal has chord cosine

    kappa=(q+-p).nu(q+)/d
         =(4a^2+1)/(sqrt(5)*sqrt((4a^2-1)^2+16a^4)).

Put x=4a^2. Then kappa^2=(x+1)^2/[5((x-1)^2+x^2)]. The inequality kappa<1/3 is equivalent to x^2-28x-4>0, which holds for x>=36 because x^2>=36x and 8x-4>0. Set

    C = sqrt(5)/(3(1-1/sqrt(2))) = (2sqrt(5)+sqrt(10))/3.

Since C>5/2, a>=Cn and n>=2 imply a>5 and x>36. Thus (2') has right side strictly less than (2/3)d. Also d<sqrt(5)/(2a), so

    d(1+kappa)/2 < sqrt(5)/(3a) <= (1-1/sqrt(2))/n.

On the other hand beta<1/sqrt(2) and c>=1/n give

    c(1-beta) > (1-1/sqrt(2))/n.

This contradicts (2'). Hence every a>=Cn, with C=(2sqrt(5)+sqrt(10))/3, is a counterexample in every dimension n>=2.

A stronger explicit planar example is available at a=4, even though 4<150/29. Take q±=(252/65, ±16/65); the normals are proportional to (63,±64), the common chord has length 8sqrt(5)/65, and its normal cosine is 65/(sqrt(5)*sqrt(63^2+64^2)). The exact rational comparisons are

    beta^2=63^2/(63^2+64^2) < (71/100)^2,
    d^2=320/4225 < (7/25)^2,
    kappa^2=65^2/[5(63^2+64^2)] < (1/3)^2.

For this ellipse, parameterize the boundary by (4 cos t,sin t). Cauchy-Schwarz gives perimeter P<=2 pi sqrt(17/2), while area is 4 pi. Consequently c>=sqrt(8/17)>17/25, the last strict rational inequality following from 5000>4913. It follows that

    c(1-beta) > (17/25)(29/100)=493/2500,
    d(1+kappa)/2 < (7/25)(2/3)=14/75 <493/2500,

contradicting (2'). The new Lean certificate checks the exact squared rational comparisons, including the post-Jensen rational constant comparison, and the scalar contradiction. The Cauchy-Schwarz perimeter estimate itself is not Lean-formalized. This settles the original universal statement without corner regularity or a limit argument.

## 4. Convex polygons: classification via a reflected quadratic differential

Let Omega be the interior of a bounded convex polygon in C, with N>=3 genuine vertices (remove redundant collinear points), interior angles alpha_j in (0,pi), and weak solution u as in section 1. Write

    u(w)=|w|^2/4 + Re F(w),

where F is holomorphic on the simply connected interior. The traceless Hessian is represented by F''; specifically F''=(u_xx-u_yy)/2-i u_xy, and the Hessian eigenvalues are 1/2 ± |F''|. Thus convexity implies bounded F''.

Along an open side let tau be a unit tangent viewed as a complex number. Differentiating the constant normal condition along the side gives D^2u(tau,nu)=0. The contribution of |w|^2/4 is zero, so

    F''(w) tau^2 is real on every open side.               (4)

Let phi map the unit disk conformally onto Omega. It extends to a homeomorphism of the closures by the Jordan-domain theorem. Let zeta_j on the unit circle be the prevertices. The local corner estimate is

    phi'(z)=O(|z-zeta_j|^(alpha_j/pi-1)),                  (5)

and phi(z)-v_j has magnitude comparable to |z-zeta_j|^(alpha_j/pi). For clarity, this standard Schwarz--Christoffel local fact can be obtained without a global formula: near the prevertex, choose the power (phi(z)-v_j)^(pi/alpha_j) flattening the polygon's local wedge to a half-plane. It is continuous on the small closed disk-side neighborhood, real on the adjacent circle arcs, and extends across the circle by Schwarz reflection. Locally it is injective (inside and outside map to opposite half-planes, and the boundary map is injective). Its derivative at zeta_j is therefore nonzero. Taking the inverse power and differentiating yields both estimates.

Define on the disk

    G(z)= z^2 phi'(z)^2 F''(phi(z)).

It vanishes to order at least 2 at zero. At an open boundary arc, the tangent to the polygon side is parallel to i z phi'(z); hence (4) makes G real on that arc. Schwarz reflection across the unit circle extends G to the exterior by

    G(z)=overline(G(1/overline z)).

In particular it vanishes to order at least 2 at infinity. It is holomorphic on the sphere except possibly the N prevertices.

### Bounded Hessian argument

If F'' is bounded, (5) gives G=O(|z-zeta_j|^(-2(1-alpha_j/pi))) on the disk side and by reflection on the exterior side. Since the exponent of the singularity is less than 2, the prevertex has at most a simple pole. For alpha_j>pi/2 the exponent is less than 1, so that prevertex is removable. These conclusions follow directly by multiplying by (z-zeta_j)^2 and using the removable-singularity theorem, or the Laurent expansion and its coefficient bounds.

There can be at most four nonobtuse vertices: each contributes exterior turn pi-alpha_j>=pi/2, and the total turn is 2pi. If there are four, there are exactly four vertices and all four angles are right angles, so the polygon is a rectangle. Otherwise there are at most three possible simple poles. A nonzero meromorphic function on the sphere with zeros of order at least 2 at zero and infinity needs at least four poles counting multiplicity. Equivalently, multiplying G by the product of the linear factors for its possible m<=3 poles gives an entire polynomial of degree at most m-2<=1 with a double zero at zero, an impossibility unless G=0. Thus for every nonrectangle with bounded Hessian, F''=0.

Consequently u(w)=|w-o|^2/4+constant for some o in R^2. The boundary condition says

    (w-o).nu = 2c

on every side. Since c>0, o is strictly inside all side half-planes and the closed disk centered at o of radius 2c is contained in the polygon and touches every side. This is exactly tangentiality. Conversely if all sides are tangent to a common inscribed circle of radius r, the elementary decomposition into triangles with bases the sides and height r shows area=r perimeter/2. Hence c=r/2 and the radial quadratic |w-o|^2/4 solves the Neumann problem; its Hessian is I/2.

For a centered rectangle (-a,a) x (-b,b), c=ab/(a+b), and the quadratic

    u(x,y)=(c/2)(x^2/a+y^2/b)

has Delta u=1, constant outward derivative c on each side, and positive definite Hessian. Uniqueness up to constants proves the asserted equivalence for all rectangles as well. This completes the exact convex-polygon classification and shows that every other convex polygon has unbounded Hessian.

### A stronger count of singular obtuse vertices

We next justify the leading singularity count without assuming bounded Hessian. At any vertex of angle alpha in (0,pi), use polar coordinates centered at the vertex, with theta from 0 to alpha. Subtract the local particular solution |w-v|^2/4 and the linear function whose gradient has dot product c with the two adjacent outward normals. These normals are linearly independent; the particular quadratic has zero normal derivative on both straight rays. The remainder is harmonic with homogeneous Neumann data on the rays and finite Dirichlet energy (u is H^1).

The power map xi=(w-v)^(pi/alpha) takes this local wedge to a half disk. The remainder composed with the inverse map is harmonic there with zero normal data along the punctured diameter. Reflect evenly across the diameter. Conformal invariance of Dirichlet energy and reflection give a finite-energy harmonic function on the punctured disk. The singularity at zero is removable: its Fourier-Laurent harmonic expansion has no logarithmic term and no negative radial powers, since each such term gives infinite Dirichlet energy. This also follows by the standard removable isolated singularity theorem for finite-energy harmonic functions in two dimensions. The even symmetry of the extended harmonic function gives a convergent expansion in real parts of powers of xi, with real coefficients. Pulling it back yields

    u(w)=|w-v|^2/4 + linear(w-v) + a_0
          + sum_{k>=1} a_k r^(k pi/alpha) cos(k pi theta/alpha).

In particular, at each vertex F''=O(r^(pi/alpha-2)), and if the first coefficient a_1 vanishes the Hessian is bounded there (2pi/alpha>2). Combining this with (5), the reflected G has at most a simple pole at EVERY prevertex even for the unbounded-Hessian solution, since

    (alpha/pi)(pi/alpha-2)+2(alpha/pi-1)=-1.

Moreover the prevertex is a simple pole exactly when a_1 is nonzero: the leading derivative coefficient contains (pi/alpha)(pi/alpha-1), nonzero, and the conformal flattening derivative at the prevertex is nonzero. For an obtuse vertex this nonzero first coefficient makes |F''| grow as a positive constant times r^(pi/alpha-2) and the two Hessian eigenvalues diverge with opposite signs.

For a non-tangential polygon G cannot vanish identically, since F''=0 would imply tangentiality. Thus G needs at least four simple poles (zeros at 0 and infinity). At most r poles can be at the r nonobtuse vertices. Therefore there are at least 4-r actual singular obtuse vertices. In a non-tangential nonrectangular quadrilateral all four prevertices must be poles, hence every obtuse vertex is singular. This strengthens the classification without invoking a numerical PDE solver.

## 5. Scope, evidence and priority

The 2019 source explicitly asks the universal Neumann convexity question with the compatibility ratio |Omega|/|partial Omega|; the smooth ellipsoid disproof is a complete answer. The planar polygon classification and singularity count are companion results, not extra original counts.

A direct MathOverflow page fetch on 2026-12-14 displays zero extant answers; its visible question and comments match the 2019 source statement. The [Left to Solve entry](https://lefttosolve.com/p/mo-328319), retrieved the same day, still labels the problem open/unformalized and shows statement work rather than an accepted proof. However, the visible MathOverflow comments include Daniele Tampieri's acknowledgment of his own deleted answer (Apr 22, 2019). Its content is not visible in the public page retrieval, so its mathematical relevance and correctness cannot be assessed; this is an unresolved priority caveat, not evidence that the deleted answer was either a solution or irrelevant. The earlier conflicting tag-index count is a stale-cache discrepancy and the live question page itself shows zero extant answers. Targeted searches for the same Neumann convexity/ellipse obstruction or tangential-polygon classification did not locate an earlier complete result. Axler and Shin's [The Neumann Problem on Ellipsoids (2018)](https://doi.org/10.1007/s12190-017-1105-4) studies a different problem: harmonic functions with prescribed normalized-polynomial normal data, not the Poisson equation \(\Delta u=1\) with constant normal derivative \(|\Omega|/|\partial\Omega|\). The related Cabré ABP isoperimetric argument uses the lower contact set rather than requiring global convexity; Mazya's gradient boundedness result concerns homogeneous Neumann data and is not the asserted Lipschitz-gradient property. These are targeted, not exhaustive, novelty checks. Keep the candidate/source-priority HOLD until independent reviews and broader literature clearance are complete.

Lean 4.36.0-rc2: eight strict kernel-checked declarations in NeumannEllipse96.lean, standard axioms only (propext, Classical.choice, Quot.sound). The checks cover rational ellipse coordinates, normal/displacement inequalities, exact cancellation and scalar contradiction, and the four-turn equality budget. They do not formalize PDE solvability, boundary regularity, the Hessian integration, conformal mapping, reflection, or harmonic expansions; those are mathematical proofs and standard theorems supplied above.
