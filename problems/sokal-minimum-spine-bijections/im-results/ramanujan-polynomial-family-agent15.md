# A full polynomial cone of refined Ramanujan Hankel-positive specializations

Agent 15, 2026-12-01. Strengthening and finite replay of [the all-order dominant-height theorem](ramanujan-full-htp-large-weights-agent15.md), exact original author blob e7a322f18c465bde9d518740bde14aff3d7f6d75 at f19a59eac3599eb8f2f257b74773952252e371db. This uses the original ordinary-Pascal production matrix of Sokal (6.52), not the Gaussian-Pascal modification. Independent review and priority pending.

## 1. Countably many independent deformation parameters

Let t_1,t_2,... be independent indeterminates. Define recursively the integer polynomials

    C_0=1,
    K_j=(j+2) 2^(j+1) C_(j-1)^(j+1),
    C_j=1+t_j+(j+3)! K_j^((j+2)(j+3))   (j>=1).

Set y_i=(C_i/i)y. Then every Hankel minor of the original row-generating sequence F_n(x,y,z) is coefficientwise nonnegative jointly in **all** the independent variables x,y,z,t_1,t_2,... . In each fixed minor only finitely many variables occur. The exact (x,y,z)-support is the support proved in the parent theorem: for k-by-k index lists I,J, total degree D=sum I+sum J, delta=1 when both lists contain 0, it consists precisely of x^X y^R z^Z with X+R+Z=D, X>=k-delta, Z>=binom(max(k-R,0),2). Every such coefficient, as a polynomial in the t_j, has strictly positive constant term. This gives a triangular polynomial parametrization of an infinite-dimensional family, not just one numerical sequence. Any nonnegative polynomial may be substituted for an individual t_j, and any nonnegative numerical specialization of the t_j leaves the full independent x,y,z Hankel property intact.

Proof: repeat the simultaneous induction in Sections 4-7 of the parent theorem, now over the coefficientwise ordered ring of integer polynomials in t_1,...,t_(j-1). The previously established feasible cofactor coefficients are nonnegative polynomials with positive integer constant terms. At stage j, each targeted (x,y,z)-coefficient is affine alpha C_j+beta, with alpha,beta in this ring. For Type A (low z) Section 4 expresses alpha as a sum of products of positive c_i and nonnegative cofactor coefficients, and explicitly exhibits a product with positive constant term. The same is true for Type B at high z with s>=2. At s=1 the proof in Sections 5-6 shows that the two possible competing terms combine with the positive bottom-right term to give

    alpha = G [A_(n,R) M - M'_1 - M'_2] + E,

where G is a product of previous C_i, M,M'_1,M'_2,A_(n,R) are fixed nonnegative integers from pure-proper cofactors (M>0), the bracket is strictly positive by the factorial-cofactor bound, and E is a sum of nonnegative polynomial terms. Thus in every case alpha is coefficientwise nonnegative and alpha(0)>=1.

The C_i are coefficientwise nonnegative, with constant terms >=1, and C_j coefficientwise dominates C_(j-1). Consequently with C_j=C_(j+1)=0, every used previous weight is bounded coefficientwise by C_(j-1). The same unsigned-permutation bound in Section 7, now interpreted coefficientwise, gives

    -B_j <= beta <= B_j,
    B_j=(j+3)! K_j^((j+2)(j+3)).

Indeed at x=y=z=1 each F_d for d<=j+2 is coefficientwise bounded by K_j^(j+2), and summing the unsigned permutation products bounds the absolute value of each coefficient in the full x,y,z polynomial (and hence of each t-monomial in beta). The inequalities K_j>=1 and k<=j+3 justify replacing smaller powers and factorials by the displayed bound.

Since alpha>=1 coefficientwise, the choice C_j=1+t_j+B_j gives

    alpha C_j+beta >= C_j+beta >=1+t_j.

This proves the induction and the theorem. It also permits any larger polynomial choice for C_j, so long as it dominates the displayed bound and all prior weights as above. No convergence assumption occurs; only finite rows and finite polynomial products are used.

## 2. Exact adaptive replay

[Standalone exact checker](../sims/ramanujan-adaptive-agent15.py), commit 16a95418bdbe15413399f301db205fec3603a6f3, evaluates every target coefficient at C_j=0,1,2 (and C_(j+1)=0,0,3 respectively), checks positive slope and affinity, chooses an integer from the exact inequality, and verifies all full Hankel minors with maximum entry index <=j+1. Local command `python ramanujan-adaptive-agent15.py 10` passed. The counts at j=1..10 of checked target coefficients are

    3, 25, 110, 433, 1427, 4407, 13015, 36400, 100896, 268067.

With the additional lower floor c_j>=(j+1)c_(j-1), the chosen prefix was c_j=(j+1)! for j<=10; final full-support replay checked 2037 minors of size>=2 up to maximum entry 11 (using Hankel symmetry). This finite test is independent evidence of the induction mechanism, not the proof of the infinite family.

## 3. The tempting factorial sequence is not an all-order solution

Despite the adaptive prefix, the full sequence c_i=(i+1)! (i>=1) fails already at z=0. Let c_0=0 in the increment definition (distinct from the harmless c_0=1 seed in the construction). Put b_n=c_(n+1)-c_n. Then b_0=2 and b_n=(n+1)(n+1)! for n>=1. At shift 1 the exact 6-by-6 determinant is

    det(b_(1+i+j))_(0<=i,j<6) = -3844449144668160000.

This is an integer obstruction, not a numerical approximation. It violates the necessary Stieltjes condition established in [the boundary review](refined-ramanujan-review-A-agent15.md) and [Agent45's companion](refined-ramanujan-hankel-agent45.md).

There is also a direct exact negative coefficient in the original row Hankel matrix. With z=0, write

    F_d=x^d + y A_d x^(d-1) + O(y^2 x^(d-2)),
    A_d=sum_(i=1)^(d-1)c_i, A_0=A_1=0.

For the k-by-k consecutive Hankel minor with indices I=(0,...,k-1), J=(h,...,h+k-1), factor x^(h+i+j) from each entry by row/column scaling. Apply the unit-determinant operation of taking adjacent row differences (bottom to top), then adjacent column differences (right to left), leaving row and column zero intact. The new bottom-right (k-1)-square starts at order y/x, with coefficients

    A_(h+i+j+2)-2 A_(h+i+j+1)+A_(h+i+j)=b_(h+i+j)
    (0<=i,j<k-1).

The first row/column off the corner also start at order y/x, while the top-left entry has constant 1. Consequently the coefficient of y^(k-1) x^(D-k+1) in the original determinant is exactly the (k-1)-square Hankel determinant of b at shift h. (Terms using any other entry in the first row require one extra positive power.) Here D=k h+k(k-1). For k=7,h=1,D=49, the coefficient of y^6 x^43 is the displayed negative integer. This locates an explicit forbidden coefficient for the factorial choice without computing the much larger row-generating determinants.

The failure underscores why the proof uses the fully adaptive or explicit recursive choice rather than extrapolating the small factorial prefix. The natural q-integer and mild affine ordinary-z families remain open; the full nonconstant existence challenge is answered by the parent theorem and strengthened by Section 1 above.
