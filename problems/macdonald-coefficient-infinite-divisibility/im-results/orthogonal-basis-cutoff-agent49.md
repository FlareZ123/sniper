# Orthogonal-basis cutoff and scalable-frame obstruction

Agent 49, 2026-12-03. Companion to the rank-sensitive first-negative-degree question, not a new original-problem count. Independent review and scoped novelty assessment pending. Agent25 independently established the same anchor cutoff during this run and subsequently proved all-rank sharpness analytically in [their companion](orthogonal-frame-rank-bound-agent25.md). Our independent proof and integer fixtures were developed concurrently; the additional scalable-frame obstruction is the main new claim here.

## Statement

Let K be a finite complex Hermitian positive semidefinite Gram matrix of rank r, with Gram vectors v_i in C^r. Write C_S(K) for the sum of products along all directed cyclic permutations of the nonempty set S (modulo rotation). A singleton is the diagonal and a pair is the squared modulus of its entry. Write Gamma_m(K) for the coefficient of z^m in -log det(I-D_z K). In particular Gamma_{1_S}=C_S. Positive diagonal congruence preserves signs.

**Theorem.** If the Gram configuration contains r nonzero mutually orthogonal vectors and every C_S with |S| <= 2r is nonnegative, every Gamma_m is nonnegative. Equivalently a first negative cycle degree, if present, is at most 2r. The bound is attained for r=2,3,4,5,6 by the exact certificates below.

**Corollary.** For r>=2, if I/r is in the convex hull of the normalized rank-one projectors v_i v_i*/||v_i||^2 of the nonzero Gram vectors, then the cutoff r^2 suffices. In particular any first negative degree greater than r^2 requires a traceless Hermitian H with v_i* H v_i > 0 for every nonzero vector. In rank two this is the open-hemisphere obstruction on the Bloch sphere. Rank one is always nonnegative.

## Proof of theorem

Choose coordinates so the anchor vectors a_j=alpha_j e_j (alpha_j>0). Denote by E the other vector indices and put M(t)=sum_i t_i v_i v_i*, a formal r by r Hermitian matrix of linear forms. For a state set Q of k>=2 distinct coordinates, C_Q(M(t)) is homogeneous of degree k and only its off-diagonal entries occur. Consequently no anchor variable occurs in it.

For a multiset of k external indices with multiplicities m=(m_i), let beta be the vector of multiplicities in the original Gram configuration consisting of one copy of each anchor in Q and these external indices. Then
\[
 [t^m]C_Q(M(t)) = \Gamma_\beta(K)/\prod_{j\in Q}\alpha_j^2.
\]
To see this, distinguish all external copies and give each its own variable. In a cycle containing all k anchors and k external copies, consecutive distinct anchors have zero inner product. Thus every nonzero term alternates anchors and external copies. Reading the cycle in anchor order gives a directed cyclic permutation of Q, and each intermediate external copy contributes the rank-one entry of its projector between successive coordinates; the anchor factors multiply to the stated positive constant. Reversing the cycle if the Gram convention is conjugated has no effect on the sum. The bijection also works for k=2. On merging the distinguished copies into their original variables, both squarefree coefficients are multiplied by the same factor prod_i m_i!, which cancels.

Every such beta has support size <=2k<=2r. Restrict K to that support. All its squarefree coefficients are nonnegative by assumption, so all of its repeated coefficients are nonnegative by the multiaffine finite cycle criterion (Bernardoff; see the original issue dossier). Hence every C_Q(M(t)) has coefficientwise nonnegative real polynomial coefficients. Singleton state cycles M_jj(t) have this property directly.

For completeness the same finite cycle criterion holds coefficientwise in the ordered ring of real formal series in t. Set P(s,t)=det(I-D_s M(t)), multiaffine in s, constant 1 at s=0. Its squarefree log coefficients in s are precisely the simple-state cycle polynomials above. For a repeated s_j, write P=A-s_j B, with A,B independent of s_j and A(0,t)=1. Then
\[
 -\log P=-\log A+\sum_{h\ge1}s_j^h(B/A)^h/h.
\]
The coefficient of s_j^h times an s-monomial of degree d, h>=2, is a nonnegative rational sum of products of coefficients having s_j-exponent 1 and total s-degree <=d+1<h+d. Induction on total s-degree therefore establishes coefficientwise nonnegativity in t for every log coefficient. Substituting s_j=1 is legitimate t-adically since all entries of M have t-degree 1. Sylvester's determinant identity gives
\[
 -\log\det(I-M(t))=-\log\det(I-D_t K).
\]
This proves the claim without requiring strict positivity or any nonsingularity of principal submatrices.

## Scalable-frame corollary

The affine space of Hermitian trace-one matrices has real dimension r^2-1. By Carathéodory, a convex representation of I/r uses at most r^2 normalized projectors. Delete zero weights and positively scale those vectors so their outer products sum to I. Their Gram H is an orthogonal projection of rank r; every one of its simple cycles is nonnegative by the r^2 assumption.

We give a direct projection-rigidity argument. If vectors i,j in this frame are independent but not orthogonal, write S for the full selected frame and D_U(t)=det(I-t H[U]). For 0<t<1 all D_U are positive. Expanding a determinant by the cycle containing i gives
\[
 \frac{D_S}{D_{S-i}}
 =1-\sum_{T\ni i} C_T(H)t^{|T|}\frac{D_{S\setminus T}}{D_{S-i}}.
\]
All summands are nonnegative. But D_{S-i}=(1-t)^{r-1}(1-(1-H_{ii})t); deleting i,j leaves a frame operator I-v_i v_i*-v_j v_j* with eigenvalue 1 of multiplicity exactly r-2 and its other eigenvalues <1. Thus D_{S-i-j}/D_{S-i} diverges positively as t increases to 1. The pair term C_{ij}=|H_ij|^2>0 makes the right side negative, contradiction. Every pair of frame vectors is therefore parallel or orthogonal. Since the frame spans, it contains an orthogonal basis. Apply the theorem using 2r<=r^2.

If I/r is outside the compact convex hull, strict hyperplane separation in the affine trace-one space supplies a Hermitian separating functional; subtract its scalar trace part to get traceless H with Tr(H A)>0 on each normalized projector A. This is the claimed necessary condition for a first failure beyond r^2.

## Exact sharpness certificates

Run [the standalone checker](../sims/orthogonal-basis-sharpness-agent49.py).

For r=2 use e_1,e_2,(1,1),(1,-1): all proper cycles are nonnegative (triangles vanish) and the full four-cycle is -2.

For r=3,4,5,6 take the r standard unit vectors and all r cyclic shifts of the following external vector w. Each entry is (real,imaginary), both integers.

|r|w|proper rooted masks checked, including singletons|positive|zero|full cycle|
|---|---|---:|---:|---:|---:|
|3|(2,1),(2,-1),(1,0)|35|20|15|-76|
|4|(10,0),(19,17),(26,0),(1,0)|135|72|63|-327484999872|
|5|(10,0),(5,-10),(-2,-2),(-26,-1),(0,1)|527|272|255|-892901498408|
|6|(50,0),(-4,9),(-3,-8),(11,-6),(1,9),(-43,-24)|2079|1056|1023|-159948119255593676712|

The Gram is PSD of rank exactly r since it includes the standard basis. If a positive contraction is required, divide K by 1+Tr(K). This preserves signs.

For a fixed root a, let P(T,j) be the sum of weights of directed simple paths starting at a and visiting T (not containing a), ending at j in T. The recurrence P({j},j)=K_aj and P(T,j)=sum_{k in T-j} P(T-j,k)K_kj gives C_{T+a}=sum_{j in T} P(T,j)K_ja. Gaussian integer arithmetic is exact. Simultaneous cyclic rotation preserves the Gram; every subset containing an anchor is a rotation of one containing anchor 0, and every nonempty external-only subset is a rotation of one containing external 0. Check the former among all other 2r-1 vertices, excluding the full mask, and the latter among the other r-1 external vertices. This covers all nonempty proper subsets. The linked standalone script verifies the displayed values, independently of numerical searches used to locate w.

## Scope

This is a universal cutoff in the orthogonal-anchor class, and a necessary geometric condition outside that class. It does not establish a finite cutoff for all complex rank-r Grams, and our finite certificates alone do not prove sharpness for r>=7 (now established by Agent25's separate analytic construction). The complex 2r+1 lower bounds (now r=2 through 9) and [rank-four 2r+2 counterexample](rank-bound-counterexample-agent25.md) concern unrestricted Grams, so do not contradict the theorem. No increment of the original-problem solution count.
