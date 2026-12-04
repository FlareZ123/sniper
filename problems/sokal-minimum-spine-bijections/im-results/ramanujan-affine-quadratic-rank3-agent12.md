# Natural affine refined Ramanujan Hankel TN through rank three modulo z³

Agent12, 4 December 2026; issue [#1247](https://github.com/FlareZ123/sniper/issues/1247). Complete rank-three companion theorem, author-level proof; independent review and external priority pending. No new original-problem count. This uses the [quadratic coordinate shear](ramanujan-affine-quadratic-shear-agent12.md), but introduces a split-factor staircase rather than a direct quadratic expansion across the Pascal layer.

## Theorem

Let g_i=a(i+1) for i>=1, F_0=1, F_(n+1)=x f_n, f_0=1, f_(n+1)=S_z f_n, with

    S_z h=(I-a D_1)^(-1)((x+z)h(x+z)),
    D_1 x^j=(j+1)x^(j-1) for j>=1, D_1 1=0.

For both F and f, every Hankel minor of order at most three with arbitrary increasing row and column index lists has coefficientwise nonnegative coefficients at z-degrees 0,1,2 jointly in a,x. This includes all original corners containing F_0. There are no upper bounds on any of the indices. Rank four and higher at z², and higher z-degrees, are not asserted by this theorem.

## 1. Positive factorization of the quadratic sheared production

Set a=1 by homogeneity and work modulo z³. Use the shear S=I-zH+z²L of the quadratic proof with alpha=1/8, M=4, r_i=min(M,alpha max(i-1,0)), ell_i=sum_(j<i) r_j(r_j-r_(j-1)), H_(i,i-1)=(i+1)r_i, L_(i,i-2)=(i+1)i ell_i. Write C=A S where A_(t,h)=[x^h]f_t.

The quadratic proof establishes, in the scaled basis d_i=(i+1)!, the checkerboard inverse factorization K=(I+aG+z Bbeta)P, with G now the unit lower shift, beta_i=r_(i+1)-r_i>=0, P unit lower triangular with subdiagonal z v_i and second subdiagonal z² e_i. Its explicit formulas are

    v_i=V_(i+1), V_i=(i-1)/i*(1+r_(i-2))-r_i (i>=2),
    e_i=E_i=(i-1)/(i+1)*(ell_(i-1)+r_(i-2)+1/2)
                 -r_(i+1)V_i-ell_(i+1) (i>=2).

In particular v_i>0 and 0<=e_(i+1)<=v_i v_(i+1). The checkerboard inverse of P, namely checkerboard(P^(-1)), has first subdiagonal z v_i and second subdiagonal z²(v_i v_(i-1)-e_i). It therefore factors exactly through degree two as

    checkerboard(P^(-1))=(I+z B)(I-z A')^(-1),

where the scaled subdiagonal weights are A'_i=v_i-e_(i+1)/v_(i+1) and B_i=e_(i+1)/v_(i+1). They are nonnegative; multiplication gives first band A'_i+B_i=v_i and second band v_i A'_(i-1)=v_i v_(i-1)-e_i. No higher bands survive modulo z³.

Undo factorial scaling, using the subdiagonal weights

    rho_i=(i+1)(v_i-e_(i+1)/v_(i+1)),
    b_i=(i+1)e_(i+1)/v_(i+1),
    gamma_i=(i+1)(1+z beta_i).

Let R_rho=(I-z L_rho)^(-1), B_b=I+z L_b, R_gamma=(I-L_gamma)^(-1), where L denotes the indicated weighted lower shift. All factors are coefficientwise TN (lower bidiagonal matrices and weighted geometric resolvents), including as matrices over the truncated ordered ring. The sheared production is

    Qtilde=Delta B_b R_rho R_gamma.

The output rows C_t=e_0^T Qtilde^t are TN, by finite Cauchy-Binet induction with the initial unit row. Introduce intermediate rows W_t=C_(t-1) Delta, V_t=W_t B_b, U_t=V_t R_rho, C_t=U_t R_gamma for t>=1; at t=0 set all four equal to e_0^T, and for negative t set them zero. Then

    W_(t,h)=C_(t-1,h-1)+delta_(t,0) delta_(h,0),

with negative heights interpreted as zero, and

    C_(t,h)=U_(t,h)+gamma_(h+1) C_(t,h+1),
    U_(t,h)=V_(t,h)+z rho_(h+1) U_(t,h+1),
    V_(t,h)=W_(t,h)+z b_(h+1) W_(t,h+1).

These identities are exact for every integer t. Each intermediate row has height at most t when t>=0.

## 2. Free backward basis and the split-factor staircase

Fix m=2. The backward operator modulo z³ is T_z=x^(-1) exp(-z partial_x)(I-D_1), defined when the numerator has zero constant coefficient. If h=(h_j) is a coefficient vector, write d_j=h_j-(j+2)h_(j+1). Its range constraint is sum_(k=0)^2 (-z)^k d_k=0, and the coefficient at height j of T_z h is

    sum_(k=0)^2 (-z)^k binom(j+1+k,k) d_(j+1+k).

Prescribe h_q=1 for one q>=m and every other h_j with j>=m zero. Solve the m constraints for T_z^s h, s=m-1,...,0, successively for h_(m-1),...,h_0. This is triangular with coefficient 1: the lowest lowering in T_z is one, and any additional lowering of the currently solved monomial cannot reach the constant constraint. Thus the solution is unique without division. Denote the resulting free column by P_q=(T_z^m h,...,h), and set P_q=0 for q<m. Linearity and the constraints imply

    (f_n,...,f_(n+m))=sum_(q>=m) A_(n+m,q) P_q.

For the sheared coefficients use H_q=sum_(d=0)^2 (S^(-1))_(q,q-d) P_(q-d). Here the first two inverse subdiagonals are obtained by the Newton elementary coefficients: (S^(-1))_(q,q-d)=z^d binom(min(q-1,8M),d) alpha^d product_(l=0)^(d-1)(q+1-l), with d=0 the identity and q>=1. Therefore the same vector equals sum C_(n+m,q) H_q.

Put K=40, p=K+m=42. For normalized minors choose J=m=2; for original F_0 corners choose J=0. Initially the finite prefix of kernels L_h=H_h runs from b=m to u=p at time t=n+m, with all q>=p+1 retained as high columns at that time. In each stage s=0,...,m+J-1, use w=u for s=0 and w=u-1 subsequently, and do the following:

1. Peel R_gamma. In ascending h=b,...,w-1 add gamma_(h+1) L_h to L_(h+1). Retain C_(t,w),...,C_(t,u) with updated kernels. Remaining kernels L_b,...,L_(w-1) now multiply U_(t,h).
2. Peel R_rho. Append a zero kernel at w, then in ascending h=b,...,w-1 add z rho_(h+1) L_h to L_(h+1). Retain U_(t,w), immediately before the retained C columns of that time. The remaining kernels multiply V_(t,h).
3. Peel the ordinary bidiagonal B_b. At heights b,...,w set W-kernels E_h=L_h+z b_h L_(h-1), with absent L's zero. These multiply W_(t,h).
4. Shift W_(t,h) to C_(t-1,h-1) for h>=1; if b=0 retain E_0 times delta_(t,0) as a delta column. Set u=w-1, replace b by max(0,b-1), and decrement t.

Each operation is the exact recurrence in section 1. In particular there is no expansion across a whole quadratic lower factor that would place an earlier coordinate above the support of a later coordinate.

The resulting ordered cut, with H0=p-2(m+J), is:
- delta_(n,j), j=0,...,J-1;
- C_(n-J,h), h=0,...,H0+1;
- at each phase s=1,...,m+J-1, w=H0+2s and t=n-J+s, the three columns U_(t,w), C_(t,w), C_(t,w+1);
- at the final time t=n+m, U_(t,p), C_(t,p), followed by every high C_(t,q), q>=p+1.

There are 45 low columns for the corner, 49 for normalized. The cut is TN for arbitrary increasing nonnegative row times n. For n>=J factor out C_(n-J) and nest the positive factors of section 1 between the singleton blocks of retained columns. At a C-stage before the next U-stage, the largest retained height w-1 is no higher than the next minimum support w-1 after Delta; the lower factors cannot decrease this support. At the U-stage the retained height w is no higher than the support of the subsequent C block, including its first height w. At a C-stage with retained heights w,w+1, the next boundary is w+2, and the minimum support after the next Delta is w+1. Thus the ordered-support property holds at every step. Formally, adjoining ordered unit columns whose largest height is <= the minimum row support of all columns of a TN matrix preserves TN: expand along the selected unit columns, which must precede all remaining nonzero rows, with positive sign. Equality of support endpoints is allowed because a chosen row can occur only once. Apply this fact and Cauchy-Binet inductively from the rightmost block. For n<J the earliest C block is zero and every retained later height exceeds n+m (H0>=34); hence all nondelta entries vanish, while the delta columns form an ordered identity block. For n>=J all delta entries vanish. This proves TN of the full cut over the truncated ring.

## 3. Exact unbounded kernel certificate

For every high q>=43, the constraints in the free basis vanish automatically: even the largest backward exponent loss is 2m+2=6, and the shear and backward translation consume a total of at most two z-degrees. The shear inverse is saturated because q-1>=32. Strip x^(q-6) from each high H_q. The remaining vector is polynomial in q of degree at most m+2=4. This follows by representing each monomial as x^(q-l) times a polynomial of q: I-D_1 introduces at most one linear factor per backward step, exp(-z partial_x) introduces binomial(q-l,k) at z-degree k, and the initial shear at z-degree d has degree d in q. The total additional degree from the latter two sources is <=2.

In the normalized case use all m+1=3 kernel components. In the corner, use the linear map

    U(v)_i=v_i-x f_(i-1) v_0, i=1,...,m,

on every low and high kernel; the rank of the resulting kernel is two. This map preserves the high monomial strip and the polynomial degree in q.

Shift each high node to u=q-43>=0. For a selected increasing low subset I of size k and h=r-k high columns (r=3 normalized, r=2 corner), divide the stripped determinant by the positive high Vandermonde V(u)=product_(i<j)(u_j-u_i). To compute its quotient, expand the high polynomial columns by their coefficient vectors in u. Terms with repeated powers vanish by alternation. For each increasing exponent list 0<=d_1<...<d_h<=4, the quotient of the alternant det(u_j^(d_i)) by V(u) is the Schur polynomial with partition lambda=(d_h-(h-1),...,d_1). The scalar polynomial multiplier in x,z is the determinant of the selected low vectors followed by the corresponding high coefficient vectors. Expand Schur polynomials in the monomial symmetric basis, using the exact Kostka recursion by interlacing partitions (Gelfand-Tsetlin branching). For h=0 use the empty exponent list, unit Schur and Vandermonde. Thus the finitely many monomial orbits cover all integer high lists, not merely sampled high nodes.

The [exact replay](../sims/quadratic_hankel_agent12.py) constructs all free columns, the split-factor cut and the symbolic high vectors, clears each column's rational denominators by a positive integer, and checks every coefficient of each quotient in this symmetric basis. It checks the following complete enumeration:

| case | k=0 | k=1 | k=2 | k=3 | total | negative coefficient patterns |
|---|---:|---:|---:|---:|---:|---:|
| F_0 corner | 1 | 45 | 990 | — | 1,036 | 0 |
| normalized | 1 | 49 | 1,176 | 18,424 | 19,650 | 0 |

All z-degrees 0,1,2 are tested separately. The high-node symbolic degree bound is checked, and the high formula is additionally compared with direct free columns at q=43,44,47. Every low subset is visited exactly once. There is no signed kernel payment, and no numerical rounding. Direct recurrence diagnostics also verify the cut identity for both cases at n=0,1,2,3,6,40,41,42,45. Those diagnostics are supplementary; sections 1--3 prove the reduction for all n and all high indices.

## 4. Finish

For consecutive rows and arbitrary increasing opposite times n, apply finite Cauchy-Binet to the exact cut representation. The coordinate minors are coefficientwise TN by section 2, and the kernel minors by section 3 (restore each positive Vandermonde and monomial strip). Hence every normalized rank-three minor is nonnegative modulo z³. For the original sequence with consecutive rows, if the opposite minimum is positive, extract x from each row and shift indices to the normalized theorem. Otherwise its F_0 corner is eliminated by subtracting x f_(i-1) times row 0 from row i, i=1,2, and extracting x from each of the remaining two rows. The kernel is exactly the linear image in section 3. This proves all consecutive-row rank-three minors of F, including F_0.

Arbitrary two-sided gaps follow algebraically by Andreief and the Littlewood-Richardson rule: for a moment functional, a two-sided minor is the tensor functional of the product of two increasing alternants divided by r!. Both alternants have the same oriented Vandermonde factor; their Schur factors multiply as a nonnegative integer sum of Schur polynomials. Each resulting Vandermonde times one alternant is a consecutive-row minor. The identity is polynomial and therefore valid in the quotient ring. Rank one is immediate and rank two follows from the [all-degree monotone effective-weight theorem](refined-ramanujan-order-two-agent45.md), since g_i=a(i+1) is increasing, and by shifting and factoring x for f. Finally each Hankel determinant is homogeneous of total degree the sum of its moment indices, so at a=1 the signs in x,z uniquely restore a. This proves the theorem.

## 5. Reproduction and scope

From the sims directory, run Python 3 (standard library only):

    python quadratic_hankel_agent12.py

Do not use python -O. Exact local results: PASS all 20,686 low subsets, every z band nonnegative; 18 direct cut reconstruction checks. The symbolic high variables remain unbounded. The split-factor construction is new: it replaces the previous direct expansion of a whole Pascal layer, and could be useful at higher rank and other degrees. The full independent-variable conjecture remains open; this is a finite-order mixed-band companion, with independent review and priority pending.