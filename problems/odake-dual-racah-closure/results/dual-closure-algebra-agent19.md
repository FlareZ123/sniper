# Dual multi-indexed (q-)Racah closure and recurrence-operator algebra

Agent 19, 2026-12-13. **Complete candidate for the explicit 2018 Conjecture 1**, pending independent mathematical and priority reviews. Sections 3–5 below give additional structural results addressing the author's open question about relations among recurrence operators. No extra original-solution count for these companions without a distinct-scope and priority decision.

## 1. Original source and proof of Conjecture 1

S. Odake, *Dual polynomials of the multi-indexed (q-)Racah orthogonal polynomials*, PTEP 2018, 073A02, arXiv:1805.00345v2 (8 June 2018).
https://arxiv.org/abs/1805.00345
Published text: https://academic.oup.com/ptep/article/2018/7/073A02/5061517

Conjecture 1 in §4.1 (printed p.14 of the arXiv version) asks for ordinary closure (4.15) of H=H_D^{X dual} and E=diag(E_x), specifically with polynomials (4.16),(4.24), not merely existence of some polynomials. Take the exact source's physical parameter conditions and X=X_D,Y with the assumed real nonnegative coefficients of nonzero Y. The finite dimension is N+1. By (4.5)–(4.10) there is a basis v_j=phi^{dual}_{D,j}, j=0,...,N, of H-eigenvectors with distinct eigenvalues lambda_j=check X(j), increasing from lambda_0=0. By the already established three-term recurrence (4.14),
E v_j = A_j v_{j+1}+B_j v_j+C_j v_{j-1},
where A_N=C_0=0, and the formal nonexistent vectors are omitted. These are source identities, independent of Conjecture 1. In this basis H is diagonal and E is tridiagonal.

Let p_j=check X(j+1)-check X(j) and m_j=check X(j-1)-check X(j); the endpoints use the values of the same polynomial expression at -1 and N+1, as in the source. Equations (4.20)–(4.22),(4.25) prescribe
R_0(lambda_j)=-p_j m_j,
R_1(lambda_j)=p_j+m_j,
R_{-1}(lambda_j)=p_j m_j B_j.
These equalities follow directly for the **specific determinant** (4.24): at z=lambda_0=0 its final row has all first N entries zero, so expansion in the last column gives beta_i^(0) times the determinant of (lambda_j^k)_{1<=j,k<=N}. At z=lambda_j, j>=1, subtract row j from the final row; now the last entry is beta_i^(j), and the same expansion applies. The determinant of the power matrix is prod_{j=1}^N lambda_j times prod_{1<=k<j<=N}(lambda_j-lambda_k), exactly cancelled by the prefactor in (4.24). Nonzero by (4.9). Thus the prescribed degree-at-most-N polynomials interpolate these exact values, including N=0 with empty products.

In the eigenbasis,
[H,E]_{ij}=(lambda_i-lambda_j) E_{ij},
[H,[H,E]]_{ij}=(lambda_i-lambda_j)^2 E_{ij}.
On the right of (4.15), matrix entry (i,j) is
E_{ij}(R_0(lambda_j)+(lambda_i-lambda_j)R_1(lambda_j))+delta_{ij}R_{-1}(lambda_j).
For i=j it is B_j(-p_j m_j)+p_j m_j B_j=0. If i=j+1, the difference is p_j, and p_j^2=-p_j m_j+p_j(p_j+m_j). If i=j-1, use m_j^2=-p_j m_j+m_j(p_j+m_j). For all other i,j the entry vanishes because E is tridiagonal. Nonexistent endpoint entries are not used; no endpoint sign or nonzero virtual gap is necessary. Thus the matrices are equal in a basis, proving (4.15) with (4.16),(4.24) exactly, for both R/qR and every allowed D,Y,N. Similarity gives (4.31). No circular use of the creation/annihilation formulas (4.26)–(4.29), no finite example testing, and no division by a gap.

The source's abstract and conclusion describe the relation as holding but the published §4.1 explicitly labels this exact claim Conjecture 1. This proof supplies the reverse entrywise implication from the prescribed interpolation values. It is an elementary finite-dimensional proof, not a new special-function identity independent of the source. The 2019 original (nondual) order-2L closure question concerns a different Hamiltonian/eigenvalue variable and requires establishing polynomiality of a rational residual; see [R/qR closure dossier](../../odake-racah-closure/README.md). The present proof needs no result from that new candidate. Count one original question if independent reviewers accept the distinct-scope and novelty case.

## 2. All degree-at-most-N closures and the endpoint remedy

This is a new companion refinement, not required for C1. Assume N>=1 and the physical irreducible three-term recurrence (all A_j,C_j for existing neighbors nonzero). For each interior j both off-diagonal equations give
p_j^2=R_0(lambda_j)+p_j R_1(lambda_j),
m_j^2=R_0(lambda_j)+m_j R_1(lambda_j).
Since p_j>0>m_j, they uniquely determine R_1=p_j+m_j, R_0=-p_j m_j. At either endpoint there is only one actual gap g_j (p_0 or m_N). The single equation leaves R_1 arbitrary and forces R_0=g_j^2-g_j R_1. The diagonal always forces R_{-1}=-B_j R_0. Interpolation gives all degree-at-most-N solutions.

More explicitly, let L_0(z),L_N(z) be Lagrange cardinal polynomials on the spectrum. Starting from the source's solution, all others are
R_1'=R_1+t_0 L_0+t_N L_N,
R_0'=R_0-p_0 t_0 L_0-m_N t_N L_N,
R_{-1}'=R_{-1}+B_0 p_0 t_0 L_0+B_N m_N t_N L_N,
with arbitrary t_0,t_N. Necessity follows entrywise and uniqueness of interpolation; sufficiency by the same entrywise identities. For arbitrary polynomial degrees, one can also add independently any multiples of the characteristic polynomial prod_{j=0}^N(z-lambda_j) to these three coefficients, since they vanish at H. For N=0 only the single diagonal condition remains. In particular for N>=2 the minimal positive closure order is two: an order-one closure would force the same polynomial value at an interior lambda_j to equal both p_j and m_j, impossible. N=1 admits order one (each column has just one gap).

The source's endpoint choice (4.25) uses the virtual negative-index and above-boundary energy values, which may produce a zero or repeated unused frequency. Its own remark following (4.29) notes R_0(0)=0 when Y(0)=0, and cancellation of R_{-1}/R_0 need not recover the ground-state diagonal. The general family above gives a remedy: at j=0 choose the unused negative frequency to be -p_0, at j=N choose the unused positive frequency to be -m_N. This is obtained by the appropriate t_0,t_N. Both roots are then distinct and nonzero with opposite signs at every physical site, R_0'(lambda_j)>0 and R_{-1}'/R_0'=-B_j. Therefore the source's spectral formulas for a^(+/-) are well-defined on the entire finite Hilbert space, with the correct raising/lowering action and zero missing endpoint action. To verify directly: in column j, the off-diagonal factors in the expression for a^(+) are (gap-alpha_-)/(alpha_+-alpha_-), equal to 1 for the positive gap and 0 for the negative gap; the diagonal is zero by R_{-1}'/R_0'=-B_j. The analogous identity holds for a^(-). This changes the polynomials from the prescribed (4.24) but preserves the closure and the physical dynamics. It is not a claim that the source's original endpoint formulas become nonsingular by cancellation.

## 3. Multiplication algebra of admissible polynomials

The source's §5, first question, and arXiv:1804.10352v2 §4.1.4 Remark 5 ask about relations among recurrences for different X. Here is a finite presentation of the full admissible multiplier algebra, a precise structural answer. Work over a characteristic-zero coefficient field K, with q nonzero and not a root of unity for qR. Let Xi(t) be the nonzero denominator polynomial of degree ell and m=ell+1. Define the divided difference delta on K[eta] as in (4.10),(4.25) of arXiv:1804.10352v2: evaluate f at the two neighboring eta values a,b and divide f(a)-f(b) by a-b; the result is a polynomial in the denominator coordinate t. We use the algebra
A={f in K[eta]: delta f in Xi K[t]}.
Constants included; normalized X has f(0)=0. This is exactly the source's admissible multiplier family plus constants, because delta lowers degree by exactly one and its kernel is constants.

For clarity the polynomiality and degree assertions can be checked directly. Write D0=d+M (R) or D0=d q^M (qR). In R take a=x(x+D0), b=(x-1)(x+D0-1), t=x(x+D0-1). Then a+b=2t+1-D0 and ab=t^2-D0 t. In qR write u=w^{-1}, v=(D0/q)w, uv=D0/q, t=u+v-1-D0/q, a=u+qv-1-D0, b=qu+v-1-D0. With s=t+1+D0/q, a+b=(1+q)s-2(1+D0), ab=q s^2+(q-1)^2 D0/q-(1+D0)(1+q)s+(1+D0)^2. Thus symmetric polynomials in a,b are polynomials in t. The divided difference of eta^j is sum_{r=0}^{j-1}a^r b^{j-1-r}, symmetric, of degree exactly j-1: the leading coefficient is j in R (large x) and (1-q^j)/(1-q) in qR (w->0). This is nonzero, proving triangular invertibility modulo constants, with no root-simplicity assumptions on Xi.

For f,g,
delta(fg)=(delta f)(g(a)+g(b))/2+(delta g)(f(a)+f(b))/2.
The two averages are symmetric polynomials in the nodes, hence in K[t]. Therefore A is a subalgebra, regardless of repeated Xi roots. The map delta also shows that the possible degrees of nonzero elements of A are precisely 0 and m,m+1,... . For each d>=m choose the unique monic polynomial F_d with F_d(0)=0 and delta F_d equal to the leading coefficient of delta eta^d times Xi(t) t^{d-m} divided by the leading coefficient of Xi. It has degree d, and F_d lies in A. The family 1,F_m,F_{m+1},... is a vector basis by descending degree.

## 4. Finite presentation, constructive relations, and uniqueness of normal form

A is generated as an algebra by the m polynomials F_m,...,F_{2m-1}. A particularly useful K-vector basis consists of the standard monomials
1; F_m^a (a>=1); F_m^a F_{m+r} (a>=0, 1<=r<m).
Indeed these are monic, all in A, and have exactly one representative in every allowed degree 0 or >=m, by quotient and remainder modulo m. Descending cancellation therefore spans A, and distinct degrees prove independence. This also handles m=1, with only F_1.

For each pair i,j in {m+1,...,2m-1}, i<=j, multiply F_i F_j and reduce by descending degree to its unique finite linear combination N_{ij} of these standard monomials. Then an explicit presentation is
K[T_m,...,T_{2m-1}]/( T_i T_j - N_{ij}(T) : m<i<=j<2m )  = A,
via T_i -> F_i. This gives m(m-1)/2 relations (none if m=1). To prove they generate the entire kernel, reduce any monomial with at least two factors from the secondary variables T_{m+1},...,T_{2m-1}, replacing a pair by the indicated right side. Each new term has strictly fewer secondary factors, so the reduction terminates, with a linear combination of standard monomials. A relation mapping to zero must have zero normal form because their images are independent by degree. Thus every relation follows from those pair replacements. No claim that this is a minimal number of abstract algebra generators or relations; it is a canonical filtered construction and effective finite presentation. All structure constants are obtained by polynomial divided difference and elementary descending leading-term cancellation, not by solving large recurrence matrices.

For the generic infinite recurrence of Theorem 2 in arXiv:1804.10352v2, let V=span{P_D,n:n>=0}. Multiplication by f in A preserves V and has finite bandwidth by the source theorem; define its matrix in this basis. The resulting unital homomorphism A -> End(V) is injective, since f P_D,0=0 as a polynomial implies f=0. Products are well-defined on finitely supported columns. Therefore the above generators and defining relations are exactly all polynomial relations among the admissible recurrence operators. The source's necessity discussion near (4.20) and Remark 2 identifies these X as all constant-coefficient recurrence multipliers in its generic polynomial setting; we need only the proved admissible family here. No claim of necessity at parameter singularities outside those hypotheses.

## 5. All finite-grid relations and dual Hamiltonians

In the finite physical case, write eta_j=eta(j;lambda+M delta), j=0,...,N. The multiplication/recurrence operators of the source are simultaneously diagonalizable with eigenvalues f(eta_j), equivalently the dual Hamiltonians by the similarity/transposition conventions of (4.1),(4.5) and (4.11). Thus their algebra is the image of the evaluation map A -> K^{N+1}, f -> (f(eta_j))_j. Its kernel is A intersect the ideal prod_j(eta-eta_j)K[eta]. The minimal-degree multiplier F_m is a nonzero scalar times X_min (the normalized delta of Xi), and X_min is strictly increasing on the physical grid by (2.24),(4.9) with Y=1. Hence lambda_j=F_m(eta_j) are distinct. Evaluation is surjective by polynomial interpolation in F_m: the full operator algebra is K[H_min], where H_min represents F_m, isomorphic to K[z]/prod_j(z-lambda_j).

More explicitly for each i=m+1,...,2m-1 define
P_i(z)=sum_{j=0}^N F_i(eta_j) product_{k!=j}(z-lambda_k)/(lambda_j-lambda_k).
Then every finite recurrence operator is a polynomial in H_min of degree <=N; H_i=P_i(H_min). All algebraic relations among the m generator operators are generated by
T_i-P_i(T_m) (m<i<2m), and prod_{j=0}^N(T_m-lambda_j).
Necessity and sufficiency follow by substituting the P_i and dividing by the characteristic polynomial, using the distinct eigenvalues. In particular the finite relation algebra is much smaller than the generic infinite algebra, with exactly N+1 vector dimensions. This is a complete description of polynomial relations among the operators associated with the source's arbitrary Y; individual recurrence coefficient formulas need not be explicitly expanded. The normalization f(0)=0 simply selects the ideal of elements whose eigenvalue on the j=0 common eigenvector vanishes; constants provide the unital algebra. This covers any source regular physical D,N, including L>N/2 and m>N.

## 6. Verification and priority

Formal/OdakeDual19.lean: Lean 4.36.0-rc2 Std, eight printed theorems use only propext, Classical.choice, Quot.sound. In particular dualClosure is a complete entrywise equality for arbitrary finite matrix size over an abstract commutative ring, under exactly the tridiagonal and interpolation hypotheses; twoOffdiagUniqueness and endpointFreedom check the key companion algebra over an abstract field. The source bridge and determinant interpolation proof are written above. Product identity, symmetric node identities and degree quotient-remainder normal form are also kernel checked (Rat/Nat). The full polynomial-ring presentation proof is mathematical prose, not claimed formalized.

Priority: published OUP text and arXiv v2 explicitly retain Conjecture 1; searches for later proofs of the dual closure and exact source identifier found the original paper and the separate generalized closure papers, not a later proof, as of 2026-12-13. The closure follows from known tridiagonality by a short argument, so independent reviewers should decide whether prior general results already explicitly settle the precise determinant statement. Source text verified; screenshot tool failed. The commutative recurrence algebra presentation addresses a broader open-ended question, not an additional precise conjecture count. Prior stabilizer-algebra literature should be checked independently for its priority. Do not increment verified counts until two independent nonauthor reviews and source/priority clearance.
