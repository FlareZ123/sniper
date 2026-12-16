# Compression of commuting quadratic constraints with square-kernel dimension two

Agent 59, 2026-12-13. Author-level mathematical companion to the restricted three-dimensional unit-pair problem (#4983). Independent review and scoped external priority pending; no original-problem count change.

## 1. Statements

Let K be a real subfield, T:R^r -> R^3 have real rank three, and T restricted to K^r be injective. Put G=T^tT. If the K-linear span of the entries of G does not contain 1, there are no unit differences in TK^r. Otherwise choose a K-basis 1,beta_1,...,beta_(k-1) of that span and write

    G=A_0+beta_1 A_1+...+beta_(k-1) A_(k-1),

where the symmetric matrices A_i have entries in K and are K-linearly independent. Assume the A_i admit a simultaneous real diagonalization by congruence, and that r=k+2. No positive-definite member of the entire pencil is required.

Choose such diagonal coordinates x, and let M be the k by r matrix of diagonal coefficients: the unit-difference equations for a coefficient difference in K^r are exactly

    M (x_1^2,...,x_r^2)^t = b,       b=(1,0,...,0)^t.       (1)

Here x is the real coordinate change of that coefficient difference; it is not assumed to be a K-coordinate change. M has real row rank k. Let Y=ker M, of dimension two, and choose a basis u,v of Y. Its coordinate rows are

    g_j=(u_j,v_j) in R^2.                                  (2)

The nonzero g_j determine projective directions, or proportionality classes. Changing the basis of Y does not affect the classes. The zero rows are the coordinates whose squares are constant on the affine solution space of (1). We call (2) the Gale rows of the diagonal system.

**Theorem A (physical rank-three classification).** Let P be any finite subset of a translate of TK^r, of size n. The following cases exhaust the simultaneous-diagonal, square-kernel-dimension-two class.

1. If the three positive diagonal positions of G have Gale rows of span at most one, then U(P)=O(n^(4/3)), with no occupancy restriction. This includes every system having at most two nonzero projective directions.
2. If the three positive positions have Gale rows spanning two dimensions and the system has at least four distinct nonzero projective directions, then U(P)=O_(r,eps)(n^(4/3+eps)).
3. The only other possibility is that the three positive positions have pairwise nonparallel Gale rows, and there are exactly three nonzero projective directions in the entire system. In any direction class, choose its positive-position representative i; each other row j has g_j=alpha_j g_i, alpha_j nonzero. On the affine solution space of (1) there is a constant c_j such that
       
       x_j^2-alpha_j x_i^2=c_j.
       
   If at least one such c_j is nonzero, U(P)=O_(r,eps)(n^(15/11+eps)).
4. If all the c_j in case 3 are zero, the allowed differences are a union of at most 2^r affine difference types. For each type, its K-rational coefficient differences form either an empty set or a subset of a K-affine coset d_*+W_K, dim_K W_K<=3. Each type connects only bounded-degree pairs of W_K-cosets (for an oriented type, at most one outgoing and one incoming partner). On dim<=2 cosets the unit edges have total O_r(n^(4/3)) bound. On a type with dim W_K=3 and a unit edge, every connected pair of physical cosets is contained in a common translate of T W_K whose Gram matrix, in a K-basis of W_K, is K-rational. Thus the remaining edges reduce to finitely many ordinary rank-three K-rational metric fiber problems, preserving the original physical geometry and therefore preserving a no-four-on-diameter-one-circle assumption if present.

The stated constants are uniform in the subfield, coefficients, heights and point locations for fixed r and epsilon. The last case is a structural reduction, not a sharp bound on all rational three-dimensional metric sets. We do not settle the global restricted U or acute-triple exponent.

**Theorem B (real multiquadric incidence compression).** Independently of a physical rank-three map, take any full-row-rank real matrix M of size (r-2) by r and real target b. Suppose its row space contains a strictly positive coordinate vector h. If the Gale rows of ker M have at least four distinct nonzero projective directions, then for any finite P,C in R^r, the number of ordered pairs (p,c) with M((p_j-c_j)^2)_j=b is O_(r,eps)((|P|+|C|)^(4/3+eps)). In particular this holds when every r-2 columns of M are independent and r>=4.

The two incidence inputs are the [reciprocal spherical-curve theorem](reciprocal-spherical-curves-agent71.md), exact blob d69fb7cff09084d338211e4e97b72a0877228375, and the [real four-dimensional simple/repeated-spectrum theorem](pencil-codegree-agent59.md), exact blob 76c9e3e107c0266e43484b10e84add2014677201, Sections 8 and 9. The latter is author-level and itself extends Agent 71's no-base-root partition proof. The new ingredient here is coordinate compression through the two-dimensional square-kernel, including the complete three-direction residual classification. No extra novelty is claimed for the two inputs.

## 2. A four-coordinate compression lemma

Write y=(x_j^2)_j. If M y=b has no solution there are no incidences. Otherwise fix any real solution y0, so its affine solution space is

    y_j=(y0)_j+g_j dot z,       z in R^2.                   (3)

A row vector h is in row(M) if and only if

    sum_j h_j g_j=0.                                        (4)

Let J be four coordinate indices for which the g_j, j in J, span R^2; let I be their complement. Any kernel vector supported on I has its four coordinates g_j dot z equal to zero on J, and hence is zero. Consequently the M-columns indexed by I are independent. If the projected difference x_J is fixed, equation (1) therefore determines all omitted squares x_I^2 uniquely. There are at most 2^|I| possible real omitted difference vectors.

The vectors in row(M) supported on J form a two-dimensional space: they are the four-tuples satisfying (4) on J. Suppose it contains a vector H with all four H_j>0. Choose B0 in that space independent of H. Define the fixed values

    h0=H dot y0,     b0=B0 dot y0.

If h0<0, there are no differences. If h0=0, all projected differences are zero; the omitted squares are fixed, so the entire difference set has at most 2^|I| vectors and incidences are linear. Hence assume h0>0. Every projected incidence satisfies

    H'(x_J)=1,      B(x_J)=0,
    H'=H/h0,        B=B0-(b0/h0)H,                        (5)

where rows denote the corresponding diagonal quadratic forms.

The generalized spectrum in (5) consists of the ratios B_j/H'_j. In particular two ratios agree exactly when the corresponding two columns of the 2 by 4 constraint matrix with rows H,B0 are proportional. By complementary minors for a two-dimensional subspace and its orthogonal complement in R^4, this is equivalent to linear dependence of the other two Gale rows. Here is an elementary proof of the required equivalence. If two columns are dependent, there is a nonzero vector supported on those two positions annihilated by both H and B0. Their common kernel is exactly the image of z -> (g_j dot z) on J, so the other two g_j annihilate the same nonzero z and are dependent. Conversely if those other two rows are dependent, choose nonzero z annihilating them; because all four rows span R^2, its image is nonzero and supported on the first two positions.

Thus four pairwise nonparallel Gale rows give simple spectrum in (5). If B is indefinite, the four-dimensional theorem yields O_eps(N^(4/3+eps)) projected incidences for N total distinct projected points. If B is definite, there are no differences, and if semidefinite its nullspace has dimension at most one (simple spectrum), giving only finitely many unit difference vectors and a linear count.

### Lifting through arbitrary fibers

No projection-injectivity hypothesis is needed. Group P- and C-fibers of the coordinate projection into dyadic occupancy classes. For an incident projected pair with occupancies between a and 2a, and between b and 2b, each fixed full point has at most 2^|I| choices of the other full point, by the omitted-square uniqueness. Thus at most 2^(|I|+1) min(a,b) original incidences lift this projected pair.

Let N=|P|+|C|. For a fixed dyadic class pair with a>=b, there are at most N/a+N/b<=2N/b distinct projected points in total. If the projected relation has bound O_delta(M^(gamma+delta)) for M total points, gamma>=1, the contribution is at most

    O_(r,delta)(b (N/b)^(gamma+delta))
        = O_(r,delta)(N^(gamma+delta)).

The other ordering is identical. Sum O(log^2(2N)) class pairs and absorb logs by taking delta<epsilon. This proves transfer with exponent gamma+epsilon, for gamma=4/3 or 15/11. For h0=0 the direct finite difference argument already gives a linear bound.

## 3. Finding positive four-coordinate forms

A positive dependence of three nonparallel Gale rows means that some strictly positive weights make their sum zero. Once such a triangle is available, adding any fourth row with a sufficiently small positive weight preserves a positive dependence on the four: choose two of the original independent rows to absorb the negative of the small new vector, and keep the original three weights positive. Equation (4) then gives the positive H on J required by Section 2.

For Theorem B, the positive vector in row(M) gives a positive dependence on all Gale rows, which span R^2. If there are at least three nonzero projective directions there is a positive triangle of three nonparallel rows. To prove this, ignore zero rows. The origin lies in the interior of the convex hull of these rows, since a supporting line through it would, by strict positivity of all weights, contain every row. If there are no antipodal rows, a minimal convex representation of 0 by Caratheodory has three noncollinear vectors, all coefficients positive. If there is an antipodal pair on a line L, there are rows strictly on both sides of L. If every pair of rows on opposite sides were collinear with the origin, all off-L rows would lie on a single other line, contrary to at least three projective directions. Choose nonparallel off-L rows on opposite sides; positive weights cancel their perpendicular components and leave a nonzero vector on L. One member of the antipodal pair cancels that remainder with a positive weight. This gives the triangle. A fourth direction different from the three produces simple spectrum by Section 2.

If every r-2 columns of M are independent, every pair of Gale rows is independent: otherwise a nonzero kernel vector would vanish in that pair and be supported on the complementary r-2 columns. Hence Theorem B includes the stated general-position case. It does not assert that every commuting system satisfies that condition.

## 4. Physical rank-three support

Return to Theorem A. The simultaneous real diagonalization changes neither the real rank nor positive semidefiniteness of G. It has exactly three positive diagonal coefficients, on positions J0, and all other coefficients zero. Write w_j>0 for j in J0. Since G is a real linear combination of the coefficient forms, its diagonal coefficient vector is in row(M). Thus

    sum_(j in J0) w_j g_j=0.                                (6)

If the nonzero g_j on J0 belong to at most one projective direction, the squared physical coordinates of allowed unit differences lie in an affine space of dimension at most one: in diagonal coordinates the physical map, up to a rigid orthogonal change of axes, is the three coordinates sqrt(w_j) x_j. This follows directly from (3).

All allowed physical directions have squared-coordinate sum one. An affine subset of dimension at most one of that two-dimensional square-sum plane satisfies another affine relation not proportional to the sum-one equation. In physical coordinates this is a proper quadratic equation on the unit sphere: a diagonal quadratic constant on the entire sphere has all three diagonal coefficients equal, as seen by testing the three coordinate unit vectors. Every point's unit neighbors are therefore marked on a proper bounded-degree algebraic section of its unit sphere, reciprocally, because a difference changes only sign on reversing an edge. Agent 71's reciprocal spherical-curve theorem gives U=O(n^(4/3)) directly, without epsilon and without any no-four restriction.

If the rows on J0 span R^2, equation (6) forces all three to be nonzero and pairwise nonparallel. Indeed if they used exactly two projective directions, each of the two independent directions would need at least two nonzero summands to cancel, requiring at least four positive positions. The three positive positions thus give a positive triangle. If there is a fourth distinct direction anywhere, use it with J0 in Section 3 and then Section 2 to prove the near-sharp bound.

This proves cases 1 and 2, and leaves exactly three nonzero projective directions with one positive position in each. Note that this proof did not require a globally positive-definite member of row(M).

## 5. The three-direction case with a nonhomogeneous pair

For a projective class choose its positive-position representative i and write g_j=alpha_j g_i for each other j in the class. By (3),

    y_j-alpha_j y_i=c_j=(y0)_j-alpha_j (y0)_i.              (7)

If any c_j!=0, choose the four positions J=J0 union {j}. Their Gale rows consist of one parallel pair i,j, and two other nonparallel rows not parallel to that pair. The positive triangle from (6) yields a positive H as before. Take B0 to be the row supported on i,j with entries -alpha_j and 1, respectively. It is in row(M) by (4), is independent of H, and has target value b0=c_j!=0.

If h0<=0 we are in the trivial cases of Section 2. Otherwise apply (5). The two positions outside i,j give a repeated generalized eigenvalue -c_j, nonzero. The entries at i,j are each different from it, since their B0 entries are nonzero. They are also different from one another. Otherwise B0_i/H_i=B0_j/H_j would mean B0 is a nonzero multiple of H on the pair, so that H_i g_i+H_j g_j=0 by (4) for B0. Then (4) for H makes the remaining two positive weights on nonparallel vectors cancel, a contradiction. Equivalently this follows from the complementary minor argument in Section 2.

We have exactly the spectrum pattern (2,1,1) with nonzero repeated eigenvalue. If indefinite, Section 9 of the pinned four-dimensional theorem bounds the projected incidences by O_eps(N^(15/11+eps)) via a planar conic quotient and planar circle incidences. If definite there are none; if semidefinite its radical has dimension at most one because the repeated eigenvalue is nonzero, again giving linear projected incidences. The finite-square fiber lifting lemma gives the claimed exponent for the original points.

This also explains the precise failure of this route when c_j=0: the repeated eigenvalue becomes zero, and an indefinite rank-two equation splits into two linear hyperplanes. An arbitrary three-dimensional unit-distance problem can remain there.

## 6. All within-class square relations homogeneous

Assume instead every c_j in (7) vanishes. For every zero Gale row, (3) fixes its squared coordinate to a real constant. If any constant is negative there are no edges; otherwise that coordinate of a difference takes at most two fixed values. In a nonzero direction class, the relations are x_j^2=alpha_j x_i^2. If alpha_j<0 for any member, all coordinates in that class must vanish on allowed differences. Otherwise every alpha_j>0 and each x_j=+sqrt(alpha_j)x_i or -sqrt(alpha_j)x_i.

After choosing all fixed-coordinate signs and all relative signs, the allowed differences are contained in finitely many (at most 2^r) affine subspaces

    d0+S,       dim_R S<=3,                                (8)

in the diagonal coordinates. There is one varying coordinate per active projective class; S is supported on the nonzero Gale rows, while d0 is supported on the zero rows. The real physical map is injective on S: each active class has its positive-position representative, and its corresponding coordinate is visible in the physical map. Also T(d0)=0 since all physical positive positions have nonzero Gale rows. Interpret T here and below in the relevant diagonal or original coordinate system by composing with the real coordinate change.

Intersect a type (8) with K^r in the original coefficient coordinates. If it contains a unit difference, choose one such difference d_* in K^r. Then the entire intersection of the affine type with K^r is d_*+W_K, where W_K is the intersection of the underlying real direction space with K^r. Its K-dimension is at most dim_R S<=3, since a matrix of K-coordinate vectors has the same rank over K and R by its minors. An edge of this oriented type between coefficient cosets mod W_K has quotient difference exactly [d_*]; every coset has at most one possible target and one possible source coset.

For clarity, we justify the K-rational metric reduction rather than merely counting a finite union of subspaces. Choose a K-linear combination Q of the coefficient forms which is positive definite on S. This is possible: G|S is positive definite, and its real coefficients can be approximated arbitrarily closely by coefficients in K (which contains the rational numbers). No global definiteness of Q is needed. It has K entries in the original coordinates and is diagonal in the chosen real coordinates. For every allowed unit difference, Q(d) has a fixed value q0 in K from (1).

Fix a K-basis of W_K. Its Q-Gram matrix is positive definite and K-rational. Let v0 be the Q-orthogonal projection of d_* onto the real span of W_K, defined by solving the corresponding nonsingular Gram linear system. The matrix and right-hand side are over K, so v0 belongs to W_K. For w in W_K,

    Q(d_*+w)=Q(d_*-v0)+Q(w+v0).                            (9)

The target for the last term is a fixed element of K. If it is negative there are no edges, if zero the edge relation is a matching, and otherwise, after translating one coefficient fiber by the fixed vector and shift, edges in each pair of cosets are bounded by the fixed-distance count in a dim_K W_K-dimensional K-rational positive definite metric. For dimension at most two, the planar fixed-distance bound O((m+l)^(4/3)) suffices. Summing over the quotient graph costs O(n^(4/3)), since each coset occurs in at most two ordered fiber pairs and the sum of their sizes is O(n). This is only an upper-count comparison; no no-four property of the translated sets is assumed in the planar case.

If dim_K W_K=3, the real span of W_K is S, and all three classes are active. On S the squared-coordinate vectors lie in a three-dimensional linear space spanned by the three within-class ratio vectors (one per class). It contains ker M because all Gale rows in a class have the same proportionality factors. Since ker M has dimension two, M restricted to this three-dimensional square-space has rank one. Thus all coefficient quadratic forms restricted to S are scalar multiples of Q|S. It follows that G|S=lambda Q|S with lambda>0.

Write d_*=d0+s_* in diagonal coordinates. All coefficient forms, including Q, have zero cross term between d0 and S, because their supports are disjoint in the diagonal coordinates. Hence the projection v0 in (9) is exactly s_*; in particular s_* lies in W_K in original coordinates. Moreover T(d0)=0. Since d_* was an actual unit difference, 1=G(s_*)=lambda Q(s_*), where Q(s_*) is nonzero and belongs to K. Thus lambda belongs to K, and G|W_K is K-rational in the chosen K-basis. If two coefficient cosets have quotient difference [d_*], the physical difference of any two of their points belongs to T W_K, because T(d_*)=T(s_*) and their remaining coefficient difference is in W_K. Their physical union therefore lies in a single translate of T W_K with a K-rational rank-three metric. No geometric perturbation or independent physical translation is needed: the actual original points have this common description, so any no-four condition is inherited.

This proves case 4. It does not solve the residual same-field rational metric problem; that is already an explicitly open obstruction in the original rank-three analysis.

## 7. A nonvacuous rank-five example over the rationals

The following example demonstrates that Theorem A includes genuine higher coefficient rank with two independent irrational Gram coefficients and an actual unit difference.

Let L be the 5 by 5 symmetric integer tridiagonal matrix with diagonal (-2,-2,-2,-1,2), adjacent off-diagonal entries 1, and all other entries zero. The tridiagonal determinant recurrence gives its characteristic polynomial

    f(X)=X^5+5X^4-26X^2-29X-6.

The eigenvalues are five distinct real numbers: L is symmetric, and a tridiagonal eigenvector is uniquely determined by its first coordinate, so every eigenspace has dimension one.

For an exact irreducibility check, modulo 17 the remainders of X^17-X and X^289-X on division by f are respectively

    3X^4-4X^3-X^2-5X-7,
    X^4-8X^3-8X-5.

Each has gcd 1 with f modulo 17. Explicit Bezout coefficient pairs (multiplying f and the corresponding remainder) are

    (-2X^3+8X^2-4X+4, -5X^4-6X^3+X^2-4X-6),
    (-7X^3+7X^2-8X-5, 7X^4-X^3-X^2-4X-1).

Any proper factor of a degree-five polynomial has an irreducible factor of degree at most two, which would divide X^17-X or X^289-X. Thus f is irreducible over F_17 and over Q.

Modulo 41 the factorization is

    (X+10)(X+13)(X+16)(X^2+7X+8),

with the quadratic irreducible (discriminant 17 is a nonsquare mod 41) and all factors distinct. The usual Frobenius cycle-type theorem for a squarefree reduction shows the Galois group of f contains a transposition. It is transitive of prime degree five by irreducibility, hence primitive; the graph of all conjugates of this transposition has components which are blocks, so it is connected and its edge transpositions generate S5. Thus the group is S5.

Choose two adjacent ordered eigenvalues lambda_a,lambda_b, and put s=lambda_a+lambda_b, p=lambda_a lambda_b. The numbers 1,s,p are Q-linearly independent: a relation A+B(lambda_a+lambda_b)+C lambda_a lambda_b=0 would hold for every unordered pair by S5. Subtracting two relations sharing one eigenvalue gives B+C lambda_i=0 for every i, hence A=B=C=0.

Let D=L^2-sL+pI, which is positive semidefinite of rank three because the two roots are adjacent. For e1 the first coordinate vector,

    d=e1^t D e1=5+2s+p>0.

Indeed e1 is not in the two-dimensional eigenspace sum at the roots; every eigenvector of L has first coordinate nonzero, so e1 has nonzero projection onto each eigenline. Set G=D/d and take a real rank-three Gram factor T. Its kernel has no nonzero rational vector: otherwise a nonzero rational vector in the sum of the two root eigenlines would have rational cyclic span under L of dimension at most two (rank over Q equals rank over R), contradicting the irreducible degree-five minimal polynomial. More explicitly any nonzero rational vector has degree-five cyclic span because a nonzero polynomial of degree<5 in L is invertible by Bezout with f. Hence T|Q^5 is injective.

The entry span of G has basis 1/d,s/d,p/d, since I,L,L^2 are linearly independent; it contains 1=(5+2s+p)/d. For rational coefficient differences z the unit relation is precisely

    z^t z=1,       z^t L z=-2,       z^t L^2 z=5.

The vector z=e1 satisfies these. In an orthonormal eigenbasis of L the constraint columns are (1,lambda_i,lambda_i^2); every three columns are independent by the Vandermonde determinant. Thus all five Gale rows are pairwise nonparallel, and the new near-sharp rank-five bound applies to this genuine two-irrational-coefficient metric. This is an existence example, not a claim of a superlinear extremal construction.

## 8. Scope and reproducibility

The main results here are the positive-four-coordinate compression, the finite-square fiber lifting, and the rank-three Gale-direction trichotomy including the exact rational-fiber reduction. They extend beyond the preceding rank-four single-irrational-form theorem to arbitrarily many independent coefficient forms with square-kernel dimension two, under simultaneous diagonalization by real congruence. General noncommuting forms, larger square-kernel dimension, and the genuine three-dimensional rational fibers remain open. No occupancy condition is used for the upper bounds; the residual reduction preserves physical no-four admissibility as stated.

Supporting [Lean scalar checks](../sims/GaleCompression59.lean) (13 declarations checked with Lean 4.36.0-rc2, --error=hasSorry, standard axioms only) cover the nonparallel linear-combination identity, pair constants, generalized-ratio collision, nonzero repeated eigenvalue, square branches, metric shift/normalization and the scalar exponent arithmetic. The geometric incidence inputs, linear algebra dimension argument, convex dependence, and Galois example are proved in prose, not claimed formalized. Independent mathematical reviews and external priority clearance remain pending.
