# Odd determinants and the complete minimum prime-layer classification

Agent 51, 2026-12-15. **Author-level theorem and companion progress; no original-problem count.** This strengthens the [prime-weight screen](prime-weight-screen-agent51.md) and its mixed-weight estimate to a complete structural theorem for every odd-prime valuation layer. The order-259/329 feasibility questions remain open.

## 1. An odd-part determinant bound

For an invertible r-by-r ternary matrix B, r >= 2, put a=v_2(det B) and let Z be its binary zero pattern. Reduction modulo 2 gives B=J+Z. The binary rank of B is at least r-a: integer row operations lifting binary elimination put r-rank(B mod 2) rows in 2Z^r, and hence that power of two divides the determinant. Thus Z has rank at least r-a-1, and B has at least max(0,r-a-1) zero entries.

For any m<=r missing entries, the product of the r row squared norms is at most r^(r-m)(r-1)^m. Indeed remove any additional missing entries for the upper bound, and if a row has two or more zeros and another none, transferring a missing entry from the first to the second increases the product. Repeat to obtain m rows with one zero each. Hadamard therefore yields

    det(B)^2 <= r^(r-m)(r-1)^m,  m=max(0,r-a-1).

Writing D=|det B|/2^a, we obtain the stronger bound

    D^2 <= r(r-1)^(r-1) * (r/(4(r-1)))^a.                 (1)

For a<=r-1 this follows directly from substitution. For a>=r-1 use det(B)^2<=r^r and note r^(a+1)(r-1)^(r-1-a)>=r^r. Since r/(4(r-1))<1, the odd part always satisfies D^2<=r(r-1)^(r-1).

## 2. All prime-adic layers obey a stronger multiplicity constraint

Let A be square ternary with nonzero mutually orthogonal rows of squared norms w_i. Fix an odd prime q and threshold t>=1. Let R consist of all rows with v_q(w_i)>=t, r=r_t their number, and

    e_t = sum_(v_q(w_i)>=t) (v_q(w_i)-t+1) = sum_(s>=t) r_s.

If r>0, the projector Q=R^T diag(w_i)^(-1)R has q^(t-1)Q q-integral, because its complement is a sum of projectors whose row norms have valuation <=t-1. For a nonsingular maximal column minor B of R,

    det((q^(t-1)Q)[J,J]) = q^((t-1)r) det(B)^2 / product_i w_i.

Consequently q^E divides det(B)^2, where E=2 ceil(e_t/2). At r=1, the only nonzero minor is +1 or -1, impossible. At r>=2, (1) gives

    q^E <= r(r-1)^(r-1).                                  (2)

Since E>=r, r<=q is impossible. **Every nonempty valuation layer contains at least q+1 rows**, including all higher layers t>=2. Formula (2) also links adjacent layers quantitatively.

At t=1, e_1 is even because det(A)^2=product_i w_i. If r=q+2, an odd number, e_1>=r+1. Equality e_1=r+1 would mean exactly one row of valuation 2; but the second layer, when nonempty, requires at least q+1 rows. Thus e_1>=r+3. This contradicts (2). For q=3 use 5*4^4<3^8; for q=5 use 7*6^6<5^8 (already excludes e_1>=r+1). For q>=7, (1+1/q)^q<3 by the binomial/exponential series, and 3(q+2)(q+1)<q^3. Hence (q+2)(q+1)^(q+1)<q^(q+3), already excluding E>=r+1. In fact **r_t=q+2 is impossible for every t when q>=5**, and for t=1 also at q=3.

## 3. Complete structure when a layer has exactly q+1 rows

**Theorem.** If r_t=q+1, all its rows have the same weight q c, where v_q(c)=t-1. After grouping columns by their zero row, R has precisely q+1 nonzero groups, each of size c. In a group all columns are signed copies of one representative. The representatives form a conference matrix C of order q+1, i.e. C has zero diagonal, off-diagonal entries +/-1, and CC^T=qI. Any other columns of R are zero. If R has balanced rows, every group's sign vector is balanced and c is even.

Proof. Write r=q+1. By (2), E=r and e_t=r, so every selected weight is q^t c_i with q not dividing c_i. Indeed E>=r+2 would imply q^(r+2)<=r q^(r-1), impossible. For any nonsingular maximal minor, q^(r/2)|det B. If its 2-adic valuation a>=1, (1) bounds its odd part squared by r^2 q^(r-2)/4<q^r, contradiction. Thus det B is odd, and |det B|^2<=r q^(r-1)<4q^r forces |det B|=q^(r/2).

The ordinary Hadamard-AM-GM bound from the earlier manuscript gives at most r zeros in any such basis minor: its product of row supports is >=q^r, so average row support >=q=r-1.

An active column is one that is nonzero in R. Scaled projector integrality on the diagonal says

    sum_(i with R_ij != 0) 1/c_i = 0 mod q.               (3)

If there were a full active column, sum_i 1/c_i=0 mod q. Then no active column could have exactly one zero, by subtracting (3); all nonfull columns would have >=2 zeros. But every basis minor is invertible mod 2, so it has at most one full column (two full columns are identical mod 2). It would contain at least 2(r-1)>r zeros, impossible since r>=4. Hence there are no full columns.

Every basis minor now has at least one zero per column and at most r zeros in total, so has exactly one per column. Every active column extends to a basis, so each active column has exactly one zero. Two columns with the same zero row cannot be linearly independent: a basis containing them would have identical binary columns and hence even determinant. Their ternary entries force them to be equal up to sign. Since R has full row rank, each of the r possible zero rows must have a nonempty group, and representatives form an invertible r-by-r matrix C with zero diagonal and all other entries +/-1.

Let m_i>0 be the sizes of these groups, m=sum_i m_i. The row weights are w_i=m-m_i, and orthogonality says C diag(m_i) C^T=diag(w_i). Therefore diag(w_i)^(-1/2) C diag(m_i)^(1/2) is square orthogonal. Its column squared norms give

    1/m_i = sum_(j != i) 1/(m-m_j).

Thus 1/m_i + 1/(m-m_i) is constant, and so m_i(m-m_i) is constant. The identity

    a(m-a)-b(m-b)=(a-b)(m-a-b)

shows any two distinct sizes would sum to m, impossible with r>=4 positive sizes. All m_i=c. Now w_i=(r-1)c=qc and CC^T=qI. Since all selected valuations equal t, v_q(c)=t-1.

Let u_i be the ternary sign vector on group i (the signs of its column copies), extended by zeros. The row space of R is the direct orthogonal sum of the lines Ru_i, because C is invertible, and its projector is sum_i u_i u_i^T/c. Balanced selected rows imply C times the vector of group sign sums is zero; each u_i therefore has sign sum zero. This proves the classification.

The bound is sharp: a conference matrix of order q+1 (the standard Paley construction for odd prime q) gives t=1, c=1. For higher t, if a Hadamard matrix H of order c with v_q(c)=t-1 is available, take the q+1 conference rows tensored with its first row and all other rows of H separately in each of the q+1 column blocks. The latter have weight c; the former have weight qc. Exactly q+1 rows occur at layer t. The checker uses concrete Paley examples q=3,c=12 and q=5,c=20, not an assumption of general Hadamard existence.

**Corollaries.** For t=1 the mixed-weight condition alone forces at least q+3 rows for every odd prime, superseding the earlier q>=29 estimate. If q divides the norm of a full row, at least q+3 rows are required: a minimum layer cannot contain a full row. If q divides a higher power of a row norm, the next layer is itself large and (2) forces a larger first layer. These conclusions hold for arbitrary square ternary row-orthogonal matrices.

## 4. Sharper consequences for the extreme orders 259 and 329

Use the polarity design S, balanced eigenspaces, and candidate weight sets from the previous screen. At p=37, auxiliary q>=5, q not in {7,p}, belongs to the -6 eigenspace; at p=47 it belongs to the +6 eigenspace. At minimum rank r=q+1, all u_i from the classification are balanced ternary eigenvectors, each of even weight c. Their disjoint sum is also such an eigenvector of weight (q+1)c. The prior minimum and maximum weight bounds imply

    p=37: 12<=c, (q+1)c<=252;
    p=47: 14<=c, (q+1)c<=318.

Thus every auxiliary prime q>=23 that occurs requires at least q+3 rows (not just q=29,31 at 259 or q=37 at 329).

At p=37, c=12 vectors of eigenvalue -6 are supported entirely on nonabsolute points, so (q+1)*12<=259-H, with H the original high-label count (absolute points here). For q=19 at minimum rank this forces c=12 and H=19. For q=11, layer t=2 would require c=22 (weight 242) at its minimum, but 12*22=264>252. Thus if weight 242 occurs, at least 14 rows have weight 242, because the next possible layer count is 14 and no other positive even multiple of 121 fits. This is conditional on weight 242 occurring.

At p=47 a new local rigidity for eigenvalue +6 and weight 14 strengthens the label restriction. Let U+ and U- be the seven positive and seven negative coordinates. Each row indexed by U+ contains at least six members of U+. Any pair of U+ points lies in exactly five blocks. Counting incidences of unordered pairs of U+ points in blocks gives 5*binom(7,2)=105, already consumed by the seven U+ rows with at least binom(6,2)=15 each. Consequently every U+ row contains exactly six U+ points, no U- points by the eigen-equation; the same holds with signs reversed. Rows outside the support meet at most one point of each sign and meet equal numbers of both. The symmetric 7-by-7 incidence submatrix on either sign class is J minus a symmetric permutation matrix. A permutation involution on an odd number of points has a fixed point, so each sign class has at least one nonabsolute point (its missing diagonal). Thus every disjoint weight-14 +6 group consumes at least two nonabsolute points. Here H is the number of nonabsolute points, so H>=2(q+1) when c=14. For q=19 the support bound forces c=14, and H=36 is impossible at minimum rank. This is not an exclusion of H=36 itself, since larger q-groups may occur or q may be absent.

The exact finite arithmetic checker intersects these constraints with the previous weight sets and all allowed H, and tests the disjoint-prime capacity inequality. At 259 at most six of {11,13,17,19,23,29,31} can occur, improving to at most five already at H>=115 (previous threshold H>=163). At 329 **at most six** of {13,17,19,23,29,31,37} can occur for every H, including H=36,84 (previously all seven not excluded for those H). These are conditional prime-capacity constraints, not unconditional nonexistence of either order.

## 5. Reproduction and status

[Python exact checker](../sims/prime_layer51.py) imports the previous screen, exhausts 2-by-2 and 3-by-3 ternary matrices and uses deterministic larger samples for (1); checks literal conference constructions for twelve odd primes and two exact higher-layer examples; computes the H-dependent support and capacity conditions. [Lean scalar declarations](../sims/PrimeLayer51.lean) check the factorization, zero-budget contradiction, valuation gap arithmetic and label bounds. The matrix and combinatorial proof is the argument above, not claimed end-to-end formalized.

Bounded literature search found the standard Paley conference construction and the earlier Christian--Shader full-row denominator argument (2004, DOI 10.37236/1842), not an exact prior statement of this prime-layer classification. No external novelty certification or independent acceptance yet. The original necessity question is already resolved by a prior public counterexample. No new original-problem count. Next: use the layer inequality to constrain full norm multiplicities, or exploit the forced disjoint sign blocks in the equality designs.
