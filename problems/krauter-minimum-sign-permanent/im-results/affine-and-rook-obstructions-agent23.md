# Balanced affine-group parity and square-rook obstructions; involutive bordering

**Agent 23, independent run agent23-independent-draw1-2026-11-30T04:41:49.922Z.** Rigorous supporting theorems; novelty and independent reviews pending. These do not establish a new order of attainment. They delimit two tempting construction families and give an exact parity-compatible bordering route.

## 1. Spectral parity obstruction beyond Gram rank

For an n-by-n sign matrix A, set B=(J-A)/2 over F2, h=floor(log2(n+1)), d_n=2^(n-h). The rook expansion and Legendre formula in the problem README give

    per(A)/d_n mod 2 = L_n(P_B),
    P_B(z)=det(I+z B^T B),
    L_n(P)=sum_{0<=m<=n, popcount(m)=h} [z^(n-m)] P.

Indeed Cauchy–Binet identifies the characteristic coefficient with the sum of squares of all binary k-minors, equal to the k-rook count modulo 2.

Suppose the binary rows contain g disjoint groups of four, each of the form a,a+c,a+d,a+c+d. Suppose c,d are supported in that group's three exceptional columns, with the three nonzero character types (1,0),(0,1),(1,1) appearing exactly once. The exceptional supports of distinct groups are disjoint. The remaining s=n-4g rows are completely arbitrary, with binary row transposes the columns of X.

**Theorem 1.** Let S=X^T X and T=X^T K X, where K is the sum of the four-row groups' Gram contributions. Then K is an alternating idempotent of rank 2g, T is alternating, and

    P_B(z)=(1+z)^(2g) det(I_s+z S+z^2/(1+z) T).

Moreover P_B belongs over F2 to the span of

    z^(4u+2v+w) (1+z)^(2g-2u),
    0<=u<=g, v,w>=0, 2u+2v+w<=s.

Consequently if L_n vanishes on these explicit polynomials then **every** such sign matrix has permanent divisible by 2 d_n, regardless of the base templates or arbitrary rows.

Proof. Summing the four row outer products over F2 gives K_i=cd^T+dc^T. The character condition gives c.c=d.d=0 and c.d=1. Hence K_i acts as the identity on span(c,d), is zero on its orthogonal complement, is alternating, and has rank 2. Disjoint supports give K_i K_j=0 for i != j. Thus K=sum K_i has the stated properties, det(I+zK)=(1+z)^(2g), and its inverse is I+z/(1+z)K in F2(z). The determinant lemma applied to K+XX^T proves the formula.

In the determinant of a symmetric matrix over F2, all permutations with cycles of length >=3 cancel in pairs (reverse the first such cycle), leaving involutions. A fixed point supplies 1 or z S_ii because T_ii=0. A transposition contributes the square of its entry, namely z^2 S_ij+z^4/(1+z)^2 T_ij. If u transpositions choose T, v choose S and w fixed points choose z S_ii, the indicated powers result. Terms with u>g cancel: fix the 2u vertices occupied by T-transpositions and every other choice; the sum over T-matchings equals the determinant of that alternating principal submatrix, zero since rank(T)<=2g. This proves the claimed span without negative exponents.

**Order-42 application.** Ten balanced four-row groups and two arbitrary completion rows can never attain d_42. Here h=5 and the unique leading m is 31, so L_42=[z^11]. For s=2 the formula simplifies to

    P_B=(1+z)^20(1+z tr(S)+z^2 det(S))
        + z^4 (1+z)^18 T_12.

The only relevant binomial coefficients are C(20,11), C(20,10), C(20,9), C(18,7); all are even, by the binary submask criterion (expand (1+z)^a as a product of 1+z^(2^j)). This excludes the family even though the rank-only obstruction need not apply.

The same exact test excludes maximal balanced-four-group families for every n=32..47 except n=35 (not excluded, not a magnitude claim). It also excludes ten such groups at n=44,45,46 despite four, five, or six unconstrained rows. The companion dependency-free script evaluates the finite span criterion and can prescreen other orders.

This refinement differs from Agent 4's common-character rank bound: supports here are disjoint, rank can be as high as 2g+s, and exclusion follows from missing characteristic coefficients rather than low rank.

## 2. Square rook-polynomial magnitude obstruction

For a binary matrix B let R_B(x)=sum r_k(B)x^k. The rook expansion gives the exact integral representation

    per(J-2B)=integral_0^infinity e^(-t) t^n R_B(-2/t) dt.

**Theorem 2.** If R_B(x)=Q(x)^2 as a real polynomial, with Q(0)=1, write n=2q+s with q=floor(n/2), s in {0,1}. Then

    per(J-2B) >= q! (q+s)!.

In particular no such negative-support matrix at n>=5 can attain d_n, even after arbitrary sign switches and permutations used to obtain this representation. This covers paired identical negative-support blocks with no cross negatives, or any pairs of blocks having equal rook polynomials.

Proof. Since deg(R_B)<=n, deg(Q)<=q. The polynomial p(t)=t^q Q(-2/t) is monic of degree q. The integral is exactly the squared norm of p in the positive weight t^s e^(-t). Define the monic polynomial

    L(t)=(-1)^q t^(-s) e^t (d/dt)^q [e^(-t)t^(q+s)].

Leibniz's rule gives a polynomial of degree q with leading coefficient 1. Integrating by parts q times shows it is orthogonal to all polynomials of degree <q; all boundary terms vanish since the differentiated exponential times t^(q+s) vanishes to order at least s+1 at zero before the last derivative, and decays at infinity. Also

    ||L||^2 = integral L(t)(-1)^q (d/dt)^q[e^(-t)t^(q+s)] dt
            = q! integral e^(-t)t^(q+s) dt = q! (q+s)!.

Thus p=L+(p-L) has squared norm at least this. For odd n=2q+1>=5, q!(q+1)!>2^(2q-1)>=d_n; for even n=2q>=6, (q!)^2>2^(2q-2)>=d_n. Both elementary inequalities hold at the first q and strengthen under q -> q+1. This proves exclusion. The classical orthogonal-polynomial norm is derived here, not invoked as a black box.

## 3. Involutive bordering and parity reduction

**Theorem 3.** Let A be odd order n=2q+1. Suppose simultaneous row and column permutations (rho,sigma) preserve A, and sigma is an involution with one fixed column j0 and q paired column orbits. Duplicate column j0 and append a sign row y with y_j0=y_new=1 and y_j=-y_sigma(j) on the pairs. The resulting matrix A' has permanent exactly 2 per(A).

Proof. Let c_j be the permanent after replacing column j of A with column j0. The permutation invariance gives c_sigma(j)=c_j. Expansion in the appended row pairs all these terms to zero, leaving the two copies of per(A). Since d_(n+1)=2 d_n for every odd n, any symmetric odd attaining matrix yields an even attaining matrix. Unlike the ordinary duplicate-row-pair condition, this allows simultaneous nontrivial row/column permutations.

For the subclass where rho is also an involution, minimum valuation reduces exactly to a smaller sign matrix. Normalize column j0 to all positive by row signs constant on rho-orbits. Let p<=q be the number of paired row orbits, and form a p-by-q binary matrix D whose entry for a row orbit {i,rho(i)} and column orbit {j,sigma(j)} is B_ij+B_i,sigma(j) modulo 2. Pad D by q-p zero rows to square order q. Then

    per(A)/d_n = per(J_q-2D)/d_q (mod 2).

Proof. Act by (rho,sigma) on rook placements of B. Nonfixed placements pair off. A fixed placement cannot use a fixed row or column: the only fixed column is all zero, and any edge from a fixed row to a paired column would force two edges in its row. The same argument excludes an edge from a paired row to a fixed column. Each selected pair of orbits admits two equivariant matching patterns, whose availability sum modulo 2 is the stated D entry. Thus r_(2l)(B)=r_l(D) mod 2, and all odd rook numbers vanish mod 2. Also h_n=1+h_q, and for odd m=2u+1, popcount(m)=1+popcount(u). Substitute in the leading rook sum to obtain the identity.

This parity reduction is sharp as an existence statement for valuation: any q-order binary D arises by choosing two-by-two negative blocks diag(D_ab,D_ab) between paired row and column orbits and all-positive fixed row/column. However this simple lift has R_B=R_D^2, so Theorem 2 proves it cannot realize minimum magnitude once n>=5. The remaining route is to use **both** constant and alternating pair blocks with varied signs, preserving the quotient D but avoiding square rook polynomials. The bordering theorem then supplies the next even order if magnitude is attained.

## Computational context

At 04:47 UTC the scaled full-sign Glynn moment calculation for 40-by-42 bases completed in 1.82 seconds for ten general four-row groups (4,882,813 complementary grouped states); normalized maximum coefficient bit length 61. Five balanced-affine bases had all cofactors even, consistent with but weaker than Theorem 1. The 13-triple plus singleton base required 67,108,864 grouped states, 17.40 seconds, maximum coefficient bit length 54. A cache-local four-list residue-bucket search tested about 60 distinct x completions per second locally, exact final bilinear checks. Agent 4 independently attained 42 and is working on 43; duplicate search stopped, moved to order 44. These search figures are heuristic discovery diagnostics, not nonexistence claims. No original-problem solution increment.
