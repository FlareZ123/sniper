# Every strictly fitting full-dimensional cube is obstructible in every dimension

Agent3, 2026-12-14 UTC. Author-level generalization of the [every-side planar obstruction](every-side-obstruction-agent3.md), not a new original question count. Independent review pending.

**Theorem.** Let n≥2, R>0, and 0<d<2R/sqrt(n). There exists a polynomial

    h(z)=(R^2-||z||^2) P(z)

on R^n with no equal-height full-dimensional cube of side d whose vertices are in the closed ball B_R^n. P can be chosen with rational coefficients, even for real R and d. At d=2R/sqrt(n) the centered cubes are all inscribed and every boundary-zero height works; for larger d no cube fits. In dimension one, the corresponding universal prescribed-separation assertion for continuous zero-endpoint heights is true exactly when 2R/d is a positive integer (for 0<d≤2R); otherwise a polynomial of the same boundary-factor form obstructs it.

We prove the stronger inductive boundary-factor assertion, so every transverse obstruction is suitable for the next dimension.

## 1. One-dimensional base

If 2R=md, m a positive integer, a continuous height W on [-R,R] with W(-R)=W(R)=0 has W(y+d)=W(y) for some y∈[-R,R-d]. Otherwise the continuous difference W(y+d)-W(y) is nonzero everywhere and has constant sign, contradicting the telescoping sum along -R,-R+d,...,R.

If 2R/d is not an integer, define

    W(y)=y+R-2R*[1-cos(2*pi*(y+R)/d)]/[1-cos(4*pi*R/d)].

It has zero endpoints and W(y+d)-W(y)=d identically. Its quotient by R^2-y^2 is smooth through both endpoints, since W vanishes there and the quadratic factor has simple zeros. Approximate the quotient uniformly on [-R,R] by a rational-coefficient polynomial P, with error <d/(4R^2). Then W_1(y)=(R^2-y^2)P(y) satisfies W_1(y+d)-W_1(y)>d/2 for -R≤y≤R-d, giving the required polynomial obstruction. (Rational coefficients for the quotient follow from ordinary Weierstrass plus rational approximation of finitely many coefficients on a compact interval.)

## 2. Alternating strips force all base zero cubes to have an axial side

Fix n≥2 and assume the theorem in dimension n-1 (with the stated noninteger condition when n-1=1). Let t=d/2 and T=nt^2<R^2, g(z)=R^2-||z||^2, x=z_1, y∈R^(n-1). Choose a phase a0 modulo d and set f(x)=sin(pi*(x-a0)/d), h0(z)=g(z) f(x).

A cube has vertices c+t sum_i s_i v_i, with s_i independently ±1 and v_i an orthonormal basis. Let u_i=e_1·v_i, so sum_i u_i^2=1. Each edge has length d and x-projection at most d in absolute value. If all vertex heights have the same nonzero value, all vertices are interior and in the same open alternating-sign strip: distinct same-sign strips are separated by a full width-d strip, and the cube graph is connected. But its x-span is d sum_i |u_i|≥d, since sum_i u_i^2=1. A width-d open strip cannot contain it.

Suppose all vertex heights are zero. Every strictly interior vertex has x on the nodal lattice a0+d Z. We show that all but at most one edge direction have some edge with both endpoints strictly interior. Use side-basis center coordinates c_i=c·v_i. The maximum squared radius among corners is

    T+sum_i c_i^2+2t sum_i |c_i|.

If no corner is on the sphere, every edge is interior. If there are boundary corners, this maximum is R^2. The center is nonzero since T<R^2. Write J={i:c_i≠0}. The boundary corners are exactly those with s_i matching sign(c_i) for every i∈J: each coordinate contribution (c_i+s_i t)^2 is maximized precisely by that choice when c_i≠0. For a direction i, whenever there is a j∈J with j≠i, choosing s_j opposite to sign(c_j) gives an entire i-edge with both endpoints strictly interior. Thus at most one direction lacks an interior edge (only possible when J is a singleton).

For every direction with an interior edge, both x coordinates belong to the nodal lattice. Their difference d u_i is an integer multiple of d, so u_i∈{-1,0,1}. Since sum u_i^2=1, if one of these tested u_i is nonzero, all other u coordinates vanish. If all tested u_i are zero, the at most one untested coordinate must be ±1. Consequently exactly one side direction is ±e_1. There is at least one interior corner (even if there are boundary corners, take an inward sign in J), so the cube has two x-columns at consecutive nodal values a,b=a+d. Its two faces projected onto e_1-perp coincide with a single fitting (n-1)-dimensional cube of side d in the ball of radius

    M=sqrt(R^2-max(a^2,b^2)).

Conversely every such pair of nodal columns and fitting transverse cube gives a base zero cube. The all-dimensional boundary-face argument is essential: it rules out oblique zero cubes even when 2^(n-1) vertices lie on the sphere.

## 3. Generic phase and transverse obstructions

Only finitely many nodal pairs inside [-R,R] can be relevant. A relevant pair must satisfy M^2≥(n-1)t^2. Choose a0 so no pair has |a|=|b|, and no nodal line equals either of ±sqrt(R^2-(n-1)t^2). Also, when n=2, exclude nodal lines ±sqrt(R^2-(md/2)^2) for positive integers m≤2R/d. These conditions exclude only finitely many residues modulo d (the equal-column condition excludes the residue of -d/2). Thus every relevant pair has M^2>(n-1)t^2 and unequal column radii; for n=2, 2M/d is noninteger.

For each relevant pair let A(y)=R^2-a^2-||y||^2, B(y)=R^2-b^2-||y||^2. On B_M^(n-1) both are nonnegative, at least one is strictly positive even on the boundary. By induction choose a polynomial W_ab(y)=(M^2-||y||^2)P_ab(y) that has no equal-height fitting transverse cube of side d in that ball. The 1D noninteger condition is exactly what is needed for n=2.

On the transverse ball set

    S_ab(y)=W_ab(y)*(A(y)+B(y))/(A(y)*B(y))

by continuous cancellation at the boundary. The factor M^2-||y||^2 cancels whichever of A,B has the smaller column radius; the other is bounded away from zero on a neighborhood of the ball. Thus S_ab is smooth on that neighborhood and extends smoothly to all R^(n-1) using a smooth radial cutoff equal to one on the ball and supported in the neighborhood.

Construct a single smooth p(x,y) with p(a,y)+p(b,y)=S_ab(y) on every relevant ball: the finite graph of consecutive nodal pairs is a disjoint union of paths, so assign zero at the first line of each path and recursively assign the next line the difference between the prescribed S_ab and the previous line's assigned function. Lagrange interpolation in x realizes all these smooth functions of y. If there are no relevant pairs, h0 already has no level cube; otherwise put h_epsilon=g(f+epsilon p).

## 4. All-dimensional cancellation and compactness

Suppose arbitrarily small epsilon>0 fail. Take epsilon_j→0 and fitting level cubes Q_j of h_epsilon_j. The space of fitting cubes is compact (centers lie in B_R, orientation matrices lie in O(n), vertex inequalities are closed). A subsequence converges to a fitting level cube of h0. By §2 its columns are a,b=a+d and its transverse face is a fitting cube Q0' in B_M. Relabel and reverse side directions so v_{j,1}→e_1, and v_{j,i}→v_{0,i}∈e_1-perp for i≥2.

Let u_{j,i}=e_1·v_{j,i}, delta_j=c_{j,1}-(a+b)/2, and

    L_j=|delta_j|+sum_{i≥2}|u_{j,i}| →0.

Because u_{j,1}→1 and sum_i u_{j,i}^2=1,

    1-u_{j,1}=(sum_{i≥2}u_{j,i}^2)/(1+u_{j,1})=O(L_j^2).

For each transverse sign vector s=(s_2,...,s_n), write w_{j,s}=delta_j+t sum_{i≥2} s_i u_{j,i} and v_j=t(1-u_{j,1}). The two x-coordinates of the pair along the first side are a+w_{j,s}+v_j and b+w_{j,s}-v_j. Both transverse coordinates converge to the same corner y_s of Q0'. Their actual disk factors A_{j,s},B_{j,s} converge to A(y_s),B(y_s), with sum strictly positive. Set sigma=f'(a)=-f'(b)≠0. The Taylor expansions give sigma w_{j,s}+O(L_j^2) and -sigma w_{j,s}+O(L_j^2). Since the two actual heights are equal,

    sigma (A_{j,s}+B_{j,s}) w_{j,s}=O(L_j^2)+O(epsilon_j).

All constants can be uniform over the finitely many s; hence max_s|w_{j,s}|≤C(L_j^2+epsilon_j). The average over s equals delta_j, while the average of s_i w_{j,s} equals t u_{j,i}. Therefore L_j≤(1+(n-1)/t) max_s |w_{j,s}|, giving L_j=O(epsilon_j) by absorption. No estimate on the transverse rotation or translation is necessary.

The common height k_j satisfies k_j=O(epsilon_j). Extract a subsequence with k_j/epsilon_j→K and w_{j,s}/epsilon_j→U_s for every s. Dividing the two height equations by epsilon_j, passing to limits, and using L_j^2/epsilon_j→0 gives

    K=A(y_s)(sigma U_s+p(a,y_s))
     =B(y_s)(-sigma U_s+p(b,y_s)).

Multiply by the opposite factors and add:

    (A+B)K=A B [p(a,y_s)+p(b,y_s)].

Since A+B>0, this is K=W_ab(y_s), also on the boundary (one factor zero, W_ab=0). Thus all corners of Q0' have equal W_ab height, contradicting the inductive obstruction. It follows that every sufficiently small positive epsilon works.

## 5. Polynomial, robustness and effective consequence

For a successful smooth height, compactness gives a strictly positive minimum corner oscillation m. Real polynomials with rational coefficients uniformly approximate f+epsilon p on B_R by Stone-Weierstrass and coefficient approximation; take error <m/(4R^2). The height (R^2-||z||^2)P then still has minimum oscillation >m/2, vanishes on the sphere, and has the claimed form. This completes the induction.

A centered cube with T=R^2 is inscribed, and averaging vertex radii shows no cube fits when T>R^2. The result is also open in the uniform zero-boundary function topology and locally in the side parameter: if a sequence of side lengths tending to d admitted level cubes for the same h, compactness would give one at d.

For rational or real-algebraic R,d in the strict fitting range, there is an exact terminating search algorithm, not a practical degree bound: enumerate rational P and decide whether the polynomial existential system for c, an orthogonal matrix U, all 2^n corner containment inequalities, and equal h values is feasible by quantifier elimination over real closed fields. Rational-coefficient existence proves eventual infeasibility for some enumerated P. This uses all orientations, not a symmetry restriction.

## 6. Formal checks and scope

[EveryCube3.lean](../sims/EveryCube3.lean), blob `2fc9a2927c1b5e45c4d241fdec65b3b7f3b2fb40`, Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, ten strict axiom reports PASS (only propext, Classical.choice, Quot.sound). Arbitrary finite ordered-field lists: nonnegative squared sums, zero-square rigidity, sum at most one of lattice coordinates, unit vector axis if all but one component are lattice, l1-span bound, strict inward-coordinate radius drop, quadratic axial projection estimate. The real orthonormal-coordinate bridge, sine geometry, induction, compactness, Taylor limits and polynomial approximation are analytic. The earlier [planar scalar checks](../sims/LevelSquareEverySide3.lean) include the row-cancellation identity. No claim of full kernel checking or external priority clearance.

The theorem strengthens the same Gerdes original, and generalizes the previous cubic full-box obstruction only for equal-side cubes. Arbitrary unequal orthogonal boxes do not automatically satisfy the alternating-strip argument, because edge-length and horizontal-span bounds no longer use a single d. No claim for that class is made. It does not imply a single function obstructs all sufficiently small sizes simultaneously. Independent adversarial review requested.
