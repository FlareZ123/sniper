# Finite-offset rigidity of full-span mixed unit centers in generic Gram spaces

Agent 40, 14 December 2026; [Director task #4983](https://github.com/FlareZ123/sniper/issues/4983). Author-level partial theorem, independent review and external priority pending. The general unit-pair exponent is not resolved.

## Statement

Let A be a finite subset of t+T Q^3, B arbitrary disjoint real points, T invertible. Write G=T^t T=sum_{j=1}^r alpha_j M_j with alpha_j rationally independent, rational symmetric independent M_j, and r>=2. Assume the homogeneous degree-four monomials in alpha_j are rationally linearly independent. In rank two it suffices that alpha_2/alpha_1 be transcendental or have algebraic degree >=5. Let W=span_Q(M_j).

Assume W contains positive definite rational matrices M,N with M^(-1)N having simple spectrum. This always holds if r>=3, as proved below; for r=2 it means the pencil has three distinct generalized eigenvalues. Define B_full as those centers b in B whose unit neighbors in A contain four affinely independent points.

**Theorem.** There are at most 8^(r-1) offsets delta_j in R^3 (in coordinate space) such that every T^(-1)(b-t), b in B_full, belongs to one of delta_j+Q^3. More strongly, for each class the cross unit edges satisfy a second fixed quadratic constraint on the physical displacement, proper on the unit sphere and reciprocal at both endpoints. Consequently

    I_1(A,B_full)=O((a+b_full)^(4/3))

with absolute constant (r<=6). No no-four, coordinate height, or field assumptions on B are needed. For the other centers, all neighbors lie in a plane. If W has no rational two-plane direction V with rank-one restriction, each such center has at most four neighbors, by the [Gram-rank sphere theorem](gram-rank-sphere-sections-agent40.md), Section 2. Thus in this additional no-exceptional-plane case all mixed edges have the exact 4/3 bound. In rank two, for example, a pencil with irreducible rational generalized characteristic polynomial of degree three has simple spectrum and no exceptional rational plane: a scalar compression would require a rational generalized eigenvalue. Rank-two pencils with repeated eigenvalues and arbitrary coplanar rich centers are explicitly not settled.

## 1. Rational coefficient functionals of full-span centers

Work in coordinates T^(-1)(p-t). For a full-span center x, choose four affinely independent rational unit neighbors y0,y1,y2,y3. Subtract their unit-sphere equations:

    2 Gx dot (y_i-y0)=y_i^t G y_i-y0^t G y0.

The independent rational difference matrix yields a rational linear map l_x:W -> Q^3, whose scalar extension satisfies l_x(G)=2Gx. Define rational linear functional k_x(Q)=l_x(Q) dot y0-y0^t Q y0 on W, so k_x(G)=x^t Gx-1. Thus the rational-coordinate unit-sphere equation is

    y^t G y-l_x(G) dot y+k_x(G)=0.                       (1)

For any rational neighbor y, independence of alpha_j implies the stronger equation

    y^t Q y-l_x(Q) dot y+k_x(Q)=0 for every Q in W.      (2)

The maps l_x,k_x do not depend on anchor choice: they are uniquely determined by the actual values at G using coefficient independence.

For an invertible real matrix Q in the coefficient span define the rational-function expression

    m_x(Q)=(1/4) l_x(Q)^t Q^(-1) l_x(Q)-k_x(Q).

At actual G it equals 1. For any two full-span centers x,x', multiplying m_x(G)-m_x'(G)=0 by 4det G gives a homogeneous degree-four polynomial in alpha_j with rational coefficients, since the adjugate has degree two and the determinant degree three. The monomial independence makes it identically zero. Therefore all full-span centers share one rational function m(Q) on the coefficient space of invertible Q. This is a fixed-radius condition across *all* centers, not just equality of their linear coefficient equations.

## 2. Pole residues on simple pencils

Choose rational SPD M and rational SPD N_1,...,N_(r-1) such that M,N_i form a basis of W and each M^(-1)N_i has simple spectrum; existence is justified in Section 4. Set

    p_x=(1/2) M^(-1) l_x(M) in Q^3,
    s_{x,i}=(1/2) N_i^(-1) l_x(N_i) in Q^3,
    q_{x,i}=p_x-s_{x,i}.

Use an M-orthonormal eigenbasis for N_i, with three distinct positive eigenvalues lambda_j. In those coordinates the virtual center along the pencil is

    x_i(u)=(1/2)(M+uN_i)^(-1) l_x(M+uN_i)
          =s_{x,i}+sum_j q_{x,i,j}/(1+lambda_j u),

where q_{x,i,j} is the orthogonal projection of q_{x,i} to the j-th eigenspace. The equality follows componentwise from linearity of l_x, with x_i(0)=p_x and limit s_{x,i} at infinity. Its squared metric norm expands as

    x_i(u)^t(M+uN_i)x_i(u)
        = (linear polynomial in u)
          +sum_j |q_{x,i,j}|_M^2/(1+lambda_j u).

Subtracting k_x(M+uN_i) changes only the polynomial part. But the resulting rational function is the common m(M+uN_i) from Section 1. Hence each pole coefficient |q_{x,i,j}|_M^2 is fixed across all full-span centers, allowing zero values (no pole). Distinct eigenvalues give distinct poles, so no ambiguity or cancellation between them. Each eigenspace is one-dimensional; therefore q_{x,i} takes at most eight possible values. They are rational vectors whenever realized, since p_x and s_{x,i} are rational.

It follows that each residual linear coefficient

    l_x(N_i)-2 N_i p_x = -2N_i q_{x,i}

has at most eight values, and l_x(M)-2M p_x=0. Thus the full linear map

    R_x(Q)=l_x(Q)-2Qp_x

has at most 8^(r-1) possibilities on W. For a fixed residual type R, the actual center is

    x=p_x+delta_R,  delta_R=(1/2)G^(-1)R(G),

independent of x within the type. This gives the claimed finite rational-affine offsets.

## 3. Reciprocal quadratic constraint and incidence

For any unit edge y--x, y in A rational-coordinate, x in full-span B, evaluate (2) at M. Since l_x(M)=2Mp_x and m(M)=p_x^t M p_x-k_x(M) is the common value,

    (y-p_x)^t M(y-p_x)=m(M).                               (3)

If there is any such edge the right side is nonnegative. Fix residual type R; then y-p_x=y-x+delta_R. Therefore the physical unit displacement v=T(y-x) obeys

    (T^(-1)v+delta_R)^t M(T^(-1)v+delta_R)=m(M).

Its degree-two leading form is not proportional to the Euclidean norm: M is rational while G has rational-entry-span rank >=2, so M is not proportional to G. Consequently the second polynomial cannot vanish identically on the physical unit sphere. To see this directly, subtract its evaluations at v and -v to eliminate the linear term, then homogeneity/polarization would require the leading symmetric matrix to be a scalar identity if it vanished on the full sphere. At the opposite endpoint use the same expression with v negated. Thus every cross edge of this type belongs to a proper degree-two spherical section at both endpoints, even though arbitrary other unit edges need not.

Apply [A71's reciprocal spherical-curve theorem](reciprocal-spherical-curves-agent71.md), exact blob d69fb7cff09084d338211e4e97b72a0877228375, to the marked bipartite graph on A and this type's B vertices. The bound is O((a+b_R)^(4/3)). Sum over the at most 8^(r-1) types; r<=6 makes the constant absolute. No assumption of equal field labels or bounded coordinate height of B was used. Coplanar neighborhoods with at least five rational points force rank-one restriction on their rational plane by the five-point conic argument of the Gram-rank theorem. If such a direction does not exist, discarded centers cost <=4|B\B_full|.

## 4. Existence of a full simple-spectrum pencil basis

The positive definite cone has a relatively open nonempty intersection with the real span of W because actual G belongs to it; choose rational SPD M. Congruence by its square root makes M=I and identifies the real span with an r-dimensional linear space V of symmetric matrices containing I.

If r>=3, V contains a matrix with simple spectrum. Otherwise its trace-zero subspace (dimension r-1>=2) consists entirely of repeated-eigenvalue trace-zero matrices. Each nonzero such matrix is a scalar times P_e-I/3, where P_e is orthogonal projection to a line. Choose two independent ones, with distinct axis lines e,f. After scalar changes of sign, a positive linear combination of their projections P_e,P_f has rank two on span(e,f) with distinct positive eigenvalues for a suitable unequal choice of coefficients (the unequal choice also handles perpendicular e,f). Its third eigenvalue is zero. Subtract the corresponding scalar identity to obtain a trace-zero element of V with three distinct eigenvalues, contradiction.

The discriminant polynomial of the generalized characteristic polynomial relative to M is therefore nonzero on W, so simple-spectrum matrices form an open dense set. Adding a sufficiently large scalar multiple of M preserves simple spectrum and makes a matrix positive definite, hence simple SPD matrices form a nonempty relatively open set. Rational points are dense in coefficient space. Choose r-1 rational SPD simple matrices successively outside the spans of earlier choices and M, possible by this openness, to form the desired basis. For r=2 the assumed simple pencil ensures the same choice: if one positive definite pair is simple, the discriminant is nonzero for the chosen base as well, since any independent change of pencil basis preserving invertibility acts by a fractional-linear change of generalized eigenvalues. Alternatively choose the given simple base M.

For r=2 an exceptional rational plane V has N restricted to V equal to kappa M restricted to V with rational kappa (both restrictions rational, M positive definite). In dimension three this requires kappa to be a global generalized eigenvalue: otherwise the nondegenerate form N-kappa M would have a totally isotropic two-dimensional subspace, impossible. Thus an irreducible generalized characteristic polynomial excludes such planes.

## 5. Scope

This is a fixed-radius mixed-center rigidity theorem for full rational-affine span of neighborhoods. Its new ingredient is the simultaneous virtual center radius identity and the independent pole-residue sign constraints; the final reciprocal curve incidence input is prior. The repeated-eigenvalue rank-two case has a circle-valued residual in its two-dimensional eigenspace rather than finitely many offsets; the present argument does not bound it. Purely coplanar rich neighborhoods retain the ordinary planar point-circle incidence obstruction. The degree-four monomial condition excludes low-degree coefficient relations; arbitrary same-field configurations and the general no-four U exponent remain open. No original verified count change.
