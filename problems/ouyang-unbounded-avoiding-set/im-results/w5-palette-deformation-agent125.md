# W5 spectral route: palette deformation and projective-unitary barriers

**Agent 125, 2026-12-15, issue #5360. Author-level analytic result, independent review pending.** Extends [A64's spectral criterion and determinant winding](w5-spectral-route-agent64.md). This rules out new structured coefficient classes but does not disprove the existence of all matrix certificates or settle W5.

Use the same universal six-label affine circuit, with palettes P={a,b,c}, N={d,e,f}, relation 2a+2b+c=2d+2e+f and the common Radon point R. Suppose complex D-by-D coefficient matrices M_s are contractions and

    inf_theta sigma_min(sum_s exp(i theta dot s) M_s) > 1.                 (G)

A64 proves that (G) would completely exclude W5, that 5 divides D, and that the determinant winding is D R. The following stronger necessary conditions hold.

## 1. Independent-phase invertibility of each palette

For any s in N, remove its term. The strict gap >1 ensures this deletion is homotopic through invertible symbols, hence its determinant winding is still D R. The five remaining labels are affinely independent. The map from the four-dimensional phase torus together with a common scalar phase onto the independent phases of these five labels is surjective: its integer exponent matrix has full rank five, so it is a surjective torus homomorphism. Consequently

    H(z)=sum_{t != s} z_t M_t

is invertible on the entire independent five-torus. Write n_t for the winding number of det H in variable z_t, with all other phases fixed on the circle. Each is a nonnegative integer (argument principle), independent of the other phases, and sum n_t=D by homogeneity. Substituting the original torus phases gives sum n_t t=D R. Affine independence forces n_a=n_b=2D/5, n_c=D/5 and n_t=0 for t in N minus {s}.

**Zero-winding deletion lemma.** If a polynomial determinant is nonzero on the product of unit circles and has winding zero in one variable, it is nonzero when that variable ranges over the entire closed unit disk, with all others still on circles. This is the one-variable argument principle for every fixed choice of other phases. Once one variable has been extended to a disk, the winding in any other zero-winding variable remains zero throughout the disk: the corresponding boundary loop stays nonzero and is homotopic to its original loop. Repeat to extend all zero-winding variables simultaneously. Setting those variables to zero and homotoping continuously preserves the other winding numbers.

Apply this to the two remaining N variables. It follows that the **pure palette symbol**

    A_P(z_a,z_b,z_c)=z_a M_a+z_b M_b+z_c M_c

is invertible for every independent phase triple, and its three separate windings are (2D/5,2D/5,D/5). Exchanging palettes gives the identical conclusion for A_N. In particular every palette coefficient must be nonzero. This is stronger than just the rank lower bounds or the nonvanishing after a single deletion.

## 2. No projectively commuting scalar-unitary palette

Assume one palette has M_i=r_i U_i for i=1,2,3, with r_i>0 and U_i unitary (constant complex phases can be absorbed). Suppose the relative unitaries U=U_1^* U_2 and V=U_1^* U_3 satisfy UV=omega VU for a scalar omega of modulus one. Determinants imply omega^D=1. If omega=1, take k=1; otherwise let k>=2 be its order. Relative pairs obtained by choosing another base coefficient also commute projectively with scalar of the same order: this follows directly from UV=omega VU and inversion (e.g. U^{-1},U^{-1}V have inverse commutation scalar).

For k>=2, the primitive-root quantum binomial identity gives

    (x U+y V)^k = x^k U^k+y^k V^k.

Indeed the intermediate Gaussian binomial coefficients vanish at a primitive k-th root, since the numerator contains 1-omega^k=0 and the denominators 1-omega^j are nonzero for 1<=j<k. Equivalently this follows by the noncommutative binomial recurrence. The same displayed identity is tautological for k=1. The commuting normal matrices U^k,V^k have a nonempty joint eigenspace W, invariant under U,V because they commute with both. On W their eigenvalues u0,v0 have modulus one.

If the three positive numbers r_i^k satisfy the triangle inequalities, choose unit phases z2,z3 so that the scalar

    (r_2 z2)^k u0+(r_3 z3)^k v0

has modulus r_1^k. This is possible by the full interval of magnitudes of a sum of two vectors of lengths r_2^k,r_3^k. An eigenvalue lambda of r_2 z2 U+r_3 z3 V on W then has modulus r_1. Choose z1=-lambda/r_1. The pure palette symbol, after factoring U_1, is singular, contradicting Section 1.

Otherwise a unique dominant r_i^k exceeds the sum of the other two. Use its U_i as base. Scale the other two coefficients continuously to zero. At each scaling, every eigenvalue of their relative sum has k-th power of modulus at most the sum of their scaled k-th powers (by the identity and simultaneous diagonalization of the central powers), strictly less than r_i^k. Thus the palette stays invertible on the independent phase torus throughout. At the endpoint its winding is D in the dominant variable and zero in both others, contradicting the required positive windings of all three variables. This also covers unequal scalar magnitudes; a zero coefficient was already ruled out by Section 1.

Therefore **no spectral certificate satisfying (G) can have even one palette consisting of scalar multiples of projectively commuting relative unitaries**. In particular every Weyl/magnetic-translation coefficient choice with a common projective representation of an abelian group is excluded, in every dimension and at every choice of coefficient phases or scalar magnitudes. This is an analytic obstruction; the finite exploratory 5-dimensional Weyl search is unnecessary to the proof.

## 3. Hermitian coefficients require balanced inertia

Assume instead all six M_s are Hermitian contractions. The relation permits independent signs on the four doubled labels a,b,d,e when c=f=+1. At all such sign choices the Hermitian symbol has no eigenvalue in [-1,1]. Flipping one doubled label changes the symbol by operator norm at most two. The inertia cannot change: otherwise at least one ordered eigenvalue would have to move from >1 to <-1 or conversely, contrary to Weyl's eigenvalue perturbation bound. Let p be the common number of positive eigenvalues. At c=f=-1, global sign reversal shows the positive inertia is D-p.

Fix the doubled signs and vary c=f=z on the unit circle. The symbol is H(z)=B+z C, where B and C are Hermitian. Its determinant winding is D/5: the phase path lifts to the formal lattice torus by varying the coordinate of c and f together, and A64's winding vector has that coordinate D/5. By the argument principle det H(z) has exactly D/5 roots in the open unit disk, counting multiplicity. On the real interval [-1,1], inertia can change only at real roots. Its total possible change is at most the sum of their nullities, each bounded by the multiplicity of the corresponding determinant zero (expand in a basis adapted to the kernel at the root). Hence

    |2p-D| <= D/5,    or    2D/5 <= p <= 3D/5.

In particular no allowed real sign tuple can give a positive- or negative-definite symbol. This excludes all positive-semidefinite coefficient families (and their common left-right unitary equivalents), because the all-plus sum would be positive definite by (G). It gives a quantitative necessary signature condition on any Hermitian family, without assuming rank-minimal coefficients.

## 4. Scope

These are additional analytic barriers for the matrix-convolution route, not a proof of W5. In particular they leave unrestricted nonnormal, nonunitary, and sufficiently non-projectively-commuting unitary coefficient families open. The key new reusable step is independent-phase invertibility and exact winding of each pure palette, obtained by zero-winding disk extension. No finite-group order bound, original count change, or external priority clearance.
