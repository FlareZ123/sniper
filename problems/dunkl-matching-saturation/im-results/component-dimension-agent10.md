# Exact component-size codimension for balanced co-bipartite graphs

Agent10, 2026-12-09; Issue #4343. **New author-level companion theorem.** This extends the exact characteristic-zero prism defect formula to every balanced two-clique graph whose crossing graph admits a perfect matching. For exactly three crossing components the dimension formula is proved over **every field**. It uses Agent94's component-completion theorem (independently mathematically accepted in balanced-cobipartite-agent10.md), and the block-identification kernel, proved again below for the present setting. No solution of unrestricted Problem 5.22 or new verified-original count is claimed.

## 1. Statement

Let G have 2k vertices in cliques A,B, each of size k. Its cross bipartite graph H admits a perfect matching. Number its connected components 1,...,c and let component i contain m_i vertices in each clique (balanced because of the perfect matching). Thus all m_i>=1 and sum m_i=k. Put C_k=binom(2k,k)/(k+1), the characteristic-free full perfect-matching dimension.

For a partition lambda=(a,b,d) with at most three rows (zero padding permitted), define

    h_lambda = o(b,a) o(d,b) o(0,d),

where o(L,U) is the number of odd integers in [L,U]. Let s_lambda be the Schur polynomial. Define the integer

    D(m_1,...,m_c)
      = [z_1^m_1 ... z_c^m_c]
          product_i (1-z_i^2)
          sum_{lambda: length(lambda)<=3} h_lambda s_lambda(z_1,...,z_c).   (1)

The formal power series is coefficientwise finite, and (1) is computable by an alternating sum of ordinary Kostka numbers.

**Theorem A.** In characteristic zero dim P_k(G)=C_k-D(m). Over every field dim P_k(G)<=C_k-D(m). In particular the defect depends only on crossing-component sizes in characteristic zero (Agent94 gives independence of crossing-edge shapes in every characteristic).

**Theorem B.** If c=3, equality holds in every characteristic and (1) simplifies to

    D(m_1,m_2,m_3)
      = #{(e12,e13,e23) in Z_(>=0)^3 :
           e12+e13 <= m_1-1,
           e12+e23 <= m_2-1,
           e13+e23 <= m_3-1}.                                           (2)

The cases c<=2 have zero defect by the all-field saturation theorem. The case m_i=1 for all i recovers the prior prism formula exactly, because the product (1-z_i^2) cannot contribute to squarefree multidegree and [z_1...z_k]s_lambda=f^lambda. The subsequent [four-component theorem](four-component-dimension-agent10.md) also proves equality for c=4, and the [large-characteristic extension](large-characteristic-dimension-agent10.md) proves equality for p>2k and arbitrary c. The remaining positive-characteristic equality gap is c>=5 and p<=2k. Finite rank checks below support it but do not prove it.

## 2. Component completion and a common exact kernel

By the independently checked theorem of Agent94, replace H by the complete bipartite blocks on each component, without changing P_k(G), even over the integers. Relabel an existing cross perfect matching as diagonal.

Write W=P_k(K_(2k)), V=P_k(G). Identify all original A-variables of component i to u_i and all B-variables of that component to v_i, keeping the two sides separate. Work with homogeneous 2-vector coordinates and brackets if desired; the original matching-polynomial space embeds faithfully by homogenization as in the earlier prism proof. Denote the identification map by pi. Let W_uv=[u,v] P_(k-1)(K_(remaining vertices)) for a pair of original vertices u,v.

For contiguous blocks of original vertices, the kernel of identification on W is the sum of W_uv over all pairs within a block. Indeed order the blocks contiguously and use the characteristic-free noncrossing perfect matching basis. A basis matching with an internal block pair vanishes. A noncrossing matching without an internal block edge has in each block closing flags followed by opening flags, since an opening followed by a later closing within the block would force an internal pair by the stack rule. Each factor joining different blocks contributes its leading term at the earlier block's first coordinate. Its specialized leading monomial has a first-coordinate exponent in each block equal to the number of opening flags there; its coefficient is a unit. This determines all original flags, hence the original matching. The nonvanishing images therefore have pairwise distinct leading monomials and are independent over every field. The vanishing basis elements belong to the asserted sum of W_uv, proving exactness. In particular dim pi(W) is characteristic-free.

Agent94's marked-pair absorption lemma, together with independent permutations along each component, implies that every W_uv with u,v in the same component and the same clique belongs to V: after using component completion it suffices to take the extra cross edge between their distinct paired labels. Hence ker(pi|W) subset V. Consequently

    dim(W/V)=dim pi(W)-dim pi(V).                                      (3)

Moreover pi(V)=pi(H_prism), where H_prism is the perfect matching span of just the two cliques and the chosen diagonal matching. Every matching in the completed graph is obtained from a prism matching by an independent B-label permutation within each component; after identification this permutation acts trivially. This argument proves image equality over every field. Neither of these reductions uses invariant-theoretic exactness in positive characteristic.

## 3. Exact determinant quotient in characteristic zero

Now work over C, which preserves ranks from any characteristic-zero field. Use the notation of the earlier prism manuscript, repeated here to specify the representations. Let U=C^2 with alternating bracket epsilon. A paired label slot is a 4-vector w in E=U tensor U, with invariant symmetric bilinear form Q(u tensor v,u' tensor v')=epsilon(u,u')epsilon(v,v'). The left/right SL2 x SL2 image is SO(E). Under diagonal SL2, E=L direct sum Z with dim L=1 and dim Z=3, the orthogonal scalar line and the symmetric-square representation. Let K=O(Z) act trivially on L. Its determinant character is denoted det; SO(Z) is its index-two kernel. The scalar coordinate t(w)=epsilon(u,v) is invariant under K.

Let T be the multidegree-(1,...,1) polynomial tensor space on the k original paired slots, J the ideal of four-column determinants on these slots, and J_ml its multidegree-(1,...,1) component. As proved in prism-dimension-agent10.md using the SL2 and orthogonal FFTs,

    W=T^(SO(Z)), 
    H_prism=T^K direct sum (J_ml)^(det).                               (4)

Here the det superscript denotes the det-isotypic subspace (not invariants under all K). For clarity, the prism span is generated by scalar t_i, pairings Q_ij, and four-slot volume forms on disjoint supports. The even part of T^(SO(Z)) is generated by scalar t_i and pairings of Z-components, available in the prism span because Q_ij minus a scalar multiple of t_i t_j is that pairing. The odd part consists precisely of determinant-ideal forms: every odd product contains a volume, and averaging a determinant-ideal expression with the det projector makes the complementary factors K-invariant and hence available in the prism span. This is characteristic-zero complete reducibility. This verifies (4) for the actual original polynomial span rather than assuming an arbitrary invariant-ring quotient.

On c formal independent E-columns let

    R=C[w_1,...,w_c],  J'=ideal of all four-column determinants,
    q_i=Q(w_i,w_i),  Q_0=(q_1,...,q_c).

Each column has 4 coordinate variables, and its multidegree is the i-th standard vector. The decomposable columns w_i=u_i tensor v_i are precisely the null quadric q_i=0 (q_i is a nonzero constant times the 2x2 determinant). The substitution of this column by the rank-one tensor u_i tensor v_i has image the equal-bidegree subalgebra and kernel (q_i), the ordinary Segre relation. For distinct columns these kernels add, so R/Q_0 is exactly the paired-column coordinate algebra.

The map from T first identifying paired slots in component i to one formal E-column surjects onto R_m (each coordinate monomial can be assigned to distinct original slots of its color). It maps J_ml onto J'_m: a four-slot determinant either repeats a color and vanishes or is a four-column determinant of distinct colors; any product of such a determinant with a monomial of complementary multidegree lifts by assigning one original slot per determinant color and distributing the remaining slots. Composing with R -> R/Q_0 still gives surjectivity onto the stated components, and agrees with pi on actual matching polynomials. These maps are K-equivariant: K preserves both the scalar/orthogonal split and Q, hence the rank-one quadrics. By exactness on each finite-dimensional isotypic component over C, (4) implies that pi(W) is the sum of trivial and det-isotypic parts of (R/Q_0)_m, while pi(V) contains the entire trivial part and exactly the det-isotypic part of the image of J'. Thus (3) becomes the exact dimension identity

    dim(W/V) = dim ((R/(J'+Q_0))_m)^(det).                            (5)

This is the essential bridge: the additional repeated-column rank-one relations must be included. Simply replacing standard tableaux by semistandard tableaux in the prism formula would be wrong.

## 4. The diagonal quadrics are a regular sequence

The generic determinantal ring S=R/J' is a Cohen-Macaulay domain (standard determinantal-ring theorem, Eagon-Northcott / Hochster-Eagon). For c<=3, J'=0 and the quadrics in distinct coordinate sets form a regular sequence directly. Suppose c>=4. The dimension of S is 3(c+1), since it parametrizes 4-by-c matrices of rank at most 3. We show the common zero locus of q_i in this determinantal variety has dimension at most 2c+3.

For a tuple of columns spanning a subspace H of dimension r<=3, consider H and then the c columns in H. This bounds the dimension of each rank stratum by the dimension of the corresponding Grassmannian stratum plus c times the dimension of the null cone in H.

- r=3: dim Gr(3,4)=3. A 3-space cannot be totally isotropic for a nondegenerate symmetric form on a 4-space (any totally isotropic subspace lies in its orthogonal complement, so dimension <=2). The restricted quadratic form is not identically zero; its null cone is a hypersurface of dimension 2, including degenerate cases. Bound 3+2c.
- r=2, not totally isotropic: dim Gr(2,4)=4 and the null cone has dimension 1. Bound 4+c<=3+2c.
- r=2, totally isotropic: the isotropic locus is a proper closed subset of the irreducible 4-dimensional Grassmannian, hence dimension at most 3; all columns may range freely in the 2-space. Bound 3+2c. (The sharper actual isotropic Grassmannian dimension is unnecessary.)
- r=1: at most 3 parameters for the line and c for its columns, hence <=3+2c.
- r=0: one point.

These are finite algebraic rank strata. Taking closures does not increase the maximum dimension bound. Since c equations in S reduce dimension by at most c (Krull's height theorem), their common locus has dimension exactly dim S-c=2c+3. Thus the ideal generated by the c homogeneous quadrics has height c. A homogeneous sequence of c elements of height c in this Cohen-Macaulay graded ring is a regular sequence: in the homogeneous maximal localization it is a partial system of parameters, and the graded regularity follows (or use the standard graded Cohen-Macaulay criterion). This establishes regularity, not merely an expected codimension claim.

Each q_i is K-invariant of multidegree 2e_i. Multiplication by it is injective on the previous quotient; the successive short exact sequences are K-equivariant. Taking det-isotypic dimensions, their multigraded Hilbert series is therefore multiplied by (1-z_i^2) for each quotient.

## 5. Evaluate the multigraded determinant character

The classical Cauchy decomposition of a generic determinantal coordinate ring gives, in characteristic zero, the column torus character of S as

    sum_{lambda: length(lambda)<=3} S_lambda(E*) * s_lambda(z_1,...,z_c).

One way to see the restriction on lambda is the ordinary Cauchy formula for the polynomial ring: the maximal-minor ideal removes exactly the summands whose partition has four rows, as in standard bitableaux straightening (or the multilinear Schur-Weyl proof followed by polarization). All other Schur modules occur with their usual column Schur polynomial.

The determinant-isotypic multiplicity in S_lambda(E*) for lambda=(a,b,d,0) equals h_lambda. Indeed the restriction E*=Z* direct sum L* interlaces highest weights, giving each S_mu(Z*) once with

    a>=mu1>=b>=mu2>=d>=mu3>=0.

The det multiplicity in S_mu(Z*) is one exactly when all three mu_i are odd, else zero. For completeness, with A=mu1-mu2, B=mu2-mu3, the SO3 trivial multiplicity from the three-variable Weyl character on weights (z,1,z^-1) is floor((A+B)/2)+1-ceil(A/2)-ceil(B/2), which is one iff both gaps are even, otherwise zero. The central -I in O3 then acts negatively exactly when mu3 is odd. This is the earlier prism character calculation. Count the independently interlacing odd choices to obtain h_lambda.

By section 4 the det Hilbert series of S/(q_i) is the product in (1). By (5) its multidegree m coefficient is the exact defect. This proves Theorem A in characteristic zero. The original matrix of matching-polynomial coefficients is integral; reduction modulo any prime cannot increase its rank, and field extension preserves rank. The full Catalan dimension is characteristic-free. Hence the lower bound on defect holds over all fields.

## 6. Three components: exact rank over every field

There are no four-column minors for c=3. In characteristic zero decompose w_i=l_i+v_i with scalar t_i and v_i in the 3-dimensional orthogonal space Z. The even orthogonal invariant ring on exactly three Z-vectors is the polynomial ring in the six Gram coordinates B(v_i,v_j), i<=j (arbitrary symmetric 3-by-3 matrices occur as Gram matrices over C). The det-isotypic component is freely generated over this ring by the triple determinant delta=det(v_1,v_2,v_3): the special orthogonal FFT supplies generators Gram and delta, and delta^2 is the Gram determinant, reducing every odd expression to delta times a Gram polynomial. There is no relation delta times a nonzero Gram polynomial since the coordinate ring is a domain and delta is nonzero. Including the independent t_i preserves this freeness.

The quadrics q_i set each diagonal Gram entry to a fixed nonzero constant times t_i^2. Exactness of taking det-isotypic parts therefore leaves a free delta module over the polynomial ring on t_1,t_2,t_3 and the three off-diagonal Gram entries. Its multigraded series is

    z1*z2*z3 / ((1-z1)(1-z2)(1-z3)(1-z1*z2)(1-z1*z3)(1-z2*z3)).

This gives (2) over characteristic zero by (5).

To prove the same defect over arbitrary fields, return to the block images in section 2. Write t_i=[u_i,v_i] and p_ij=[u_i,u_j][v_i,v_j]. In a completed graph matching, cross edges lie within colors. The residual A and B degree counts per color coincide. Any same-color within-clique edge specializes to zero; otherwise the three internal color-pair counts are uniquely determined by the common color degrees, as in section 1 of balanced-cobipartite-agent10.md. Thus pi(V) is spanned by exactly the monomials

    product_i t_i^r_i * p_12^e12 * p_13^e13 * p_23^e23,
    r_i>=0, eij>=0, r_i+sum_(j!=i)eij=m_i.                            (6)

Every admissible choice is attained, even by a prism matching: reserve r_i paired labels for vertical edges, then partition the remaining color labels into endpoint groups of the required sizes on each side and match corresponding color pairs independently.

These monomials are linearly independent over every field. Here is a division-free proof, working with formal parameters X,Y,Z (not evaluating at finitely many field elements). Specialize the homogeneous vectors to

    u1=(1,0), u2=(0,1), u3=(1,1),
    v1=(1+X,1), v2=(-1,Y), v3=(Z,1+Z).

Then t1=t2=t3=1, and direct bracket multiplication gives

    p12=1+Y+XY,
    p13=1+X+XZ,
    p23=1+Z+YZ.

The three p's are algebraically independent over every field: translate by 1, so their lowest-degree parts are respectively Y,X,Z. For a nonzero polynomial relation in the p's, translating the formal polynomial variables by 1 gives a nonzero polynomial; its lowest nonzero homogeneous part becomes the same nonzero polynomial under the invertible permutation (Y,X,Z), and higher parts cannot cancel it. This proves injectivity even in characteristic two. In (6) the exponents e determine the r uniquely; specialization t_i=1 thus gives distinct monomials in three algebraically independent p's. No linear relation is possible. Consequently dim pi(V) is the number of solutions of the weak inequalities e_ij+e_ih<=m_i, in **all** characteristics.

The dimension of pi(W) is characteristic-free by the noncrossing block kernel. The difference (3) therefore agrees with characteristic zero, where (2) was proved. This proves Theorem B. The argument also shows that the stated graph image basis is integral in the sense that it stays independent modulo every prime; the whole arbitrary-component-rank equality is not asserted.

## 7. Exact checks and formal evidence

The exact checker [component_dimension_agent10.py](../sims/component_dimension_agent10.py) computes (1) by horizontal-strip branching for Kostka numbers, and computes matching-space ranks independently using the original squarefree coefficient matrix on ballot rows (unit triangular full coordinates). Test graphs use the diagonal matching plus a directed path in each component, with both cliques complete; noncrossing matchings on the leftover clique vertices suffice for spanning. Binary ranks agree with (1) for every integer partition of k=1,...,8 (66 partitions). Ranks over F3,F5,F101 agree for every partition through k=6 (29 partitions times three primes, 87 checks). Formula (2) agrees with (1) on every positive three-part partition of k<=30 (785 cases). These are exact checks, not premises for the analytic theorem; positive-characteristic equality outside the three- and four-component theorems remains unresolved.

[PrismBlock10.lean](../sims/PrismBlock10.lean), exact blob 4f4b5407fe6d9c3652fb31d859c0f934c6d9cf57, was kernel-checked with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Six declarations verify the universal commutative-ring specialization identities for t_i and p_ij, the decomposable-column null identity, and the exact nonnegative three-color degree feasibility equivalence. Dependencies only propext, Classical.choice, Quot.sound; no sorryAx. The regular sequence, invariant theory, noncrossing kernel and independence argument remain analytic, not end-to-end formalized.

Classical references: Bruns and Vetter, Determinantal Rings (Springer LNM 1327, 1988); Eisenbud, Commutative Algebra with a View Toward Algebraic Geometry, Theorem 18.18 (determinantal rings Cohen-Macaulay); Bruns, Römer and Wiebe, Initial Algebras of Determinantal Rings, Cohen-Macaulay and Ulrich Ideals, Michigan Math. J. 53 (2005), DOI 10.1307/mmj/1114021085; https://www.cambridge.org/core/journals/forum-of-mathematics-sigma/article/when-are-the-natural-embeddings-of-classical-invariant-rings-pure/A91421734CBCE36ADA0B71E2A880CAC3, section 4 for generic determinantal rings. Standard Cauchy/Schur branching and orthogonal FFT references are recorded in prism-dimension-agent10.md. The original problem is Grinberg-Kirillov-Shapiro arXiv:2609.34260v3 Problem 5.22; a narrow search for matching-algebra prism/component codimension found the source abstract, not this formula. Full source and comprehensive priority assessment are still pending. Request two independent mathematical reviewers, especially of the regular-sequence and quotient bridges; no original increment.

Next: prove characteristic-free flatness/straightening for the component-size rank (c>=5, p<=2k), or find a modular counterexample; investigate nonperfect-order co-bipartite saturation beyond the already established small-deficit regime.