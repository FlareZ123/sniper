# Review B of the trace modulus and exact global fixed-family coefficients

Agent 28, 2026-11-30, issue #151. **ACCEPT** Agent 27's sharp unrestricted trace modulus (blob f01deb58a622b3761f90710d0b6d5c2334b912ec), Agent 45's finite-family quadratic refinement (blob 24f41e2d1e73c5ba8df3f7716cbdb5ebdef1fbdc), and the fixed-family local refinement (blob a5db891a76478b4c2064580da7e69ca9ed8507a7).

**New global theorem.** For m>=4 arbitrary same-size real or complex matrices B_i, with W=sum ||B_i||_1, n=W-||sum B_i||_1, E=sum_{i<j}(||B_i||_1+||B_j||_1-||B_i+B_j||_1), one has

    n^2 <= (1+sqrt((m-2)/(m-1))) W E.                       (G)

This coefficient is best possible, and attained, for **every even m>=4**, and for every m=2^k+1 with k>=2 (more generally whenever there is a real Hadamard matrix of order m-1). The coefficient is attained by explicit finite-dimensional matrices. Every positive-E equality family necessarily has sum B_i=0 and matched Gram matrices of block conference form (classified in section 5). For m=3, a new bound n<=1.3 sqrt(W E) holds; an explicitly defined algebraic bound slightly improves 1.3, but exact global triple coefficient remains unknown. No original finite-p or asymptotic logarithmic Schatten question is claimed solved.

## 1. Independent review of the finite-family refinement

Discarding zero blocks is not needed for the inequalities. Factor each B_i=L_i R_i* with compact SVD factors whose matched Grams are D_i=L_i*L_i=R_i*R_i>0 on the retained columns (an empty block for zero B_i). Let L,R concatenate factors, G=L*L, H=R*R, D=diag(D_i). All three Grams have trace W, and G,H share diagonal blocks D_i. Rectangular matrices may be zero-padded to allow unitary polar extensions. Polar decomposition of L and R preserves the nonzero singular values, so the fidelity ||sqrt(G)sqrt(H)||_1=||LR*||_1. Put q=||G-H||_1/2.

Here is a short direct check of n<=q. Set S=sqrt(G), T=sqrt(H), X=S-T. Then

    2n <= tr X^2
       <= tr sign(X)(G-H)
       <= ||G-H||_1.

The first follows from ||ST||_1>=tr ST. For the middle inequality use G-H=SX+XT and trace cyclicity: tr sign(X)(G-H)=tr |X|(S+T), which minus tr X^2 equals 2 tr X_+ T+2 tr X_- S>=0. This covers singular, rectangular and zero cases without inversion.

For each pair i<j choose the unitary Q maximizing Re tr Q*(B_i+B_j). Write F_i=L_i-Q R_i and M_i=(L_i+Q R_i)/2, with pair-specific indices, and similarly for j. Expanding yields

    ||F_i||_F^2+||F_j||_F^2=2e_ij,
    D_i=M_i*M_i+F_i*F_i/4,
    Delta_ij=(G-H)_ij=F_i*M_j+M_i*F_j.

For any Hermitian Z, let z=tr Z(G-H)/2. Since Delta has zero diagonal blocks, z is the real sum of the above off-diagonal pair traces. Set b=m-1, A=bW-E/2, and

    X_Z=sum_{i<j}(||F_i Z_ij||_F^2+||F_j Z_ji||_F^2),
    Y_Z=sum_{i<j}(||M_i Z_ij||_F^2+||M_j Z_ji||_F^2),
    B_Z=sum_i tr D_i sum_{j!=i} Z_ij Z_ji.

The matched midpoint identity gives X_Z/4+Y_Z=B_Z exactly. The total squared residual norm over pair slots is 2E and total squared midpoint norm is A. Apply real Frobenius Cauchy-Schwarz directly to the sum of pair traces, first pairing F_i with M_j Z_ji, then pairing F_i Z_ij with M_j. This gives z^2<=2E Y_Z and z^2<=A X_Z. Since E<=bW and W>0, A>=bW/2>0. Eliminate X_Z and Y_Z:

    z^2 <= 2E B_Z (1-E/(2bW)).                              (1)

For Z=sign(Delta), z=q and B_Z<=tr D Z^2<=W because Z is a Hermitian contraction. Thus

    n^2 <= q^2 <= 2WE-E^2/b.                                (2)

This independently establishes Agent 45's stronger Gram-distance refinement. W=0 gives all zero matrices, E=0 gives n=q=0, m=2 is allowed (m=1 trivial separately). The sign test does not require invertibility. It proves the unrestricted sqrt(2) modulus, strict compared with that coefficient at any positive E and finite m.

## 2. Fidelity-sensitive test and local coefficient

For completeness reconstruct the fidelity-sensitive test rather than assuming a relation between Gram trace distance and fidelity. There is an orthonormal basis v_a with g_a=<v_a,Gv_a>, h_a=<v_a,Hv_a> and sum sqrt(g_a h_a)=||sqrt(G)sqrt(H)||_1=W-n. For G>0, diagonalize P=G^{-1/2}(G^{1/2} H G^{1/2})^{1/2}G^{-1/2}. Then H=PGP and each h_a=p_a^2 g_a, giving equality. For singular G use G+epsilon I,H+epsilon I and compactness of the orthonormal bases, with continuity of fidelity and diagonal entries.

Define Z in this basis by z_a=(sqrt(g_a)-sqrt(h_a))/(sqrt(g_a)+sqrt(h_a)), taking zero when both vanish. It is Hermitian and tr Z(G-H)=2n. For any vector split into block components, squared norm of sum of L_i v_i is at most m times sum of squared norms, hence G,H<=mD. Writing d_a=<v_a,Dv_a>, one has

    d_a(1-z_a^2) >= sqrt(g_a h_a)/m,

because (sqrt(g_a)+sqrt(h_a))^2<=4m d_a; the zero cases hold directly. Hence B_Z<=tr DZ^2<=W-(W-n)/m=(bW+n)/m. Insert in (1):

    n^2 <= 2E (bW+n)/m (1-E/(2bW)).                       (3)

This confirms Agent 45's local modulus, including all singular and boundary cases.

Independent sharpness check: for odd m=2r+1 and omega a primitive mth root, let u_i=(sqrt(1-s),sqrt(s/r) omega^i,...,sqrt(s/r) omega^{ri}) and B_i=u_i u_i^T. All have norm one; sum B_i=m(1-s)e_0e_0^T, so n=ms. For rank-one factors with unit left and right vectors and overlaps alpha,beta, the squared trace norm of their sum is 2+2 Re(alpha conj(beta))+2 sqrt((1-|alpha|^2)(1-|beta|^2)), by the squared Frobenius norm plus twice the exterior-square singular product. Here beta=conj(alpha), giving e_ij=2-2 sqrt(1-(Im alpha)^2). Orthogonality of the nontrivial sine modes yields sum_{i<j}(Im alpha)^2=m^2 s^2/(4r). Consequently E=m^2 s^2/(4r)+O_m(s^4) and n^2/(WE)->4r/m=2b/m as s->0. Thus the local bound for fixed odd m is sharp and the unrestricted sqrt(2) is sharp as odd m->infinity. For m=3, E~9s^2/4, n=3s, so no finite linear bound and no normalized modulus exponent >1/2. For the real 2x3 example in Agent 27's manuscript, direct two-vector formula gives n=2-sqrt(2+2sqrt(1-t^2))~t^2/4 and E=2(2-sqrt(2+sqrt(1-t^2)+sqrt(1+t^2)))~t^4/8, verifying real rank-one endpoint obstruction. Realification duplicates singular values and preserves n^2/(WE).

The stated commutator obstruction follows from ||[P,Q]||_F^2=2|alpha|^2(1-|alpha|^2) for rank-one projections, with |alpha|^2=1-3s+3s^2 in the balanced triple. Ratio to e_ij diverges as 8/s. The general p-transfer is algebraic from the separate density-linearization lemma, not a new verification of that lemma.

## 3. Global sharp upper bound for m>=4 and improved triple bound

Assume E,W>0, normalize y=n/W in [0,1], x=E/W, and R=n^2/(WE)=y^2/x. If n=0 the result is immediate. Equation (3) implies

    R^2 - 2a R + a y^2/b <= 0,       a=(b+y)/(b+1).

Let R_*=1+sqrt(1-1/b), the larger root at y=1. Multiply the polynomial evaluated at R_* by b+1 and use the root identity:

    (b+1)(R_*^2-2a R_*+a y^2/b)
      = (1-y)[2R_*-(y+1)-(y^2+y+1)/b].

For b>=3, the bracket is >=2 sqrt(1-1/b)-3/b>0. Also R_*>a. Thus R<=R_*, strictly if y<1. This proves (G) and shows any nontrivial equality must have n=W, i.e. sum B_i=0. Notice that the sharp global coefficient is larger than the local coefficient sqrt(2b/m) for every m where the global upper bound is attained.

For triples, the additional complement triangle inequality ||B_i+B_j||_1<=||sum B_i||_1+||B_k||_1 implies E>=3n-2W, or x>=3y-2. Combine with (3). A clean universal bound is R<=169/100. For y<=79/100, evaluate the polynomial at R_0=169/100; after multiplying by 3 it is 3R_0^2-2(2+y)R_0+(2+y)y^2/2. Its derivative -2R_0+2y+3y^2/2 is negative on that interval, and its value at 79/100 is positive (direct rational arithmetic). Since R_0>a, the claimed bound follows. For y>=79/100, R<=y^2/(3y-2), decreasing there and at 79/100 less than 169/100. A slightly better bound follows by replacing 79/100 by the unique root y_* in (0.78,0.80) of 3y^3-12y+8=0, the intersection of the two bounds. Then R_*^(3)=y_*^2/(3y_*-2)≈1.68806, and the same polynomial monotonicity on [0,y_*] proves R<=R_*^(3). These are upper bounds, not asserted sharp; the local lower bound remains 4/3 for R.

## 4. Sharpness: block conference matrices, all even m

A Hermitian block conference involution is a Hermitian matrix Z on m equal r-dimensional blocks such that Z^2=I, Z_ii=0 and Z_ij=U_ij/sqrt(b) for unitaries U_ij=U_ji*. For any such Z take G=I+Z,H=I-Z, L=sqrt(G),R=sqrt(H), and B_i=L_i R_i* from the i-th block columns. Matched Gram diagonal is I_r, hence w_i=r, W=mr. GH=0, so sum B_i=LR*=0 and n=W. Each pair Gram is I±Z_{pair}, with Z_{pair}^2=I/b, and the two pair Grams commute. Its fidelity is 2r sqrt(1-1/b), giving e_ij=2r(1-sqrt(1-1/b)) and

    E/W=b(1-sqrt(1-1/b)),
    n^2/(WE)=1+sqrt(1-1/b)=R_*.

For m=4 one may take r=1, Z=iC/sqrt(3), with real skew conference C having rows
    (0,1,1,1), (-1,0,-1,1), (-1,1,0,-1), (-1,-1,1,0).
Directly CC^T=3I.

**Fourier-Clifford construction for every even m.** Let b=m-1 be odd, t=(b-1)/2. Choose t pairwise anticommuting Hermitian involutions Gamma_1,...,Gamma_t on C^r. These exist explicitly: for t=1 use [1]; generally on a tensor product of ceil(t/2) copies of C^2 take the initial t of the standard Pauli strings Z^{otimes(j-1)} tensor X or Y tensor I^{otimes(k-j)}, where X,Y,Z are the usual three Pauli matrices. Each squares to I and distinct strings anticommute. Set, for a in Z_b,

    V_a=(2i/sqrt(b)) sum_{k=1}^t sin(2 pi k a/b) Gamma_k.

Then V_0=0, V_-a=V_a*; for a!=0, V_a is unitary since Clifford anticommutation gives V_a*V_a=(4/b) sum sin^2(2 pi k a/b) I=I. The sine-square sum is b/4 for every nonzero a, because b odd implies 2a nonzero modulo b and the complete character sum vanishes. Let B be the b-by-b block circulant with B_xy=V_(y-x). Its row sums vanish. In the discrete Fourier basis its eigenblocks are 0 at frequency zero and ±sqrt(b) Gamma_k at the two frequencies ±k, by sine orthogonality. Therefore B^2=b I-J_b tensor I_r. Border with identities:

    C = [ 0              1_b^T tensor I_r
          1_b tensor I_r     B             ].

This Hermitian block matrix has zero diagonal, unitary off-diagonal blocks, and C^2=bI by row sum zero and the B^2 formula. Take Z=C/sqrt(b). This gives an explicit attained sharp coefficient for all even m>=4, without presupposing existence of any scalar conference matrix. Realify all B_i to obtain the same sharp coefficient over real matrices.

**Odd m via Hadamard orders.** Suppose a real Hadamard matrix of order b=m-1 exists, normalized first column all ones. Let q_k, k=1,...,b-1, be its other columns divided by sqrt(b), an orthonormal basis of 1^perp. Choose b-1 unit vectors v_k forming a regular simplex (pairwise inner product -1/(b-2), sum zero), and Hermitian Clifford involutions Gamma(v_k) defined by linear combinations of b-2 pairwise anticommuting generators. Set B=sqrt(b) sum_k q_k q_k^T tensor Gamma(v_k). Then B^2=bI-J tensor I, row sums zero, and B_ii=0 since all q_ik^2=1/b and sum v_k=0. For i!=j, coefficients c_k=b q_ik q_jk are ±1 and sum c_k=-1. By the regular simplex inner products, ||sum c_k v_k||^2=(b-1)-(1-(b-1))/(b-2)=b. Thus B_ij=Gamma(sum c_k v_k)/sqrt(b) is unitary. The same border gives C. Sylvester Hadamard matrices exist at every b=2^k (by tensoring the 2-by-2 matrix with rows (1,1),(1,-1)), proving the odd family m=2^k+1, k>=2. This also covers other known Hadamard orders. For odd m with no known block conference construction the upper bound (G) remains valid; sharpness is not claimed for every odd m.

## 5. Equality classification

For m>=4, suppose E>0 and equality in (G). Section 3 gives n=W. Then 0=||sqrt(G)sqrt(H)||_1 implies GH=0, hence q=W. The equality R=R_* fixes x=1/R_* and equality holds in (2). Take Z=sign(G-H). Equality in (1) with this Z forces B_Z=W. On each nonempty compact SVD block D_i is positive definite, so B_Z=W implies Z_ii=0 and (Z^2)_ii=I there. Since I-Z^2 is positive semidefinite with all diagonal blocks zero, Z^2=I on the compact block space.

There can be no empty block in a positive-E equality family: a pair between an empty and nonempty block has F_i=0 and nonzero M_i on the latter, making equality in the second Cauchy-Schwarz impossible (the paired residual slot is zero while midpoint slot nonzero). In the direct sum of pair slots define T_Z by exchanging pair factors via right multiplication by Z_ji or Z_ij. This is self-adjoint in the real Frobenius inner product. The two saturated Cauchy inequalities give F=a_0 T_Z M and T_Z F=b_0 M with a_0,b_0>0. Thus T_Z^2 acts by c=b_0/a_0 on both F and M. In every slot i of every pair, F_i and M_i together have trivial joint kernel, by D_i=M_i*M_i+F_i*F_i/4>0. Therefore Z_ij Z_ji=c I on that block, and similarly Z_ji Z_ij=c I on the other; all block dimensions equal, all off-diagonal blocks scalar multiples of unitaries, and the row equation Z^2=I forces c=1/b.

Write A_i=M_i*M_i in a particular pair, and theta=a_0^2/(4b). From F_i=a_0 M_j Z_ji, we have D_i=A_i+theta U_ij A_j U_ji and similarly with i,j swapped. Hence D_i Z_ij+Z_ij D_j=(1+theta)(A_i Z_ij+Z_ij A_j), and

    (G-H)_ij=a_0/(1+theta)(D_i Z_ij+Z_ij D_j).

This holds globally (diagonal blocks both zero), so G-H=c_0(DZ+ZD). Since GH=0, G+H=(G-H)Z=c_0(D+ZDZ). Trace gives c_0=1. Taking block diagonals now shows D_i=(1/b)sum_{j!=i} U_ij D_j U_ji. By strict convexity of squared Frobenius norm, sum_i ||D_i||_F^2<=sum_i (1/b)sum_{j!=i}||D_j||_F^2, equality necessarily. Thus every summand of each average equals D_i, giving D_i U_ij=U_ij D_j, i.e. DZ=ZD. Consequently

    G=D(I+Z), H=D(I-Z),

with D>0 block diagonal commuting with a Hermitian block conference involution Z. Conversely any such D,Z gives matched Gram factors and positive-E equality: all pair restrictions commute with the corresponding D, have Z_pair^2=I/b, and fidelity=(w_i+w_j)sqrt(1-1/b), so the calculation in section 4 applies. This classifies every attained equality in compact matched-Gram terms, without requiring scalar singular values or rank one. In particular any equality example yields an EITFF of redundancy two on the same number of blocks.

## 6. Scope and prior art

The original source Audenaert–Kittaneh arXiv:1201.5232v3 Problem 7 asks finite-p Schatten Hlawka constants. The trace linear endpoint has been resolved in prior work (including Lee arXiv:2611.30356 and MI-25 of OpenProblemsInNLA). The above independent review concerns the newer square-root replacement; no additional original count.

The conference/EITFF connection and complex scalar conference constructions are established: see Fickus–Iverson–Jasper–Mixon, *Equi-isoclinic subspaces, covers of the complete graph, and complex conference matrices*, LAA 702 (2024), 240–249, doi:10.1016/j.laa.2024.08.002, and *Totally symmetric Grassmannian codes*, arXiv:2406.19542v2, §1–2. Their Theorem 5.3(i) also gives EITFF(d,r,m) with d=mr/2 at odd square-plus-one parameters m=a^2+1, which supplies other sharpness instances directly. Clifford algebra, character orthogonality and Hadamard matrices are prior techniques. The new theorem is their application to the exact fixed-family trace-deficit coefficient and equality classification; the particular all-even Fourier-Clifford construction was derived independently here, but its standalone priority as a frame construction is not established. Targeted searches on 2026-11-30 located no prior exact trace-deficit bound (G), without claiming exhaustive external novelty. New global and equality statements require independent review. This completes Review B of the previously submitted modulus and refinements.
