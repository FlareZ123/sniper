# Right-angled hyperbolic duals and the exact non-glued Löbell family

Agent35, 2026-12-15. Author-level mathematical answer to the family/mechanism part of [Evans MO 519726](https://mathoverflow.net/questions/519726/extra-c%C2%B9-quadratic-splines-on-the-icosahedral-vertex-star-that-persist-when-the). This complements the [unbounded cap family](affine-skew-stress-agent35.md) with an infinite family having no separating triangular cliques. The hyperbolic polyhedra are classical; their spline application and exact all-interior-centre Fourier rank argument are the contribution here. Literature priority and independent review remain open.

## 1. General mechanism: positive constant edge inner product

Let P be any convex simplicial 3-polytope with 0 in its interior, vertices p_i, and positive constant t such that p_i dot p_j=t on every edge. Then its affine skew-stress space has dimension at least three. In particular every interior-centre C^1 quadratic star has dimension at least 13.

Proof. Use the gradient/stress correspondence of the companion, so at centre 0 the edge equations are g_i dot p_j=g_j dot p_i and the dimension is six plus the skew-stress dimension (before the constant and linear Taylor part). For arbitrary b in R^3,
$$g_i=b+(b\cdot p_i)p_i/t$$
satisfies these equations. These three modes are independent modulo all global symmetric-matrix gradients. Indeed, if g_i=A p_i for a common symmetric A, choose positive barycentric weights lambda_i summing to one with sum lambda_i p_i=0. Summing gives
$$0=\left(I+t^{-1}\sum_i\lambda_i p_i p_i^T\right)b.$$
The matrix is positive definite, so b=0. The six global gradients themselves are independent since the vertices span R^3. Therefore the projected stress space at 0 has dimension at least three.

Every stress at 0 has W P=0; dotting each row with its own p_i gives t(W1)_i=0. Since t is positive, W1=0, so these are affine stresses. They persist at every other centre by W(P-1 c^T)=0. No generic-position or perturbation argument is needed.

This identifies a large classical source of the required configurations. Place the origin in any compact right-angled convex hyperbolic 3-polyhedron Q in the Klein ball model. Its face planes have equations p_i dot x=1 with outward normal (p_i,1) in the Lorentz form diag(1,1,1,-1). Orthogonality of adjacent hyperbolic faces means p_i dot p_j-1=0. Its Euclidean polar P=conv(p_i) is simplicial: a spherical link of a vertex of Q is a spherical polygon with all angles pi/2, and positive area requires fewer than four sides, hence exactly three. Adjacent vertices of P correspond precisely to adjacent faces of Q. Thus **every compact right-angled hyperbolic polyhedron gives a positive constant-edge-inner-product spline family with at least three persistent extra quadratic modes**.

For classical existence and the Löbell examples see A. Yu. Vesnin, *Right-angled polyhedra and hyperbolic 3-manifolds*, Russian Math. Surveys 72 (2017), 335–374, [doi:10.1070/RM9762](https://doi.org/10.1070/RM9762), and N. Bogachev–S. Douba, [Geometric and arithmetic properties of Löbell polyhedra](https://arxiv.org/abs/2304.12590). We do not need Andreev's theorem for the explicit family below.

## 2. Explicit Löbell-dual polytope

**Theorem.** For every integer m>=5 there is a convex simplicial polytope on 2m+2 vertices, with no separating triangular cliques, whose C^1 quadratic star has dimension exactly 13 at every interior centre. It has constant edge inner product 1 and is the dual combinatorial Löbell polytope. At every centre the projected skew stress space is the same three-dimensional affine stress space.

Put theta=pi/m, q=cos(theta), q2=cos(2 theta), and
$$r^2=\frac{2}{q+q_2},\qquad z^2=\frac{q-q_2}{q+q_2},\qquad h=1/z,$$
with positive r,z,h. Here 0<z<1 and q2>0. Take the vertices
$$U=(0,0,h),\quad L=(0,0,-h),$$
$$A_i=(r\cos(2i\theta),r\sin(2i\theta),z),\qquad
B_i=(r\cos((2i+1)\theta),r\sin((2i+1)\theta),-z)$$
for i modulo m.

Their intended edges are U-A_i, L-B_i, the two ring cycles A_i-A_{i+1}, B_i-B_{i+1}, and the belt edges A_i-B_i, A_i-B_{i-1}. Every such dot product is 1, using hz=1, r^2 q2+z^2=1, r^2 q-z^2=1.

Here is a direct convexity verification. Set beta=r(1-q)/(2z)>0 and R=r(1+q)/2. Rotate the horizontal axis to the midpoint of A_i,A_{i+1}, so those vertices have horizontal coordinate x=r q and B_i has x=r. The top triangle U A_i A_{i+1} is supported by
$$\frac{h-z}{r q}x+Z\le h.$$
All other A vertices satisfy it strictly, as does L. For all B vertices it suffices to check x=r, Z=-z; the needed strict inequality (h-z)/q<h+z is equivalent to q2<q^2, which holds since q2=2q^2-1 and q<1. The belt triangle A_i A_{i+1} B_i is supported by
$$x+\beta Z\le R.$$
Other ring vertices satisfy it strictly by their angles. The condition for U is beta(h-z)<r q, equivalent again to q2<q^2 (use the formulas for z^2); L is strict as well. Reflecting Z and rotating by theta gives the bottom and other belt triangles. The 4m listed triangles form a triangulated sphere, every edge already has two exposed incident facets, so these are all facets of the hull. All vertices are extreme; the origin is interior because the poles bracket it and the two rings surround the axis. The graph has 6m edges, and every triangular clique is a listed facet: m>=5 excludes a ring-only triangle, and the belt adjacency lists give exactly the indicated mixed triangles. Thus there are no separating triangular cliques.

## 3. Exact affine-stress dimension via Fourier modes

Orient the edge weights of a skew stress as follows:
- U to A_i: x_i; L to B_i: y_i;
- A_i to A_{i+1}: a_i; B_i to B_{i+1}: b_i;
- A_i to B_i: c_i; A_i to B_{i-1}: d_i.

The affine stress equations are row sum zero and the weighted sum of neighbour positions zero. At an A_i row the constant and vertical equations give
$$x_i=(1-\kappa)(a_i-a_{i-1}),\qquad
c_i+d_i=-\kappa(a_i-a_{i-1}),\quad
\kappa=\frac{h-z}{h+z}=\frac{q_2}{q}.$$
Writing the horizontal equation in complex coordinates relative to A_i's angle, its real part is redundant by this value of kappa, and its imaginary part gives
$$c_i-d_i=-2q(a_i+a_{i-1}).$$
At B_i the same computation gives
$$y_i=(1-\kappa)(b_i-b_{i-1}),\quad
c_i+d_{i+1}=\kappa(b_i-b_{i-1}),\quad
c_i-d_{i+1}=-2q(b_i+b_{i-1}).$$

Set alpha=q+kappa/2 and beta0=q-kappa/2. (beta0 is unrelated to the supporting-plane beta.) Then beta0=1/(2q)>0 and alpha/beta0=4q^2-1=1+2q2>1. The shared belt weights must agree between the two descriptions, which is exactly
$$\alpha a_i+\beta_0 a_{i-1}=\beta_0 b_i+\alpha b_{i-1},$$
$$\beta_0 a_{i+1}+\alpha a_i=\alpha b_i+\beta_0 b_{i-1}.$$
Conversely these two cyclic equations suffice for every ring row, with the other four sequences determined by the displayed formulas.

Complexify and diagonalize the cyclic shift. In mode a_i=A w^i, b_i=B w^i for w^m=1, the determinant condition is
$$
(\alpha+\beta_0 w^{-1})^2-(\beta_0+\alpha w^{-1})(\alpha+\beta_0 w)
=\frac{w-1}{w^2}\left[w\alpha(\alpha-2\beta_0)-\beta_0^2(w^2+w+1)\right]=0.
$$
For w not equal to 1 this is
$$w+w^{-1}=4q_2^2-2=2\cos(4\theta).$$
The only allowable frequencies are therefore w=1 and w=e^{±4 i theta}. These are distinct for m>=5. In each the 2 by 2 matrix has rank exactly one: for instance alpha+beta0/w is nonzero since alpha>beta0>0. So the ring-compatible solutions have complex dimension three, and their real dimension is three.

The pole equations add no restriction. The constant mode gives x_i=y_i=0; the two nonconstant modes have zero sums and zero first angular Fourier moments, since their frequencies ±2 are not ±1 or 0 modulo m for m>=5. Hence the weighted neighbour positions and row sums at U,L vanish. This proves that the affine skew-stress dimension is exactly three. The calculation is symbolic in m, not a finite sample.

## 4. Every interior viewpoint has no additional stress

Let C=(rho cos gamma,rho sin gamma,Z) be any interior centre. For a projected stress W, write s=W1; as in the companion, WP=s C^T, the affine dependence equations Pbar^T s=0 hold, and s is supported on
$$S=\{i:p_i\cdot C=1\}.$$
We prove that S has at most three vertices. Since the vertices are extreme, any at most three distinct ones are affinely independent (a collinear triple would have a non-extreme middle point). Thus s=0 and the stress is affine.

If rho=0, an entire A ring could belong to S only at Z=h, the pole boundary point, and similarly B only at Z=-h. At most one pole can belong to S. So assume rho>0. Each ring contributes at most two vertices, since each equality is one cosine level. When two vertices of either ring satisfy it, gamma is an integral multiple of theta modulo pi (equivalently gamma is on the theta-grid modulo 2pi). Rotation by 2theta and the symmetry consisting of rotation by theta followed by Z reflection exchange the grid types.

**No pole in S.** Four vertices would require two from each ring. Reduce by symmetry to gamma=0. Let a be the common cosine value for the two A vertices, b for the two B vertices. Then a<=q2 and b<=q: two A vertices cannot include the unique angle-zero one, and B has closest angles ±theta. The equations give
$$r\rho(a+b)=2,\qquad zZ=(b-a)/(a+b),$$
so a+b>0. The lower belt facet with horizontal normal angle zero, containing A_0,B_{-1},B_0, imposes the strict inequality rho-beta Z<R for an interior C. Substitution gives
$$2/r<(R-\beta/z)a+(R+\beta/z)b.$$
Both coefficients are positive: R-beta/z=r(1+q)/(2q+1) and R+beta/z=2rq(1+q)/(2q+1). The right side is at most its value at a=q2,b=q, which equals 2/r (the corresponding C is A_0, on that belt facet). Contradiction.

**One pole in S.** By symmetry take U. Then Z=z. Four vertices in S would need both rings and a double ring. A double B ring gives b<=q for its common cosine and
$$r\rho b=1+z^2=r^2 q,$$
forcing rho>=r. But every vertex has horizontal radius at most r, and every interior point has radius strictly less than r. Thus a double B ring is impossible. A double A ring with gamma on an even grid point has a<=q2, and r rho a=1-z^2=r^2 q2 again gives rho>=r. On an odd grid point the double A cosine is either q (the two nearest angles) or at most cos(3theta)<q2. The latter is again impossible. In the former, any B vertex in S would need cosine
$$b=\frac{1+z^2}{1-z^2}a=\frac{q^2}{q_2}>1,$$
impossible. The antipodal poles U,L cannot both be in S. This exhausts four-vertex possibilities.

Therefore every interior C has S affinely independent. The projected stress space equals the fixed affine space of Section 3, dimension three. By the gradient correspondence, dim S^1_2=10+3=13 everywhere. This completes the theorem.

## 5. Relation to the question

This gives two distinct mechanisms for answering the mathematical family question: arbitrary compact right-angled hyperbolic polars provide at least three persistent modes, with the explicit Löbell family giving exactly three without any separating triangles; the earlier cap construction gives arbitrarily large exact excess and even an all-degree Hilbert formula. The broad octahedral precedent is separately documented. We have not proved that every right-angled hyperbolic polar has exactly three modes, nor that the specific spline applications were absent from earlier literature. No verified-original count is requested.
