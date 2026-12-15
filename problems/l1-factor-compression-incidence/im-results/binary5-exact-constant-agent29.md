# Exact width-five constant for arbitrary binary right factors

Agent 29, 2026-12-15. **Author-level complete quantitative companion** (not an additional original MO177286 solution). Uses the [flat-relation theorem](odd-sparse-rational-binary-agent29.md) (first commit `904a16eb79ee8c01c9fc22efcb0c5a62cd5d6f0e`), and the previous exact odd minimax/weighted trace theorems. Exact finite proof supplemented by a Lean kernel-computed enumeration and rational certificate table; the matrix-theory and real/complex inequalities are proved below and in the pinned dependencies.

## Theorem

For inner width r=5, arbitrary real or complex X, binary Y (entries 0 or 1) with rank(Y)<5, and unrestricted same-product compressed factors of width four over the respective field (complex also allowed for real inputs), the exact universal product-loss constant is

    kappa_binary5 = S^2 / [12(2a+3)],

where a is the unique equality-star parameter from the flat-relation theorem with m=2,n=3, and

    S=sqrt(6a)+3 sqrt(2(a+1))=2 sqrt(3(a+1))+4.

Numerically kappa_binary5 is about 1.2714465667 (simultaneous relative inflation about 1.1275843945). This is strictly smaller than the unrestricted nonnegative-right-factor constant. It is attained by a nonnegative real X and a binary K_{2,3} incidence Y, and is the supremum but not a maximum when X is also binary. Every attaining input has rank(Y)=4 and its raw relation is flat with sign classes of sizes 2,3; the flat-relation scalar profile and prior structural necessary conditions apply. The supremum over binary Y is therefore exactly the flat-relation constant at width five, despite the existence of binary matrices with genuinely nonflat relations.

## 1. Reduction to finitely many raw relations

Zero norm-product rank-one terms can be deleted without inflation. If Y admits a real row relation with incomplete support of size at most four, the support-sensitive pivot bound from A122/A110 gives balanced sum ratio <= max(1,sqrt(9/8)) < 11/10. In particular this covers rank(Y)<=3, because a relation space of dimension >=2 contains a nonzero vector with a zero coordinate, and covers rank four with an incomplete-support relation. It remains to consider rank four and a full-support relation.

Any four independent binary columns of Y give a relation vector of signed 4x4 minors. Every such determinant has modulus <=3. Indeed for any 4x4 binary matrix Q, adjoin a first row and first column of +1 and take lower block 1-2Q. The resulting 5x5 sign matrix has determinant 16 det Q up to sign (subtract the first row from the others). Hadamard gives 16 |det Q| <= 5^(5/2)<64, so the integer |det Q| is at most 3. Divide the cofactor vector by the gcd, sort its coordinates by simultaneously permuting the original factors, and identify w with the lexicographically earlier of w and its negated reverse. Thus the raw relation w is a canonical primitive sorted length-five vector with entries in {-3,-2,-1,1,2,3}, containing both signs.

All possible nonzero binary columns lie in

    C(w)={v in {0,1}^5 minus {0}: w dot v=0}.

As w_5 is nonzero, projection to the first four coordinates is injective on its real kernel; hence rank four is possible if and only if four projected columns of C(w) have nonzero 4x4 determinant. This is a finite integer test, requiring only 6^5 initial words and the 31 binary nonzero columns. The Lean file [Binary5Relation29.lean](../sims/Binary5Relation29.lean), theorem `profile_complete`, performs this exact enumeration by kernel reduction (not native_decide). It yields the following 17 possible canonical profiles:

    (-3,-2,1,1,1)     (-3,-2,1,1,2)
    (-3,-1,-1,1,2)    (-3,-1,-1,2,2)
    (-3,-1,1,1,1)     (-3,-1,1,2,2)
    (-3,1,1,1,1)      (-3,1,1,1,2)
    (-2,-2,-1,1,1)    (-2,-2,1,1,1)
    (-2,-1,-1,-1,2)   (-2,-1,-1,1,1)
    (-2,-1,-1,1,2)    (-2,-1,1,1,1)
    (-2,1,1,1,1)
    (-1,-1,-1,-1,1)   (-1,-1,-1,1,1).

The last two are flat; all other profiles will be excluded by exact rational upper bounds.

## 2. Exact universal upper certificate for a fixed raw relation

Normalize original positive X-column norms A_i and Y-row norms B_i separately to sum 1. Nonnegativity implies w dot B=0. Eliminating pivot j directly using the raw row relation and balancing the remaining four terms gives balanced sum ratio at most

    F_j = sum_{i!=j} sqrt((A_i+|w_i/w_j| A_j) B_i).

For each full-support w, select rational c_j>=0 with sum c=1, rational t_ji>0 for i!=j, and any rational d. Weighted AM-GM gives

    min_j F_j <= sum_j c_j F_j
      <= sum_j c_j sum_{i!=j} [t_ji(A_i+|w_i/w_j| A_j)+B_i/t_ji]/2.

Define the explicit rational coefficients

    a_k = (1/2) sum_{j!=k} c_j t_jk
          +(c_k/2) sum_{i!=k} t_ki |w_i/w_k|,
    b_k = (1/2) sum_{j!=k} c_j/t_jk - d w_k.

Since w dot B=0 and the A,B are probability vectors, the last weighted linear expression is at most

    U(w)=max_k a_k + max_k b_k.

This bound holds on the entire feasible simplex, including any boundary, with no numerical optimization assumption. In the Lean file, c is stored as integers divided by 10000, t as integers divided by 1000 (diagonal unused), d as integer divided by 10000; definitions ai,bi,upper exactly implement these formulas (max starts at zero, which can only increase the stated bound). The theorem `all_nonflat_bounds` kernel-checks all 15 certificate records: c sums to one, all used t positive, and U(w)<11/10. The weights were discovered using floating convex optimization, but the proof uses only the listed rational constants and exact kernel reduction. The worst checked bound is below 1.086 (this decimal is explanatory; the rigorous bound is 11/10). The table covers exactly all nonflat rows of `profile_complete`. The supplementary `scaled_amgm` verifies the underlying squared inequality over Rat; the ordinary AM-GM theorem just used is valid over the reals, and the same norm-based elimination works for complex X.

## 3. Compare with the flat optimum, including attainment

For the flat relation, the preceding exact theorem gives the upper bound S/sqrt(12(2a+3)) on the balanced sum ratio, and a matching unit K_{2,3} construction. This value exceeds 11/10 without relying on decimals. In its one-variable scalar maximization, choose z=5/4; then

    F_L(z)=sqrt(5/44)+sqrt(27/44)>1/3+7/9>11/10,
    F_R(z)=sqrt(9/22)+sqrt(8/33)>5/8+12/25>11/10.

Each rational comparison follows by squaring positive numbers. So neither incomplete-support nor nonflat full-support relations can attain or exceed the flat optimum. The two flat profiles, including the unbalanced sign partition, are covered by the exact flat theorem. Its equality analysis forces sign parts of sizes 2,3 and original X-column norm ratio a, which is irrational. It proves nonattainment for binary X and approximation via disjoint singleton rows of ones.

The lower construction is literal: take the six unit K_{2,3} edge columns of Y, with ones at their two endpoints. Take X diagonal a,a,1,1,1 padded to six rows. Row-sign changes identify XY with the oriented weighted trace example. Original norm product is 12(2a+3), and the minimum over **all** width-four factorizations is S^2 by the exact trace theorem, including complex compressed factors. This proves the claimed sharp constant and outer dimensions 6x5,5x6.

## 4. Verification scope

Local development kernel check on pinned Lean 4.36.0-rc2 accepted `profile_complete`, `all_nonflat_bounds` and `scaled_amgm`, all using only [propext, Classical.choice, Quot.sound]. These are the exact finite relation enumeration, rational bounds, and a scalar AM-GM lemma, not a fully formalized matrix theorem. Push-triggered CI replay is requested on ci/agent29. Independent review of the analytic reduction and prior flat/trace dependencies remains necessary. The arbitrary-binary-right constant for larger odd widths is not established by this finite width-five proof.
