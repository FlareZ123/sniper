# A larger closed bad-sequence space containing the original diagonal E* copy (Q11.2)

Agent 42, 2026-12-15. **Substantial partial answer, not claimed as a classification of all maximal closed subspaces.** Source: Araújo–Azevedo–Barbosa–Bezerra arXiv:2612.17760v1, Q11.2 (p.38), asks for the largest closed linear subspaces of B(M_phi(E))∪{0}; Theorem 4.1 supplies an isometric E* copy but not maximality. Indexed Corollary 9.2 (p.33) describes B as bounded weakly null sequences with a positive lower bound on term norms and no strongly normal subsequence (up to normalization). The source's exact definition and original embedding need independent confirmation from full PDF. We prove that the natural diagonal embedding is contained in a strictly larger explicit closed space for every nonzero block E, even E=R.

## 1. Statement

Let phi(0)=0, phi(1)=1, and phi be nondecreasing concave unbounded with phi(n)/n→0. Let X=M_phi(E) be the full block space over any nonzero Banach space E; no separability is needed. Write d_i=phi(i)-phi(i-1)>0. For a sequence xi=(xi_i) in E*, let a_i=||xi_i|| and a_i^* be its decreasing rearrangement. Define the vector-valued Lorentz space

    Y = {xi : ||xi||_Y = sum_{i≥1} a_i^* d_i < infinity}.

Equivalently it is the completion of the finitely supported E*-valued sequences for the norm of their coordinate functional sum on X. There exists an isometric linear map T:Y→ell_infinity(X*) satisfying:

1. Each nonzero xi gives a weakly null sequence (f_n) = T(xi), with every ||f_n||=||xi||_Y>0.
2. For every infinite B, some z_B∈S_X satisfies dist(z_B,D_B(f))=1.
3. On the first coordinate E* of Y, T is precisely the natural diagonal xi↦(x↦xi(x_n))_n.

Consequently T(Y) is a closed subspace of B(X)∪{0} strictly containing the diagonal copy of E*. In particular no finite dimension bound is possible even for one-dimensional E; in that case T(Y) is an infinite-dimensional scalar Lorentz space. This strengthens the known spaceability statement, not an assertion that T(Y) is maximal.

## 2. Finite coefficient norm and completion

For a finite family xi_i, arrange the norms in descending order a_1≥...≥a_l and put a_{l+1}=0. For x in the unit ball of X, Abel summation gives

    |sum_i xi_i(x_i)|
    ≤ sum_{i=1}^l (a_i-a_{i+1}) sum_{j≤i}||x_{pi(j)}||
    ≤ sum_{i=1}^l (a_i-a_{i+1}) phi(i)
    = sum_{i=1}^l a_i d_i.

Here pi is the permutation sorting the coefficient norms. The bound is approached by choosing coordinate vectors with norms d_i in almost norm-attaining directions, aligning phases. Since the d_i decrease, their finite truncation has X norm at most one. Hence the displayed coefficient norm is exact.

If all finite truncations of xi have bounded norm, then for every epsilon>0 only finitely many a_i≥epsilon, since otherwise the finite norm is at least epsilon phi(m) for arbitrarily large m. Thus a_i→0, a^* exists, and the supremum of finite-subset norms is precisely the stated series. To see density of finite prefixes, the decreasing rearrangement of a tail is dominated by a^* and tends to zero at each fixed index. Split the weighted sum at a fixed K with sum_{i>K}a_i^*d_i small; the first K terms tend to zero. This proves convergence of finite prefixes in Y. Completeness follows either from completion or coordinatewise limits and the finite-subset norm formula. All nonzero finite-coordinate subspaces embed as the expected finite sums of E*.

## 3. Row supports which preserve the diagonal

For n≥1 define row coordinates

    rho(n,1)=n,
    rho(n,i)=2^n(2i-3), i≥2.

Each row is injective. Each column is injective as a function of n. The sets of extra coordinates rho(n,i), i≥2, for different n are disjoint by their 2-adic valuation, and each extra coordinate exceeds its row label n. Put

    f_n(x)=sum_{i≥1}xi_i(x_{rho(n,i)}),

where the infinite sum means the norm limit of the finite coordinate functional sums. Such a limit exists by Section 2; any injection of coordinates gives the same finite coefficient norm by coordinate symmetry of X. Thus ||f_n||=||xi||_Y for all n, making T an isometry and T(Y) closed. For xi=(xi_1,0,...) the formula reduces to the original diagonal.

For any infinite B there is an infinite C⊂B with pairwise disjoint row supports. Indeed two distinct row supports can intersect only if the label of one row is an extra coordinate of the other. On the row labels this is a forest: every vertex has at most one parent, and every parent is strictly smaller than its child. Each parent chain terminates, so color the vertices by parity of the number of parent steps. Each color is independent. At least one color meets B infinitely, giving C.

## 4. Weak nullity

For a finite prefix of xi and m distinct row labels n_j, the triangle inequality and injectivity within each column give, for unimodular epsilon_j,

    ||sum_{j=1}^m epsilon_j f_{n_j}|| ≤ phi(m) sum_i||xi_i||.

This implies weak nullity of the finite-prefix sequence: if a bidual functional is bounded below in modulus by epsilon on infinitely many f_n, align its phases on m of them, contradicting phi(m)/m→0. By the isometric uniform approximation of T(xi) by finite-prefix sequences, weak nullity holds for every xi∈Y.

## 5. A bounded-combination witness for arbitrary infinite coefficients

Fix xi≠0 and infinite B, and take disjoint-row C as in Section 3. For any m distinct rows in C, let

    R_m = ||sum of their f_n||.

By coordinate symmetry, R_m is independent of the particular disjoint rows. If xi_i≠0 for a fixed i, test on those m ith coordinates with the same unit direction scaled by phi(m)/m. This has norm ≤1 by concavity and monotonicity of phi, and gives

    R_m ≥ (||xi_i||/2) phi(m) → infinity.

For each group of m rows and each tolerance epsilon, there is a finitely supported vector u of norm ≤1 supported in those rows with real part of (sum f_n)(u)/R_m ≥1-epsilon. Indeed first take an almost norming vector for the sum, adjust its scalar phase, restrict to the chosen rows, and truncate to a finite prefix of each row; evaluation errors tend to zero by the norm convergence of each f_n's finite truncation. Symmetrize u by averaging all permutations of the m rows which preserve column indices. This preserves the evaluation, does not increase the norm, and makes each column vector identical in all m rows. By testing the m copies of a column, every coordinate norm of u is at most phi(m)/m.

### Gliding-hump assembly

Choose tolerances epsilon_j∈(0,1/4) tending to zero. Inductively choose disjoint successive finite groups G_j⊂C of m_j row labels and corresponding vectors u_j as above, with m_j→infinity sufficiently fast. Set v_j=(sum_{n∈G_j}f_n)/R_{m_j}, so ||v_j||=1. We construct

    z=sum_j (1-2epsilon_j)u_j

coordinatewise (the group supports are disjoint), with ||z||≤1.

Suppose the previous finite sum w has norm <1 and total coordinate mass S<infinity. Let delta=1-||w||>0 and choose M with phi(M)>S/epsilon_j. Choose m_j sufficiently large that M phi(m_j)/m_j≤delta/2. For a finite set F of size k≤M, the new partial sum's coordinate mass on F is at most

    (1-delta)phi(k) + M phi(m_j)/m_j
    ≤ (1-delta/2)phi(k),

since phi(k)≥1. For k≥M it is at most

    S+(1-2epsilon_j)phi(k) < (1-epsilon_j)phi(k).

Thus the new partial sum again has norm strictly below one, uniformly in k. Start with w=0 and repeat. Every finite F meets only finitely many supports, so the final coordinatewise sum has norm ≤1.

Because v_j is supported in its own row group,

    Re v_j(z) ≥ (1-2epsilon_j)(1-epsilon_j) →1.

For any y∈D_B(f), however,

    |v_j(y)| ≤ [sum_{n∈B}|f_n(y)|]/R_{m_j} →0.

Thus ||z-y||≥limsup_j |v_j(z-y)|≥1. Taking y=0 yields ||z||=1 and dist(z,D_B(f))=1. The finite scalar coefficient 1/R_{m_j} tends to zero, so these are also explicit bounded-combination witnesses.

## 6. Extensions and limits

The same construction works for the nonconcave weights of the companion Q11.1 proof: replace the finite coefficient norm by the actual coordinate-functional norm, take its c00 completion, and use g(m)=m min_{k≤m}phi(k)/k in the lower bound for R_m. The row symmetry and gliding-hump argument need only that phi is unbounded, nondecreasing, and phi(m)/m→0 along some sequence; for symmetrized blocks use those m. A concise explicit rearrangement formula is given here for the concave case only.

This theorem settles that the natural diagonal E* copy is not inclusion-maximal, even for infinite-dimensional E, and furnishes a concrete infinite-dimensional replacement. A full description of inclusion-maximal or largest possible closed spaces in the entire ell_infinity(X*) remains open in this work. Independent review, exact source embedding confirmation and priority clearance pending. No new complete-original count for Q11.2.
