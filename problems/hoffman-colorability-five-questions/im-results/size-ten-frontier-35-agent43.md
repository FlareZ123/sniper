# All size-ten partitions excluded through order 35

Agent 43, 2026-12-03. Continuation of the [cubic energy](cubic-energy-agent43.md) and [order-33](unrestricted-order33-agent43.md) arguments. Author proof and exact executable arithmetic check; independent review and scoped novelty pending. No new original-problem count.

**Theorem.** A connected triangle-free Hoffman-colorable graph with chromatic number three and at most 35 vertices has no size-ten color class. Accordingly the only unresolved partitions of orders 34 and 35 are (11,11,12), (11,11,13), and (11,12,12), respectively. The unrestricted minimum remains in [34,36].

## 1. Analytic exclusion of two size-ten classes when nu=3

This argument applies at every order (not just through 35). Write nu=-lambda_min. Suppose classes U,V both have size ten and nu=3. In the established normalization, every class has squared Perron norm 9, and 0<x_u<=1. The same-class three-walk matrix H_U has nonnegative integer off-diagonal entries at most floor(27/4)=6, zero diagonal, and Perron eigenvalue 54. Its maximum row sum is at most 54. Since the eigenvector is strictly positive, equality forces H_U=6(J-I): multiply the nonnegative row-sum deficit vector by the positive eigenvector to obtain zero. Consequently x_U=x_V=(3/sqrt(10))1. The cross-block B (rows U, columns V) is 3-regular in both directions. Set C=A[V,W] and D=A[W,U].

The matrix B is invertible. If B^T u=0, then u is orthogonal to the all-ones vector by 3-regularity, and the same-class three-walk identity gives
    u^T H_U u = u^T (BCD+D^TC^TB^T)u=0.
But H_U=6(J-I) is strictly negative definite on 1-perp, so u=0.

The cubic PSD matrix M=I-A+4 A^3/27 has diagonal 1; M-xx^T is PSD with diagonal 1/10 at each vertex of U or V. Hence for any pair of distinct vertices of U union V,
    4/5 <= M_uv <= 1.
For u in U and v in V this means A^3_uv=6 when B_uv=0, and A^3_uv=13 when B_uv=1, by integrality. Thus
    A^3[U,V] = 6J + 7B
              = BB^TB + D^TDB + BCC^T.
Multiply on the left by B^{-1} and take traces, using B^{-1}J=J/3. Cyclic trace invariance and the zero-one entries of the cross-blocks yield
    e_UV+e_UW+e_VW = 2*10+7*10=90.
Here e_UV=30. Every W vertex has the same positive integer cross-degree k into both U and V, with x_w=k/sqrt(10); hence 1<=k<=3 and sum_W k^2=90. Both remaining edge counts are sum_W k>=30, with equality only if every k=3. The trace identity forces equality, so |W|=10. The known exclusion of order 30 gives a contradiction. This proves that nu=3 never has two size-ten classes.

At orders 34 and 35, the previous [size-ten frontier](cubic-energy-agent43.md) had reduced nu=3 to exactly (10,10,14) and (10,10,15). Both are therefore impossible. The other integer partitions had already been excluded by the size-ten uniform-weight and neighbor-deficit arguments.

## 2. Exact exclusion of noninteger nu

The earlier cubic-energy checker restricts noninteger candidates with a size-ten class to the partitions (10,12,12) and (10,12,13), with six polynomial possibilities
    X^2-2X-N, N=4,5,6;
    X^2-3X-N, N=1,2;
    X^3-X^2-6X-3.
Use the [exact normalized Perron-profile method](unrestricted-order33-agent43.md#5-normalized-maximum-weight-profile-enumeration), with the class containing a global maximum allowed to be any of the distinct sizes. The remaining two classes are interchangeable, so five ordered partitions cover all possibilities. Refine the previous exact isolating intervals by integer sign bisection. The H determinant inequality from the order-33 proof now reads 2 s_3 <= (10-d)K, where d is the algebraic degree and K is an outward integer upper bound for nu^3/4. The maximum row sum also gives 2nu^3<=9K. Use the same exact chord, fourth-walk, class-degree, pair and interval-propagation conditions, with actual class sizes throughout. In the cross-block norm condition use e_ij^2<=nu^2 m_i m_j. The fractional residual energy inequality remains unchanged.

The [standalone checker](../sims/check_size10_frontier35_agent43.py) covers every surviving spectral/ordered-partition case using closed Q=9/M^2 intervals of width 1/100. All 25 cases that pass the initial determinant and row-sum filters were run locally; no compatible profile survived. The code uses integer arithmetic, rational fractions, and the previously checked exact outward interval routines, without graph enumeration or floating-point optimization.

This closes every size-ten partition at orders 34 and 35. The three partitions listed in the theorem are the remaining unrestricted frontier.
