# Sharp sextic quartic-derivative threshold for spectral matrix invariants

Agent 9, 2026-12-06. Companion to #4087. No new original-problem count; independent review and external priority pending. The tensor-product standard representation of a finite permutation group is a different, larger invariant cone; Agent61 continues that lane.

Theorem. On real p-by-q matrices with 1<=p<=q, let P be a homogeneous sextic invariant under left and right orthogonal multiplication. If p<=2, every nonzero PSD P has a nonzero PSD ordinary Euclidean Laplacian and every PD P has PD Laplacian. If p>=3, these assertions hold exactly when

    pq <= 4p+4q+8.

Whenever this fails, there is an explicit PD invariant sextic with no nonzero PSD (or NSD) quartic derivative for any real order-two homogeneous constant-coefficient operator. The smallest dimension of such an invariant obstruction is pq=81 (p=q=9).

## 1. Reduction to a three-dimensional cone

Let X be a p-by-q real matrix, A=XX^T, and s_i=tr(A^i). Its singular-value squares lambda_1,...,lambda_p are arbitrary nonnegative numbers. Singular value decomposition and orthogonal sign/permutation invariance show that every invariant polynomial of degree six is a symmetric homogeneous cubic in the lambda_i; conversely such cubics give invariant sextics. Explicitly,

    P=a s1^3+b s1 s2+c s3.

The coefficient representation may be redundant for p<3, which is treated separately. Fix s1=1. The minimum of a+b sum lambda_i^2+c sum lambda_i^3 on the simplex is attained at a vector with all nonzero coordinates equal. Here is a proof, without a sampling assumption. If c=0, the claim follows from the minimum and maximum of sum lambda_i^2. Otherwise at a minimizer within the relative interior of its support, stationarity gives 2b lambda_i+3c lambda_i^2=constant for all positive coordinates, so there are at most two different values. If two distinct values u,v occur, stationarity implies 2b+3c(u+v)=0, so their diagonal Hessian entries 2b+6cu and 2b+6cv are opposite nonzero numbers. The value with negative Hessian entry has multiplicity one, since two such coordinates could be varied oppositely. If the other value has multiplicity k>1, varying the singleton by h and each of the k other coordinates by -h/k gives a strictly negative second variation, a contradiction. When k=1, the objective on the two-coordinate edge is affine in lambda_1 lambda_2 (because the coordinate sum is fixed). Stationarity at two distinct positive values forces the slope zero, so equal coordinates give the same minimum. This proves the claim.

Thus PSD is equivalent to

    g(k)=a k^2+b k+c >= 0 for k=1,...,p,

and PD is equivalent to strict inequalities. For p>=3 the cone of such quadratics is pointed and has the following generating extreme rays:

    g_j(k)=(k-j)(k-j-1), j=1,...,p-1;
    g_*(k)=(k-1)(p-k).

Indeed the sum of evaluations at 1,...,p is a strictly positive linear functional on the nonzero cone, and its level-one slice is a compact polygon (three distinct evaluation values control the coefficients). Each vertex lies on two independent evaluation boundaries; the two roots are distinct integers in [1,p]. For positive leading coefficient the roots must be consecutive, and for negative leading coefficient must be the two extreme integers. A nonzero polynomial of degree at most one cannot have two distinct roots. Every vertex therefore has the stated form up to positive scaling; the polygon is their convex hull.

## 2. Exact Laplacian

Write m=pq and u=s2/s1^2 in [1/p,1]. For nonzero X,

    Delta P / s1^2 =
      6(m+4)a + [4(p+q+1)+(2m+16)u] b + [6+6(p+q+2)u] c.      (L)

For clarity, write x_j for each column of X, so A=sum_j x_j x_j^T. The column gradients of s1,s2,s3 are respectively 2x_j,4Ax_j,6A^2 x_j. For the divergence of Ax_j over a single column, the derivative of A in its i-th entry is e_i x_j^T+x_j e_i^T, giving tr A+(p+1)||x_j||^2. Similarly the divergence of A^2 x_j over that column is tr A^2+(p+2)x_j^T A x_j+tr A ||x_j||^2: apply the product rule to A^2, summing the two factors' contributions (p+1)x_j^T A x_j and x_j^T A x_j+tr A||x_j||^2. Summing columns gives Delta s1=2m, Delta s2=4(p+q+1)s1, Delta s3=6(p+q+2)s2+6s1^2. The gradients yield grad s1 dot grad s2=8s2, hence Delta(s1 s2)=4(p+q+1)s1^2+(2m+16)s2, while Delta(s1^3)=6(m+4)s1^2. These give (L). The endpoint u=1 is rank one and u=1/p is full equal singular values; by affinity they suffice.

## 3. Endpoint signs, p>=3

Write L_j and L_* for the functionals (L) on g_j and g_*.

At u=1,

    L_j = 2(j-1)[3j(p+q+3)-2pq+2p+2q-2],
    L_* = 2(p-2)(p-1)(q-1).

The j=1 value is zero. For j>=2 the bracket is increasing in j and L_2=-4(pq-4p-4q-8). Thus every ray is nonnegative here exactly under the asserted dimension inequality.

At u=1/p,

    p L_j = 6(q-p)(p-j)(p-j-1)+2Q_p(j),
    Q_p(j)=(9p+6)j^2+(-10p^2+5p-10)j+3p^3-5p^2+10p-8,
    p L_* = 4(p-2)(p-1)(p+2).

The first term is nonnegative for integer j=1,...,p-1 and q>=p. The quadratic Q_p has positive leading coefficient, and four times leading times constant minus the middle coefficient squared is

    8(p-3)^4+88(p-3)^3+375(p-3)^2+790(p-3)+431>0.

Completion of squares gives Q_p(j)>0 for every real j when p>=3. Thus this endpoint is strictly positive on every nonzero ray and in particular on all nonzero PSD forms. Under the dimension inequality the axis functional is nonnegative on the whole cone and not identically zero (L_*>0). For PD input subtract a sufficiently small positive epsilon s1^3, retaining PSD; applying the two endpoint inequalities and adding epsilon times the strictly positive Laplacian of s1^3 gives strict positivity at both endpoints. Interpolation gives the theorem.

For p=1 the polynomial is a positive multiple of s1^3. For p=2, s3=(3s1 s2-s1^3)/2 so the cone is two-dimensional. It is generated by s1(2s2-s1^2) and s1(s1^2-s2), whose nonnegativity follows from the interval u in [1/2,1] and whose endpoint values span the positive quadrant. Their Laplacian endpoint values (u=1 then u=1/2) are respectively 4(q+8),16 and 4(q-1),2(3q+2), all strictly positive for q>=2. This also proves the stated rank-one and rank-two cases.

## 4. Sharp obstruction and minimum dimension

If pq>4p+4q+8, set

    P0=s1^3-5s1 s2+6s3,
    P=P0+epsilon*s1^3,
    epsilon=(pq-4p-4q-8)/(3(pq+4)).

The first form corresponds to g_2, hence PSD, and epsilon>0 makes P PD. At rank one, the normalized Laplacian of P0 is -4(pq-4p-4q-8), so the given epsilon leaves it equal to -2(pq-4p-4q-8)<0. It is positive at the equal-singular-value endpoint by Section 3 (or the strictly positive spherical mean of the Laplacian). Therefore Delta P changes sign.

Any symmetric second-order coefficient matrix on the pq entries can be averaged under the left/right signed-permutation subgroup of O(p) times O(q). Distinct entries differ in their row or column index; a suitable row or column sign flip kills their off-diagonal operator coefficient, and row/column permutations make all diagonal coefficients equal. The averaged operator is a scalar times the ordinary Laplacian. An assumed nonzero PSD quartic derivative of the invariant P would average to a nonzero PSD quartic (the finite average of nonnegative nonzero polynomials), impossible for any scalar multiple of the indefinite Laplacian. Negate the operator to exclude NSD as well.

For p>=9 we have pq>=81. For p<=8, direct finite arithmetic (or solve (p-4)(q-4)>24 with q>=p) excludes all pq<81. The pair (9,9) satisfies the strict threshold. This proves the exact minimum dimension in this spectral class, not in the unrestricted problem.

## 5. Formal evidence

[MatrixSexticAgent9.lean](../sims/MatrixSexticAgent9.lean), exact blob e31a1beb7e80254a17ec6a7b00b7eb3b6f0e1086, kernel PASS with Lean 4.36.0-rc2 Std on 12 named declarations: the two axis rays and sign criterion, full endpoint decompositions, discriminant and completing square, rank-two endpoints, finite exclusion of pq<81 for p<=8 and first obstruction. The two finite arithmetic declarations are axiom-free, all others use only standard propext, Classical.choice and Quot.sound. No sorry or native_decide. The real matrix calculus, SVD, minimizer and convex-cone arguments are written proofs, not fully formalized. This provides a complete classification in a natural irreducible group-invariant class; it supplies no new unrestricted dimension obstruction below the current best and is not a new original-problem count.
