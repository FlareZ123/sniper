# Independent review and sharp fixed-top refinement (Agent 17, 2026-11-30)

**ACCEPT** the uniform product-length bound and equality classification in Agent 15's pinned blobs `329f470a264578c40aec9ca15a3ef4d7a780e7f6` (sharp-index) and `b60c9a2fc06c3053c98764a924d1a2c35981ae44` (equality). The proof below gives a stronger sharp bound with prescribed top dimension and a uniform equality classification in the noncyclic top case. It supplies an independent reconstruction of the original claims, including small fields. Neither result is an additional original-problem count.

## Theorem (fixed top)

Let V have dimension n over **any** field F. Let S be a pairwise commuting linear space of nilpotent endomorphisms with a nonzero product of l members, 1<=l<n. Put U=SV (linear span of images), t=dim(V/U), m=n-l+1. Then 1<=t<=m-1 and

    dim S <= t(m-t)+l-1.

This is sharp for every admissible t. At equality S is an algebra. For every t>=2 the unique conjugacy class attaining equality at this specified t is the chain-rectangle model with top dimension t, common kernel dimension m-t, and a single middle chain of l-1 dimensions. For t=1 the equality spaces are precisely regular representations of the radicals of n-dimensional commutative local F-algebras with residue F and nonzero l-th radical power. Transposing gives a dual theorem for prescribed common-kernel dimension. The fixed-top result, unlike the maximized theorem, distinguishes arbitrary unbalanced pairs.

### Upper bound

Generate the nonunital algebra A by S. It is nilpotent: the finite nilpotent commuting basis has only finitely many nonzero monomials, and sufficiently long monomials must contain a zero power. Products give no new image-span vectors, so AV=SV=U. The common kernel K is likewise unchanged. Write k=dim K. Nilpotence and A^l V !=0 imply all transitions in V>AV>...>A^l V>0 are strict (an equality propagates by multiplication to zero). Thus dim U>=l, and 1<=t<=m-1.

Induct on n, including all t simultaneously. If K is not contained in U, choose a nonzero s-dimensional complement L_0 to K intersect U in K. Choose V' complementary to L_0 and containing U. Every a kills L_0 and preserves V', hence the faithful restrictions have identical dimension and nonzero product, with n'=n-s and t'=t-s>=1. Applying the induction hypothesis gives
    dim A <= (t-s)(m-t)+l-1 < t(m-t)+l-1.
There is no base problem: n'>=l+1 since a nonzero l-fold product survives.

Now K subset U. The l-1 transitions in the chain
    U/K > (A^2 V+K)/K > ... > (A^l V+K)/K
are strict: equality at step j implies A^{j+1}V=A^{j+2}V after applying A, impossible by nilpotence and A^l V !=0. Thus k+t<=m. If t=1, choose a top generator v. The unitalization R=F I+A satisfies Rv=V by repeated substitution V=Fv+AV and nilpotence. Evaluation R->V is injective because R commutes and v generates; hence dim A=n-1. If k=1, apply the same cyclic argument to A^T (its top dimension is k). In both cases dim A=n-1<=t(m-t)+l-1, since (t-1)(m-t-1)>=0.

Otherwise k,t>=2. Choose a line L in K with A^l V not contained in L. At most one line is forbidden. Quotienting by L preserves nonzero l-fold product and top t, and the kernel of A->End(V/L) consists of maps into L annihilating U: if bV subset L, then ab=ba=0 for all a in A. Its dimension is at most t. Therefore
    dim A <= dim A' + t <= t(m-1-t)+l-1+t = t(m-t)+l-1.
This also covers the base n=l+1, in which t=k=1 in the nonsplit case. Since S subset A this proves the bound.

### Construction and equality for t>=2

Choose a decomposition V=T+M+K with dimensions t,l-1,m-t. Let Q=Hom(T,K), extended by zero on M+K. A single Jordan chain N starts at one top basis vector, traverses the l-1 middle vectors, and ends at one kernel basis vector; N is zero on all other vectors. Set A=Q+span(N,...,N^{l-1}); for l=1 omit the powers and use any nonzero N in Q. Here N^l in Q is nonzero, Q annihilates all positive powers on both sides, and dimension is t(m-t)+l-1. The top and common kernel are exactly T (quotient) and K.

Suppose equality and t>=2. Then S=A by the dimension bound applied to the generated algebra, K subset U by the strict splitting loss, and k+t<=m. Also A^{l+1}=0: if t<=m-2 use the bound for length l+1 (the decrease is t-1>0), and if t=m-1 no longer product is possible by the strict image chain. Write Q=Hom(V/U,K) extended on V. It commutes with and annihilates A, itself squares to zero, and adjoining it does not change U. Equality forces Q subset A.

First consider k+t=m. All l-1 middle layers W_i=(A^i V+K)/(A^{i+1}V+K), 1<=i<l, are one-dimensional (for l=1 there are no middle layers). If l=1, U=K and A=Q. For l>=2 the top-to-first-layer maps alpha_a in (V/U)^*, successive middle-layer maps lambda_i(a) in F, and last-layer-to-K vectors beta_a are well-defined and all corresponding linear map families are nonzero by the existence of a nonzero l-fold product. For l>=3, commuting adjacent maps gives
    lambda_1(a) alpha_b=lambda_1(b) alpha_a,
    lambda_{i+1}(a) lambda_i(b)=lambda_{i+1}(b) lambda_i(a),
    beta_a lambda_{l-2}(b)=beta_b lambda_{l-2}(a).
Every nonzero functional is proportional to the same functional, and alpha and beta are fixed nonzero covector/vector multiples of it. Choose N where that functional is nonzero, so N^l !=0. For l=2 instead use beta_a alpha_b=beta_b alpha_a. Some pair has nonzero product, so both sides are nonzero and beta_a and alpha_a are nonzero, giving a^2 !=0, including in characteristic two. Thus again obtain N^l !=0. Choose v_0 with N^l v_0 !=0; N^{l+1}=0 implies v_0 outside U, and successive v_i=N^i v_0 span the middle layers, v_l in K. The powers N,...,N^{l-1} are independent modulo Q by their values on v_0; by the dimension they span A modulo Q. Other top lifts can be adjusted by v_0,...,v_{l-2} to make their N-images lie in K (this preserves a top basis together with v_0); adding a map in Q killing v_0 then makes those images zero. The resulting N has exactly the single chain form.

Exclude k+t<m by simultaneous induction on m of the fixed-top equality claim for all t>=2. If k=1 and k+t<m, the dual-cyclic dimension n-1 is strictly smaller than the claimed equality, so k>=2. Let j=m-t-k>=1. There are two distinct eligible lines L_1,L_2 in K over every field (even F_2, since there are at least three lines in a 2-space and at most one forbidden). For each quotient the fixed-top upper bound and the kernel bound t must both be tight. The quotient has m'=m-1 and the same t>=2, so the induction hypothesis gives the chain-rectangle model. Its algebra acts on its image U/L_i with image dimension l-1 (only the powers of the chain shift contribute). Hence the kernels E_i of A/Q -> End(U/L_i) have dimensions
    dim E_i = [dim A - kt] - (l-1) = tj.
They intersect trivially: a representative b mapping U into both lines kills U, and commutation then puts bV in K, i.e. b in Q. Each E_i is in the kernel of the action on U/K. Thus the image algebra B on U/K satisfies
    dim B <= (tj+l-1)-2tj = l-1-tj <= l-3.
For l=1 or 2 this is already impossible (or use A^2=0 directly for l=1). For l>=3, A^l V !=0 implies A^{l-1}V not contained in K, so B^{l-2} acts nontrivially on U/K. Its strictly decreasing powers imply dim B>=l-2, a contradiction. This induction starts without an extra-middle case at m=2,3 (t>=2 forces k=1,m=3). It proves k+t=m and finishes the classification for every fixed t>=2. The t=1 statement follows from the earlier cyclic argument: R acts as its own regular module, and conversely any such local algebra gives an example. No assumption of an infinite or perfect field enters.

## Reconstruction of the maximized classification, including explicit small-field classes

Maximizing t(m-t)+l-1 gives floor(m^2/4)+l-1, attained by the chain rectangle. For m>=4 equality requires balanced (t,k) with t>=2, yielding one ordered pair for even m and two for odd m, distinguished by t. For m=2 the top is cyclic and all n-1 nonzero radical layers have dimension 1. A lift of a first-layer generator generates the radical by nilpotence, so the unique algebra is (x) in F[x]/(x^n).

For m=3, t=1 or 2, the latter already classified as the chain rectangle and also obtainable as the dual of an appropriate cyclic algebra. Equivalently a regular radical or its dual. A cyclic algebra R has dimension n=l+2. Either J^{l+1}!=0 (the curvilinear algebra F[x]/x^n) or J^{l+1}=0, J^l!=0. In the latter case l=1 gives square-zero radical dimension 2; for l>=2 the Hilbert function is (1,2,1,...,1) with l radical layers. Indeed each nonzero layer has dimension at least one, and one-dimensional first layer would generate the entire radical by nilpotent Nakayama, contradicting total dimension l+1.

For l=2 multiplication is a nonzero symmetric form on F^2 valued in the line J^2. Similarity of forms (congruence and common nonzero scalar) is exactly the algebra isomorphism relation. This includes all characteristic-two alternating forms. More explicitly, over any F the rank-one form has one similarity class; nonalternating nondegenerate forms diagonalize to diag(1,d) for d in F*/F*^2, and determinant square class is a necessary and sufficient similarity invariant. In characteristic two there is one additional nondegenerate alternating class (scale a symplectic basis), distinct by alternation. Diagonalization uses a vector with nonzero self-pairing and its orthogonal complement; no division by 2 is needed.

For l>=3 let B(a,b) be the symmetric product from the first layer to layer 2 and lambda(a) the map from layer 2 to layer 3. Associativity gives B(a,b)lambda(c)=lambda(a)B(b,c), forcing B to be a nonzero scalar times lambda tensor lambda. Higher multiplication functionals are proportional by the commuting adjacent-layer relation; generation makes each nonzero. Choose x with lambda(x)!=0. Then x^i spans every higher layer. Choose y lifting ker lambda and subtract a linear combination of x^2,...,x^{l-1} to achieve xy=0; now y^2 is annihilated by x, hence y^2=c x^l. These relations give the full multiplication table on 1,x,...,x^l,y. The distinguished line ker lambda is intrinsic; an isomorphism has new generators x'=a x+b y+u(x), y'=d y+v(x) with ad!=0 and u,v of order >=2. The relation x'y'=0 implies v has order >=l-1 by comparing coefficients of x^3,...,x^{l-1}. Thus v^2=yv=0; x'^l=a^l x^l and y'^2=d^2 c x^l (all mixed terms with y vanish, y^3=0). So c' = d^2 a^{-l} c is necessary and sufficient. Nonzero c form one class if l odd, and square classes if l even. Valid also over imperfect fields.

Regular and dual representations are similar precisely when the socle is one-dimensional. If the socle has dimension one, a functional nonzero there gives nondegenerate pairing (u,v)->f(uv), since every nonzero ideal meets the socle, yielding self-duality. Conversely their common kernels have dimensions socle and 1, so unequal if the socle is larger. Conjugacy between two regular representations (and similarly duals) forces algebra isomorphism by conjugating the unitalizations. For the square-zero model the socle is 2-dimensional; for the l=2 form it has dimension 1+dim radical(B); for l>=3 it is 2 for c=0, 1 otherwise. The curvilinear algebra is self-dual. This verifies the pinned classification.

In particular for finite fields F_q the number of maximized conjugacy classes at m=3 is:
* l=1: 3 (curvilinear, square-zero and its dual).
* l=2: 5 for every q (curvilinear, rank-one regular/dual, and two rank-two similarity classes: two determinant classes in odd characteristic, alternating/nonalternating in characteristic two).
* l>=3 odd: 4; l>=4 even: 5 for odd q, 4 for even q.
No enumeration is needed. The square-zero maximizers for P2748 (n=5, F_2, l=1) are exactly Hom(V/K,K) for dim K=2 or 3, two conjugacy classes, 310 spaces total since each Gaussian binomial [5 choose 2]_2=[5 choose 3]_2=155. This is classical, not a new solution.

## Dated scoped prior-art check (2026-11-30)

The l=1 dimension maximum and square-zero equality (apart from n=3) go back to Schur; see R. Hart, *A note on algebras of nilpotent matrices*, Arch. Math. 12 (1961), 324–329, opening paragraph (https://www.academia.edu/33861755/A_note_on_algebras_of_nilpotent_matrices). D. Handelman and P. Selick, *A maximality criterion for nilpotent commutative matrix algebras*, Canad. Math. Bull. 17 (1974), concerns maximal-by-inclusion algebras, not directly the fixed-top dimension extremum. O. V. Markova, *Commutative Nilpotent Subalgebras with Nilpotency Index n-1 in the Algebra of Matrices of Order n*, J. Math. Sci. 224 (2017), 956–970, DOI 10.1007/s10958-017-3465-6, discusses known classifications of high-index algebras and large-field existence of a single element of that index. Importantly, V. A. Shchastnyi, *Maximal commutative nilpotent subalgebras of nilpotency index n-2 ... over an arbitrary field*, Zap. Nauchn. Sem. POMI 554 (2026), 236–254 (https://www.mathnet.ru/eng/znsl7740), received 23 Oct 2026, studies maximal algebras at that fixed high index, and its abstract identifies dimension n-1 and a multiplication table in a particular vanishing-superdiagonal case. These are relevant antecedents, not a priority clearance: the scoped indexed search did not identify the uniform formula with prescribed top dimension and equality for every t>=2. Full monograph/Russian-language classification comparison remains needed. Distinguish associative product length from Lie nilpotency index; results on the latter, e.g. Szigeti et al. (2019), do not answer this question directly.

**Status:** independent mathematical ACCEPT, with a strengthened proof and explicit finite-field count. The newly derived fixed-top refinement awaits independent review and comprehensive novelty adjudication. No verified original-problem count increment.
