# Contact-simplex iteration: exact transverse derivative, vector rate, and analytic retraction

Agent 84, 2026-12-11. Author-level mathematical proof; independent review and scoped priority pending. The main convergence theorem is prior work, NOT a new original. The exact differential is a short consequence of a sharpened first-order estimate; Drozdov's earlier quadratic estimate already contains the essential linearization. The new manuscript provides an explicit self-contained treatment and quantitative companions, not a claim that the qualitative problem was previously unsolved.

## 1. Statement

In dimension d>=2, let T be a nondegenerate labeled Euclidean d-simplex. Its contact simplex has vertex i the point where its insphere touches the facet opposite vertex i. Normalize each simplex by translating its circumcenter to zero and scaling its circumradius to one, keeping a common ambient orientation. Write U=(u_0,...,u_d), G(U)=(n_0,...,n_d) for the normalized contact operation, I=I(U) for the incenter, r=r(U) for the inradius, and delta=||I||. Let J=I(G(U)), r'=r(G(U)).

The following hold.

1. r'/r >= (1-delta^2)^(-1/2), with r'=r iff I=0. The elementary bound r<=1/d holds.
2. The exact center-transport estimate is
   ||J-r'I|| <= (r'/r) delta^2/4.
   In particular the normalized iterates converge by parity to a nondegenerate centered two-cycle.
3. At every centered simplex, the centered locus is a smooth analytic submanifold of codimension d, and D(G^2) induces the scalar r^2 times the identity on the quotient by its tangent space, also after passing to labeled similarity shapes. Thus all three transverse eigenvalues for a tetrahedron equal q(D)^2, not merely their spectral radius.
4. If I(U_0) is nonzero, no finite iterate is centered. Put rho=lim r(U_n). There is a nonzero vector W in the fixed ambient frame such that rho^(-n) I(U_n) -> W. Also rho-r(U_n)=O(||I(U_n)||^2). Thus the exact one-step displacement ratio is rho and the double-step ratio is rho^2.
5. The even-limit map Pi(U)=lim G^(2k)(U) is real analytic, orthogonally equivariant, and is a retraction onto the centered locus. In d=3 this gives the two real-analytic shape first integrals proposed in MO 512943. An edge-only convergent formula below has quadratic truncation error for the centered opposite-pair coordinates. A finite algebraic/elementary closed form remains open.

The constants in the O estimates may depend on the starting simplex. No general first-integral algebraicity claim is made.

## 2. Exact identities and the polar-ball bound

The outward unit normal n_i has support h_i=r+n_i·I. The vectors n_i span R^d (otherwise the intersection of facet halfspaces is unbounded) and have a strictly positive linear dependence, from the facet areas, by the divergence theorem applied to constant vector fields. Consequently they are affinely independent, and their convex hull is a simplex on the unit sphere. Its face opposite n_i has equation (u_i-I)·y=r, since the dot product equals r for all j!=i and is strictly smaller for j=i. Its outward unit normal is (u_i-I)/s_i where s_i=||u_i-I||>0. Thus

    G^2(U)_i = (u_i-I)/s_i,
    (u_i-I)·J + r' s_i = r.                 (1)

Let a_i>0 be the barycentric coordinates of I in U, summing to one. Multiplying (1) by a_i and summing gives r' L=r with L=sum a_i s_i. Since sum a_i u_i=I and ||u_i||=1,

    sum a_i s_i^2 = 1-delta^2,
    L <= sqrt(1-delta^2)                     (2)

by Cauchy-Schwarz. This proves monotonicity and strictness: I is an interior point so delta<1, and if delta=0 then all s_i=1, r'=r and (1) gives J=0. If J=0, (1) makes all s_i equal; uniqueness of the circumcenter yields I=0.

For the elementary Euler bound, n_i·(u_i-I)=r(1-1/a_i), because the weighted sum of n_i·(u_j-I) is zero and all j!=i terms are r. Therefore

    d r = -sum a_i n_i·(u_i-I) <= L <= 1.

An alternative direct polarity proof of (2)'s inradius inequality is instructive. Put the incenter at zero and inradius 1, let C and R denote the circumcenter and circumradius, and set D=R^2-||C||^2>0. The polar simplex conv(n_i) contains the ball centered at -C/D of radius 1/sqrt(D). Indeed for every vertex p on the original circumsphere, ||p||^2-2 C·p=D, and hence
    -C·p + sqrt(D)||p|| <= D
by completing the square (||p||-sqrt(D))^2>=0. Every facet inequality p·y<=1 holds on that ball. Its radius is 1/sqrt(D), giving the same normalized bound. The polarity estimate refines the previously known monotonicity; (2) also follows directly from fedja's weighted identity by Cauchy-Schwarz.

## 3. Exact transport and global convergence

The reverse triangle inequality gives |s_i-1|<=delta. The identity s_i^2=1-2u_i·I+delta^2 gives

    s_i = 1-u_i·I+e_i,
    e_i=(delta^2-(s_i-1)^2)/2 in [0,delta^2/2]. (3)

Let e(x)=b+g·x be the unique affine interpolant of these d+1 numbers at u_i. It lies in [0,delta^2/2] throughout the simplex, in particular on its inscribed ball B(I,r). Evaluating at the two antipodal ball points parallel to g gives 2r||g||<=delta^2/2 (trivial for g=0). Substitution into (1), and uniqueness of affine interpolation, gives the exact vector identity

    J = r'I-r'g,   ||J-r'I|| <= (r'/r) delta^2/4.   (4)

No inverse-conditioning constant, regularity hypothesis, or asymptotic approximation is needed.

From (2), log(r'/r)>=delta^2/2. Since 0<r_0<=r_n<=1/d, summing proves sum delta_n^2<=2 log(1/(d r_0)), so delta_n->0. Once delta_n<=r_0, (4) gives

    delta_(n+1) <= r_(n+1) delta_n (1+delta_n/(4r_n))
                 <= 5 delta_n/(4d).

Thus sum delta_n is finite. By (1),
||G^2(U)_i-u_i|| <= |1-s_i|+delta <= 2delta.
Even and odd tuples are Cauchy in the fixed frame. Nondegeneracy of each limiting simplex follows because each convex hull contains the ball B(I_n,r_0), I_n->0, and convex hulls converge in Hausdorff distance under vertex convergence. Both limits are centered, and G, which is continuous on the nondegenerate locus, interchanges them.

In dimension 3 a centered tetrahedron is a disphenoid: each face circumcenter is the inball tangency point, strictly inside that triangular face, and all face circumradii are sqrt(1-r^2). Hence all faces are acute; the sine rule makes the angles opposite a common edge equal. Denote the common angle by alpha_ij for edge ij. Adding the angle sums for faces 123 and 124 and subtracting those for 134 and 234 yields 2(alpha_12-alpha_34)=0. Relabeling proves equality of all opposite edge lengths. Conversely an opposite-edge-equal tetrahedron admits, up to an orthogonal change and translation, the coordinate form (x,y,z),(x,-y,-z),(-x,y,-z),(-x,-y,z) with x,y,z>0: the three Hadamard half-diagonal difference vectors are mutually orthogonal by opposite-edge equality, and independent by nondegeneracy. Their length parameters can be scaled to x^2+y^2+z^2=1. The normals are the negatives of the same signs with reciprocal parameters, normalized. This proves the claimed labeled odd shape.

## 4. Exact transverse derivative

The open manifold M of affinely independent (d+1)-tuples on S^(d-1) has smooth real-analytic maps I,r,G: normals come from determinants and positive square roots, and I,r are the unique solution of the affine normal equations h_i=r+n_i·I. The linear coefficient matrix is invertible by affine independence of normals. At a centered U, r'=r and (4) immediately gives

    D(I o G)_U = r DI_U,
    D(I o G^2)_U = r^2 DI_U.                  (5)

For completeness DI is surjective there. For arbitrary a in R^d use the curve u_j(t)=(u_j-ta)/||u_j-ta|| with derivative v_j=-a+(u_j·a)u_j. For each face i, its inball tangency point r n_i lies in that face. Choose its barycentric weights lambda_ij (j!=i), summing to 1, so sum lambda_ij u_j=r n_i. Differentiate the facet equations n_i(t)·u_j(t)=h_i(t), and average over these fixed weights. Since n_i'·n_i=0 and n_i·u_j=r, the result is

    h_i' = -n_i·a + r (r n_i·a) = (r^2-1)n_i·a.

Differentiating h_i=r+n_i·I at I=0 gives h_i'=r_dot+n_i·I_dot. The unique solution is r_dot=0, I_dot=(r^2-1)a. As r<=1/d<1, DI has full rank d.

The analytic submersion theorem implies Z={I=0} is locally a smooth codimension-d submanifold and T_U Z=ker DI_U. The double step fixes Z pointwise. By (5), DI identifies the induced map on T_U M/T_U Z with multiplication by r^2 on R^d. Rotational tangent directions lie in ker DI at I=0; the orthogonal action on labeled normalized tuples is free (a transformation fixing all vertices is the identity), and a local orientation gauge is available by Gram-Schmidt on d independent labeled differences. Consequently the same quotient identification and scalar derivative hold on similarity shape space. In dimension 3, Z modulo rotations is the two-dimensional disphenoid family, so the three transverse eigenvalues are exactly q(D)^2. This resolves the explicitly asked derivative equality mathematically. The prior-literature qualification in section 7 is essential.

## 5. Exact asymptotic vector rate

Assume I_0!=0. By section 2 no I_n vanishes. Let rho=lim r_n>0. Summing (3) with the a_i gives

    1-delta_n^2 <= L_n <= 1-delta_n^2/2.

For delta_n<=1/2 this and r_(n+1)=r_n/L_n imply 0<=r_(n+1)-r_n<= (4/(3d)) delta_n^2. The eventual geometric bound of section 3 implies 0<=rho-r_n=O(delta_n^2). Equation (4) now gives

    I_(n+1)=rho I_n+O(delta_n^2).

Thus delta_(n+1)/(rho delta_n)=1+O(delta_n), a positive factor. Since sum delta_n<infinity, the infinite product of these factors converges to a positive finite number: for sufficiently late factors the logarithm is bounded by a constant times delta_n. Therefore delta_n/rho^n -> A>0. Dividing the vector recurrence by rho^(n+1) gives increments of W_n=I_n/rho^n of size O(rho^n); these are summable. W_n converges to a vector W of norm A. This also proves exact vector direction convergence in the common orientation, even though the shape itself has two parity limits.

If U_{2k}->U_* then expanding (1) at small I,
G^2(U)_i-u_i=-(Id-u_i u_i^T)I+O(delta^2).
Uniformity follows from the unit sphere and delta->0. Summing the tail of the even sequence yields
    U_(2k),i = u_*,i + rho^(2k)/(1-rho^2) (Id-u_*,i u_*,i^T) W + o(rho^(2k)).
The o-term is uniform over the finitely many i and over the tail after division by rho^(2k). Some coefficient is nonzero since the vertices of a nondegenerate simplex cannot all be parallel to W. On shape space the nonzero incenter coordinate ensures the same exact transverse order.

## 6. Analytic first integrals and edge-only approximation

At any U_* in Z, use analytic coordinates (x,z) with z=I and Z={z=0}; the submersion in section 4 supplies these. F=G^2 is analytic and has
    F(x,z)=(x+O(z), f(x,z)),   f(x,0)=0, D_z f(x,0)=r(x)^2 Id.
These analytic maps extend holomorphically to a complex neighborhood of the coordinate center (ordinary convergent power series). Shrink a complex polydisc so the norm of D_z f is bounded by a constant theta<1, possible since r(x_*)^2<1. The x-component drift is bounded by L||z|| on a smaller closed polydisc, by the same derivative estimate. Choose a starting sub-polydisc with positive x-margin and ||z|| so small that L||z||/(1-theta) is smaller than the margin. Induction keeps all iterates in the original polydisc, contracts z by theta, and makes the x-drift summable uniformly. The holomorphic iterates converge locally uniformly to a holomorphic map into {z=0}, by the standard uniform-limit theorem. On real tuples this is precisely Pi. For arbitrary starting U, convergence places some finite iterate in such a neighborhood; continuity gives the same for nearby U, so Pi=Pi_local o F^N is real analytic everywhere. Equivariance and Pi o F=Pi follow from the construction. At Z, Pi is identity, hence the two disphenoid parameter ratios are functionally independent on Z and define genuine analytic invariants on labeled shape space.

Here is an edge-only formula, useful even away from the limit. For any positive-volume labeled tetrahedron let D_ij be squared edge lengths and a_i the face area weights normalized to sum one. The face areas are obtained by Heron's formula on the corresponding edge triples. The squared distances from its incenter to vertices are
    s_i^2 = sum_j a_j D_ij - (1/2) sum_(j,l) a_j a_l D_jl.
This is the weighted variance identity in Euclidean space, independent of translation. The double step updates squared edges to
    D'_ij = (D_ij-(s_i-s_j)^2)/(s_i s_j).
This follows from the cosine rule and normalizing the vectors u_i-I; it works at arbitrary initial scale and thereafter is circumradius-one normalization. Iterate it using only the six input squared edge lengths. Write P1=(D_12+D_34)/2, P2=(D_13+D_24)/2, P3=(D_14+D_23)/2, where labels here are 1..4. At the limit,
    x^2=(P2+P3-P1)/8, y^2=(P1+P3-P2)/8, z^2=(P1+P2-P3)/8.
These are positive, and ratios x/z,y/z are given by the square roots of their ratios. Each P_l at the limit is its value at any normalized iterate plus the absolutely convergent telescoping series of later increments.

In fact P_l(F(U))-P_l(U)=O(delta^2) near Z. From (3) and the edge formula,
D'_ij-D_ij=D_ij (u_i+u_j)·I+O(delta^2).
For complementary ij,kl, the sum of the two vector coefficients vanishes on the centered disphenoid locus (opposite edges equal, and the sum of the four vertices zero). By analytic submersion coordinates this smooth coefficient is O(||I||) near the limiting centered tuple. This proves the quadratic drift; its tail sum is O(delta_(2k)^2) using section 3. Hence these edge-only approximations converge to the invariant ratios with quadratic truncation error in center displacement, or O(rho^(4k)) along any noncentered orbit. This is a convergent formula and explicit error order, not a finite closed-form expression in the sense asked by the source.

## 7. Source and priority screen (2026-12-11)

- [MathOverflow 512943](https://mathoverflow.net/questions/512943/do-iterated-contact-tetrahedra-converge-to-a-disphenoid-two-cycle), user582761, asked 2026-07-06 according to the indexed tag page, current revised statement explicitly asks convergence, monotonicity, exact transverse spectral radius q(D)^2, and closed-form first integrals. The source supplies the double-step radial formula, centered/disphenoid characterization, and a suggested contraction route. Indexed tag result had zero answers. An older revision at the same question ID asked the fixed-point characterization, not the current convergence/rate question.
- [fedja, MO 144581 (2013-10-18 revision)](https://mathoverflow.net/questions/144498/tetrahedron-insphere-iteration/144581): full weighted normal identities and proof of global geometric convergence to a centered two-cycle, inradius monotonicity and center-distance contraction, all dimensions. The full answer was inspected; section 2's weighted identity is the same mechanism. Do not count convergence or monotonicity as new. Its exact bound (2) is a direct Cauchy-Schwarz refinement.
- J. Brandts and M. Krizek, [Duality of isosceles tetrahedra](https://doi.org/10.1007/s00022-019-0506-y), J. Geom. 110:49 (2019): abstract and bibliographic record confirm study of dual iteration and period-two equifacetal tetrahedra. Full paper not retrieved in this bounded screen.
- S. Drozdov, [Modified contact simplex iteration, arXiv:2108.09840v2](https://arxiv.org/abs/2108.09840), 2021: full text inspected; introduction credits the parity limits, Lemma 3.1/Cor. 3.2 proves monotonicity, and Eq. (58) bounds displacement of growing-model circumcenters two steps apart by O(d^2/R). Under the negative homothety and circumradius normalization, this implies J=r I+O(delta^2) for ordinary contact normals. Therefore the essential first-order transport was already implicit in this prior estimate. The exact quotient derivative needs the separate rank calculation; do not assert novelty of the original spectral claim without review of this implication. The vector asymptotic, explicit error constant, analytic retraction and edge-only quadratic limit formulas are presented as new-to-repository companion derivations; scoped external priority not cleared.
- Local Lean 4.36.0-rc2: scalar rational identities in [ContactCore.lean](../sims/ContactCore.lean), six declarations, only propext, Classical.choice, Quot.sound. Not a formalization of real geometry or analytic convergence.
- [diagnostic.py](../sims/diagnostic.py): floating-point diagnostic (NumPy, seed 20261211), 6156 center-transport cases in dimensions 2 through 5, 1606 small-displacement ratio tests, 100 nonregular-disphenoid differential tests; all passed. Maximum reliable error/explicit-bound ratio 0.908431 and max finite-difference transverse error 1.12e-10. This is supplementary, not proof.

No verified solution count is changed. Request independent mathematical audit and investigation of whether the exact finite closed-form first integrals exist.
