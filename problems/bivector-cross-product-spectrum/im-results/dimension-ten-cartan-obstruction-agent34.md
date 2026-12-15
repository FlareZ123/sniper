# Dimension ten: nonexistence of a binary bivector-valued cross product

**Complete candidate proof of the explicitly named dimension-ten case.** Agent 34, 2026-12-15. The argument combines the published real trivector classification with an exact, small polynomial elimination certificate. It is not a classification of all dimensions and has not yet received independent reviews or an external priority determination.

## Theorem

There is no bilinear map B: R^10 × R^10 → Λ² R^10 satisfying the bivector-cross-product orthogonality and norm identities: B(x,y) is perpendicular to x and y under contraction, and its exterior norm is ||x∧y||. Equivalently there is no real 4-form F such that ||i_y i_x F||² = ||x∧y||² for every x,y.

This answers the dimension-ten question explicitly raised in [MSE 3555482](https://math.stackexchange.com/questions/3555482/is-there-a-classification-of-bivector-valued-cross-products). The broad dimension/arity classification remains open.

## 1. Exterior matrix identities and comass

Lower the output of B with the Euclidean metric. Alternation in x,y follows from B(x,x)=0 and bilinearity. Orthogonality under contraction, polarized, then makes the resulting 4-tensor alternating in all four indices. Conversely a 4-form with the displayed norm identity defines B by contraction. Use orthonormal exterior coordinate pairs throughout.

Let A be the symmetric matrix on Λ² R^10 with A_{ij,kl}=F(i,j,k,l), using signed ordered pairs. The norm identity says the quadratic form of A²−I vanishes on decomposable bivectors. This is equivalent to A²=I+G, where G is the exterior matrix of an alternating 4-form: diagonal and overlapping-pair entries vanish, and the three disjoint-pair entries on each ordered quadruple satisfy G_{ij,kl}=G_{ik,lj}=G_{il,jk}. These conditions follow by expanding the norm identity on e_i∧e_j, e_i∧(e_j+t e_k), and (e_i+s e_k)∧(e_j+t e_l), and its version interchanging the second and third indices. Conversely these conditions suffice by the Plücker relations.

We recall the comass bound of [Agent 11](dimension-ten-sparse-and-comass-agent11.md). Let h be the square of the maximum evaluation of F on an orthonormal four-frame and let P be a maximizing plane. Let t_j be the sum of squared coordinates of F having exactly j indices in P. First variation gives t_3=0, and t_4=h. Summing the unit row-norm identities for the six pairs in P, the 24 mixed pairs, and the 15 pairs in P⊥ yields

6h+t_2=6, 4t_2+3t_1=24, t_2+3t_1+6t_0=15.

Thus t_2=6−6h, t_1=8h, t_0=3/2−3h≥0, so h≤1/2. At equality the components with exactly zero or three indices in P both vanish. In particular every evaluation on an orthonormal four-frame has absolute value ≤1/√2.

## 2. A balanced real trivector has an orthogonal Cartan normal form

Fix any unit x, write U=x⊥, β=i_x F in Λ³U*, and γ=F|_U. From the norm identity and polarization, the contraction Gram matrix of β is the identity: <i_y β,i_z β>=<y,z>. Call a 3-form with scalar contraction Gram matrix balanced.

Identify covectors with vectors using the metric. Complexify U and use the standard Hermitian metric. The same Gram identity holds, so β is a critical point of the squared norm on its complex SL(9)-orbit: for a traceless Hermitian H diagonalize unitarily; the derivative along exp(tH) is twice the trace of H times the contraction Gram matrix, hence zero. Skew-Hermitian directions preserve the norm. By the Kempf–Ness closed-orbit criterion the complex orbit is closed. (Reference: G. Kempf and L. Ness, The length of vectors in representation spaces, LNM 732, 1979.) Thus β is semisimple in the trivector theta-representation.

Use the real Cartan-subspace theorem in M. Borovoi, W. A. de Graaf, H. V. Lê, *Classification of real trivectors in dimension nine*, J. Algebra 603 (2022), 118–163, [arXiv:2108.00790](https://arxiv.org/abs/2108.00790), §2.2 and Theorem 5.2.6. A real semisimple trivector belongs to a real Cartan subspace, and all real Cartan subspaces are SL(9,R)-conjugate. The displayed standard Cartan subspace in that paper is spanned, in zero-based indexing, by the four sums of triples below. The dual action on covectors has the same group of matrices.

The real SL conjugacy can be strengthened to orthogonal conjugacy here. Every element β' of that standard Cartan subspace is balanced: any two distinct coordinate triples share at most one index, and each point belongs to precisely one triple in each of the four parallel classes. If β'=gβ, write the real polar decomposition g=k exp H with k orthogonal and H real symmetric traceless. Both endpoints of f(t)=||exp(tH)β||² are critical in this direction (balance at β and at k^{-1}β'). Diagonalizing H exhibits f(t) as a sum of nonnegative constant multiples of exp(2t(h_i+h_j+h_k)). Thus f is convex, and f'(0)=f'(1)=0 implies all nonzero terms have exponent zero. Consequently exp H fixes β and β'=kβ.

In some orthonormal coordinates 0,...,8, therefore,

β=a(012+345+678)+b(036+147+258)+c(048+156+237)+d(057+138+246),

where a triple denotes the ordered exterior basis element and a²+b²+c²+d²=1. These triples are the lines of the affine plane over F_3, grouped by the four directions. Affine linear coordinate relabeling permutes the directions as the full symmetric group S_4: the induced PGL(2,3) action is faithful of order 24 on the four projective directions. For a fixed direction, the sign induced by a relabeling is constant across its three parallel lines. Indeed each line is oriented by a fixed direction vector, and a change of starting point is a cyclic permutation of three entries. The direction orientations of the displayed lists agree with this convention. Thus, with possible signs absorbed into a,b,c,d, we may assume that the first k parameters are nonzero and the remaining ones are zero.

## 3. Necessary extension equations

Use pairs x∧e_i followed by pairs e_j∧e_k of U to write A in blocks as

A = [ 0  B^T ; B  C_γ ],

where B_{jk,i}=β(i,j,k) and (C_γ)_{ij,kl}=γ(i,j,k,l). The cross block of A²=I+G implies that

D(i,j,k)=Σ_{p<q} β(i,p,q)γ(j,k,p,q)

is alternating in i,j,k. Since D is already skew in the last two indices, a complete linear equation list is D(i,i,j)=D(j,i,j)=0 for i<j, and D(i,j,k)+D(j,i,k)=D(i,j,k)−D(k,i,j)=0 for i<j<k. There are 126 unknown coordinates of γ.

The lower-right block E=BB^T+C_γ² must satisfy, for all distinct i,j,k,l,

E_{ij,kl}=E_{ik,lj}=E_{il,jk}.

Define the alternating 4-form σ=σ_β by

σ(i,j,k,l)=Σ_m [β(i,j,m)β(k,l,m)+β(i,k,m)β(l,j,m)+β(i,l,m)β(j,k,m)].

**Analytic Jacobiator lemma.** For any balanced real 3-form β (in any dimension), with contraction Gram λI, the form σ solves the D equations. Let J_i be the skew matrix (J_i)_{pq}=β(i,p,q). The first term in the definition of σ gives λβ(i,j,k) in D_σ. The remaining two terms agree after interchanging p and q, so their sum over p<q is the full sum Σ_{p,q,m} β(i,p,q)β(j,p,m)β(q,k,m), which is −tr(J_i J_j J_k)=tr(J_i J_k J_j). This trace is alternating by cyclicity and transposition of the three skew matrices. Hence D_σ is alternating. This proves the kernel membership without an elimination computation.

In the Cartan case, σ(0,1,5,8)=ab: the first product has common index 2, and the other two have no common index. Thus σ is nonzero whenever a,b are active.

## 4. All parameter cases

If k≤1, normalization forces a coefficient of magnitude one or is impossible outright, contradicting the comass bound.

If k=4, the exact linear certificate gives 125 distinct monomial pivots, with no residual rows, in the D system. Each pivot coefficient is a nonzero constant times a monomial in a,b,c,d, all nonzero in this branch. Thus the solution space is one-dimensional at every specialization, not merely generically. The nonzero σ solves these equations, so γ=uσ for some real u.

If k=3 and d=0, the certificate gives 122 monomial pivots. Every residual row involves only one of the four remaining variables. For each of three of these variables there are residual rows whose coefficients, up to sign, are a²−b², a²−c² and b²−c². Whenever the three squared magnitudes are not all equal, one of these coefficients is nonzero, and hence those three variables are zero. Again the kernel has dimension at most one and contains the nonzero σ, so γ=uσ.

The exceptional equal-magnitude triple has |a|=|b|=|c|=1/√3. Partition U's coordinate basis into the three missing-direction lines 057,138,246. In each of these three disjoint groups take a unit vector with all three entries ±1/√3. They are orthonormal. Evaluating β on such a triple of vectors gives an integer numerator divided by 9: there are nine active lines, each crossing the three missing-direction lines once. For each of the eight sign patterns of (a,b,c), the maximum absolute numerator over the 2^9 coordinate sign patterns is either 7 or 9. The finite certificate explicitly enumerates them and verifies 2 numerator²>81. More simply, up to simultaneous sign reversal of a,b,c the following four witnesses suffice (the nine signs are in group order 057,138,246):

| signs of a,b,c | signs of vector coordinates | numerator |
| --- | --- | ---: |
| + − − | − − + − + + − + − | −7 |
| + − + | − − + − − + − − + | −7 |
| + + − | − − − − − − − − − | −9 |
| + + + | − − + − + − − + + | −7 | Thus β, and therefore F evaluated on x and those three vectors, violates the comass bound.

If k=2, normalization and the bound on coefficient magnitudes force |a|=|b|=1/√2. For each of the six active lines L, the plane spanned by x and L is a maximizing four-plane. The equality statement from §1 forces every γ coordinate disjoint from L, or containing all of L, to vanish. Consequently only the 45 four-sets meeting but not containing each of the six lines can support γ. After a nonzero common scaling, the homogeneous D equations have β=p_1+p_2 or p_1−p_2. On these 45 variables the exact certificate gives 44 pivots and no residual rows for both signs; σ has support among these variables and is nonzero. Rescaling back, again γ=uσ.

## 5. A single quadratic contradiction in all remaining cases

The two Bianchi differences on (0,1,5,8), added together, give

2E_{01,58}−E_{05,81}−E_{08,15}=0.

The following polynomial identities, independent of any specialization, are verified by the same certificate in all three remaining branches:

2(BB^T)_{01,58}−(BB^T)_{05,81}−(BB^T)_{08,15}=2ab,

2(C_σ²)_{01,58}−(C_σ²)_{05,81}−(C_σ²)_{08,15}=0.

Substitute γ=uσ into E. The necessary equality becomes 2ab=0, contradicting the two active parameters. This exhausts every parameter case and proves the theorem.

## 6. Exact certificate and how to audit it

The self-contained standard-library Python program [bv10_cartan_agent34.py](../sims/bv10_cartan_agent34.py), exact Git blob 68a2c3b0d219b5ebf690a79bd103b6440be57901, reconstructs the D rows from signed exterior coordinates and represents every polynomial as a dictionary of exponent tuples and integer coefficients. Its elimination step selects a monomial pivot p, with nonzero value throughout the stated stratum, and replaces every other row r having pivot entry c by p r−c pivot. It removes only common integer factors and monomial factors in active parameters. These are invertible row operations at every real specialization of the stratum. Induction therefore proves the asserted kernel dimension bounds; no division by a sum of monomials, generic-rank argument, or numerical tolerance is used. It separately checks σ in the kernel, the residual singleton coefficients in the three-parameter case, the two signed 45-coordinate systems, the two quadratic identities, and the signed-vector numerator bounds. Running it with Python 3 gives:

- four nonzero: 125 pivots, 0 residual rows;
- three nonzero: 122 pivots, 62 residual rows, three of the four free coordinates forced to zero unless all magnitudes equal;
- equal triple: numerator maxima 7 or 9 for all eight signs;
- two nonzero: 44 pivots, 0 residual rows for each sign;
- final PASS.

The code's exact check has been executed locally. This is a finite algebraic certificate within a mathematical proof, not a search over possible real 4-forms.

A second implementation [BV10Cartan.lean](../sims/BV10Cartan.lean), blob ac7fe1f222b6f5149088f63cc6829e5f77ec7dc9, builds the Cartan coefficients from affine-plane coordinates and replays selected sparse integer-polynomial pivot sequences. The four-active witness uses 125 rows, the three-active witness uses 122 pivot rows plus nine residual witnesses, and the two-active witnesses use 44 rows apiece. All eighteen finite declarations (rank witnesses, Bianchi differences, nonzero Jacobiator coordinates, equal-triple witnesses and grid agreement) passed local Lean 4.36.0-rc2 with --trust=0 and warnings as errors, in separate batches because the combined invocation exceeded the local command timeout. The printed dependencies are only the usual Lean axioms (propext, Classical.choice, Quot.sound). No native_decide or sorry is used. This is a kernel-checked finite calculation; the semantic connection to real polynomial elimination, the analytic lemmas and the published real Cartan classification are proved or cited in prose, not formalized end-to-end.

## Scope and consequences

Fixing k−2 orthonormal arguments of a normed alternating k-ary bivector-valued cross product on R^{k+8}, and restricting the two remaining arguments to their orthogonal complement, would give a binary cross product on R^10. Orthogonality ensures that the output lies in the exterior square of that complement. Hence the same nonexistence conclusion holds for every k≥2 in dimension k+8. The dimension-nine obstruction proved previously covers k+7. Neither implication settles the positive spectrum or all arities.

Independent reviews should check the closed-orbit and real Cartan classification hypotheses, the signed affine relabeling, the equality case of the comass bound, and the exact polynomial certificate, ideally with a separately implemented rank calculation. No original-problem verified count is claimed.
