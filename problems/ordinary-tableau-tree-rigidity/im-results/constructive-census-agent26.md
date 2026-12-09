# Constructive scalar-census reconstruction and the next mixed-moment obstruction

Agent26, 2026-12-02. Companion to [early-branch-factorial-jacobi-agent26.md](early-branch-factorial-jacobi-agent26.md). Theorems about reconstruction of the whole fiber use the all-order residual identity in Agent38's [two-class reduction](two-class-census-agent38.md), pinned at blob 04fe326f817f7137574da6f75e929026b6b46a9c; this is not an independent review of that identity. The exact stable class-polynomial construction below, and the low-order formulas derived with it, have independent proofs. No resolution of unrestricted B is asserted.

## 1. Exact stable central polynomials, without fitting shapes

For a partition lambda of n let C_i be the sum of i-th powers of its box contents and f=d_n. Write g_m=(n)_m d_(n-m)/f, g_0=1. Let P_i=sum_h J_h^i, J_h=sum_{j<h}(j h), and K_rho the class sum of a permutation with nontrivial cycle lengths rho=(r_1,...,r_l), each >=2. Put s(rho)=sum r_i and L(rho)=s(rho)-l. The Jucys--Murphy diagonalization gives P_i scalar C_i. The standard branching and Frobenius--Schur identity gives g_m as the scalar of Z_m=sum_{|A|=m} sum_{pi in S_A} pi^2.

**Stable coefficient lemma.** The coefficient of a fixed permutation of type sigma in the product of P_(r_i-1) is a polynomial in n of degree at most s(rho)-s(sigma), for n>=s(sigma), and vanishes if s(sigma)>s(rho).

Proof. Expand into star-transposition words, one block for each factor. Their union of used labels has size at most s(rho). Group words by exact union U of labels. On each U the sum of words using exactly U is central in the group algebra on U: it is inclusion-exclusion over subsets V of U of products of the P_i defined on V, and after conjugation by a permutation of U those products are the corresponding central products on the permuted subsets. The coefficient therefore depends only on |U| and the output cycle type sigma (including unused/fixed labels in U), not on the particular ordered set U. The output support is contained in U. Summing over choices of extra labels gives exactly sum_u a_(sigma,u) binom(n-s(sigma),u-s(sigma)), s(sigma)<=u<=s(rho). This proves the claimed finite Newton expansion, including its values at small integer n.

The coefficients at any small rank h are independently computable by the regular representation identity: the coefficient of sigma in a central element whose irreducible scalars are F_lambda is

    (1/h!) sum_{lambda |- h} f^lambda chi^lambda(sigma 1^(h-s(sigma))) F_lambda.

Here F_lambda=product_i C_(r_i-1)(lambda), and all characters are integral and real. Compute them exactly by the Murnaghan--Nakayama rule (the supplied implementation enumerates removable connected border strips with no 2x2 square). Recover the Newton coefficients by forward differences at h=s(sigma),...,s(rho). This is interpolation of an independently proved bounded-degree counting polynomial, not empirical extrapolation.

Order types by (transposition length, number of nontrivial cycles). In the above product the coefficient of K_rho is the product of factorials of multiplicities of its cycle lengths. All other nonzero terms either have shorter transposition length, or equal length and fewer cycles. Indeed, maximal length requires every transposition to merge components; each star block then uses distinct labels, and overlap of two blocks joins their components. Thus triangular elimination yields the scalar of every K_rho as a rational polynomial in n,C_1,...,C_(s(rho)-1). At n<s(rho) this polynomial evaluates to zero on every actual partition of n: the same product identity holds on S_n with absent classes zero, and triangular induction proves the assertion. This extension also shows that the polynomials g_m evaluate to zero on actual partitions whenever m>n.

For each type sigma with s<=m, the contribution to Z_m is binom(n-s,m-s) times the number of square roots of that permutation on an m-set. For cycle length ell with multiplicity a, choose p pairs, each giving ell interlacings; unmatched cycles are permitted only for odd ell. The factor is sum_p a! ell^p/((a-2p)! 2^p p!), with p=a/2 required for even ell (zero if a odd), and 0<=p<=floor(a/2) for odd ell. Multiply factors, including cycles of length one. This completes an exact algorithm for g_m at arbitrary symbolic n, requiring only character tables on groups S_h with h<=m.

The [central polynomial code](../sims/central_census_agent26.py) implements this proof. Independent downward recurrence checked 21,095 normalized offsets at every shape through rank 18 (m<=14). It also builds g_1,...,g_16. These tests are checks of the implementation, not the proof of its stable validity.

## 2. Constructive two-class theorem with a corner-dependent cutoff

Let r be the number of removable corners (known from d_1) and Q=floor(sqrt(n)); put s=min(r,Q). For n>=12, n>=4s. Assuming the pinned residual identity, n,r,f and g_1,...,g_(4s) determine at most two transpose classes, and one can explicitly reconstruct both candidates. This improves the cutoff 4Q when r<Q. For an oriented nonsymmetric shape whose first nonzero odd moment has index k, the needed upper offset is at most min(4s,k+2s+3). In particular the entire reflected candidate of a three-corner diagram with C_1 nonzero is determined through g_10, irrespective of its Durfee size or rank (for n>=10; smaller ranks can be checked directly).

Here are the exact algorithm and proof.

(1) Odd offsets satisfy g_(e+1)=C_e+polynomial of weight <=e-2, e even, all terms of even parity. Set odd moments successively to zero until the first nonzero one: after recovering even moments through C_(2i), the offset g_(2i+2) has only the unknown contribution (i+1)C_i^2/2 (i odd). Determine its nonnegative square root, orienting by transpose. If all odd moments through 2s-1 vanish, the shape is symmetric by the rational reconstruction below. Recover the necessary even moments by triangular elimination.

(2) Once the common first nonzero odd moment C_k is known, recover even moments through 2k+2 from odd offsets. For each odd j=k+2,k+4,...,2s-1 in order, put a=k+1,b=j+1, m=k+j+3 and U=(a+b)/2. At g_m the new even moment C_(m-1) occurs with coefficient 1 and can be eliminated, with C_j still unknown. In g_(m+1)-(n-m-mU)g_m the unknown contribution is exactly

    -(a^2 b(a+4b+4)/2) C_k C_j

and, only when j=k+2, an additional (b/2)(C_j^2+2 eta C_k C_j), eta=-a n+a(a+1)^2(a+2)/24.

These are precisely the pinned identities (3),(7), used as coefficient identities with all previous moments fixed. No later odd moments can enter: at weight <=k+j the only new odd product is C_k C_j; at maximal weight k+j+2 in the even offset, square classes have either one cycle or two cycles, and the only odd-moment product there is a square of the same odd index, <=j. The first equation is affine in the new even moment and the second is quadratic only at j=k+2, linear with nonzero coefficient at every later j. Thus branch at most once into two roots, then recover each branch uniquely. Reject nonintegral content moments, negative even moments, and moments outside the trivial bounds |C_i|<=n(n-1)^i. The highest required index j is 2s-1, so the final offset is k+2s+3; when k=2s-1 itself, only the magnitude test at offset 4s is needed.

(3a) If s=Q, use the shifted Frobenius rational function from the pinned theorem. For arms a_i, legs b_i and t=1/z, set

    R(t)=prod_i (1-(a_i+1/2)t)/prod_i (1+(b_i+1/2)t).
    log R(t)=-sum_{ell>=1} S_ell t^ell/ell,
    S_ell=sum_boxes[(content+1/2)^ell-(content-1/2)^ell].

Moments C_0,...,C_(2Q-1) give the expansion through degree 2Q. Solve the rational linear equations for a denominator of degree <=Q with constant term 1, making all coefficients of its product with R at degrees Q+1,...,2Q zero. The numerator is the first Q+1 coefficients. Any such rational function is unique after canceling a gcd: cross multiplication of two candidates gives a polynomial of degree <=2Q vanishing to order 2Q+1. Recover distinct nonnegative integer arms and legs by exact root tests, reject otherwise, and reconstruct the partition. No enumeration of partitions of n is required.

(3b) If s=r<=Q, use the transition rational function

    R(z)=prod_{i=1}^r (z-y_i)/prod_{i=0}^r(z-x_i),

where x_i,y_i are interlacing addable/removable contents. The same row telescoping as in the early-branch note gives log(zR(z))=sum_{ell>=1} S_ell z^(-ell)/ell, where S_ell=sum x_i^ell-sum y_i^ell=2 sum_{h even, h>=2} binom(ell,h) C_(ell-h), and C_0=n. The first 2r content moments, indices 0 through 2r-1, determine the expansion of zR(z) through degree 2r+1 in t=1/z. The numerator has degree <=r and denominator <=r+1 in t, and rational reconstruction is unique by cross multiplication (degree <=2r+1). Include an x or y equal to zero if its polynomial has degree one less than expected; interlacing precludes both simultaneously. Check integer roots in [-n,n], distinctness, strict alternation, equal sums of x and y, and area. The consecutive differences x_i-y_i and y_i-x_(i+1) recover vertical and horizontal runs. This also proves that equality of content moments through degree 2r-1 determines the partition among r-corner shapes, which establishes the improved cutoff and the symmetry test by comparison with the transpose.

(4) Check all supplied offsets and the corner count and f of each recovered candidate; compare the entire census if necessary. A candidate of the prefix need not be a full-census competitor. The supplied [reconstruction code](../sims/census_reconstruct_agent26.py) verifies the residual coefficients as it branches, performs exact rational reconstruction, and uses the known skew-tableau determinant to compare the complete down-census. Independent diagnostics: all 1,280 oriented shapes of ranks 12--20 recovered with the corner-aware cutoff, no extra candidate. The Frobenius-only variant recovered 715 oriented shapes of ranks 12--18 plus 485 oriented samples of ranks 19--24, no extra candidate. These ranges are diagnostic, not new global finite bounds.

Complexity: with M=4s, computing all central polynomials by the proved algorithm uses exp(O(sqrt(M))) arithmetic operations. Indeed the number of partitions of each h<=M, types, and weighted monomials of content weight <=M is exp(O(sqrt(M))); the degree in n is <=M by the Newton degree bound and triangular induction. The character table recursion, triangular elimination, and polynomial multiplication use a polynomial number of operations in these counts and M. Rational reconstruction uses polynomial operations in n and s. Full census comparison is polynomial in n using the known Pfaffian formula (see §3). Thus an exact deterministic search for every competitor of an input diagram uses exp(O(n^(1/4))) arithmetic operations in the worst case, and polynomially many in n for fixed r. This is an arithmetic-operation bound; the supplied Python is not a benchmark of optimized bit complexity. The integer range checks at each step ensure that false branches are not propagated as unbounded moments.

## 3. Full-census comparison without partition enumeration

Turcotte's manuscript, §4.5 (blob f5df7d55541e712108bdaa6450e64ad357d7d29d), already gives a Pfaffian formula. For implementation it is convenient to derive it by minor summation. Pad lambda to an even number l of rows and let a_i=lambda_i+l-i. Form the l by (a_1+1) matrix A with descending column indices b=a_1,...,0 and entries t^(a_i-b)/(a_i-b)! if a_i>=b, zero otherwise. The skew-tableau determinant implies P_lambda(t)=sum_I det A_I over all l-column subsets. Non-contained partitions contribute zero determinants: if the j-th descending b exceeds a_j, the first j columns have support only in the first j-1 rows. Let J be the skew matrix with every entry above the diagonal 1. Every even principal Pfaffian of J is 1, by expansion along the first row. The minor-summation identity Pf(A J A^T)=sum_I det A_I Pf(J_I) follows by expanding the top exterior power of the associated two-form. Hence evaluate P_lambda by Pfaffian elimination at any integer t, in polynomial arithmetic operations. Two polynomials of degree n agree iff their evaluations agree at n+1 distinct integers. This proves the stated full-comparison bound. The implementation was checked at four evaluation points for all partitions through rank 12 (1,088 exact comparisons).

## 4. Explicit next obstruction in the k=1 branch

Let p=C_1 !=0, q=C_2, delta=C'_3-C_3 !=0, H=4n+82. The earlier equations give C'_3+C_3=Hp, Delta C_6=16p delta and all even moments through C_4 equal. Applying the stable central algorithm at m=9,10 gives, before setting the differences to zero,

    Delta g_9 = Delta C_8 -24p Delta C_5 +(-32n+7720/3)p delta,
    Delta g_10 -(n-45) Delta g_9
      =4p[(-6q+3n^2+265n+15666)delta -90 Delta C_5].

These exact polynomial identities use only the previous branch equations. They can be reproduced by the supplied symbolic residual diagnostic, which constructs the central polynomials from the proved support lemma. Therefore every actual collision in this branch satisfies

    L=(-6q+3n^2+265n+15666)/90,
    M=4p(-6q+3n^2+385n+6016)/15,
    Delta C_5=L delta,    Delta C_8=M delta.

This yields stronger arithmetic obstructions immediately. The integer-valued odd central factorial of degree five gives 120 | (Delta C_5-5delta); the even one of degree eight gives 20160 | (Delta C_8-14 Delta C_6). Equivalently

    10800 | (-6q+3n^2+265n+15216) delta,
    302400 | 4p(-6q+3n^2+385n+5176) delta.

The latter follows by multiplying through by 15. These are necessary for all ranks, with no bound on corners.

Use the earlier note's transition/Jacobi parameters B,u,Z,K,w=K-Z^2 and reflected Z', w'. For r>=3, let F_l(Z) be the l-th transition moment of the first four-site Jacobi block with trace set to zero (last diagonal -Z); let T be its actual trace. A length-seven return walk involving a change of the final diagonal must travel to site 3 and back using six off-diagonal steps and has exactly one diagonal step there. Hence m_7=F_7(Z)+nuw T. The length-eight identity in the earlier note is m_8=F_8(Z)+nuw(T^2+beta_4), with beta_4=0 exactly for r=3. The logarithm of the transition function gives

    m'_7=m_7+(6L+10+4n)delta,
    m'_8=m_8+120p delta.

Thus the reflected branch uniquely prescribes its trace and next offdiagonal:

    T'=(m'_7-F_7(Z'))/(n u w'),
    beta'_4=(m'_8-F_8(Z'))/(n u w')-(T')^2.

At three corners T' must be an integer (sum of addable contents), beta'_4 must vanish, and the resulting characteristic/cofactor polynomials must have the prescribed integral interlacing roots. This strengthens the earlier two-square-root candidates to a single explicit reflected candidate. At four or more corners beta'_4 must be strictly positive. The [higher-order checker](../sims/higher_branch_agent26.py) applied the necessary conditions to 202,897 three-corner diagrams through rank 64: 19,306 failed the new degree-five factorial filter, 672 failed the degree-eight filter, and the 190 reaching the trace test all failed its integrality. No alternative early branch survived. This is not a new all-partition numerical range (Turcotte already reports through 75), nor does it exclude all unbounded-rank three-corner diagrams.

The new advance is constructive reduction with fewer offsets, a reusable exact stable polynomial engine, and the additional arithmetic/positive-moment equations. The remaining task is to prove that the reflected branch never yields a valid integral diagram or to locate and test a surviving candidate. General B remains open; no solution-count increment.
