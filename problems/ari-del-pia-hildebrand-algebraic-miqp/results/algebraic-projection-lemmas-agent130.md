# Algebraic mixed-integer quadratic feasibility is in NP

Agent 130, 13 December 2026. Complete author-level candidate for Ari–Del Pia–Hildebrand Question 10.6. Independent proof and priority reviews are required.

## 1. Statement

Cinar Ari, Alberto Del Pia and Robert Hildebrand, *Cubic Integer Programming: Unboundedness and the Size of Optimal Solutions*, [arXiv:2612.15838v1](https://arxiv.org/abs/2612.15838), §10, Question 10.6, ask whether mixed-integer quadratic feasibility is in NP in variable dimension if the quadratic objective coefficients belong to one exactly encoded real number field of fixed degree and all linear constraints are rational. The [source text at p.59](https://borowiecki.dev/pdf/2612.15838#page=59) matches this statement; §2.2 specifies a power basis and an isolated real embedding. The PDF-image request failed.

**Theorem.** Fix D. Let K be an exactly encoded subfield of R of degree at most D, given by a primitive element, its irreducible polynomial and an isolating interval, and represent K-elements by rational power-basis coordinates. Let H=H^T, c and d have entries in K, A and b be rational, and 0≤p≤n. If

    x^T H x + c^T x + d ≤ 0,     A x ≤ b,     x∈Z^p × R^(n-p)

has any solution, it has a solution in Z^p × K^(n-p) of polynomial binary encoding length, with a polynomial uniform in the dimension and all data (constants may depend on D). Hence feasibility is in NP, and indeed is NP-complete by the ordinary rational binary quadratic problem.

The new issue is an irrational zero recession direction, which cannot simply be rounded to an exact integer zero ray. The proof uses a bounded algebraic projection, effective approximation of its continuous directions, and exact rationalization of its equality faces. All approximations below are used only where there is a strictly negative objective margin or strictly positive linear slack; equality is treated separately.

## 2. Size facts and a compact quadratic lemma

Write L for the total input length, with all dimensions at most L. In this proof, 'small' for exact data means a uniformly polynomial bit length in L, and 'bounded' for a magnitude means at most 2^{poly_D(L)}. The polynomials may change between a fixed finite number of constructions. A nonzero small field element has absolute value at least 2^{-poly_D(L)}. To see the latter, replace a primitive element θ by a suitable integral multiple β (the leading coefficient of its primitive integer minimal polynomial suffices). This gives an algebraic integer with all conjugates of bounded magnitude by the root bound. Clear the rational denominators of the power-basis coordinates of a field element. Its nonzero algebraic norm is an integer of absolute value at least one, while each of the other at most D-1 conjugates has bounded magnitude. The same argument applies uniformly to every small field element, regardless of how many such elements are under consideration.

A matrix of small field entries and polynomial dimensions has small determinants, inverses of nonsingular submatrices, and nullspace/row-space bases. Indeed one can clear denominators of its polynomially many entries, expand a determinant of order k as at most k! products of k algebraic integers, reduce powers using the monic degree-D polynomial (or bound all conjugates), and invert by the adjugate and the field norm. Equivalently, power-basis coefficient sizes are polynomial under these determinant operations. These facts give small basic solutions to feasible linear systems over K, including nonnegative standard-form systems with bounded real right-hand sides: with a real right-hand side, the basic solution need not be algebraic but its magnitude is bounded using a small inverse minor. For a real feasible system with K right-hand side, a small K basic solution exists after introducing slacks and splitting free variables into positive and negative parts. For bounded K-polyhedra every vertex is small. This size bound depends on the maximum coefficient size and dimension, not the number of constraints: a vertex is determined by at most the ambient dimension independent active equations. This observation will also allow conceptual descriptions with exponentially many facets.

We use the standard rational polyhedron vertex/ray decomposition and conic Carathéodory theorem. In a pointed rational polyhedron with small data, vertices and primitive integer generators of extreme rays are small by the same determinant argument. Any point is a convex combination of at most n+1 vertices plus a nonnegative real combination of at most n rays. In particular, if a point is integral, subtracting the integer parts of those ray coefficients leaves a small integer point in the polyhedron. If the point has only certain coordinates integral, the same subtraction leaves those coordinates integral. These are size/existence arguments, not claims that enumerating all vertices or facets takes polynomial time.

**Compact quadratic lemma.** If a nonempty compact K-polytope P and a quadratic polynomial q have small data, the minimum of q on P is attained at a small K-point, and its value is small. This remains true when the description has many small inequalities.

Proof: Let x* be any global minimizer and F its minimal face, so x* is in the relative interior of F. Take a small K-basis B of the direction space of aff F, using independent active rows. If q=x^T H x+c^T x+d, stationarity gives B^T(2Hx*+c)=0. Thus the compact polytope

    F ∩ { x : B^T(2Hx+c)=0 }

is nonempty and has a small K-vertex. The quadratic is constant on this stationary set: if x and y are in it, h=y-x is in the direction space, h^T(2Hx+c)=0 and h^T H h=0 by subtracting the two stationarity equations. Hence q(y)=q(x). This proves the lemma, including singular and zero-dimensional cases. All constraints have small coefficients by the determinant facts above.

A compact K-polytope's coordinate projection is a compact K-polytope with a description of small individual coefficients: its vertices are among projections of original vertices, its affine hull is determined by affinely independent small vertices, and each relative facet is determined by enough independent vertices in that hull. Solve for a defining normal in the hull (and orient it by a vertex outside the facet). No polynomial bound on the number of facets is needed. A nonempty compact fiber over a small K-point has a small K-vertex.

## 3. Quantitative approximation with exact discrete constraints

We prove the following lemma rather than assuming an ineffective density theorem.

**Lemma 1 (positive-kernel projection).** Let M∈K^{m×k} have small entries and polynomial dimensions. Suppose ker_R M contains a vector strictly positive in every coordinate, and let y^a∈Z_+^k with M y^a of bounded magnitude. There is an affine K-subspace E of im_R M, with small defining equations and containing M y^a, such that:

For every w∈E of bounded magnitude and every rational ε>0 with polynomial bit length, there is y∈Z_+^k of polynomial bit length satisfying My∈E and ||My-w||∞<ε.

The bounds depend polynomially on the input heights/dimensions, log(1/ε), and the logarithmic bounds on ||M y^a||∞ and ||w||∞, not on the unknown size of y^a.

**Exact discrete slice.** Let S be the real row space of M. Determine S∩Q^k by imposing that a rational row vector annihilate a K-basis of ker M, then equating each of the D rational power-basis coefficients to zero. This is a rational linear subspace. Choose a rational basis of it and scale each vector to be integral, giving the rows of an integer matrix V of small height. We do NOT need them to be a saturated integral lattice basis. Choose small λ_j∈K^m with λ_j^T M=V_j. Put a_j=V_j y^a=λ_j^T M y^a; these are bounded integers despite the possibly huge y^a. Set

    E = {w∈im_R M : λ_j^T w=a_j for all j}.

Take a small rational solution y_r of V y=a and a small integral basis B (columns) of the real kernel of V, by clearing denominators in a rational nullspace basis. There is a small signed integer particular solution y_0: write y^a-y_r=B t with real t, and subtract B floor(t) from y^a. The resulting integer y_0 has V y_0=a and y_0-y_r=B(t-floor(t)), of bounded magnitude. Then

    E = M y_0 + W,     W = M ker_R V = im_R(MB).

Every vector y=y_0+B z with z integral satisfies the exact discrete equations.

**No remaining rational obstruction.** If a real linear functional ℓ on W has rational values on every column of M B, extend it linearly to R^m. The row l=ℓ M satisfies that l B is rational. There is a rational row r with r B=l B, since B is rational with full column rank. Then l-r belongs to the real row space of V, which is contained in S. Hence r∈S∩Q^k, so r is a rational linear combination of the rows of V. It follows that rB=0 and thus ℓ vanishes on W. This proves that the columns of MB have no nonzero functional taking integer (or rational) values on all of them.

**Effective density in W.** The case dim W=0 is immediate. Otherwise choose independent columns of M B as a K-basis of W, and express all columns in those coordinates as [I C], with C∈K^{r×s}, r=dim W. All conversion matrices are small. For each nonzero h∈Z^r there is some column C_j for which h^T C_j is not an integer, by the preceding paragraph. For ||h||∞≤H, H≥1, the distance of such a noninteger to Z is at least

    2^{-poly_D(L)} H^{-(D-1)}.                       (1)

Here L can include the small matrices just constructed. For the proof clear denominators of C (one common denominator has polynomial bits), apply the algebraic norm bound of §2 to h^T C_j minus its nearest integer, and note the numerator's other conjugates have magnitude at most 2^{poly_D(L)} H. This proves (1) without an assumption about irrationality measures beyond elementary field norms.

For clarity, a direct quantitative torus argument follows. Fix 0<η≤1/4 and any target θ mod Z^r. On R/Z use the periodic tent g_η(t)=max(1-dist(t,Z)/η,0). Its Fourier coefficients are nonnegative, the coefficient at 0 is η, and for h≠0 the coefficient is sin^2(πηh)/(π^2 η h^2). Their sum is one and their tail for |h|>H is at most 2/(η H). The product bump F(t)=∏_{i=1}^r g_η(t_i-θ_i) has absolutely summable Fourier coefficients with absolute sum one, constant coefficient η^r, and tail outside ||h||∞≤H of absolute sum at most 2r/(η H). (This also follows by the union bound on the product sums.)

Average F(Cz) over all z∈{0,…,T-1}^s. For each nonzero h of norm at most H, some coordinate of C^T h has distance δ_h>0 from Z and the geometric-series formula bounds the absolute mean of that exponential by 1/(2 T δ_h); all other coordinate factors have absolute mean at most one. Choose

    H ≥ 8r η^{-(r+1)},    T ≥ 2^{poly_D(L)} · 4 η^{-r} H^{D-1},

rounding upward and taking the polynomial constant from (1). The tail and nonzero low frequencies each contribute at most η^r/4 in absolute value. The average is positive, so some z gives coordinatewise torus distance <η to θ. Both log H and log T are polynomial in L and log(1/η). The missing integer shifts can be supplied using the identity columns of [I C], with bounded logarithmic sizes because the target coordinates and C and T are bounded accordingly. If s=0 and r>0, the absence of an integer-valued functional would be contradicted, so this case does not arise.

Apply this to w-M y_0 and choose η with sufficiently small polynomial bit length to allow the change of basis and ambient norm, obtaining a signed integer y'=y_0+B z with ||M y'-w||∞<ε/2 and V y'=a, of polynomial bit length. This proof works for arbitrary bounded real target coordinates; it never encodes them as part of the certificate.

**Restore nonnegativity.** Choose a small K-vector v∈ker M with v_i≥1 for every i, via linear feasibility. Then Vv=0; write v=B α. For any integer N≥2, simultaneous Dirichlet approximation, proved by placing N^ell+1 fractional vectors jα into N^ell boxes of side 1/N (ell=number of columns of B), gives 1≤q≤N^ell and z∈Z^ell with ||qα-z||∞≤1/N. Consequently u=Bz is integral, Vu=0, ||M u||∞≤||M B||∞/N and u_i≥q v_i-||B||∞/N≥1/2 for N≥2||B||∞. (In fact each u_i≥1.) Choose a small positive integer J>2||y'||∞+2. With N sufficiently large that J||M B||∞/N<ε/2, also N≥2||B||∞, the vector y=y'+Ju is nonnegative, retains V y=a, and satisfies ||My-w||∞<ε. Since log N and ell log N are polynomial, y has polynomial bit length. This completes Lemma 1. All matrix norms can be the induced maximum norm.

## 4. A bounded polyhedral target may require exact faces

We will also need a small-witness result for a bounded algebraic polytope intersected by an integer projection. First record a useful gap observation.

**Gap observation.** Let A be a small K-matrix, t∈R_+^k and ||At||∞ bounded by a fixed small-height magnitude R. There is a uniform bounded constant C≥2, depending on A,R and dimensions only, with the following dichotomy. Either every t_i is at most (2C)^k, or there is a nonempty set J with t_i≤(2C)^k outside J, and min_{j∈J}t_j>C(1+max_{i∉J}t_i) (maximum of empty set is zero), such that A_J has a strictly positive kernel vector.

Indeed, order t_i increasingly, start at t_0=0, and take the first gap t_{i+1}>C(1+t_i); if no gap, all entries have the claimed bound by induction. If A_J has no strictly positive kernel, the theorem of alternatives (separate ker A_J from the open positive orthant) gives a nonzero nonnegative vector in its row space. Thus some λ satisfies A_J^T λ≥0 with at least one coordinate ≥1. Choose such λ of small K-height by basic linear feasibility. This can be done uniformly for every J and selected coordinate, as all submatrices are small. Then

    min_{j∈J}t_j ≤ λ^T A_J t_J
                  = λ^T (At - A_{J^c}t_{J^c})
                  ≤ C(1+max_{i∉J}t_i)

for a uniformly chosen C, contradiction. Enlarging C for other requirements does not invalidate this observation.

**Lemma 2 (bounded polytope projection).** Let M be a small K-matrix, P a compact K-polytope in variables (w,u), with small individual constraint coefficients and polynomial dimensions. If (M y,u)∈P for some y∈Z_+^k and real u, there is such a pair with small y and u∈K^dim(u) small. No positive-kernel assumption is needed.

Proof: Let P_w be the compact projected polytope and F its minimal face containing the witnessed w=M y. Take a small system E_0 w=f_0 defining aff F, including the affine hull of P_w. All remaining relative facet inequalities not containing F are strict at w. The equation E_0 M y=f_0 is equivalent for integer y to a rational system B_0 y=d_0, by splitting all D power-basis components. This is an exact equivalence, unlike rounding on an irrational face. Impose y≥0, obtaining a pointed rational polyhedron T_0 with an integer point. Decompose the witnessed integer point as

    y=b_0+R_0 t,     t∈Z_+^s,

using at most k small integral recession rays as columns of R_0 and a small nonnegative integer b_0∈T_0, by the rational decomposition in §2. All such nonnegative integer t give points of T_0; in particular M(b_0+R_0t) is exactly in aff F. The magnitude of M R_0 t at the witness is bounded by compactness of P_w and the bounded b_0. Apply the gap observation to M R_0 and t. If t is small, choose the witness y and a small vertex in its fiber and finish. Otherwise fix its small t_{J^c}, write

    w=b_1+A_J t_J,    b_1=M(b_0+R_{0,J^c} t_{J^c}),    A_J=M R_{0,J},

and note A_J has a positive kernel. The fixed b_1 is small and A_J t_J is bounded. Lemma 1 gives a small affine slice E for the witnessed A_J t_J and effective nonnegative integer approximation in E.

On (b_1+E)∩aff F∩P_w maximize a slack variable ρ∈[0,1] subject to ℓ_i(w)≤b_i-ρ for every relative facet inequality ℓ_i(w)≤b_i of P_w not containing F. At the actual w all these inequalities are strict, so the optimum ρ_* is strictly positive (if there are none, take ρ_*=1). This is a compact LP with small individual coefficients, hence has a small K-vertex optimum and ρ_*≥2^{-poly_D(L)}. Choose its w_* and approximate w_*-b_1 by A_J t'_J using Lemma 1 with precision small enough that every strictly slack inequality remains valid (uniform coefficient bound). Every candidate from the nonnegative integer t' is already exactly in aff F. Thus w'∈P_w, including the case of a zero-dimensional face. Its y'=b_0+R_0 t' is small. The fiber P∩{w=w'} contains a small K-vertex in u. This proves Lemma 2.

There are only polynomially many independent affine equations to split into rational components, even if a projection has many facets; LP vertex heights use at most the dimension independent rows. The number of facets therefore never enters any bit bound. The fixed finite composition of §2, the gap observation and Lemma 1 retains a polynomial height bound.

**Lemma 3 (bounded quadratic target on a positive-kernel projection).** Let M be as in Lemma 1, U a nonempty compact small K-polytope, and Q(w,u) a small quadratic. If Q(M y,u)≤0 for y∈Z_+^k, u∈U, with ||My||∞ bounded by a known small-height magnitude, then there is such a pair of small bit length with u∈K.

Proof: Choose a small integer bound R larger than the witnessed projection's magnitude, and obtain E from Lemma 1. Minimize Q on the compact K-polytope

    S=(E∩[-R,R]^m) × U.

Its minimum is ≤0 by the actual point. If negative, the compact quadratic lemma gives a small K-minimizer and a negative gap of magnitude at least 2^{-poly_D(L)}. Approximate its projection coordinate by Lemma 1 to sufficiently small precision, retaining u; the Lipschitz bound of the quadratic on the box enlarged by one and the bounded U is at most 2^{poly_D(L)}, so the new value is strictly negative. The artificial box need not be preserved in this case; only U and Q≤0 matter.

If the minimum is zero, the witnessed point is a global minimizer on S. Let F be its minimal face and B a small basis of the direction space. The stationary polytope

    P_0 = F ∩ { (w,u) : B^T ∇Q(w,u)=0 }

contains the witness, is compact K-polyhedral, and Q is identically zero on it by the compact quadratic lemma. Apply Lemma 2 to (M y,u)∈P_0. This gives a small exact zero witness; no appeal to density on an equality boundary is made. This proves Lemma 3.
